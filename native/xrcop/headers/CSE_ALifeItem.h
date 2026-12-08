// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeItem {
public:
    CSE_ALifeItem(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Net_Relevant();
    auto OnEvent(NET_Packet&, unsigned short, unsigned int, ClientID);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto base();
    auto init();
    auto script_register(lua_State*);
    ~CSE_ALifeItem();
};
