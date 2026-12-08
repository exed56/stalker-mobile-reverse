// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMessageBoxEx {
public:
    CUIMessageBoxEx();
    auto GetHost();
    auto GetPassword();
    auto GetText();
    auto GetTextEditURL();
    auto InitMessageBox(char const*);
    auto NeedCursor() const;
    auto OnNOClicked(CUIWindow*, void*);
    auto OnOKClicked(CUIWindow*, void*);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetText(char const*);
    auto SetTextEditURL(char const*);
    ~CUIMessageBoxEx();
};
