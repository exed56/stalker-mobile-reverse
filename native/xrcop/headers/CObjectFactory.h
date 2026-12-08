// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CObjectFactory {
public:
    CObjectFactory();
    auto init();
    auto init_spawn_data();
    auto on_tool_frame();
    auto register_classes();
    auto register_script() const;
    auto register_script_class(char const*, char const*, char const*);
    auto register_script_class(char const*, char const*, char const*, char const*);
    auto register_script_classes();
    auto script_register(lua_State*);
    ~CObjectFactory();
};
