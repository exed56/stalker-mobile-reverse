// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeMonsterBrain {
public:
    CALifeMonsterBrain(CSE_ALifeMonsterAbstract*);
    auto action_type(CSE_ALifeSchedulable*, int const&, bool const&);
    auto can_choose_alife_tasks(bool);
    auto default_behaviour();
    auto on_location_change();
    auto on_register();
    auto on_state_read(NET_Packet&);
    auto on_state_write(NET_Packet&);
    auto on_switch_offline();
    auto on_switch_online();
    auto on_unregister();
    auto perform_attack();
    auto process_task();
    auto script_register(lua_State*);
    auto select_task(bool);
    auto smart_terrain();
    auto update(bool);
    ~CALifeMonsterBrain();
};
