// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeGroupAbstract {
public:
    CSE_ALifeGroupAbstract(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto init();
    auto redundant() const;
    auto script_register(lua_State*);
    auto switch_offline();
    auto switch_online();
    auto synchronize_location();
    auto try_switch_offline();
    auto try_switch_online();
    ~CSE_ALifeGroupAbstract();
};
