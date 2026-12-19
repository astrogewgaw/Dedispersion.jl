<div align="center">
<h1><code>Dedispersion.jl</code></h1>
<h4><i>Dedispersion algorithms, in Julia.</i></h4>
<br/>

![License][license]
![GitHub Stars][stars]
[![Gitmoji Badge][gitmoji_badge]][gitmoji]
[![CI][ci_badge]][ci]
[![Coverage][coverage_badge]][coverage]
[![Code Style: Blue][blue_badge]][blue]
[![Code Style: Runic][runic_badge]][runic]

<br/>
</div>

<div align="justify">

As radio waves travel through space, they pass through a lot of ionised gas, or plasma. This plasma acts, in many ways, like a prism; that is, it slows down radio waves at lower frequencies. Thus, radio waves at higher frequencies arrive earlier than those at lower frequencies. These delays introduce a smearing effect into time-domain data. **Dedispersion** is a technique used to undo this smearing effect, allowing us to detect both single and/or periodic pulses from sources such as pulsars, rotational radio transients (or RRATs), and fast radio bursts (or FRBs). `Dedispersion.jl` is a meta-package that brings together packages implementing various dedispersion algorithms in pure Julia. Each package's main function has its own name, so all of them can be used side by side:

| Package                                     | Algorithm                          | Functions             | Plans                          |
|:------------------------------------------- |:---------------------------------- |:--------------------- |:------------------------------ |
| [**`DirectDedispersion.jl`**][direct]       | Direct (brute-force)               | `dd`, `dd!`           | `DDPlan`                       |
| [**`SubbandDedispersion.jl`**][subband]     | Subband, as PRESTO's `prepsubband` | `subdd`, `subdd!`     | `SubbandPlan`                  |
| [**`TreeDedispersion.jl`**][tree]           | Taylor tree                        | `treedd`, `treedd!`   | `TreePlan`                     |
| [**`FastDedispersion.jl`**][fast]           | Fast DM transform (FDMT)           | `fastdd`, `fastdd!`   | `FDMTPlan`, `FDMT`, `FDMTFFT`  |
| [**`FourierDedispersion.jl`**][fourier]     | Fourier-domain                     | `fftdd`, `fftdd!`     | `DDMTFFTPlan`                  |
| [**`RollingDedispersion.jl`**][rolling]     | Rolling (circular shifts)          | `rolldd`, `rolldd!`   | `RollPlan`                     |

Install it by typing and running:

```bash
] add Dedispersion
```

in the Julia REPL.

## Usage

All but `RollingDedispersion.jl`, which shifts a dynamic spectrum by a single DM, are built on [**`DedispersionBase.jl`**][base] and share one API. The input is an `nf × nt` dynamic spectrum `I`, with the highest frequency channel first, as in a filterbank file, or a [**`TimeDomainRadioData.jl`**][tdd] `DynamicSpectrum`, which carries its own frequencies and sampling time. `fₕ` is the centre of the highest channel and `Δf` the total bandwidth, both in MHz, and `δt` the sampling time, in seconds:

```julia
using Dedispersion

dms = range(0.0, 1000.0, 2001)

DMT = dd(I, DDPlan(fₕ, Δf, nf, δt, dms))                 # direct, with a plan
DMT = dd(I, fₕ, Δf, δt, 0.0, 1000.0, 2001)               # the same, building the plan
DMT = subdd(I, fₕ, Δf, δt, dms; nsub = 32)               # subband
DMT = fftdd(I, fₕ, Δf, δt, dms)                          # Fourier-domain
DMT = fastdd(I, fₕ, Δf, δt, dms)                         # FDMT
DMTs = treedd(I, fₕ, Δf, δt; dmₕ = 1000.0)               # one matrix per tree level
I′ = rolldd(I, fₕ, Δf, δt, 1000.0)                       # a dedispersed dynamic spectrum

sd = Dedisperser(DDPlan(fₕ, Δf, nf, δt, dms))            # a stream, block by block
DMT = process!(sd, block)
```

Each DM transform is an `nsamples × ndms` matrix, with each column the time series at one DM. Every function also has an in-place version (`dd!`, `subdd!`, …), and every plan works with the generic `dedisperse` and `dedisperse!`. These are reexported, along with `Dedisperser`, `process!`, `reset!`, `dms`, `ndms` and `nsamples`. More information on how to use each package can be found in its documentation.

</div>

[gitmoji]: https://gitmoji.dev
[direct]: https://github.com/astrogewgaw/DirectDedispersion.jl
[subband]: https://github.com/astrogewgaw/SubbandDedispersion.jl
[tree]: https://github.com/astrogewgaw/TreeDedispersion.jl
[fast]: https://github.com/astrogewgaw/FastDedispersion.jl
[fourier]: https://github.com/astrogewgaw/FourierDedispersion.jl
[rolling]: https://github.com/astrogewgaw/RollingDedispersion.jl
[base]: https://github.com/astrogewgaw/DedispersionBase.jl
[tdd]: https://github.com/astrogewgaw/TimeDomainRadioData.jl
[gitmoji_badge]: https://img.shields.io/badge/gitmoji-%20😜%20😍-FFDD67.svg?style=for-the-badge
[stars]: https://img.shields.io/github/stars/astrogewgaw/Dedispersion.jl?style=for-the-badge
[license]: https://img.shields.io/github/license/astrogewgaw/Dedispersion.jl?style=for-the-badge
[ci]: https://github.com/astrogewgaw/Dedispersion.jl/actions/workflows/CI.yml
[ci_badge]: https://img.shields.io/github/actions/workflow/status/astrogewgaw/Dedispersion.jl/CI.yml?branch=main&label=CI&style=for-the-badge
[coverage]: https://codecov.io/gh/astrogewgaw/Dedispersion.jl
[coverage_badge]: https://img.shields.io/codecov/c/github/astrogewgaw/Dedispersion.jl?style=for-the-badge
[blue]: https://github.com/JuliaDiff/BlueStyle
[blue_badge]: https://img.shields.io/badge/code%20style-blue-4495d1.svg?style=for-the-badge
[runic]: https://github.com/fredrikekre/Runic.jl
[runic_badge]: https://img.shields.io/badge/code_style-%E1%9A%B1%E1%9A%A2%E1%9A%BE%E1%9B%81%E1%9A%B2-black?style=for-the-badge
