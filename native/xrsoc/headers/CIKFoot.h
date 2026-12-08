// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CIKFoot {
public:
    CIKFoot();
    auto Collide(SIKCollideData&, ik_foot_collider&, Fmatrix const&, Fmatrix const&, CGameObject*, bool) const;
    auto CollideFoot(float, float&, _vector3<float> const&, _vector3<float> const&, _vector3<float> const&, Fplane const&, _vector3<float> const&) const;
    auto Create(IKinematics*, char const*, unsigned short*);
    auto GetFootStepMatrix(ik_goal_matrix&, Fmatrix const&, SIKCollideData const&, bool, bool, bool) const;
    auto GetFootStepMatrix(ik_goal_matrix&, SCalculateData const&, SIKCollideData const&, bool, bool) const;
    auto SetFootGeom(ik_foot_geom&, Fmatrix const&, Fmatrix const&) const;
    auto foot_to_ref_bone(Fmatrix&) const;
    auto foot_to_ref_bone(Fmatrix&, Fmatrix const&) const;
    auto foot_to_ref_bone_transform(Fmatrix&) const;
    auto get_ref_bone(Fmatrix const&, Fmatrix const&) const;
    auto ref_bone_to_foot(Fmatrix&) const;
    auto ref_bone_to_foot(Fmatrix&, Fmatrix const&) const;
    auto ref_bone_to_foot_transform(Fmatrix&) const;
    auto rotate(Fmatrix&, Fplane const&, _vector3<float> const&, _vector3<float> const&, bool) const;
    auto set_ref_bone();
    auto set_toe(unsigned short*);
};
