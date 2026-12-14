CREATE TABLE "trials" (
"nct_number" TEXT,
  "study_title" TEXT,
  "study_url" TEXT,
  "study_status" TEXT,
  "brief_summary" TEXT,
  "study_results" TEXT,
  "conditions" TEXT,
  "interventions" TEXT,
  "primary_outcome_measures" TEXT,
  "secondary_outcome_measures" TEXT,
  "sponsor" TEXT,
  "sex" TEXT,
  "age" TEXT,
  "phases" TEXT,
  "enrollment" REAL,
  "funder_type" TEXT,
  "study_type" TEXT,
  "study_design" TEXT,
  "other_ids" TEXT,
  "start_date" TEXT,
  "primary_completion_date" TEXT,
  "completion_date" TEXT,
  "first_posted" TEXT,
  "last_update_posted" TEXT,
  "locations" TEXT,
  "duration_days" REAL,
  "phase_clean" TEXT,
  "condition_clean" TEXT,
  "therapeutic_area" TEXT,
  "why_stopped" TEXT,
  "stop_category" TEXT,
  "started" REAL,
  "completed" REAL,
  "dropout_rate" REAL
);

CREATE TABLE "sites" (
"nct_number" TEXT,
  "facility" TEXT,
  "city" TEXT,
  "country" TEXT,
  "lat" REAL,
  "lon" REAL
);

CREATE TABLE "participant_flow" (
"nct_number" TEXT,
  "started" INTEGER,
  "completed" INTEGER
);

CREATE INDEX idx_sites_nct ON sites(nct_number);

CREATE INDEX idx_flow_nct ON participant_flow(nct_number);
