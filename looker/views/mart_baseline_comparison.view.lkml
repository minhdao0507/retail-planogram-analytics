view: mart_baseline_comparison {
  sql_table_name: PORTFOLIO_DB.ANALYTICS_marts.MART_BASELINE_COMPARISON ;;

  dimension: category_true {
    type: string
    sql: ${TABLE}.CATEGORY_TRUE ;;
  }

  dimension_group: week {
    type: time
    timeframes: [raw, week, month]
    sql: ${TABLE}.WEEK_START ;;
  }

  dimension: test_sales {
    type: number
    sql: ${TABLE}.TEST_SALES ;;
  }

  dimension: control_sales {
    type: number
    sql: ${TABLE}.CONTROL_SALES ;;
  }

  dimension: ratio {
    type: number
    value_format_name: percent_2
    sql: ${TABLE}.RATIO ;;
    description: "(test - control) / control. Reproduces the analysts' own comparison metric."
  }

  measure: avg_ratio {
    type: average
    sql: ${ratio} ;;
    value_format_name: percent_2
  }

  measure: total_test_sales {
    type: sum
    sql: ${test_sales} ;;
  }

  measure: total_control_sales {
    type: sum
    sql: ${control_sales} ;;
  }
}
