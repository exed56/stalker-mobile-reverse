// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_Motion {
public:
    CSE_Motion(char const*);
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto OnChangeMotion(PropValue*);
    auto get_motion() const;
    auto motion_read(NET_Packet&);
    auto motion_write(NET_Packet&);
    auto script_register(lua_State*);
    auto set_motion(char const*);
    ~CSE_Motion();
};
