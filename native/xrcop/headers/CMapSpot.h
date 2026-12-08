// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMapSpot {
public:
    CMapSpot(CMapLocation*);
    auto GetHint();
    auto Load(CUIXml&, char const*);
    auto OnFocusLost();
    auto OnMouseDown(int);
    auto SetWndPos(_vector2<float> const&);
    auto Update();
    auto mark_focused();
    auto show_static_border(bool);
};
