// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIKickPlayer {
public:
    CUIKickPlayer();
    auto InitBan(CUIXml&);
    auto InitKick(CUIXml&);
    auto Init_internal(CUIXml&);
    auto OnBtnCancel();
    auto OnBtnOk();
    auto OnKeyboardAction(int, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
    auto Update();
};
