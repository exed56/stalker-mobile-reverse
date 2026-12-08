// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeCar {
public:
    CSE_ALifeCar(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto can_save() const;
    auto data_load(NET_Packet&);
    auto data_save(NET_Packet&);
    auto load(NET_Packet&);
    auto script_register(lua_State*);
    auto used_ai_locations() const;
    ~CSE_ALifeCar();
};
