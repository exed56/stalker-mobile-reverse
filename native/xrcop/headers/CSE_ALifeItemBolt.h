// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeItemBolt {
public:
    CSE_ALifeItemBolt(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto can_save() const;
    auto ef_weapon_type() const;
    auto script_register(lua_State*);
    auto used_ai_locations() const;
    ~CSE_ALifeItemBolt();
};
