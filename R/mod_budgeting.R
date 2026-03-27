#' Budgeting Module UI
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_budgeting_ui <- function(id) {
  ns <- shiny::NS(id)

  shiny::tagList(
    bslib::card(
      bslib::card_header("Spending vs. Goal"),
      shiny::plotOutput(ns("spending_vs_goal"))
    ),
    bslib::layout_columns(
      col_widths = c(3, 3, 3, 3),
      bslib::value_box(
        title = "Savings",
        value = shiny::textOutput(ns("savings_val")),
        showcase = shiny::icon("piggy-bank"),
        theme = "primary"
      ),
      bslib::value_box(
        title = "TFSA",
        value = shiny::textOutput(ns("tfsa_val")),
        showcase = shiny::icon("shield-halved"),
        theme = "success"
      ),
      bslib::value_box(
        title = "Checking",
        value = shiny::textOutput(ns("checking_val")),
        showcase = shiny::icon("wallet"),
        theme = "warning"
      ),
      bslib::value_box(
        title = "Credit",
        value = shiny::textOutput(ns("credit_val")),
        showcase = shiny::icon("credit-card"),
        theme = "danger"
      )
    )
  )
}

#' Budgeting Module Server
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_budgeting_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {

    # Stable random account balances for the session
    savings_bal  <- shiny::reactive({ round(stats::runif(1, 5000, 20000), 2) })
    tfsa_bal     <- shiny::reactive({ round(stats::runif(1, 1000, 15000), 2) })
    checking_bal <- shiny::reactive({ round(stats::runif(1, 500, 5000), 2) })
    credit_bal   <- shiny::reactive({ round(stats::runif(1, -3000, 0), 2) })

    output$spending_vs_goal <- shiny::renderPlot({
      shinipsum::random_ggplot(type = "bar")
    })

    output$savings_val <- shiny::renderText({
      scales::dollar(savings_bal())
    })
    output$tfsa_val <- shiny::renderText({
      scales::dollar(tfsa_bal())
    })
    output$checking_val <- shiny::renderText({
      scales::dollar(checking_bal())
    })
    output$credit_val <- shiny::renderText({
      scales::dollar(credit_bal())
    })
  })
}
