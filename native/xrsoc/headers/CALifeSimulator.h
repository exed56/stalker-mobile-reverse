// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeSimulator {
public:
    CALifeSimulator(IPureServer*, shared_str*);
    auto destroy();
    auto get_config(shared_str) const;
    auto reload(char const*);
    auto script_register(lua_State*);
    auto setup_simulator(CSE_ALifeObject*);
    ~CALifeSimulator();
};
