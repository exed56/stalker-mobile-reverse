// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_Abstract {
public:
    CSE_Abstract(char const*);
    auto FillProp(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto Spawn_Read(NET_Packet&);
    auto Spawn_Write(NET_Packet&, int);
    auto angle();
    auto base();
    auto flags();
    auto init();
    auto load(NET_Packet&);
    auto motion();
    auto name() const;
    auto name_replace() const;
    auto position();
    auto script_clsid() const;
    auto script_register(lua_State*);
    auto shape();
    auto spawn_ini();
    auto validate();
    auto visual();
    ~CSE_Abstract();
};
