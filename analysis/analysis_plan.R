# Analysis Template: Yoga + Usual Training vs Usual Training Only
# Primary framework: intention-to-treat mixed-effects modeling

required_packages <- c(
  "tidyverse", "lme4", "lmerTest", "nlme", "emmeans", "effectsize", "broom.mixed"
)

missing_packages <- required_packages[!required_packages %in% installed.packages()[, "Package"]]
if (length(missing_packages) > 0) {
  stop(paste("Install required packages first:", paste(missing_packages, collapse = ", ")))
}

library(tidyverse)
library(lme4)
library(lmerTest)
library(nlme)
library(emmeans)
library(effectsize)
library(broom.mixed)

# Expected minimal columns in analysis dataset:
# participant_id, group_assignment, timepoint,
# restq_total, hooper_total, psqi_global, hrv_rmssd, resting_hr,
# cmj_height, sprint20m_time, agility_time, sport_endurance_score,
# sport_type, sex, baseline_performance_tertile, adherence_pct

DATA_PATH <- "data/analysis_dataset.csv"

if (!file.exists(DATA_PATH)) {
  stop("Expected analysis dataset at data/analysis_dataset.csv")
}

df <- read_csv(DATA_PATH, show_col_types = FALSE) %>%
  mutate(
    participant_id = as.factor(participant_id),
    group_assignment = factor(group_assignment, levels = c("TRAINING_ONLY", "YOGA_PLUS_TRAINING")),
    timepoint = factor(timepoint, levels = c("week0", "week6", "week12", "week16"), ordered = TRUE),
    sport_type = as.factor(sport_type),
    sex = as.factor(sex),
    baseline_performance_tertile = as.factor(baseline_performance_tertile)
  )

# Intention-to-treat: retain all randomized participants with available repeated measures.
# Missingness handling can be extended with multiple imputation if pre-registered.

run_mixed_model <- function(outcome_var) {
  formula_text <- paste0(
    outcome_var,
    " ~ group_assignment * timepoint + sport_type + sex + baseline_performance_tertile + (1 | participant_id)"
  )
  model <- lmer(as.formula(formula_text), data = df, REML = FALSE)

  anova_tbl <- anova(model)
  emm <- emmeans(model, ~ group_assignment | timepoint)

  list(
    model = model,
    anova = anova_tbl,
    emmeans = summary(emm),
    contrasts = summary(contrast(emm, method = "pairwise"))
  )
}

primary_outcomes <- c(
  "restq_total", "hooper_total", "psqi_global", "hrv_rmssd", "resting_hr",
  "cmj_height", "sprint20m_time", "agility_time", "sport_endurance_score"
)

model_results <- list()

for (outcome in primary_outcomes) {
  if (outcome %in% names(df)) {
    model_results[[outcome]] <- run_mixed_model(outcome)
  }
}

# Multiplicity control for primary interaction p-values
interaction_pvals <- tibble(
  outcome = names(model_results),
  p_value = map_dbl(model_results, ~ {
    anova_tbl <- as.data.frame(.x$anova)
    row_id <- grep("group_assignment:timepoint", rownames(anova_tbl), fixed = TRUE)
    if (length(row_id) == 1) anova_tbl$`Pr(>F)`[row_id] else NA_real_
  })
) %>%
  mutate(p_holm = p.adjust(p_value, method = "holm"))

write_csv(interaction_pvals, "analysis/primary_interaction_pvalues.csv")

# Optional sensitivity analysis by adherence (pre-specified threshold)
if ("adherence_pct" %in% names(df)) {
  df_pp <- df %>% filter(group_assignment == "TRAINING_ONLY" | adherence_pct >= 80)

  run_pp_model <- function(outcome_var) {
    formula_text <- paste0(
      outcome_var,
      " ~ group_assignment * timepoint + sport_type + sex + baseline_performance_tertile + (1 | participant_id)"
    )
    lmer(as.formula(formula_text), data = df_pp, REML = FALSE)
  }

  pp_models <- list()
  for (outcome in primary_outcomes) {
    if (outcome %in% names(df_pp)) {
      pp_models[[outcome]] <- run_pp_model(outcome)
    }
  }

  saveRDS(pp_models, "analysis/per_protocol_models.rds")
}

# Export model summaries
model_summaries <- imap_dfr(model_results, ~ {
  tidy(.x$model, effects = "fixed") %>% mutate(outcome = .y)
})

write_csv(model_summaries, "analysis/model_fixed_effects_summary.csv")

message("Analysis template completed. Review outputs in analysis/.")
