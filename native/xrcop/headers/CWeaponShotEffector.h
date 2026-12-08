// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponShotEffector {
public:
    CWeaponShotEffector();
    auto ChangeHP(float*, float*);
    auto GetDeltaAngle(_vector3<float>&);
    auto GetLastDelta(_vector3<float>&);
    auto Initialize(CameraRecoil const&);
    auto Relax();
    auto Reset();
    auto SetRndSeed(int);
    auto Shot(CWeapon*);
    auto Shot2(float);
    auto Update();
};
