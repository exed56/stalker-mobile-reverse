// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class character_shell_control {
public:
    auto CalculateTimeDelta();
    auto Load(char const*);
    auto TestForWounded(Fmatrix const&, IKinematics*);
    auto UpdateFrictionAndJointResistanse(CPhysicsShell*);
    auto apply_start_velocity_factor(IGameObject*, _vector3<float>&) const;
    auto set_fatal_impulse(SHit&) const;
    auto set_kill_hit(SHit&) const;
    auto set_start_shell_params(CPhysicsShell*) const;
};
