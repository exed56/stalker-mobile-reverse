// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class dxLensFlareRender {
public:
    auto Copy(ILensFlareRender&);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto Render(CLensFlare&, int, int, int);
};
} // namespace render_gl
} // namespace render
} // namespace xray
