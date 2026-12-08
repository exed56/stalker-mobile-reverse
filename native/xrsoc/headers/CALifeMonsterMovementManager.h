// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeMonsterMovementManager {
public:
    CALifeMonsterMovementManager(CMovementManagerHolder*);
    auto actual() const;
    auto completed() const;
    auto on_switch_offline();
    auto on_switch_online();
    auto path_type() const;
    auto path_type(MovementManager::EPathType const&);
    auto script_register(lua_State*);
    auto update();
    ~CALifeMonsterMovementManager();
};
