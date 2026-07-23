view: mart_compliance_anomalies {
  sql_table_name: PORTFOLIO_DB.ANALYTICS_marts.MART_COMPLIANCE_ANOMALIES ;;

  dimension: store_id {
    type: string
    sql: ${TABLE}.STORE_ID ;;
  }

  dimension: category {
    type: string
    sql: ${TABLE}.CATEGORY ;;
  }

  dimension: flag_zero_anomaly {
    type: yesno
    sql: ${TABLE}.FLAG_ZERO_ANOMALY ;;
    description: "True when the compliance pipeline reported a literal zero while source stock data existed for that period, a silent pipeline failure rather than a real zero."
  }

  measure: count_anomalies {
    type: count
    filters: [flag_zero_anomaly: "yes"]
  }

  measure: total_stores {
    type: count_distinct
    sql: ${store_id} ;;
  }
}
