// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class dxEnvDescriptorRender {
public:
    auto Copy(IEnvDescriptorRender&);
    auto OnDeviceCreate(CEnvDescriptor&);
    auto OnDeviceDestroy();
    auto OnPrepare(CEnvDescriptor&);
    auto OnUnload();
};
} // namespace render_gl
} // namespace render
} // namespace xray
