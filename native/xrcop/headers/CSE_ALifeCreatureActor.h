// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeCreatureActor {
public:
    CSE_ALifeCreatureActor(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Net_Relevant();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto base();
    auto init();
    auto load(NET_Packet&);
    auto script_register(lua_State*);
    auto spawn_supplies();
    ~CSE_ALifeCreatureActor();
};
