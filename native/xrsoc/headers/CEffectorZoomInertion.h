// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEffectorZoomInertion {
public:
    CEffectorZoomInertion();
    auto CalcNextPoint();
    auto Init(CWeaponMagazined*);
    auto Load();
    auto LoadParams(char const*, char const*);
    auto ProcessCam(SCamEffectorInfo&);
    auto SetParams(float);
    ~CEffectorZoomInertion();
};
