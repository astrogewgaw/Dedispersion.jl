<div align="center">
<h1><code>Dedispersion.jl</code></h1>
<h4><i>Dedispersion algorithms, in Julia.</i></h4>
<br/>

![License][license]
![GitHub Stars][stars]
[![Gitmoji Badge][gitmoji_badge]][gitmoji]

<br/>
</div>

<div align="justify">

As radio waves travel through space, they pass through a lot of ionised gas, or plasma. This plasma acts, in many ways, like a prism; that is, it slows down radio waves at lower frequencies. Thus, radio waves at higher frequencies arrive earlier than those at lower frequencies. These delays introduce a smearing effect into time-domain data. **Dedispersion** is a technique used to undo this smearing effect, allowing us to detect both single and/or periodic pulses from sources such as pulsars, rotational radio transients (or RRATs), and fast radio bursts (or FRBs). `Dedispersion.jl` is a meta-package that brings together packages implementing various dedispersion algorithms in pure Julia. Each package's main function has its own name, so all of them can be used side by side:

| Package | Algorithm | Functions | Plan / streaming types |
|:--- |:--- |:--- |:--- |
| [**`DirectDedispersion.jl`**](https://github.com/astrogewgaw/DirectDedispersion.jl) | Direct (brute-force) | `dd`, `dd!` | `DDPlan` |
| [**`SubbandDedispersion.jl`**](https://github.com/astrogewgaw/SubbandDedispersion.jl) | Subband, as PRESTO's `prepsubband` | `subdd`, `subdd!` | `SubbandPlan`, `SubbandDedisperser` |
| [**`TreeDedispersion.jl`**](https://github.com/astrogewgaw/TreeDedispersion.jl) | Taylor tree | `treedd`, `treedd!` | `TreePlan`, `TreeDedisperser` |
| [**`FastDedispersion.jl`**](https://github.com/astrogewgaw/FastDedispersion.jl) | Fast DM transform (FDMT) | `fastdd`, `fastdd!` | `FDMTPlan`, `FDMT`, `FDMTFFT` |
| [**`FourierDedispersion.jl`**](https://github.com/astrogewgaw/FourierDedispersion.jl) | Fourier-domain | `fftdd`, `fftdd!` | `DDMTFFTPlan` |
| [**`RollingDedispersion.jl`**](https://github.com/astrogewgaw/RollingDedispersion.jl) | Rolling (circular shifts) | `rolldd`, `rolldd!` | `RollPlan` |

All of them share the same conventions. The input is an `nf × nt` dynamic spectrum `I`, with the highest frequency channel first, as in a filterbank file. `fₕ` is the centre of the highest channel and `Δf` the total bandwidth, both in MHz, and `δt` the sampling time, in seconds. A plan is built from `(fₕ, Δf, nf, δt, dms)` (Tree sets its own DM grid, and Rolling takes a single DM) and run as `xdd(I, plan)`, or in place as `xdd!(out, I, plan)`; most functions also take the parameters directly:

```julia
using Dedispersion

dms = range(0.0, 1000.0, 2001)

DMT = dd(I, DDPlan(fₕ, Δf, nf, δt, dms))       # direct
DMT = subdd(I, SubbandPlan(fₕ, Δf, nf, δt, dms, 32))
DMT = fftdd(I, DDMTFFTPlan(fₕ, Δf, nf, δt, dms))
DMT = fastdd(I, fₕ, Δf, δt, dms)                # FDMT
DMTs = treedd(I, fₕ, Δf, δt; dmₕ = 1000.0)     # one matrix per tree level
I′ = rolldd(I, fₕ, Δf, δt, 1000.0)             # a dedispersed dynamic spectrum
```

Each DM transform is an `nsamples × ndms` matrix, with each column the time series at one DM. Helpers whose names the packages share, such as `ndms`, `dms`, `nsamples`, `process!` and `reset!`, are not reexported; call them through their package, which is: `TreeDedispersion.ndms(plan)`. More information on how to use each package can be found in its documentation.

Install it by typing and running:

```bash
] add Dedispersion
```

in the Julia REPL.

</div>

[gitmoji]: https://gitmoji.dev
[gitmoji_badge]: https://img.shields.io/badge/gitmoji-%20😜%20😍-FFDD67.svg?style=for-the-badge
[stars]: https://img.shields.io/github/stars/astrogewgaw/Dedispersion.jl?style=for-the-badge
[license]: https://img.shields.io/github/license/astrogewgaw/Dedispersion.jl?style=for-the-badge
