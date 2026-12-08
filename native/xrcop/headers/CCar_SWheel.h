// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CCar {
class SWheel {
public:
    auto ApplyDamage(unsigned short);
    auto ApplyDriveAxisTorque(float);
    auto ApplyDriveAxisVel(float);
    auto ApplyDriveAxisVelTorque(float, float);
    auto ApplySteerAxisTorque(float);
    auto ApplySteerAxisVel(float);
    auto ApplySteerAxisVelTorque(float, float);
    auto Init();
    auto Load(char const*);
    auto RestoreNetState(CSE_ALifeCar::SWheelState const&);
    auto SaveNetState(NET_Packet&);
    auto SetSteerHiLimit(float);
    auto SetSteerLimits(float, float);
    auto SetSteerLoLimit(float);
    auto WheellCollisionCallback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
};
} // namespace CCar
