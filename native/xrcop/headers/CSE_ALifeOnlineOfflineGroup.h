// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeOnlineOfflineGroup {
public:
    CSE_ALifeOnlineOfflineGroup(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_location_type(char const*);
    auto base();
    auto bfActive();
    auto clear_location_types();
    auto commander_id();
    auto force_change_position(_vector3<float>);
    auto get_current_task();
    auto init();
    auto member(unsigned short, bool);
    auto need_update(CSE_ALifeDynamicObject*);
    auto notify_on_member_death(CSE_ALifeMonsterAbstract*);
    auto npc_count() const;
    auto on_after_game_load();
    auto on_before_register();
    auto on_failed_switch_online();
    auto on_location_change() const;
    auto redundant() const;
    auto register_member(unsigned short);
    auto script_register(lua_State*);
    auto squad_members() const;
    auto switch_offline();
    auto switch_online();
    auto synchronize_location();
    auto tfGetActionType(CSE_ALifeSchedulable*, int, bool);
    auto tpfGetBestDetector();
    auto tpfGetBestWeapon(ALife::EHitType&, float&);
    auto try_switch_offline();
    auto try_switch_online();
    auto unregister_all_members();
    auto unregister_member(unsigned short);
    auto update();
    ~CSE_ALifeOnlineOfflineGroup();
};
