// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SimpleJtLimit {
public:
    auto Discontinuity(int, float*) const;
    auto PsiLimits(AngleIntList&, AngleIntList&) const;
    auto Solve(int, float, float, float*) const;
    auto clip(int, float, float, float, float, AngleIntList&) const;
    auto init(int, float, float, float, float, float);
    auto theta(int, float) const;
    auto theta1(float) const;
    auto theta1_d(float) const;
    auto theta1_d_aux(float, float) const;
    auto theta2(float) const;
    auto theta2_d(float) const;
    auto theta_d(int, float) const;
};
