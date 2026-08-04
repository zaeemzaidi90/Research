# Research Protocol: Yoga for Athletic Performance and Recovery

## 1. Aim and Hypotheses

### Aim
To evaluate whether a structured yoga program added to usual athletic training improves athlete recovery and performance compared with usual training alone.

### Primary Hypothesis
Athletes assigned to yoga + usual training will show greater improvement in recovery and performance outcomes than athletes assigned to usual training alone.

### Secondary Hypotheses
1. Yoga + usual training will reduce injury incidence and days missed.
2. Higher adherence to yoga sessions will be associated with larger improvements in outcomes.

## 2. Study Design

- **Design:** Prospective, parallel-group randomized controlled trial.
- **Duration:** 12 weeks (acceptable range 8–12 weeks; this protocol uses 12 weeks).
- **Arms:**
  - **Group A:** Yoga + standard training.
  - **Group B:** Standard training only.
- **Allocation ratio:** 1:1.
- **Randomization:** Stratified block randomization by:
  - Sport type
  - Sex
  - Baseline performance level (tertiles within sport)
- **Blinding:** Outcome assessors and laboratory personnel blinded to group assignment where feasible.

## 3. Participants and Sample Size

### Inclusion Criteria
- Competitive athletes aged 18–35 years.
- Actively training in organized sport.
- Injury-free at baseline and medically cleared.

### Exclusion Criteria
- Current structured yoga practice (>=1 formal session/week in last 3 months).
- Acute illness or contraindication to moderate physical activity.
- Current injury limiting sport participation.

### Sample Size
- Conduct a priori power analysis using **G*Power**.
- Target: >=80% power, two-sided alpha = 0.05.
- Effect size basis: prior literature or pilot data on primary recovery/performance endpoints.
- Inflate by 15–20% to account for attrition.

## 4. Intervention Protocol

### Yoga Dose
- 3 supervised sessions/week.
- 45–60 minutes/session.
- Total planned sessions over 12 weeks: 36.

### Session Components
1. Breathwork (pranayama) and down-regulation
2. Mobility and movement quality sequence
3. Strength/end-range control postures
4. Relaxation/NSDR

### Progression
- Standardized weekly progression in complexity and load.
- Session-level modifications allowed for sport-specific constraints while preserving core protocol targets.

### Adherence and Fidelity
- Attendance logged each session.
- Instructor checklist completed per class.
- Adherence threshold (per-protocol reference): >=80% of planned sessions.

## 5. Outcomes (Validated Tools and Test Batteries)

### Primary Recovery Outcomes
- **RESTQ-Sport** (Recovery-Stress Questionnaire for Athletes)
- **Hooper Index** (sleep, stress, fatigue, muscle soreness)
- **PSQI** (Pittsburgh Sleep Quality Index)
- **HRV (RMSSD)** using validated chest strap or ECG setup
- Resting heart rate
- Blood biomarkers: CK, CRP, IL-6, cortisol:testosterone ratio

### Primary Performance Outcomes
- Countermovement jump (force plate/contact mat)
- 20 m sprint time
- Agility test (sport-appropriate validated protocol)
- Sport-specific endurance test

### Secondary Outcomes
- Injury incidence
- Days missed from training/competition
- Session RPE and weekly training load

## 6. Measurement Timeline

- **Week 0:** Baseline
- **Week 6:** Mid-point
- **Week 12:** Post-intervention
- **Week 16 (optional):** Follow-up retention

### Ongoing Logs
- Daily: Hooper Index, HRV, resting HR
- Weekly: wellness summary and training load
- Every session: attendance, session RPE, adverse events

## 7. Data Quality and Confounder Control

- Standardize testing time of day.
- Provide guidance on pre-test nutrition/hydration and caffeine restriction windows.
- Track sleep duration/quality and menstrual-cycle phase where relevant.
- Record co-interventions (massage, physiotherapy, extra recovery modalities).
- Monitor protocol deviations and adverse events.
- Use blinded assessors for physical and lab outcomes when feasible.

## 8. Statistical Analysis and Binary Toolchain

### Software Binaries
- **R** (packages: lme4, nlme, lmerTest, emmeans, effectsize)
- **SPSS** or **SAS** for independent replication
- **JASP** or **jamovi** for reproducibility checks

### Core Analytic Plan
- Intention-to-treat as primary analysis.
- Linear mixed-effects models for repeated measures:
  - Outcome ~ Group * Time + covariates + (1|Participant)
- Report effect sizes (Hedges g) and 95% confidence intervals.
- Multiplicity control for primary endpoints (e.g., Holm correction).
- Sensitivity analyses by adherence and sport type.

## 9. Ethics and Reporting

- Obtain IRB/ethics approval before recruitment.
- Obtain informed consent from all participants.
- Pre-register protocol and analysis plan (ClinicalTrials.gov or OSF).
- Report study using CONSORT and TIDieR checklists.

## 10. Deliverables

1. Pre-registered protocol document
2. Intervention manual
3. Data dictionary
4. Reproducible analysis script
5. Manuscript template with practical recommendations for coaches and clinicians
