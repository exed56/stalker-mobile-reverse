// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CWeaponStatMgun {
public:
    auto Action(unsigned short, unsigned int);
    auto FireEnd();
    auto FireStart();
    auto OnControllerAttitudeChange(_vector3<float>);
    auto OnControllerHold(int, ControllerAxisState const&);
    auto OnControllerPress(int, ControllerAxisState const&);
    auto OnControllerRelease(int, ControllerAxisState const&);
    auto OnKeyboardHold(int);
    auto OnKeyboardPress(int);
    auto OnKeyboardRelease(int);
    auto OnMouseMove(int, int);
    auto SetParam(int, _vector2<float>);
    auto attach_Actor(CGameObject*);
    auto cam_Update(float, float);
    auto detach_Actor();
    auto get_CurrentFirePoint();
    auto get_ParticlesXFORM();
    ~CWeaponStatMgun();
};
