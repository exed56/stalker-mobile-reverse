// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class light {
public:
    auto get_LOD() const;
    auto get_homdata();
    light();
    auto set_active(bool);
    auto set_cone(float);
    auto set_position(_vector3<float> const&);
    auto set_range(float);
    auto set_rotation(_vector3<float> const&, _vector3<float> const&);
    auto set_texture(char const*);
    auto spatial_move();
    auto spatial_sector_point();
    ~light();
};
} // namespace render_r1
} // namespace render
} // namespace xray
