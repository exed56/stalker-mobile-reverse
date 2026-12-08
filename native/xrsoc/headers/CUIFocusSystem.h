// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIFocusSystem {
public:
    auto DrawDebugInfo(CUIWindow const&, CUIWindow const&, unsigned int, unsigned int) const;
    auto FillDebugInfo();
    auto FillDebugTree(CUIDebugState const&);
    auto FindClosestFocusable(_vector2<float> const&, FocusDirection) const;
    auto GetFocused() const;
    auto GetLocker() const;
    auto IsNonValuable(CUIWindow const*) const;
    auto IsRegistered(CUIWindow const*) const;
    auto IsValuable(CUIWindow const*) const;
    auto LockToWindow(CUIWindow const*);
    auto RegisterFocusable(CUIWindow const*);
    auto SetFocused(CUIWindow const*);
    auto Unlock();
    auto UnregisterFocusable(CUIWindow const*);
    auto Update(CUIWindow const*);
    auto script_register(lua_State*);
};
