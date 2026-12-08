// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class AngleIntList {
public:
    auto Add(float, float, float);
    auto AddList(AngleIntList&, float) const;
    auto Copy(AngleIntList&) const;
    auto Distance(float) const;
    auto Largest() const;
    auto NumIntervals() const;
    auto add(float, float);
    auto remove(AngleIntListNode*);
    auto wrap(float);
};
