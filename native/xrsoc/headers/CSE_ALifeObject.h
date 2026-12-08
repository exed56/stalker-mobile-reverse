// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeObject {
public:
    CSE_ALifeObject(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto alife() const;
    auto can_save() const;
    auto can_switch_offline() const;
    auto can_switch_offline(bool);
    auto can_switch_online() const;
    auto can_switch_online(bool);
    auto draw_level_position() const;
    auto ef_detector_type() const;
    auto ef_equipment_type() const;
    auto ef_main_weapon_type() const;
    auto ef_weapon_type() const;
    auto interactive() const;
    auto interactive(bool);
    auto is_spawn_supplies_flag_set(char const*, char const*);
    auto keep_saved_data_anyway() const;
    auto move_offline() const;
    auto move_offline(bool);
    auto script_register(lua_State*);
    auto spawn_supplies();
    auto spawn_supplies(char const*);
    auto use_ai_locations(bool);
    auto used_ai_locations() const;
    auto visible_for_map() const;
    auto visible_for_map(bool);
    ~CSE_ALifeObject();
};
