// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeMonsterBase {
public:
    CSE_ALifeMonsterBase(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto load(NET_Packet&);
    auto on_spawn();
    auto script_register(lua_State*);
    ~CSE_ALifeMonsterBase();
};
