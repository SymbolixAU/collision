# obs_flux_from_summary --------------------------------------------------------

# Inputs-----
df_obs <- data.frame(
  size = c(0, 2, 3, 0), # four surveys
  survey_duration = c(20, 20, 18, 20),
  survey_weight = c(1, 1, 1, 1)
)

wilson_correction <- FALSE
eff_detection_width <- 100
eff_detection_height <- 200

# Test wrapper works the same as two functions used sequentially-------------
expect_equal(
  obs_flux_from_summary(
    df_obs_summary = df_obs,
    wilson_correction = wilson_correction,
    eff_detection_width = eff_detection_width,
    eff_detection_height = eff_detection_height
  ),
  obs_flux(
    encounter_rate = encounter_rate(df_obs, wilson_correction = wilson_correction),
    eff_detection_width = eff_detection_width,
    eff_detection_height = eff_detection_height
  )
)


# Test wrapper has the same signature and default values-------------
expect_identical(
  as.list(formals(obs_flux_from_summary)),
  c(
    as.list(formals(encounter_rate)),
    as.list(formals(obs_flux))[names(formals(obs_flux)) != "encounter_rate"]
  )
)

# turbine_flights_from_summary --------------------------------------------------------

df_obs <- data.frame(
  size = c(0, 2, 3, 0), # individuals observed per survey (below max rotor swept height)
  survey_duration = c(20, 20, 18, 20), # minutes
  # Optional survey weights to deal with stratification etc
  survey_weight = c(1, 1, 1, 1)
)

df_turbines <- data.frame(
  turbine_id = c("T1", "T2", "T3"),
  lat = c(-35.036287, -35.03900, -35.03200),
  lon = c(145.947140, 145.94500, 145.94200)
)

rotor_diameter <- 300
hub_height <- 200
edr <- 800 # derive from distance model
max_rsh <- hub_height + rotor_diameter / 2

# flights observed per minute of survey
flights_per_min <- encounter_rate(
  df_obs_summary = df_obs,
  wilson_correction = TRUE
)

# observed flights through vertical plane of one metre squared in one minute
flights_per_m2_per_min <- obs_flux(
  encounter_rate = flights_per_min,
  eff_detection_width = 2 * edr,
  eff_detection_height = max_rsh
)

spatial_correction <- cluster_correction_a(
  eff_detection_width = 2 * edr,
  df_turbines = df_turbines,
  crs = 4326 # provide crs with turbines
)

# Test wrapper works the same as those functions used sequentially-------------
expect_equal(
  turbine_flights_from_summary(
    df_obs_summary = df_obs,
    wilson_correction = TRUE,
    eff_detection_width = 2 * edr,
    eff_detection_height = max_rsh,
    df_turbines = df_turbines,
    crs = 4326,
    rotor_diameter = rotor_diameter,
    hub_height = hub_height
  ),
  turbine_flights(
    obs_flux = flights_per_m2_per_min,
    spatial_correction = spatial_correction,
    rotor_diameter = rotor_diameter,
    hub_height = hub_height
  )
)

# Error when both df_turbines and avg_min_distance are missing
expect_error(
  turbine_flights_from_summary(
    df_obs_summary = df_obs,
    wilson_correction = TRUE,
    eff_detection_width = 2 * edr,
    eff_detection_height = max_rsh,
    crs = 4326,
    rotor_diameter = rotor_diameter,
    hub_height = hub_height
  ),
  "Either df_turbines or avg_min_distance must be supplied for cluster correction calculation."
)

# Test wrapper has the same signature and default values-------------
expect_identical(
  as.list(formals(turbine_flights_from_summary)),
  c(
    as.list(formals(encounter_rate)),
    as.list(formals(obs_flux))[names(formals(obs_flux)) != "encounter_rate"],
    as.list(formals(cluster_correction_l))[names(formals(cluster_correction_l)) != "eff_detection_width"],
    as.list(formals(turbine_flights))[!names(formals(turbine_flights)) %in% c("obs_flux", "spatial_correction")]
  )
)
