// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGlobalMap {
public:
    CUIGlobalMap(CUIMapWnd*);
    auto CalcOpenRect(_vector2<float> const&, _rect<float>&, float);
    auto ClipByVisRect();
    auto ConvertRealToLocal(_vector2<float> const&, bool);
    auto Init_internal(shared_str const&, CInifile const&, shared_str const&, char const*);
    auto Initialize();
    auto MoveWndDelta(_vector2<float> const&);
    auto OnMouseAction(float, float, EUIMessages);
    auto Update();
};
