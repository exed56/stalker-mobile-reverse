// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeObjectPhysic {
public:
    CSE_ALifeObjectPhysic(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Net_Relevant();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto can_save() const;
    auto load(NET_Packet&);
    auto script_register(lua_State*);
    auto used_ai_locations() const;
    ~CSE_ALifeObjectPhysic();
};
