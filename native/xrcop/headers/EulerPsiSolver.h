// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class EulerPsiSolver {
public:
    auto Derivatives(float, float*, int) const;
    EulerPsiSolver(int, float const (*) [4], float const (*) [4], float const (*) [4], float const*, float const*);
    auto Singularities(float*) const;
    auto Solve(float const (*) [4], float*, int) const;
    auto Solve(float, float*, int) const;
    auto Solve2(float const (*) [4], float*, float*) const;
    auto SolvePsiRanges(AngleIntList*, AngleIntList*) const;
};
