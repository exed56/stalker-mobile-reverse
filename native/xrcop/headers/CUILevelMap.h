// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUILevelMap {
public:
    CUILevelMap(CUIMapWnd*);
    auto CalcWndRectOnGlobal();
    auto Draw();
    auto Init_internal(shared_str const&, CInifile const&, shared_str const&, char const*);
    auto OnFocusLost();
    auto OnMouseAction(float, float, EUIMessages);
    auto SendMessage(CUIWindow*, short, void*);
    auto Show(bool);
    auto Update();
    auto UpdateSpots();
};
