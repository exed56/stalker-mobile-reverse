// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CScriptProcess {
public:
    CScriptProcess(CScriptEngine*, shared_str, shared_str);
    auto add_script(char const*, bool, bool);
    auto run_scripts();
    auto update();
    ~CScriptProcess();
};
