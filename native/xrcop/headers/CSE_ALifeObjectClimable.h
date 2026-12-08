// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeObjectClimable {
public:
    CSE_ALifeObjectClimable(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto can_switch_offline() const;
    auto script_register(lua_State*);
    auto set_additional_info(void*);
    auto shape();
    auto used_ai_locations() const;
    ~CSE_ALifeObjectClimable();
};
