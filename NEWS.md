# collision (development version)

# collision (public beta)

# 1.1.1 (WIP)

* Updated to use the correct package functiion when referencing lnorm in the vignettes
* Minor update of presented area maths - made minor refinements to the geometry. In testing does not materially change results
  - replaced blade_length with 0.5*rotor_diameter
  - refined calculation of `swept_area_side` in `swept_area_transit`
  - transit time was historically calculated using 2*`bird_length` for reasons lost to the sands of time. Changed to be `bird_length` which is more conservative but we think more correct.

# collision 1.1.0 

* [issue13 and issue52](https://github.com/SymbolixAU/collision/issues/52) updated stochastic vignette and added choosing distributions vignette with smoother workflow and advise on best practice for distributions.
* [issue46a](https://github.com/SymbolixAU/collision/issues/46a) added spatial correction to account for turbine clustering when turbine spacing is smaller than the effective survey width/area.
* [issue40](https://github.com/SymbolixAU/collision/issues/40) improved handling of height of observed flux window to align with the max height of the turbine.
* [issue41](https://github.com/SymbolixAU/collision/issues/41) bug fix to ensure the proportion of time a turbine is operational is accounted for in the `p_collision_dynamic` function.
* [issue49](https://github.com/SymbolixAU/collision/tree/issue49) bug fix: corrected coefficient from 0.25 to 0.125 in `eff_blade_thickness` formula.

# collision 1.0.4

* Adjusted "simple-simulation-example" vignette
  - Fixed issue with the example data.  Set it up to be a better distribution so it's easier to use for demonstration purposes
  - Added a second turbine model to the set of turbines to show an example of a more complex setup

# collision 1.0.3

* Amended `pa_nacelle` and documentation

# collision 1.0.2

* Updated documentation

# collsion 1.0.1

* removed incorrect turbine interaction function

# collision 1.0.0

* Major update of flux calculation and algorithm flow
* Documentation completed
* Checks and tests added
* Ready for public beta

# collision 0.3.0

* Basic stochastic CRM model
