// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class AngleInt {
public:
    AngleInt(float, float);
    auto Distance(float) const;
    auto IsSubsetOf(AngleInt const&, float) const;
    auto IsSupersetOf(AngleInt const&, float) const;
    auto Mid() const;
    auto OldIsSupersetOf(AngleInt const&, float) const;
    auto Range() const;
    auto SetHigh(float);
    auto SetLow(float);
    auto merge(AngleInt const&, AngleInt&, float) const;
    auto merge_aux(AngleInt const&, AngleInt&, float) const;
};
