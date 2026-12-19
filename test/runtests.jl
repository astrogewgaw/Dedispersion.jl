using Aqua
using Test
using Dedispersion

@testset "Dedispersion.jl" begin
    # Every package's main functions and types are reexported, along with the
    # API they share.
    for name in (
            :dd,
            :subdd,
            :treedd,
            :fftdd,
            :fastdd,
            :rolldd,
            :DDPlan,
            :SubbandPlan,
            :TreePlan,
            :DDMTFFTPlan,
            :FDMT,
            :FDMTFFT,
            :FDMTPlan,
            :RollPlan,
            :dedisperse,
            :dedisperse!,
            :Dedisperser,
            :process!,
            :reset!,
            :dms,
            :ndms,
            :nsamples,
        )
        @test isdefined(Dedispersion, name) && name ∈ names(Dedispersion)
    end

    # The same direct dedispersion through the package's own name and the
    # shared generic function.
    I = rand(UInt8, 16, 2000)
    p = DDPlan(1500.0, 200.0, 16, 1.0e-3, range(0, 20, 5))
    @test dd(I, p) == dedisperse(I, p) == DirectDedispersion.dd(I, p)
    @test size(subdd(I, 1500.0, 200.0, 1.0e-3, 0.0, 20.0, 5; nsub = 4), 2) == 5

    @testset "Aqua" begin
        Aqua.test_all(Dedispersion)
    end
end
