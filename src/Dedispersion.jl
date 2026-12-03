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

using DirectDedispersion: DDPlan, DirectDedispersion, dd, dd!
using SubbandDedispersion: SubbandDedisperser, SubbandDedispersion, SubbandPlan, subdd, subdd!
using TreeDedispersion: TreeDedisperser, TreeDedispersion, TreePlan, treedd, treedd!
using FourierDedispersion: DDMTFFTPlan, FourierDedispersion, fftdd, fftdd!
using FastDedispersion: FDMT, FDMTFFT, FDMTPlan, FastDedispersion, fastdd, fastdd!
using RollingDedispersion: RollPlan, RollingDedispersion, rolldd, rolldd!

export DDMTFFTPlan, DDPlan, DirectDedispersion, FDMT, FDMTFFT, FDMTPlan,
    FastDedispersion, FourierDedispersion, RollPlan, RollingDedispersion,
    SubbandDedisperser, SubbandDedispersion, SubbandPlan, TreeDedisperser,
    TreeDedispersion, TreePlan, dd, dd!, fastdd, fastdd!, fftdd, fftdd!, rolldd, rolldd!,
    subdd, subdd!, treedd, treedd!

end
