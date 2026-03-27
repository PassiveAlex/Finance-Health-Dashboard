#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_server <- function(input, output, session) {
  mod_income_expense_server("income_expense_1")
  mod_savings_goals_server("savings_goals_1")
  mod_budgeting_server("budgeting_1")
}
