// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHFracture {
public:
    CPHFracture();
    auto MassAddToFirst(dMass const&);
    auto MassAddToSecond(dMass const&);
    auto MassSetFirst(dMass const&);
    auto MassSetSecond(dMass const&);
    auto MassSetZerro();
    auto MassSubFromFirst(dMass const&);
    auto MassSubFromSecond(dMass const&);
    auto MassUnsplitFromFirstToSecond(dMass const&);
    auto SetMassParts(dMass const&, dMass const&);
    auto Update(CPHElement*);
};
