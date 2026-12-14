library(shiny)
library(readxl)
library(DT)
library(ggplot2)

ui <- navbarPage(
  "Production Planning",
  tabPanel("Learning Curve", learning_curve_ui("learning_curve")),
  navbarMenu(
    "Forecasting",
    "Stationary Series",
    tabPanel("Moving Average", moving_average_ui("moving_average")),
    tabPanel("Weighted Moving Average", weighted_moving_average_ui("weighted_moving_average")),
    tabPanel("Simple Exponential Smoothing", simple_exponential_smoothing_ui("simple_exponential_smoothing")),
    tabPanel("Seasonal Factors (Quick & Dirty)", seasonal_factors_ui("seasonal_factors")),
    "----",
    "Trend Series",
    tabPanel("Holt's Method", holt_method_ui("holt_method")),
    "----",
    "Seasonal Series",
    tabPanel("Seasonal Decomposition (MA)", seasonal_decomposition_ui("seasonal_decomposition")),
    tabPanel("Winters' Method", winters_method_ui("winters_method")),
    "----",
    "Box-Jenkins",
    tabPanel("AR", box_jenkins_ui("bj_ar", "AR")),
    tabPanel("MA", box_jenkins_ui("bj_ma", "MA")),
    tabPanel("ARMA", box_jenkins_ui("bj_arma", "ARMA")),
    tabPanel("ARIMA", box_jenkins_ui("bj_arima", "ARIMA"))
  ),
  navbarMenu(
    "Aggregate Planning",
    "Heuristic Plans",
    tabPanel("Zero-Inventory (Chase) Plan", ap_heuristics_ui("ap_chase", "chase")),
    tabPanel("Constant-Workforce (Level) Plan", ap_heuristics_ui("ap_level", "level")),
    tabPanel("Mixed Plan", ap_heuristics_ui("ap_mixed", "mixed"))
  )
)

server <- function(input, output, session) {
  learning_curve_server("learning_curve")
  moving_average_server("moving_average")
  weighted_moving_average_server("weighted_moving_average")
  simple_exponential_smoothing_server("simple_exponential_smoothing")
  seasonal_factors_server("seasonal_factors")
  holt_method_server("holt_method")
  seasonal_decomposition_server("seasonal_decomposition")
  winters_method_server("winters_method")
  box_jenkins_server("bj_ar", "AR")
  box_jenkins_server("bj_ma", "MA")
  box_jenkins_server("bj_arma", "ARMA")
  box_jenkins_server("bj_arima", "ARIMA")
  ap_heuristics_server("ap_chase", "chase")
  ap_heuristics_server("ap_level", "level")
  ap_heuristics_server("ap_mixed", "mixed")
}

shinyApp(ui, server)