// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMovementManager {
public:
    CMovementManager(CCustomMonster*);
    auto Load(char const*);
    auto actual_all() const;
    auto apply_collision_hit(CPHMovementControl*);
    auto build_level_path();
    auto can_use_distributed_computations(unsigned int) const;
    auto clear_path();
    auto create_restricted_object();
    auto distance_to_destination_greater(float const&) const;
    auto enable_movement(bool);
    auto game_dest_vertex_id() const;
    auto level_dest_vertex_id() const;
    auto level_path_path();
    auto move_along_path() const;
    auto move_along_path(CPHMovementControl*, _vector3<float>&, float);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto on_frame(CPHMovementControl*, _vector3<float>&);
    auto on_restrictions_change();
    auto on_travel_point_change(unsigned int const&);
    auto path() const;
    auto path_position(float const&);
    auto path_position(float const&, _vector3<float> const&, float const&, unsigned int&, float&, float&, _vector3<float>&);
    auto path_type() const;
    auto predict_position(float const&) const;
    auto predict_position(float const&, _vector3<float> const&, unsigned int&, float const&) const;
    auto prediction_speed() const;
    auto process_game_path();
    auto process_level_path();
    auto process_patrol_path();
    auto reinit();
    auto reload(char const*);
    auto set_game_dest_vertex(unsigned short const&);
    auto set_level_dest_vertex(unsigned int const&);
    auto show_game_path_info();
    auto speed(CPHMovementControl*) const;
    auto target_position() const;
    auto teleport(unsigned int);
    auto update_path();
    ~CMovementManager();
};
