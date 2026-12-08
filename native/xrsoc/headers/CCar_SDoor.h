// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CCar {
class SDoor {
public:
    auto ApplyCloseTorque();
    auto ApplyDamage(unsigned short);
    auto ApplyOpenTorque();
    auto ApplyTorque(float, float);
    auto Break();
    auto CanEnter(_vector3<float> const&, _vector3<float> const&, _vector3<float> const&);
    auto CanExit(_vector3<float> const&, _vector3<float> const&);
    auto Close();
    auto ClosedToOpening();
    auto ClosingToClosed();
    auto GetAngle();
    auto GetExitPosition(_vector3<float>&);
    auto Init();
    auto IsFront(_vector3<float> const&, _vector3<float> const&);
    auto IsInArea(_vector3<float> const&, _vector3<float> const&);
    auto NeutralTorque(float);
    auto Open();
    auto PlaceInUpdate();
    auto RemoveFromUpdate();
    auto RestoreNetState(CSE_ALifeCar::SDoorState const&);
    auto SaveNetState(NET_Packet&);
    auto SetDefaultNetState();
    auto Switch();
    auto TestPass(_vector3<float> const&, _vector3<float> const&);
    auto Update();
    auto Use();
};
} // namespace CCar
