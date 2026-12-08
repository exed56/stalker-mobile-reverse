// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class dxUIRender {
public:
    auto CacheSetCullMode(IUIRender::CullMode);
    auto CacheSetXformWorld(Fmatrix const&);
    auto CreateUIGeom();
    auto DestroyUIGeom();
    auto FlushPrimitive();
    auto PushPoint(float, float, float, unsigned int, float, float);
    auto SetAlphaRef(int);
    auto SetScissor(_rect<int>*);
    auto SetShader(IUIShader&);
    auto StartPrimitive(unsigned int, IUIRender::ePrimitiveType, IUIRender::ePointType);
    auto UpdateShaderName(char const*, char const*);
};
} // namespace render_r1
} // namespace render
} // namespace xray
