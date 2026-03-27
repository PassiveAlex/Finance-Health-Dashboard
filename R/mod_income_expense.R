#' Income & Expense Module UI
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_income_expense_ui <- function(id) {
  ns <- shiny::NS(id)

  shiny::tagList(
    bslib::layout_columns(
      col_widths = c(4, 4, 4),
      bslib::value_box(
        title = "Total Income",
        value = shiny::textOutput(ns("income_val")),
        showcase = shiny::icon("arrow-up"),
        theme = "success"
      ),
      bslib::value_box(
        title = "Total Expenses",
        value = shiny::textOutput(ns("expense_val")),
        showcase = shiny::icon("arrow-down"),
        theme = "danger"
      ),
      bslib::value_box(
        title = "Net Cash Flow",
        value = shiny::textOutput(ns("net_val")),
        showcase = shiny::icon("scale-balanced"),
        theme = "primary"
      )
    ),
    bslib::card(
      bslib::card_header("Transaction Log"),
      DT::dataTableOutput(ns("transaction_table"))
    )
  )
}

#' Income & Expense Module Server
#'
#' @param id Character. Module namespace ID.
#'
#' @import shiny
#' @noRd
mod_income_expense_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {

    # Stable random values for the session
    income <- shiny::reactive({
      round(stats::runif(1, 3000, 6000), 2)
    })
    expense <- shiny::reactive({
      round(stats::runif(1, 1500, 4000), 2)
    })
    net <- shiny::reactive({
      income() - expense()
    })

    output$income_val <- shiny::renderText({
      scales::dollar(income())
    })
    output$expense_val <- shiny::renderText({
      scales::dollar(expense())
    })
    output$net_val <- shiny::renderText({
      scales::dollar(net())
    })

    output$transaction_table <- DT::renderDataTable({
      categories <- c("Food", "Rent", "Skins", "Subs",
                       "Entertainment", "Gym", "Misc")
      tbl <- shinipsum::random_table(nrow = 15, ncol = 5)
      names(tbl) <- c("Date", "Category", "Description", "Amount", "Type")
      tbl$Category <- sample(categories, nrow(tbl), replace = TRUE)
      tbl$Type <- sample(c("Income", "Expense"), nrow(tbl), replace = TRUE)
      DT::datatable(tbl, options = list(pageLength = 10))
    })
  })
}
