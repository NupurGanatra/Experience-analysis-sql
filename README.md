Experience-analysis-sql
A SQL project modelling mortality experience for a term assurance portfolio.
Tables: policyholders, claims

Overview
A SQL project building and analysing a relational database for a term assurance portfolio, designed to support L&H
actuarial pricing and experience analysis.

Database Structure
policyholders — 15 records capturing key risk factors
- policy_id, age_entry, age_current, gender, smoker_status, policy_term, sum_assured, in_force

claims — 3 death claims linked to policyholders
- claim_id, policy_id, claim_year, age_at_death, claim_amount

Analysis Queries
1. Active vs inactive policy split
2. Exposure by gender (lives and sum assured)
3. Smoker vs Non-Smoker mortality rate
4. Claims summary with full policyholder details

Key Finding
Smokers showed a crude mortality rate of 50% versus 0% for non-smokers across the observed portfolio, highlighting smoker status as a significant mortality risk driver in pricing.
