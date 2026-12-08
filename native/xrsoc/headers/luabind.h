// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class luabind {
public:
    auto allow_nil_conversion(bool);
    auto bind_class_info(lua_State*);
    auto disable_super_deprecation();
    auto get_cast_failed_callback();
    auto get_class_info(luabind::adl::argument const&);
    auto get_class_names(lua_State*);
    auto get_error_callback();
    auto get_finalize_error_callback();
    auto get_impl_table(lua_State*);
    auto get_main_thread(lua_State*);
    auto get_pcall_callback();
    auto get_weak_table(lua_State*);
    auto is_nil_conversion_allowed();
    auto open(lua_State*);
    auto set_cast_failed_callback(void (*)(lua_State*, luabind::type_id const&));
    auto set_custom_type_marking(bool);
    auto set_error_callback(void (*)(lua_State*));
    auto set_finalize_error_callback(void (*)(lua_State*));
    auto set_no_match_hook(void (*)(lua_State*, char const*));
    auto set_pcall_callback(void (*)(lua_State*));
};
