// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class stalker_movement_manager_obstacles {
public:
    auto Load(char const*);
    auto apply_border(obstacles_query const&);
    auto build_level_path();
    auto build_level_path_hop(unsigned int, unsigned int);
    auto can_build_restricted_path(obstacles_query const&);
    auto check_level_path_hop();
    auto create_restricted_object();
    auto is_going_through(Fmatrix const&, _vector3<float> const&, float) const;
    auto move_along_path(CPHMovementControl*, _vector3<float>&, float);
    auto move_along_path_impl(CPHMovementControl*, _vector3<float>&, float);
    auto on_death();
    auto prediction_speed() const;
    auto rebuild_path();
    auto remove_border(obstacles_query const&);
    auto remove_links(IGameObject*);
    auto restore_current_state();
    auto save_current_state();
    auto simulate_path_navigation();
    stalker_movement_manager_obstacles(CAI_Stalker*);
    ~stalker_movement_manager_obstacles();
};
