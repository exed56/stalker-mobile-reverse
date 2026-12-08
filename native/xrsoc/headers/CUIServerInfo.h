// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIServerInfo {
public:
    CUIServerInfo();
    auto OnKeyboardAction(int, EUIMessages);
    auto OnNextBtnClick(CUIWindow*, void*);
    auto OnSpectatorBtnClick(CUIWindow*, void*);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetServerLogo(unsigned char const*, unsigned int);
    auto SetServerRules(unsigned char const*, unsigned int);
};
