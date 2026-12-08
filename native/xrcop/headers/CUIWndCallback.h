// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIWndCallback {
public:
    auto AddCallback(CUIWindow*, short, fastdelegate::FastDelegate<void (CUIWindow*, void*)> const&);
    auto AddCallbackStr(shared_str const&, short, fastdelegate::FastDelegate<void (CUIWindow*, void*)> const&);
    auto NewCallback();
    auto OnEvent(CUIWindow*, short, void*);
    auto Register(CUIWindow*);
    ~CUIWndCallback();
};
