// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponStatMgun {
public:
    auto Action(unsigned short, unsigned int);
    auto AddShotEffector();
    auto BoneCallbackX(CBoneInstance*);
    auto BoneCallbackY(CBoneInstance*);
    CWeaponStatMgun();
    auto FireEnd();
    auto FireStart();
    auto Hit(SHit*);
    auto Load(char const*);
    auto OnAxisMove(float, float, float, float, bool, bool);
    auto OnControllerAttitudeChange(_vector3<float>);
    auto OnControllerHold(int, ControllerAxisState const&);
    auto OnControllerPress(int, ControllerAxisState const&);
    auto OnControllerRelease(int, ControllerAxisState const&);
    auto OnKeyboardHold(int);
    auto OnKeyboardPress(int);
    auto OnKeyboardRelease(int);
    auto OnMouseMove(int, int);
    auto OnShot();
    auto RemoveShotEffector();
    auto ResetBoneCallbacks();
    auto SetBoneCallbacks();
    auto SetDesiredDir(float, float);
    auto SetParam(int, _vector2<float>);
    auto UpdateBarrelDir();
    auto UpdateCL();
    auto UpdateFire();
    auto attach_Actor(CGameObject*);
    auto cam_Update(float, float);
    auto detach_Actor();
    auto get_CurrentFirePoint();
    auto get_ParticlesXFORM();
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto renderable_Render(unsigned int, IRenderable*);
    ~CWeaponStatMgun();
};
