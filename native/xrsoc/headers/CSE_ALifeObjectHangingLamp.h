// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeObjectHangingLamp {
public:
    CSE_ALifeObjectHangingLamp(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto OnChangeFlag(PropValue*);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto load(NET_Packet&);
    auto match_configuration() const;
    auto on_render(CDUInterface*, IServerEntityLEOwner*, bool, Fmatrix const&, int, bool);
    auto script_register(lua_State*);
    auto used_ai_locations() const;
    auto validate();
    ~CSE_ALifeObjectHangingLamp();
};
