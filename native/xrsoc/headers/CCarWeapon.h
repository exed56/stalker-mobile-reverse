// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCarWeapon {
public:
    auto Action(unsigned short, unsigned int);
    auto AllowFire();
    auto BoneCallbackX(CBoneInstance*);
    auto BoneCallbackY(CBoneInstance*);
    CCarWeapon(CPhysicsShellHolder*);
    auto FireDirDiff();
    auto FireEnd();
    auto FireStart();
    auto Load(char const*);
    auto OnShot();
    auto Render_internal();
    auto ResetBoneCallbacks();
    auto SetBoneCallbacks();
    auto SetParam(int, _vector2<float>);
    auto SetParam(int, _vector3<float>);
    auto UpdateBarrelDir();
    auto UpdateCL();
    auto UpdateFire();
    auto ViewCameraDir();
    auto ViewCameraNorm();
    auto ViewCameraPos();
    auto get_CurrentFirePoint();
    auto get_ParticlesXFORM();
    ~CCarWeapon();
};
