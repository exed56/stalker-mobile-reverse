// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CLightR_Manager {
public:
    CLightR_Manager();
    auto add(xray::render::render_r1::light*);
    auto render(unsigned int);
    auto render_ffp();
    auto render_ffp_light(xray::render::render_r1::light const&);
    auto render_point(unsigned int);
    auto render_spot(unsigned int);
    ~CLightR_Manager();
};
} // namespace render_r1
} // namespace render
} // namespace xray
