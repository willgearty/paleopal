# this file should include functions that return the elements for the
# workflow and report UI
# each function should take a single argument which indicates the
# suffix index of the workflow step

# most categories a bar or box plot will draw; more groups are slow to render
# (especially in shinylive) and unreadable
max_plot_categories <- 100

# pick a default column for a plot from the dataset the step will start on:
# `preferred` if it suits the plot, otherwise the first column that does
# (categorical columns must have 2 to max_plot_categories distinct values)
mod04_default_column <- function(ind, kind = c("categorical", "numeric"),
                                 preferred = NULL) {
  kind <- match.arg(kind)
  dfs <- get_int_dfs(ind)
  if (length(dfs) == 0) return(preferred)
  df <- tryCatch(get_int_data(dfs[[length(dfs)]])(), error = function(e) NULL)
  if (!is.data.frame(df)) return(preferred)
  suits <- function(x) {
    if (kind == "numeric") return(is.numeric(x))
    (is.character(x) || is.factor(x)) &&
      n_distinct(x) >= 2 && n_distinct(x) <= max_plot_categories
  }
  if (!is.null(preferred) && preferred %in% names(df) &&
      suits(df[[preferred]])) {
    return(preferred)
  }
  fits <- names(df)[vapply(df, suits, logical(1))]
  if (length(fits) > 0) fits[[1]] else preferred
}

# workflow elements ####
mod04_ui_option_1 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("chart-line"), "Make a scatterplot")),
      select_dataset_input(ind),
      select_column_input(paste0(ind, "_1"), "Choose a column for the x-axis:",
                          "lng"),
      select_column_input(paste0(ind, "_2"), "Choose a column for the y-axis:",
                          "lat")
    )
  )
}

mod04_ui_option_2 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("map"), "Plot data on a map")),
      select_dataset_input(ind),
      select_column_input(paste0(ind, "_1"), "Choose a longitude column:",
                          "lng"),
      select_column_input(paste0(ind, "_2"), "Choose a latitude column:",
                          "lat")
    )
  )
}

mod04_ui_option_3 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("hourglass-half"), "Plot data through time")),
      select_dataset_input(ind),
      select_column_input(paste0(ind, "_1"),
                          "Choose a column for the time axis (in Ma):",
                          "max_ma"),
      select_column_input(paste0(ind, "_2"), "Choose a column for the y-axis:"),
      selectInput(paste0("geom_", ind), "Geometry:",
                  choices = c("Points" = "point", "Line" = "line"),
                  selected = "point"),
      if (deeptime_available) {
        checkboxInput(paste0("axis_", ind),
                      "Add a geological timescale axis", value = TRUE)
      }
    )
  )
}

mod04_ui_option_4 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("chart-gantt"), "Make a box or violin plot")),
      select_dataset_input(ind),
      select_column_input(paste0(ind, "_1"),
                          "Choose a grouping column (categorical):",
                          mod04_default_column(ind, "categorical",
                                               "formation")),
      select_column_input(paste0(ind, "_2"), "Choose a column for the y-axis:",
                          mod04_default_column(ind, "numeric", "lat")),
      selectInput(paste0("geom_", ind), "Geometry:",
                  choices = c("Box plot" = "boxplot", "Violin plot" = "violin"),
                  selected = "boxplot")
    )
  )
}

mod04_ui_option_5 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("chart-simple"), "Make a histogram")),
      select_dataset_input(ind),
      select_column_input(ind, "Choose a numeric column:", "max_ma"),
      numericInput(paste0("bins_", ind), "Number of bins:", value = 30,
                   min = 1, step = 1)
    )
  )
}

mod04_ui_option_6 <- function(ind) {
  tagList(
    accordion_panel_remove_button(
      ind = ind,
      HTML(paste(icon("chart-column"), "Make a bar plot")),
      select_dataset_input(ind),
      select_column_input(ind, "Choose a categorical column:",
                          mod04_default_column(ind, "categorical",
                                               "formation"))
    )
  )
}

# report elements ####
mod04_report_option_1 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("plot_", ind)))
    )
  )
}

mod04_report_option_2 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("map_", ind)))
    )
  )
}

mod04_report_option_3 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("plot_", ind)))
    )
  )
}

mod04_report_option_4 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("plot_", ind)))
    )
  )
}

mod04_report_option_5 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("plot_", ind)))
    )
  )
}

mod04_report_option_6 <- function(ind) {
  tagList(
    div(
      verbatimTextOutput_copy(ind),
      withSpinner(plotOutput(paste0("plot_", ind)))
    )
  )
}
