# Extracted from test-search_series.R:20

# setup ------------------------------------------------------------------------
library(testthat)
test_env <- simulate_test_env(package = "GetBCBData", path = "..")
attach(test_env, warn.conflicts = FALSE)

# prequel ----------------------------------------------------------------------
skip_search_tests <- function() {
  skip_if_offline()
  skip_on_cran() # too heavy for cran
}
expected_cols <- function() {
  c('id', 'series_name', 'status', 'frequency', 'last_date')
}

# test -------------------------------------------------------------------------
skip_search_tests()
df_search <- gbcbd_search_series('selic',
                                   be_quiet = TRUE,
                                   use_memoise = FALSE)
expect_true(nrow(df_search) > 0)
expect_equal(names(df_search), expected_cols())
expect_true(432 %in% df_search$id)
