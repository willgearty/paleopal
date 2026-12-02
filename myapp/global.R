# paleopal by William Gearty

#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#

# libraries for the UI
library(shinypal)
library(shiny)
library(fontawesome)
library(bslib)
library(brand.yml)
library(shinymeta)
library(sortable)
library(shinycssloaders)

# for code injection
library(rlang)

# libraries for data handling/viz
library(dplyr)
library(munsell)
library(ggplot2)

# Cache the borders("world") layer so repeat calls in the live app reuse it
local({
  cache <- new.env(parent = emptyenv())
  cached_borders <- function(database = "world", regions = ".", ...) {
    key <- paste(database, regions,
                 paste(deparse(list(...)), collapse = ""), sep = "\r")
    if (is.null(cache[[key]])) {
      cache[[key]] <- ggplot2::borders(database, regions, ...)
    }
    cache[[key]]
  }
  assign("borders", cached_borders, envir = globalenv())
})

# paleo libraries
# deeptime imports grImport2, which imports XML, which has no webR/WASM build.
# the name goes through a variable so renv::dependencies() (used by shinylive
# and the deploy workflow) doesn't bundle deeptime's packages into the web build
deeptime_pkg <- "deeptime"
deeptime_available <- !is_shinylive() &&
  requireNamespace(deeptime_pkg, quietly = TRUE)
if (deeptime_available) library(deeptime_pkg, character.only = TRUE)

# palaeoverse (with sf, s2, h3jsr and V8) is attached when the first
# Paleobiology Tools step is added, so it doesn't slow startup

reefs <- readRDS("data/reefs.RDS")
tetrapods <- readRDS("data/tetrapods.RDS")

# paleobioDB (and the terra package it loads) is attached when the first PBDB
# step is added, so it doesn't slow startup; under shinylive its downloads go
# through webR's curl
pbdb_available <- nzchar(system.file(package = "paleobioDB"))

# get list of module directories
# modules should be listed in the order they will be loaded (prepend numbers)
modules <- list.dirs("./modules/", recursive = FALSE)
