// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMiniMap {
public:
    CUIMiniMap();
    auto Draw();
    auto GetPointerTo(_vector2<float> const&, float, _vector2<float>&, float&);
    auto Init_internal(shared_str const&, CInifile const&, shared_str const&, char const*);
    auto IsRectVisible(_rect<float>);
    auto NeedShowPointer(_rect<float>);
    auto UpdateSpots();
};
