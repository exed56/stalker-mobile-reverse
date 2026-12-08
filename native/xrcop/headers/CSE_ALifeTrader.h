// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeTrader {
public:
    CSE_ALifeTrader(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto base();
    auto dwfGetItemCost(CSE_ALifeInventoryItem*);
    auto init();
    auto interactive() const;
    auto script_register(lua_State*);
    auto spawn_supplies();
    ~CSE_ALifeTrader();
};
