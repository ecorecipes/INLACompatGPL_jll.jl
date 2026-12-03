# INLACompatGPL_jll.jl

The binary package of `libinlacompatgpl`, the compiled half of
[INLACompatGPL](https://github.com/ecorecipes/INLACompatGPL.jl), the
GPL-licensed companion of
[IntegratedNestedLaplaceApproximation.jl](https://github.com/ecorecipes/IntegratedNestedLaplaceApproximation.jl)'s
`INLACompat` numerics. The library holds

* R 4.5.3's standalone mathematical library (nmath, Rmath), the Rmath that
  R-INLA 26.11.21's `inla` program links;
* R's Fourier transform (`fft.c` of R's stats package), which R-INLA's R
  code calls through `fft()`;
* the Arm Optimized Routines (v26.07) that stand in for Arm's `libamath`.

| platform | build |
|---|---|
| aarch64-apple-darwin | GCC 16.2.0, R-INLA's compiler and flags: R-INLA's official binary's Rmath and libamath bit for bit |
| x86_64-apple-darwin, x86_64-linux-gnu, aarch64-linux-gnu, x86_64-w64-mingw32 | BinaryBuilder 0.6.6: correct, not R-INLA's bit for bit (last bits of a few functions) |

The build recipes and the parity checks are in INLACompatGPL's repository
(`jll/`). The artifacts are this repository's release assets
(INLACompatGPL-v0.1.0+0); `Artifacts.toml` points at
https://github.com/ecorecipes/INLACompatGPL_jll.jl/releases/download/INLACompatGPL-v0.1.0+0.

## Installing

From the ecorecipes registry, with the companion that depends on it:

```julia
using Pkg
Pkg.Registry.add(url = "https://github.com/ecorecipes/EcorecipesRegistry.git")
Pkg.add("INLACompatGPL")
```

## Licences

The wrapper code (this repository) is MIT-licensed, as BinaryBuilder's
(`LICENSE`). The library is GPL-2.0-or-later (R's code); the Arm Optimized
Routines in it are used under MIT. Each tarball carries the licences
(`share/licenses/INLACompatGPL`).

## Corresponding source

The library is built from R 4.5.3 (`R-4.5.3.tar.gz`, from CRAN) and Arm
Optimized Routines v26.07 (`optimized-routines-26.07.tar.gz`), with the
build files of INLACompatGPL's `jll/` directory (`bundled/`, the
compiler settings in `build_local.sh` and `build_tarballs.jl`). The
release holds all three as assets beside the tarballs
(`INLACompatGPL-jll-build.tar.gz` is `jll/`).

## Releasing (the owner's steps)

1. Push this repository to `ecorecipes/INLACompatGPL_jll.jl`. If the release
   will live elsewhere than
   https://github.com/ecorecipes/INLACompatGPL_jll.jl/releases/download/INLACompatGPL-v0.1.0+0,
   rebind first: `julia jll/make_jll_repo.jl <this directory> <base URL>`
   (in INLACompatGPL's repository).
2. Create the release `INLACompatGPL-v0.1.0+0` with every file of
   `release/INLACompatGPL-v0.1.0+0/` as its assets (`SHA256SUMS` lists them):
   `gh release create INLACompatGPL-v0.1.0+0 release/INLACompatGPL-v0.1.0+0/*`.
3. Check them: `julia jll/make_jll_repo.jl check <this directory> https://github.com/ecorecipes/INLACompatGPL_jll.jl/releases/download/INLACompatGPL-v0.1.0+0`.
4. Register the package in EcorecipesRegistry, with INLACompatGPL: check
   this repository out as `INLACompatGPL_jll.jl` beside the registry's
   clone and the other ecorecipes packages, and run the registry's
   `julia +1.13 EcorecipesRegistry/scripts/sync_registry.jl` there. Its
   version has no build suffix, which that script cannot register.

```julia
using INLACompatGPL_jll
ccall((:pnorm5, libinlacompatgpl), Cdouble, (Cdouble, Cdouble, Cdouble, Cint, Cint), 1.96, 0, 1, 1, 0)
```
