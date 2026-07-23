connection: "snowflake_portfolio"

include: "/views/*.view.lkml"

explore: mart_event_study {
  label: "Event Study - Planogram Impact"
  description: "Sales indexed to each store's own pre-period, netted against control, aligned on weeks-since-implementation."
}

explore: mart_execution_compliance {
  label: "Execution Compliance"
  description: "Weekly non-planogram sales share per store, the behavioral check for whether a reset actually happened on-shelf."
}

explore: mart_baseline_comparison {
  label: "Baseline Comparison"
  description: "Test vs control weekly ratio by category, showing the baseline gap over time."
}

explore: mart_compliance_anomalies {
  label: "Compliance Anomalies"
  description: "Flags stores where the compliance pipeline silently returned a fake zero."
}
