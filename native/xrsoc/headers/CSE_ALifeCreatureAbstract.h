// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeCreatureAbstract {
public:
    CSE_ALifeCreatureAbstract(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto can_switch_offline() const;
    auto can_switch_online() const;
    auto ef_creature_type() const;
    auto ef_detector_type() const;
    auto ef_weapon_type() const;
    auto g_Alive() const;
    auto g_group();
    auto g_squad();
    auto g_team();
    auto get_health() const;
    auto on_death(CSE_Abstract*);
    auto on_spawn();
    auto script_register(lua_State*);
    auto set_health(float);
    auto set_killer_id(unsigned short);
    auto used_ai_locations() const;
    ~CSE_ALifeCreatureAbstract();
};
