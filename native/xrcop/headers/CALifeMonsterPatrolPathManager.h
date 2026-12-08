// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeMonsterPatrolPathManager {
public:
    CALifeMonsterPatrolPathManager(CMovementManagerHolder*);
    auto actual() const;
    auto actualize();
    auto completed() const;
    auto location_reached() const;
    auto navigate();
    auto path(char const*);
    auto path(shared_str const&);
    auto route_type() const;
    auto route_type(EPatrolRouteType const&);
    auto script_register(lua_State*);
    auto select_nearest();
    auto start_type() const;
    auto start_type(EPatrolStartType const&);
    auto start_vertex_index(unsigned int const&);
    auto target_game_vertex_id() const;
    auto target_level_vertex_id() const;
    auto target_position() const;
    auto update();
    auto use_randomness() const;
    auto use_randomness(bool const&);
};
