// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CElevatorState {
public:
    CElevatorState();
    auto ClimbDirection();
    auto Deactivate();
    auto Depart();
    auto EvaluateState();
    auto GetControlDir(_vector3<float>&);
    auto GetJumpDir(_vector3<float> const&, _vector3<float>&);
    auto GetLeaderNormal(_vector3<float>&);
    auto InitContact(dContact*, bool&, unsigned short, unsigned short);
    auto NetRelcase(IPhysicsShellHolder*);
    auto NewState();
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto SetCharacter(CPHCharacter*);
    auto SetElevator(IClimableObject*);
    auto StateSwitchInertion(Estate);
    auto SwitchState(Estate);
    auto UpdateClimbingCommon(_vector3<float> const&, float, _vector3<float> const&, float);
    auto UpdateDepart();
    auto UpdateMaterial(unsigned short&);
    auto UpdateStClimbingDown();
    auto UpdateStClimbingUp();
    auto UpdateStNearDown();
    auto UpdateStNearUp();
    auto UpdateStNone();
};
