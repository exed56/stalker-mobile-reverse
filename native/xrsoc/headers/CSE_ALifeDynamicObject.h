// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeDynamicObject {
public:
    CSE_ALifeDynamicObject(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto attach(CSE_ALifeInventoryItem*, bool, bool);
    auto clear_client_data();
    auto detach(CSE_ALifeInventoryItem*, std::__ndk1::__wrap_iter<unsigned short*>*, bool, bool);
    auto on_before_register();
    auto on_failed_switch_online();
    auto on_register();
    auto on_spawn();
    auto on_unregister();
    auto redundant() const;
    auto script_register(lua_State*);
    auto switch_offline();
    auto switch_online();
    auto synchronize_location();
    auto try_switch_offline();
    auto try_switch_online();
    ~CSE_ALifeDynamicObject();
};
