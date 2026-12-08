// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ComplexJtLimit {
public:
    auto CritPoints(float*) const;
    auto PsiLimits(int, float*, AngleIntList&, AngleIntList&) const;
    auto ResetJtLimits(float, float);
    auto SetHigh(float);
    auto SetLow(float);
    auto Singularities(float*) const;
    auto Solve(int, float, float, float*) const;
    auto Solve2(float, float, int&, float*, int&, float*) const;
    auto clip(float, float, int, int, float const*, AngleIntList&) const;
    auto init(int, float, float, float, float, float, float, float, float, float, float, float);
    auto solve_aux(float, float, float*) const;
    auto store_intersections(int, float const*, float, float, float, float, int&, float*, int&, float*) const;
    auto theta(int, float) const;
    auto theta1(float) const;
    auto theta1_d(float) const;
    auto theta1_d_aux(float, float) const;
    auto theta2(float) const;
    auto theta2_d(float) const;
    auto theta_d(int, float) const;
};
