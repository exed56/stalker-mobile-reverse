// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHolderEntityObject {
public:
    auto Action(unsigned short, unsigned int);
    auto BoneCallbackX(CBoneInstance*);
    auto BoneCallbackY(CBoneInstance*);
    CHolderEntityObject();
    auto Hit(SHit*);
    auto Load(char const*);
    auto OnControllerAttitudeChange(_vector3<float>);
    auto OnControllerHold(int, ControllerAxisState const&);
    auto OnControllerPress(int, ControllerAxisState const&);
    auto OnControllerRelease(int, ControllerAxisState const&);
    auto OnKeyboardHold(int);
    auto OnKeyboardPress(int);
    auto OnKeyboardRelease(int);
    auto OnMouseMove(int, int);
    auto ResetBoneCallbacks();
    auto SetBoneCallbacks();
    auto SetParam(int, _vector2<float>);
    auto UpdateCL();
    auto attach_Actor(CGameObject*);
    auto attach_actor_script(bool);
    auto cam_Update(float, float);
    auto detach_Actor();
    auto detach_actor_script(bool);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto renderable_Render(unsigned int, IRenderable*);
    ~CHolderEntityObject();
};
