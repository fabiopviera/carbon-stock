#========================================================
# Function 1: Construct the log-likelihood matrix.
#========================================================
construir_loglik_bamlss <- function(fit, data, response) {
  # fit      : fitted bamlss object
  # data     : dataset used to calculate the log-likelihood
  # response : name of the response variable as a string
  
  
  # 1) Draws of the distributional parameters
  par_draws <- predict(fit, type = "parameter", FUN = identity)
  
  # 2) Model family
  fam <- family(fit)
  
  # 3) Observed response
  y <- data[[response]]
  
  # 4) Basic checks
  if (is.null(y)) {
    stop("The specified response variable does not exist in 'data'.")
  }
  
  if (anyNA(y)) {
    stop("The response contains NA values.")
  }
  
  if (any(y <= 0)) {
    warning("The response contains values ≤ 0. This is incompatible with the Gamma family.")
  }
  
  # 5) Number of observations
  n <- length(y)
  
  # 6) Number of draws
  # assumes that the first parameter has dimensions n × S
  first_par <- par_draws[[1]]
  
  if (length(dim(first_par)) != 2) {
    stop("The draws returned by predict() are not in the expected format (n x S).")
  }
  
  if (nrow(first_par) != n) {
    stop("The number of rows in `par_draws` does not match the number of observations.")
  }
  
  S <- ncol(first_par)
  
  # 7) S × N matrix of pointwise log-likelihood values
  log_lik <- matrix(NA_real_, nrow = S, ncol = n)
  
  for (s in seq_len(S)) {
    par_s <- lapply(par_draws, function(x) x[, s, drop = TRUE])
    
    # log p(y_i | theta^(s))
    log_lik[s, ] <- fam$d(y = y, par = par_s, log = TRUE)
  }
  
  colnames(log_lik) <- paste0("obs_", seq_len(n))
  rownames(log_lik) <- paste0("draw_", seq_len(S))
  
  return(list(
    log_lik   = log_lik,
    par_draws = par_draws,
    y         = y,
    n         = n,
    S         = S
  ))
}


#========================================================
# Função 2: calcular PSIS-LOO
#========================================================
calc_psis_loo_bamlss <- function(fit, data, response, save_pointwise = TRUE) {
  # fit            : fitted bamlss object
  # data           : dataset used to calculate LOO
  # response       : name of the response variable as a string
  # save_pointwise : if TRUE, saves loo$pointwise in the result
  
  if (!requireNamespace("loo", quietly = TRUE)) {
    stop("The loo package must be installed.")
  }
  
  ll_obj <- construir_loglik_bamlss(
    fit      = fit,
    data     = data,
    response = response
  )
  
  loo_res <- loo::loo(ll_obj$log_lik)
  pareto_k <- loo::pareto_k_values(loo_res)
  
  out <- list(
    loo          = loo_res,
    pareto_k     = pareto_k,
    ids_k_05_07  = which(pareto_k > 0.5 & pareto_k <= 0.7),
    ids_k_07_1   = which(pareto_k > 0.7 & pareto_k <= 1.0),
    ids_k_gt_1   = which(pareto_k > 1.0),
    n_k_05_07    = sum(pareto_k > 0.5 & pareto_k <= 0.7, na.rm = TRUE),
    n_k_07_1     = sum(pareto_k > 0.7 & pareto_k <= 1.0, na.rm = TRUE),
    n_k_gt_1     = sum(pareto_k > 1.0, na.rm = TRUE),
    log_lik      = ll_obj$log_lik,
    par_draws    = ll_obj$par_draws,
    y            = ll_obj$y,
    n            = ll_obj$n,
    S            = ll_obj$S
  )
  
  if (save_pointwise) {
    out$pointwise <- loo_res$pointwise
  }
  
  return(out)
}


#========================================================
# Function 3: Summarize the Pareto k values.
#========================================================
resumo_pareto_k_bamlss <- function(obj_loo) {
  k <- obj_loo$pareto_k
  
  data.frame(
    faixa = c(
      "k <= 0.5",
      "0.5 < k <= 0.7",
      "0.7 < k <= 1.0",
      "k > 1.0"
    ),
    n = c(
      sum(k <= 0.5, na.rm = TRUE),
      sum(k > 0.5 & k <= 0.7, na.rm = TRUE),
      sum(k > 0.7 & k <= 1.0, na.rm = TRUE),
      sum(k > 1.0, na.rm = TRUE)
    )
  )
}
