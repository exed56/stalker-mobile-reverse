// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptEngine {
public:
    CScriptEngine(bool, bool);
    auto CreateScriptProcess(shared_str, shared_str);
    auto CreateScriptThread(char const*, bool, bool);
    auto DestroyScriptThread(CScriptThread const*);
    auto GetInstance(lua_State*);
    auto RegisterState(lua_State*, CScriptEngine*);
    auto UnregisterState(lua_State*);
    auto add_no_file(char const*, unsigned long);
    auto add_script_process(ScriptProcessor const&, CScriptProcess*);
    auto auto_load(lua_State*);
    auto collect_all_garbage();
    auto do_file(char const*, char const*);
    auto flush_log();
    auto function_object(char const*, luabind::adl::object&, int);
    auto init(void (*)(lua_State*), bool);
    auto is_editor();
    auto load_buffer(lua_State*, char const*, unsigned long, char const*, char const*);
    auto load_buffer_into_namespace(char const*, unsigned long, char const*, char const*);
    auto load_file(char const*, char const*);
    auto load_file_into_namespace(char const*, char const*);
    auto log_value(lua_State*, char const*, int);
    auto lua_cast_failed(lua_State*, luabind::type_id const&);
    auto lua_error(lua_State*);
    auto lua_hook_call(lua_State*, lua_Debug*);
    auto lua_panic(lua_State*);
    auto lua_pcall_failed(lua_State*);
    auto name_space(char const*);
    auto namespace_loaded(char const*, bool);
    auto no_file_exists(char const*, unsigned long);
    auto object(char const*, char const*, int);
    auto object(char const*, int);
    auto on_error(lua_State*);
    auto parse_namespace(char const*, char*, unsigned long, char*, unsigned long);
    auto parse_script_namespace(char const*, char*, unsigned long, char*, unsigned long);
    auto print_error(lua_State*, int);
    auto print_output(lua_State*, char const*, int, char const*);
    auto print_stack(lua_State*);
    auto process_file(char const*);
    auto process_file(char const*, bool);
    auto process_file_if_exists(char const*, bool);
    auto reinit();
    auto remove_script_process(ScriptProcessor const&);
    auto restartDebugger();
    auto safe_gc(lua_State*, int, int);
    auto script_process(ScriptProcessor const&) const;
    auto script_register(lua_State*);
    auto setup_auto_load();
    auto setup_callbacks();
    auto start_lua_profiler();
    auto stopDebugger();
    auto unload();
    ~CScriptEngine();
};
