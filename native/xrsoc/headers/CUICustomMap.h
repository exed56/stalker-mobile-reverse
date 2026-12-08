// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUICustomMap {
public:
    CUICustomMap();
    auto ConvertLocalToReal(_vector2<float> const&, _rect<float> const&);
    auto ConvertRealToLocal(_vector2<float> const&, bool);
    auto ConvertRealToLocalNoTransform(_vector2<float> const&, _rect<float> const&);
    auto Draw();
    auto FitToHeight(float);
    auto FitToWidth(float);
    auto GetPointerTo(_vector2<float> const&, float, _vector2<float>&, float&);
    auto Init_internal(shared_str const&, CInifile const&, shared_str const&, char const*);
    auto Initialize(shared_str, char const*);
    auto IsRectVisible(_rect<float>);
    auto NeedShowPointer(_rect<float>);
    auto OptimalFit(_rect<float> const&);
    auto SendMessage(CUIWindow*, short, void*);
    auto SetActivePoint(_vector3<float> const&);
    auto Update();
};
