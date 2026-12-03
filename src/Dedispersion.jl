"""
Dedispersion algorithms, in Julia: a meta package that loads every
*Dedispersion.jl package and reexports its main functions and types, each under
a unique name.

| Package               | Functions             | Plan / streaming types            |
|:--------------------- |:--------------------- |:--------------------------------- |
| `DirectDedispersion`  | `dd`, `dd!`           | `DDPlan`                          |
| `SubbandDedispersion` | `subdd`, `subdd!`     | `SubbandPlan`, `SubbandDedisperser` |
| `TreeDedispersion`    | `treedd`, `treedd!`   | `TreePlan`, `TreeDedisperser`     |
| `FourierDedispersion` | `fftdd`, `fftdd!`     | `DDMTFFTPlan`                     |
| `FastDedispersion`    | `fastdd`, `fastdd!`   | `FDMTPlan`, `FDMT`, `FDMTFFT`     |
| `RollingDedispersion` | `rolldd`, `rolldd!`   | `RollPlan`                        |

Helpers whose names several packages share (`ndms`, `dms`, `nsamples`,
`process!`, `reset!`, ...) are not reexported; call them through their package,
which is reexported too, e.g. `TreeDedispersion.ndms(plan)`.
"""
module Dedispersion

using Reexport

@reexport using DirectDedispersion: DirectDedispersion, DDPlan, dd, dd!
@reexport using SubbandDedispersion: SubbandDedispersion, SubbandPlan, SubbandDedisperser, subdd, subdd!
@reexport using TreeDedispersion: TreeDedispersion, TreePlan, TreeDedisperser, treedd, treedd!
@reexport using FourierDedispersion: FourierDedispersion, DDMTFFTPlan, fftdd, fftdd!
@reexport using FastDedispersion: FastDedispersion, FDMTPlan, FDMT, FDMTFFT, fastdd, fastdd!
@reexport using RollingDedispersion: RollingDedispersion, RollPlan, rolldd, rolldd!

end
