// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CCar {
public:
    auto Action(unsigned short, unsigned int);
    auto ApplyDamage(unsigned short);
    auto CanRemoveObject();
    auto ChangeCondition(float);
    auto ExitVelocity();
    auto GetRayExplosionSourcePos(_vector3<float>&);
    auto HUDView() const;
    auto Initiator();
    auto Load(char const*);
    auto OnAfterExplosion();
    auto OnBeforeExplosion();
    auto OnControllerAttitudeChange(_vector3<float>);
    auto OnControllerHold(int, ControllerAxisState const&);
    auto OnControllerPress(int, ControllerAxisState const&);
    auto OnControllerRelease(int, ControllerAxisState const&);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnKeyboardHold(int);
    auto OnKeyboardPress(int);
    auto OnKeyboardRelease(int);
    auto OnMouseMove(int, int);
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto ResetScriptData(void*);
    auto RestoreNetState(CSE_PHSkeleton*);
    auto SaveNetState(NET_Packet&);
    auto SetParam(int, _vector2<float>);
    auto SetParam(int, _vector3<float>);
    auto SpawnInitPhysics(CSE_Abstract*);
    auto UpdateCL();
    auto UpdateEx(float);
    auto Use(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&);
    auto _construct();
    auto attach_Actor(CGameObject*);
    auto bfAssignMovement(CScriptEntityAction*);
    auto bfAssignObject(CScriptEntityAction*);
    auto cam_Update(float, float);
    auto detach_Actor();
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto shedule_Update(unsigned int);
    ~CCar();
};
