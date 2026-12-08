// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPsyDog {
public:
    CPsyDog();
    auto Die(IGameObject*);
    auto Load(char const*);
    auto Think();
    auto create_state_manager();
    auto delete_all_phantoms();
    auto get_phantoms_count();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto register_phantom(CPsyDogPhantom*);
    auto reinit();
    auto reload(char const*);
    auto script_register(lua_State*);
    auto spawn_phantom();
    auto unregister_phantom(CPsyDogPhantom*);
    ~CPsyDog();
};
