// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CROS_impl {
public:
    CROS_impl();
    auto add(xray::render::render_gl::light*);
    auto calc_sky_hemi_value(_vector3<float>&, IGameObject*);
    auto calc_sun_value(_vector3<float>&, IGameObject*);
    auto prepare_lights(_vector3<float>&, IRenderable*);
    auto smart_update(IRenderable*);
    auto update(IRenderable*);
    auto update_smooth(IRenderable*);
};
} // namespace render_gl
} // namespace render
} // namespace xray
