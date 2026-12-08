// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class stalker_movement_manager_base {
public:
    auto Load(char const*);
    auto add_velocity(int, float, float, float);
    auto check_for_bad_path(stalker_movement_params&);
    auto force_update(bool const&);
    auto init_velocity_masks();
    auto initialize();
    auto is_object_on_the_way(CGameObject const*, float const&);
    auto on_build_path();
    auto on_restrictions_change();
    auto on_travel_point_change(unsigned int const&);
    auto parse_velocity_mask(stalker_movement_params&);
    auto reinit();
    auto reload(char const*);
    auto remove_links(IGameObject*);
    auto script_control();
    auto set_desired_position(_vector3<float> const*);
    auto set_level_dest_vertex(unsigned int const&);
    auto set_nearest_accessible_position();
    auto set_nearest_accessible_position(_vector3<float>, unsigned int);
    auto setup_movement_params(stalker_movement_params&);
    auto setup_speed_from_animation(float const&);
    auto setup_velocities(stalker_movement_params&);
    auto speed(MonsterSpace::EMovementDirection const&);
    stalker_movement_manager_base(CAI_Stalker*);
    auto update(stalker_movement_params&);
    auto update(unsigned int);
    auto update_object_on_the_way(CGameObject const*, float const&);
    ~stalker_movement_manager_base();
};
