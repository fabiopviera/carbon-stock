# Bayesian Additive Modeling of Carbon Stock in Eucalypt Plantations

This repository contains the data and R scripts used in the article:

**Tomazela, B., Amorim, J. C., Silva, L. D., Guerra, S. P. S., Eufrade-Junior, H. J., & Prataviera, F. (20xx).**  
*Bayesian additive modeling of carbon stock in eucalypt plantations*.  
Journal of Sustainable Forestry.

---

## Overview

This repository provides the data and R scripts used to model carbon stock in eucalypt plantations using Bayesian additive models. The approach allows flexible modeling of nonlinear relationships, spatial effects, and distributional parameters, together with Bayesian uncertainty quantification.

---

## Repository structure

- `data/` – dataset used in the analysis  
- `scripts/` – R scripts for data preprocessing, model fitting, diagnostics, and predictive validation 
- `results/` – figures and outputs  

---

## Predictive performance metrics

Predictive performance was evaluated using cross-validation. Let $y_i$ denote the observed carbon stock for validation observation $i$, $\hat{y}_i$ the corresponding predicted value, $\bar{y}$ the mean of the observed validation values, and $n$ the number of observations included in the validation sets.

Point predictions for the conditional mean were obtained on the link scale and transformed to the response scale using the inverse log link.

### Root Mean Squared Error (RMSE):
$$\sqrt{\frac{1}{n}\sum_{i=1}^{n}(y_i-\hat{y}_i)^2}.$$

### Mean Absolute Error (MAE):
$$ \frac{1}{n}\sum_{i=1}^{n}|y_i-\hat{y}_i|.$$

### Coefficient of Determination ($R^2$):
$$1-\frac{\sum_{i=1}^{n}(y_i-\hat{y}i)^2}{\sum{i=1}^{n}(y_i-\bar{y})^2}.$$

### Relative Root Mean Squared Error (RRMSE):
$$\sqrt{\frac{\sum_{i=1}^{n}(y_i-\hat{y}i)^2}{\sum{i=1}^{n}(y_i-\bar{y})^2}}.$$

Under the definitions adopted in this study, $\mathrm{RRMSE}=\sqrt{1-R^2}.$

### Relative Deviation (RD):
$$\frac{100}{n}\sum_{i=1}^{n}\left|\frac{y_i-\hat{y}_i}{y_i}\right|.$$

RD is reported as a percentage.

### Root Mean Squared Percentage Error (RMSPE):
$$\sqrt{\frac{1}{n}\sum_{i=1}^{n}\left(\frac{y_i-\hat{y}_i}{y_i}\right)^2}.$$

In the implementation used in this study, RMSPE is reported on the relative scale. Multiplying the resulting value by 100 expresses the same quantity as a percentage.

### Continuous Ranked Probability Score (CRPS):

For observation $y_i$ and predictive cumulative distribution function $F_i(z)$,
$$\int_{-\infty}^{\infty}\left[F_i(z)-\mathbb{I}(z\geq y_i)\right]^2,dz,$$

where $\mathbb{I}(\cdot)$ denotes the indicator function.

The reported CRPS corresponds to the mean score over the held-out validation observations:
$$\frac{1}{n}\sum_{i=1}^{n}\mathrm{CRPS}_i.$$

Lower RMSE, MAE, RRMSE, RD, RMSPE, and CRPS values indicate better predictive performance, whereas higher $R^2$ values indicate better predictive performance.

For RD and RMSPE, observations with $y_i=0$ cannot be evaluated because these measures involve division by the observed value. Carbon stock values used in the present analysis are positive.




---
## Use of code and data

The code may be freely used for academic and research purposes.

The dataset is provided for reproducibility and must be used with proper attribution to the original sources.

---

## Citation requirement

If you use this repository, please cite the main article and the study from which the compiled dataset was obtained.

### Main article

```bibtex
@article{tomazela2025bamlss,
  author  = {Tomazela, Bianca and Amorim, Juliana Campos and Silva, Luciana Duque and Guerra, Saulo Philipe Sebastião and Eufrade-Junior, Humberto Jesus and Prataviera, Fábio},
  title   = {Bayesian additive modeling of carbon stock in eucalypt plantations},
  journal = {Journal of Sustainable Forestry},
  year    = {2027},
  doi     = {10.1080/10549811.2026.2775420}
}
```

### Original dataset

```bibtex
@article{amorim2025carbon,
  author  = {Amorim, J. C. and de Sousa, J. M. R. and Prataviera, F. and others},
  title   = {Drivers of carbon accumulation in eucalypt plantations: a multivariate analysis and prediction models for Australian and Brazilian experiments},
  journal = {New Forests},
  volume  = {56},
  pages   = {56},
  year    = {2025},
  doi     = {10.1007/s11056-025-10129-2}
}
```
