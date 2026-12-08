// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_SmartCover {
public:
    CSE_SmartCover(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto OnChangeDescription(PropValue*);
    auto OnChangeLoopholes(PropValue*);
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto can_save() const;
    auto can_switch_offline() const;
    auto can_switch_online() const;
    auto check_enterable_loopholes(shared_str const&);
    auto description() const;
    auto fill_visuals();
    auto interactive() const;
    auto load_draw_data();
    auto on_render(CDUInterface*, IServerEntityLEOwner*, bool, Fmatrix const&, int, bool);
    auto script_register(lua_State*);
    auto set_available_loopholes(luabind::adl::object);
    auto set_enterable(shared_str const&);
    auto set_loopholes_table_checker(CustomValue<int>*);
    auto shape();
    auto used_ai_locations() const;
    ~CSE_SmartCover();
};
