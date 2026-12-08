// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDialogWndEx {
public:
    auto AddCallback(char const*, short, luabind::functor<void> const&);
    auto AddCallback(char const*, short, luabind::functor<void> const&, luabind::adl::object const&);
    CUIDialogWndEx();
    auto ClearCallbacks();
    auto Load(char const*);
    auto NewCallback();
    auto Register(CUIWindow*);
    auto Register(CUIWindow*, char const*);
    auto SendMessage(CUIWindow*, short, void*);
    auto script_register(lua_State*);
    ~CUIDialogWndEx();
};
