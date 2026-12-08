// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class dxUIShader {
public:
    auto Copy(IUIShader&);
    auto GetBaseTexture() const;
    auto GetBaseTextureResolution(_vector2<float>&);
    auto GetImGuiTextureId();
    auto create(char const*, char const*);
    auto destroy();
    auto operator==(IUIShader const&) const;
};
} // namespace render_gl
} // namespace render
} // namespace xray
