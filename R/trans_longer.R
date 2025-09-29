#' Transfer (pivot) some specific dataset to longer
#'
#' @param data_wide a data set
#'
#' @returns a data set
#' @export
#'
#' @importFrom tidyr pivot_longer
#' @importFrom dplyr select
#'
#'
#' @examples
#' trans_longer(matmor_ori)
trans_longer <- function(data_wide) {
  value_name <- if (substr(deparse(substitute(data_wide)), 1, 6) == "matmor") {
    "maternal_mortality"
  } else if (substr(deparse(substitute(data_wide)), 1, 6) == "infmor") {
    "infant_mortality"
  } else if (substr(deparse(substitute(data_wide)), 1, 6) == "neomor") {
    "neonatal_mortality"
  } else if (substr(deparse(substitute(data_wide)), 1, 6) == "undmor") {
    "under5_mortality"
  }
  colnames(data_wide) <- sub("^X", "", colnames(data_wide))

  data <- pivot_longer(data_wide,
                       cols = `2000`:`2019`,
                       names_to = "year",
                       values_to = value_name) %>%
    select(-c(country, indicator))
  data$year <- as.numeric(data$year)
  data
}
