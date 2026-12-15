#' Score the Mary Tyler Moore Diabetic Retinal Disease Questionnaire
#'
#' @param dat data.frame. The first column is a questionnaire ID and the remaining columns are responses to the items. The item variable names must be a subset of 'S001' through 'S145'.  Responses should be integers between 0 and 5. (NA and 5 are equivalent.)
#' @param return_se logical. Should the returned data.frame include the standard errors (TRUE) or not (FALSE, default)?
#' @param verbose integer. Indicates the amount of printing during function execution. 0 (default) is no printing. Higher numbers may result in more printing.
#'
#' @return data.frame. The first column contains the questionnaire ID from the input. The remaining columns contain the domain estimates 'theta', and, if return_se is TRUE, their standard errors. The number of columns of domain estimates depends on which items are provided in dat.
#' @export
#'
#' @examples
#' justme <- read.table(
#'   text = "Me,0,0,1,0,5",
#'   sep = ",")
#' names(justme) <- c("ID", sprintf("S%0.3d", c(1, 3, 6, 7, 8)))
#' scoreMTMDRD(justme, return_se = TRUE)
#'
#' justyou <- data.frame(ID = "You", matrix(nrow = 1, sample(0:5, 5, TRUE)))
#' names(justyou) <- c("ID", sprintf("S%0.3d", c(1, 3, 6, 7, 8)))
#' scoreMTMDRD(justyou)
#'
#' justus <- rbind(justme, justyou)
#' scoreMTMDRD(justus, verbose = 1L)
#'
#' # A warning is generated if some, but not all, items of a domain are included
#' scoreMTMDRD(justus[, -3L])
#'
#' # A respondent with all missing responses for a domain, is scored NA
#' justNA <- read.table(
#'   text = "Skippy,NA,NA,NA,NA,NA", sep = ",",
#'   colClasses = c("character", rep("integer", 5L)),
#'   col.names = c("ID", sprintf("S%0.3d", c(1,3,6,7,8))))
#' scoreMTMDRD(justNA)
#'
#' # More than 1 domain for the same person
#' me2 <- read.table(text = "Me,0,0,1,5,0,1,1,1,1,1", sep = ",")
#' names(me2) <- c("Whoever", sprintf("S%0.3d", c(1,3,6,8,7,110:114)))
#' scoreMTMDRD(me2)
#'
#' # Use the supplied small datasets
#' scoreMTMDRD(MTMDRD_centralvision20)
#' scoreMTMDRD(MTMDRD_prepost)

scoreMTMDRD <- function(
    dat,
    return_se = FALSE,
    verbose = 0L) {

  # argument checks
  if (!is.data.frame(dat)) {
    stop("'dat' must be a data.frame.", call. = FALSE)
  }
  if (ncol(dat) < 1L) {
    stop("First column of 'dat' must be an ID.", call. = FALSE)
  }
  # preserve first column (with name) to include with the returned values
  dat_id <- dat[, 1L, drop = FALSE]
  # separate responses from ID.
  dat <- dat[, -1L, drop = FALSE]

  # Column names (after first, removed) must be a subset of "S001"-"S145"
  valid_column_names <- names(dat) %in% sprintf("S%0.3d", 1:145)
  if (any(!valid_column_names)) {
    stop(
      "All column names (after first) must be in 'S001'...'S145'. ",
      "Invalid columns: ",
      paste(names(dat)[!valid_column_names], collapse = ", "),
      ".",
      call. = FALSE)
  }
  # Each column (after first, removed) must be numeric and contain only 0:5 or NA.
  valid_columns <- vapply(dat, function(x) {
    is.numeric(x) && all(is.na(x) | x %in% 0:5)
  }, logical(1))
  if (any(!valid_columns)) {
    stop(
      "All columns (after first) in 'dat' must be numeric and contain only ",
      "0, 1, 2, 3, 4, 5, or NA. Invalid columns: ",
      paste(names(dat)[!valid_columns], collapse = ", "),
      ".",
      call. = FALSE
    )
  }
  if (!is.logical(return_se) || length(return_se) != 1L || is.na(return_se)) {
    stop("'return_se' must be a single TRUE or FALSE.", call. = FALSE)
  }
  if (!is.numeric(verbose) ||
      length(verbose) != 1L ||
      !is.finite(verbose) ||
      verbose != trunc(verbose)) {
    stop("'verbose' must be a single, finite whole number.", call. = FALSE)
  }

  # Prepare S### columns for mirt:
  # change 5s to NAs
  # I thought mirt handled all NAs gracefully now.
  # It does not. All NA case handled separately below
  dat5 <- as.data.frame(lapply(dat, function(x) {
    x[!is.na(x) & (x == 5L)] <- NA
    x
  }))
  names(dat5) <- names(dat)

  # collapse to categories used during development
  # dat_mirta <- dat5
  # dat_mirta[] <- mapply(
  #   FUN = function(col, map) map[col + 1],
  #   dat5,
  #   lst_collapse[names(dat5)],
  #   SIMPLIFY = FALSE)

  dat_mirt <- dat5
  dat_mirt[] <- lapply(
    names(dat5),
    FUN = function(nm) {
      lst_collapse[[nm]][dat5[[nm]] + 1]
    })


  # compute thetas (and SEs) for all scales
  lst_thetas <- mapply(
    lst_models_deid, # list of 26 models
    names(lst_models_deid), # and their domain names

    FUN = function(mod, name) {
      if (verbose >= 1L) {
        cat(sprintf("\n%s\n", name))
      }

      # the expected items in this scale, in order
      items <- colnames(mod@Data$data)
      if (verbose >= 2L) {
        cat("  Domain Items: ", paste0(items, collapse = ", "), ".\n", sep = "")
      }

      if (!all(items %in% names(dat_mirt))) {
        # if not all items supplied, don't score this domain
        if (any(items %in% names(dat_mirt))) {
          # warn if some, but not all, items are supplied
          if (verbose >= 0L) {
            cat(sprintf("'dat' contains some items from %s but not all.\nIt will not be scored.\nCheck your input.\n", name))
          }
          warning(
            "Some but not all items supplied for domain ",
            name, ".\n",
            call. = FALSE)
        } else {
          if (verbose >= 2L) {
            cat(sprintf("'dat' contains no items from %s. Nothing to score.\n", name))
          }
        }
        return(NULL)
      }

      # All items included in dat:
      if (verbose >= 2L) {
        cat(sprintf("'dat' contains all items from %s. Will be scored.\n", name))
      }

      # compute thetas and SEs for domain
      # Need care for the edge case where ALL responses of ALL respondents are NA
      thetas_ses <- if (all(is.na(dat_mirt[, items]))) {
        matrix(NA_real_, nrow = nrow(dat_mirt), ncol = 2L)
      } else {
        # fscores() returns a 2-column matrix
        # suppressWarnings( # avoid warning for NA resulting from all NA
          mirt::fscores(
            mod,
            # select appropriate columns in order
            response.pattern = dat_mirt[, items, drop = FALSE],
            # full.scores.SE = return_se, # this doesn't appear to have any effect
            verbose = FALSE)#)
      }

      # add scale name to returned matrix column names.
      colnames(thetas_ses) <-
        paste(
          c("theta", "se"),
          gsub("[^[:alnum:]]", "", name),
          sep = "_")


      # return a 1- or 2-column matrix
      if (return_se) return(thetas_ses) # both thetas and SEs
      else return(thetas_ses[, 1L, drop = FALSE]) # only thetas
    })


  # convert list of matrices to a single matrix and then data.frame.
  mat_thetas <- do.call(cbind, lst_thetas)
  # add dat_id
  retval <- if (is.null(mat_thetas)) { # if no domains scored
    dat_id # then return id
  } else {
    data.frame( # else append scores to id variable
      dat_id,
      as.data.frame(mat_thetas))
  }
  return(retval)
}
