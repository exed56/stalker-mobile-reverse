// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class light {
public:
    auto Export(xray::render::render_gl::light_Package&);
    auto get_LOD() const;
    auto get_homdata();
    auto gi_generate();
    light();
    auto set_active(bool);
    auto set_attenuation_params(float, float, float, float);
    auto set_cone(float);
    auto set_position(_vector3<float> const&);
    auto set_range(float);
    auto set_rotation(_vector3<float> const&, _vector3<float> const&);
    auto set_texture(char const*);
    auto spatial_move();
    auto spatial_sector_point();
    auto vis_prepare(xray::render::render_gl::CBackend&);
    auto vis_update();
    auto xform_calc();
    ~light();
};
} // namespace render_gl
} // namespace render
} // namespace xray
