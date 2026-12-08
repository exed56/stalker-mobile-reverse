// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_Visual {
public:
    CSE_Visual(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto OnChangeAnim(PropValue*);
    auto OnChangeVisual(PropValue*);
    auto script_register(lua_State*);
    auto set_visual(char const*, bool);
    auto visual_read(NET_Packet&, unsigned short);
    auto visual_write(NET_Packet&);
    ~CSE_Visual();
};
