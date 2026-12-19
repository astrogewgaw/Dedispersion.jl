"""
Dedispersion algorithms, in Julia: a meta package that loads every
*Dedispersion.jl package and reexports its main functions and types.

| Package               | Functions             | Plans                         |
|:--------------------- |:--------------------- |:----------------------------- |
| `DirectDedispersion`  | `dd`, `dd!`           | `DDPlan`                      |
| `SubbandDedispersion` | `subdd`, `subdd!`     | `SubbandPlan`                 |
| `TreeDedispersion`    | `treedd`, `treedd!`   | `TreePlan`                    |
| `FourierDedispersion` | `fftdd`, `fftdd!`     | `DDMTFFTPlan`                 |
| `FastDedispersion`    | `fastdd`, `fastdd!`   | `FDMTPlan`, `FDMT`, `FDMTFFT` |
| `RollingDedispersion` | `rolldd`, `rolldd!`   | `RollPlan`                    |

All but `RollingDedispersion`, which shifts a dynamic spectrum by one DM, are
built on `DedispersionBase` and share one API, shown here for `dd`:

    plan = DDPlan(fₕ, Δf, nf, δt, dms)          # or (…, dmₗ, dmₕ, ndms), or (spec, …)
    dd(I, plan)                                 # I: nf × nt, highest frequency first
    dd(I, fₕ, Δf, δt, dms; kw...)               # or (…, dmₗ, dmₕ, ndms; kw...)
    dd(spec, plan), dd(spec, dms; kw...)        # spec::DynamicSpectrum -> DMTransform
    dd!(out, …)                                 # in place, for each of the above
    sd = Dedisperser(plan); process!(sd, block) # block by block

Algorithm-specific parameters are keywords. `TreePlan` sets its own DMs, so it
takes none. Every plan also works with the generic [`dedisperse`](@ref) and
[`dedisperse!`](@ref). These are reexported, along with `Dedisperser`,
`process!`, `reset!`, `dms`, `ndms` and `nsamples`. Other helpers are not
reexported; call them through their package, which is reexported too, e.g.
`TreeDedispersion.nlevels(plan)`.
"""
module Dedispersion

using DedispersionBase:
    DedispersionBase,
    Dedisperser,
    dedisperse,
    dedisperse!,
    dms,
    ndms,
    nsamples,
    process!,
    reset!
using DirectDedispersion: DirectDedispersion, DDPlan, dd, dd!
using FastDedispersion: FastDedispersion, FDMT, FDMTFFT, FDMTPlan, fastdd, fastdd!
using FourierDedispersion: FourierDedispersion, DDMTFFTPlan, fftdd, fftdd!
using RollingDedispersion: RollingDedispersion, RollPlan, rolldd, rolldd!
using SubbandDedispersion: SubbandDedispersion, SubbandPlan, subdd, subdd!
using TreeDedispersion: TreeDedispersion, TreePlan, treedd, treedd!

export DDMTFFTPlan, DDPlan, DedispersionBase, Dedisperser, DirectDedispersion, FDMT, FDMTFFT
export FDMTPlan, FastDedispersion, FourierDedispersion, RollPlan, RollingDedispersion
export SubbandDedispersion, SubbandPlan, TreeDedispersion, TreePlan, dd, dd!, dedisperse
export dedisperse!, dms, fastdd, fastdd!, fftdd, fftdd!, ndms, nsamples, process!, reset!
export rolldd, rolldd!, subdd, subdd!, treedd, treedd!

end
