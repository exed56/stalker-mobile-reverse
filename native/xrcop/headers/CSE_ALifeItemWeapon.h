// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeItemWeapon {
public:
    CSE_ALifeItemWeapon(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Net_Relevant();
    auto OnEvent(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto clone_addons(CSE_ALifeItemWeapon*);
    auto clone_upgrades(CSE_ALifeItemWeapon*);
    auto ef_main_weapon_type() const;
    auto ef_weapon_type() const;
    auto get_ammo_elapsed();
    auto get_ammo_limit();
    auto get_ammo_magsize();
    auto get_ammo_total();
    auto get_slot();
    auto script_register(lua_State*);
    auto set_ammo_elapsed(unsigned short);
    ~CSE_ALifeItemWeapon();
};
