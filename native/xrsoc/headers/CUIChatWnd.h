// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIChatWnd {
public:
    CUIChatWnd();
    auto Init(CUIXml&);
    auto OnChatCancel(CUIWindow*, void*);
    auto OnChatCommit(CUIWindow*, void*);
    auto PendingMode(bool);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetEditBoxPrefix(char const*);
    auto Show(bool);
};
