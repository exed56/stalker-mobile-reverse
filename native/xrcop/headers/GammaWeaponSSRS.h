// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class GammaWeaponSSRS {
public:
    auto FireStart();
    auto FireTrace(_vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto RegisterGammaClasses(lua_State*);
    auto net_Destroy();
};
