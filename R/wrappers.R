#' @rdname obs_flux
#' @inheritParams encounter_rate
#'
#' @examples
#'
#' # observed flights through vertical plane of one metre squared in one minute 
#' # can also be calculated using wrapper function
#' flights_per_m2_per_min <- obs_flux_from_summary(
#'     df_obs_summary = df_obs,
#'     wilson_correction = TRUE,
#'     eff_detection_width = 2 * edr,
#'     eff_detection_height = max_rsh
#' )
#'
#' @export
obs_flux_from_summary <- function(df_obs_summary, wilson_correction = TRUE,
                                  eff_detection_width, eff_detection_height) {
    er <- encounter_rate(
        df_obs_summary = df_obs_summary,
        wilson_correction = wilson_correction
    )
    return(obs_flux(
        encounter_rate = er,
        eff_detection_width = eff_detection_width,
        eff_detection_height = eff_detection_height
    ))
}

#' @rdname turbine_flights
#' @inheritParams encounter_rate
#' @inheritParams obs_flux
#' @inheritParams cluster_correction
#'
#' @examples
#' 
#' # Using wrapper function, you can calculate flights through turbine each 
#' # minute with cluster correction
#' df_turbines <- data.frame(
#'   turbine_id = c("T1", "T2", "T3"),
#'   lat = c(-35.036287, -35.03900, -35.03200),
#'   lon = c(145.947140, 145.94500, 145.94200)
#' )
#'
#' flights_turbine_min <- turbine_flights_from_summary(
#'   df_obs_summary = df_obs,
#'   wilson_correction = TRUE,
#'   eff_detection_width = 2 * edr,
#'   eff_detection_height = max_rsh,
#'   df_turbines = df_turbines,
#'   crs = 4326,
#'   rotor_diameter = rotor_diameter,
#'   hub_height = hub_height
#' )
#'
#'
#' @export
turbine_flights_from_summary <- function(df_obs_summary, wilson_correction = TRUE,
                                         eff_detection_width, eff_detection_height,
                                         avg_min_distance = NULL, df_turbines = NULL, crs = 4326,
                                         rotor_diameter, hub_height) {
    # one of df_turbines or avg_min_distance, if both are supplied df_turbines will be used

    er <- encounter_rate(
        df_obs_summary = df_obs_summary,
        wilson_correction = wilson_correction
    )

    # flights / m / min
    obs_flux <- obs_flux(
        encounter_rate = er,
        eff_detection_width = eff_detection_width,
        eff_detection_height = eff_detection_height
    )

    if (!is.null(df_turbines)) {
        # prop. flux to attribute to each turbine
        effective_flux <- cluster_correction_a(
            eff_detection_width = eff_detection_width,
            df_turbines = df_turbines,
            crs = crs
        )
    } else if (!is.null(avg_min_distance)) {
        effective_flux <- cluster_correction_l(
            eff_detection_width = eff_detection_width,
            avg_min_distance = avg_min_distance,
            df_turbines = NULL,
            crs = crs
        )
    } else {
        stop("Either df_turbines or avg_min_distance must be supplied for cluster correction calculation.")
    }

    # flights through turbine / min
    return(turbine_flights(
        obs_flux = obs_flux,
        spatial_correction = effective_flux,
        rotor_diameter = rotor_diameter,
        hub_height = hub_height
    ))
}
