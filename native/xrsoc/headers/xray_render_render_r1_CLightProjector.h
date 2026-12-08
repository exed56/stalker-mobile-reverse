// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CLightProjector {
public:
    CLightProjector();
    auto OnAppActivate();
    auto calculate();
    auto invalidate();
    auto set_object(IRenderable*);
    auto setup(int);
    ~CLightProjector();
};
} // namespace render_r1
} // namespace render
} // namespace xray
