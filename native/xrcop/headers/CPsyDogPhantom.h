// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPsyDogPhantom {
public:
    CPsyDogPhantom();
    auto Die(IGameObject*);
    auto Hit(SHit*);
    auto Think();
    auto destroy_from_parent();
    auto destroy_me();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto script_register(lua_State*);
    auto try_to_register_to_parent();
    ~CPsyDogPhantom();
};
