// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSightManager {
public:
    CSightManager(CAI_Stalker*);
    auto Exec_Look(float);
    auto GetDirectionAngles(float&, float&);
    auto Load(char const*);
    auto SetDirectionLook();
    auto SetFirePointLookAngles(_vector3<float> const&, float&, float&, _vector3<float> const&, CGameObject const*);
    auto SetLessCoverLook(LevelGraph::CLevelVertex const*, bool);
    auto SetLessCoverLook(LevelGraph::CLevelVertex const*, float, bool);
    auto SetPointLookAngles(_vector3<float> const&, float&, float&, _vector3<float> const&, CGameObject const*);
    auto adjust_orientation();
    auto aim_target(_vector3<float>&, _vector3<float>&, CGameObject const*) const;
    auto aiming_position() const;
    auto compute_aiming(float, float);
    auto enable(bool);
    auto object_position() const;
    auto process_action(float);
    auto reinit();
    auto reload(char const*);
    auto remove_links(IGameObject*);
    auto setup(CSightAction const&);
    auto slerp_rotations(float, float);
    auto update();
    auto vfValidateAngleDependency(float, float&, float);
};
