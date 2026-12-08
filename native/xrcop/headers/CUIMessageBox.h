// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMessageBox {
public:
    CUIMessageBox();
    auto Clear();
    auto GetHost();
    auto GetPassword();
    auto GetText() const;
    auto GetTextEditURL();
    auto GetUserPassword();
    auto InitMessageBox(char const*);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnYesOk();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetPasswordMode(bool);
    auto SetText(char const*);
    auto SetTextEditURL(char const*);
    auto SetUserPasswordMode(bool);
    auto script_register(lua_State*);
    ~CUIMessageBox();
};
