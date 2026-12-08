// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIStaticItem {
public:
    CUIStaticItem();
    auto CreateShader(char const*, char const*);
    auto Init(char const*, char const*, float, float);
    auto Render();
    auto Render(float);
    auto RenderInternal(_vector2<float> const&);
    auto RenderInternal(float);
    auto ResetHeadingPivot();
    auto SetHeadingPivot(_vector2<float> const&, _vector2<float> const&, bool);
};
