// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CNightVisionEffector {
public:
    CNightVisionEffector(shared_str const&);
    auto IsActive();
    auto OnDisabled(CActor*, bool);
    auto PlaySounds(CNightVisionEffector::EPlaySounds);
    auto Start(shared_str const&, CActor*, bool);
    auto Stop(float, bool);
};
