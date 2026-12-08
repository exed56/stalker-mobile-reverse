// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHFracturesHolder {
public:
    auto AddFracture(CPHFracture const&);
    auto AddImpact(_vector3<float> const&, _vector3<float> const&, unsigned short);
    auto ApplyImpactsToElement(CPHElement*);
    CPHFracturesHolder();
    auto DistributeAdditionalMass(unsigned short, dMass const&);
    auto Fracture(unsigned short);
    auto InitNewElement(CPHElement*, Fmatrix const&, float);
    auto PassEndFractures(unsigned short, CPHElement*);
    auto PhDataUpdate(CPHElement*);
    auto PhTune(dxBody*);
    auto SplitFromEnd(CPHElement*, unsigned short);
    auto SplitProcess(CPHElement*, std::__ndk1::vector<std::__ndk1::pair<CPHElement*, CShellSplitInfo>, xalloc<std::__ndk1::pair<CPHElement*, CShellSplitInfo> > >&);
    auto SubFractureMass(unsigned short);
    ~CPHFracturesHolder();
};
