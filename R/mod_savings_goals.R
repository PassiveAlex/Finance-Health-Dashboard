#' Savings & Goals Module UI
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_savings_goals_ui <- function(id) {
  ns <- shiny::NS(id)

  bslib::layout_columns(
    col_widths = c(4, 8),
    bslib::card(
      bslib::card_header("Set a Savings Goal"),
      shiny::textInput(ns("goal_name"), "Goal Name",
                       placeholder = "e.g., Emergency Fund"),
      shiny::numericInput(ns("target_amount"), "Target ($)",
                          value = 1000, min = 0, step = 100),
      shiny::numericInput(ns("saved_amount"), "Currently Saved ($)",
                          value = 0, min = 0, step = 50),
      shiny::selectInput(ns("goal_category"), "Category",
                         choices = c("Emergency", "Travel",
                                     "Education", "Retirement", "Other")),
      shiny::actionButton(ns("add_goal"), "Add Goal",
                          class = "btn-success w-100 mb-3"),
      DT::dataTableOutput(ns("goals_table"))
    ),
    bslib::card(
      bslib::card_header("Net Worth Overview"),
      shiny::plotOutput(ns("net_worth_chart"))
    )
  )
}

#' Savings & Goals Module Server
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_savings_goals_server <- function(id) {

  shiny::moduleServer(id, function(input, output, session) {

    goals <- shiny::reactiveValues(
      data = data.frame(
        Goal = character(),
        Target = numeric(),
        Saved = numeric(),
        Category = character(),
        stringsAsFactors = FALSE
      )
    )

    shiny::observeEvent(input$add_goal, {
      new_row <- data.frame(
        Goal = input$goal_name,
        Target = input$target_amount,
        Saved = input$saved_amount,
        Category = input$goal_category,
        stringsAsFactors = FALSE
      )
      goals$data <- rbind(goals$data, new_row)
    })

    output$goals_table <- DT::renderDataTable({
      DT::datatable(goals$data, options = list(pageLength = 5, dom = "t"))
    })

    output$net_worth_chart <- shiny::renderPlot({
      shinipsum::random_ggplot(type = "line")
    })
  })
}
