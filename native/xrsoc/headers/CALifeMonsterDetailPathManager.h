// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeMonsterDetailPathManager {
public:
    CALifeMonsterDetailPathManager(CMovementManagerHolder*);
    auto actual() const;
    auto actualize();
    auto completed() const;
    auto draw_level_position() const;
    auto failed() const;
    auto follow_path(unsigned long const&);
    auto make_inactual();
    auto on_switch_offline();
    auto on_switch_online();
    auto script_register(lua_State*);
    auto setup_current_speed();
    auto speed() const;
    auto speed(float const&);
    auto target(CALifeSmartTerrainTask const&);
    auto target(CALifeSmartTerrainTask const*);
    auto target(unsigned short const&);
    auto target(unsigned short const&, unsigned int const&, _vector3<float> const&);
    auto update();
    auto update(unsigned long const&);
};
