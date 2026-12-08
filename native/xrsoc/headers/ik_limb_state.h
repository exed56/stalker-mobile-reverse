// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ik_limb_state {
public:
    auto anim_pos(Fmatrix&) const;
    auto blend_to(ik_goal_matrix&) const;
    auto goal(ik_goal_matrix&) const;
    auto pick(_vector3<float>&) const;
    auto set_limb(CIKLimb*);
    auto to_ref_bone(Fmatrix&) const;
    auto to_ref_bone(ik_goal_matrix&) const;
};
