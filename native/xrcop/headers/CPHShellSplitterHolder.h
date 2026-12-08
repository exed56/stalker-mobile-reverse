// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPHShellSplitterHolder {
public:
    auto Activate();
    auto AddSplitter(CPHShellSplitter::EType, unsigned short, unsigned short);
    auto AddSplitter(CPHShellSplitter::EType, unsigned short, unsigned short, unsigned short);
    auto AddToGeomMap(std::__ndk1::pair<unsigned short, CODEGeom*> const&);
    CPHShellSplitterHolder(CPHShell*);
    auto Deactivate();
    auto ElementSingleSplit(std::__ndk1::pair<CPHElement*, CShellSplitInfo> const&, CPHElement const*);
    auto FindRootGeom(unsigned short);
    auto InitNewShell(CPHShell*);
    auto PassEndSplitters(CShellSplitInfo const&, CPHShell*, unsigned short, unsigned short);
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto SetBreakable();
    auto SetUnbreakable();
    auto SplitElement(unsigned short, std::__ndk1::vector<std::__ndk1::pair<CPhysicsShell*, unsigned short>, xalloc<std::__ndk1::pair<CPhysicsShell*, unsigned short> > >&);
    auto SplitJoint(unsigned short);
    auto SplitProcess(std::__ndk1::vector<std::__ndk1::pair<CPhysicsShell*, unsigned short>, xalloc<std::__ndk1::pair<CPhysicsShell*, unsigned short> > >&);
    ~CPHShellSplitterHolder();
};
