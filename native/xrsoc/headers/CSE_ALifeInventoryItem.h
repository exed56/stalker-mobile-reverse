// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeInventoryItem {
public:
    CSE_ALifeInventoryItem(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Net_Relevant();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_upgrade(shared_str const&);
    auto bfUseful();
    auto has_upgrade(shared_str const&);
    auto init();
    auto script_register(lua_State*);
    auto update_rate() const;
    ~CSE_ALifeInventoryItem();
};
