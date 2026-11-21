using JuliaReachTemplatePkg, Test
import Aqua, ExplicitImports, JET

@testset "ExplicitImports tests" begin
    ExplicitImports.test_explicit_imports(JuliaReachTemplatePkg)
end

@testset "JET tests" begin
    JET.test_package(JuliaReachTemplatePkg)
end

@testset "Aqua tests" begin
    Aqua.test_all(JuliaReachTemplatePkg; project_extras=false)
end

@testset "No boxed closure captures" begin
    if isdefined(Test, :detect_closure_boxes)  # Julia >= v"1.14"
        @test isempty(Test.detect_closure_boxes(JuliaReachTemplatePkg))
    end
end
