// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class character_hit_animation_controller {
public:
    auto GetBaseMatrix(Fmatrix&, CEntityAlive&) const;
    auto IsEffected(unsigned short, IKinematics&) const;
    auto PlayHitMotion(_vector3<float> const&, _vector3<float> const&, unsigned short, CEntityAlive&) const;
    auto SetupHitMotions(IKinematicsAnimated&);
};
