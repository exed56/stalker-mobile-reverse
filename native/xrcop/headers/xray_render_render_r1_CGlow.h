// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CGlow {
public:
    CGlow();
    auto get_active();
    auto set_active(bool);
    auto set_color(Fcolor const&);
    auto set_color(float, float, float);
    auto set_direction(_vector3<float> const&);
    auto set_position(_vector3<float> const&);
    auto set_radius(float);
    auto set_texture(char const*);
    auto spatial_move();
    ~CGlow();
};
} // namespace render_r1
} // namespace render
} // namespace xray
