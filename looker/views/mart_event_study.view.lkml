view: mart_event_study {
  sql_table_name: PORTFOLIO_DB.ANALYTICS_marts.MART_EVENT_STUDY ;;

  dimension: store_id {
    type: string
    sql: ${TABLE}.STORE_ID ;;
  }

  dimension: rel_week {
    type: number
    label: "Weeks since implementation"
    sql: ${TABLE}.REL_WEEK ;;
  }

  dimension: index_vs_control {
    type: number
    value_format_name: decimal_2
    sql: ${TABLE}.INDEX_VS_CONTROL ;;
    description: "1.0 = tracking exactly with control's pre-period relationship. Below 1.0 = underperforming control, above = outperforming."
  }

  measure: median_index {
    type: median
    sql: ${index_vs_control} ;;
    value_format_name: decimal_2
  }

  measure: avg_index {
    type: average
    sql: ${index_vs_control} ;;
    value_format_name: decimal_2
  }

  measure: store_count {
    type: count_distinct
    sql: ${store_id} ;;
  }
}
