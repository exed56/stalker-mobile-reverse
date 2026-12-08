// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class dxEnvironmentRender {
public:
    auto Clear();
    auto Copy(IEnvironmentRender&);
    auto OnDeviceCreate();
    auto OnDeviceDestroy();
    auto RenderClouds(CEnvironment&);
    auto RenderSky(CEnvironment&);
    dxEnvironmentRender();
    auto lerp(CEnvDescriptorMixer&, IEnvDescriptorRender*, IEnvDescriptorRender*);
    auto particles_systems_library();
};
} // namespace render_gl
} // namespace render
} // namespace xray
