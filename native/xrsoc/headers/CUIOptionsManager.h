// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIOptionsManager {
public:
    CUIOptionsManager();
    auto DoSndRestart();
    auto DoSystemRestart();
    auto DoUIRestart();
    auto DoVidRestart();
    auto OptionsPostAccept();
    auto RegisterItem(CUIOptionsItem*, shared_str const&);
    auto SaveBackupValues(shared_str const&);
    auto SaveValues(shared_str const&);
    auto SendMessage2Group(shared_str const&, char const*);
    auto SetCurrentValues(shared_str const&);
    auto UnRegisterItem(CUIOptionsItem*);
    auto UndoGroup(shared_str const&);
    auto script_register(lua_State*);
};
