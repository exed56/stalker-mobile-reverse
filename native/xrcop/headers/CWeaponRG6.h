// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponRG6 {
public:
    auto AddCartridge(unsigned char);
    auto FireStart();
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto net_Spawn(CSE_Abstract*);
    auto script_register(lua_State*);
    ~CWeaponRG6();
};
