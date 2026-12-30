---
title: Ordinal regression
category: doctoral
importance: 1
plot: ordinal
description: Modeling how treatment effects vary across levels of illness severity.
---

A treatment might improve recovery without changing mortality. When a trial measures outcomes on a scale from no symptoms to death, a single odds ratio across all severity thresholds can obscure that difference.

I developed a **threshold-gap regression** model that separates an overall shift in severity from changes in the spacing between adjacent thresholds. I implemented penalized estimation in R and used simulations to study how accurately the model predicts outcomes and identifies which effects to include.
