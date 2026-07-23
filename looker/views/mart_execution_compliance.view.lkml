view: mart_execution_compliance {
  sql_table_name: PORTFOLIO_DB.ANALYTICS_marts.MART_EXECUTION_COMPLIANCE ;;

  dimension: store_id {
    type: string
    sql: ${TABLE}.STORE_ID ;;
  }

  dimension: pog_type {
    type: string
    sql: ${TABLE}.POG_TYPE ;;
  }

  dimension_group: week {
    type: time
    timeframes: [raw, week, month]
    sql: ${TABLE}.WEEK_START ;;
  }

  dimension: nonpog_share {
    type: number
    value_format_name: percent_2
    sql: ${TABLE}.NONPOG_SHARE ;;
  }

  dimension: compliant_week {
    type: yesno
    sql: ${TABLE}.COMPLIANT_WEEK ;;
  }

  dimension: role {
    type: string
    sql: ${TABLE}.ROLE ;;
  }

  measure: avg_nonpog_share {
    type: average
    sql: ${nonpog_share} ;;
    value_format_name: percent_2
    description: "Average share of category sales coming from items outside the planogram. A reset that actually happened should collapse this toward zero."
  }

  measure: count_compliant_weeks {
    type: count
    filters: [compliant_week: "yes"]
  }

  measure: count_total_weeks {
    type: count
  }
}
