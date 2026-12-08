// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class STextureList {
public:
    auto clear();
    auto create_texture(unsigned int, char const*, bool);
    auto find_texture_stage(shared_str const&, bool) const;
    ~STextureList();
};
} // namespace render_r1
} // namespace render
} // namespace xray
