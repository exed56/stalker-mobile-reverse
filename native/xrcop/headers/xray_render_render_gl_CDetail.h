// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CDetail {
public:
    auto Load(IReader*);
    auto Unload();
    auto transfer(Fmatrix&, xray::render::render_gl::IRender_DetailModel::fvfVertexOut*, unsigned int, unsigned short*, unsigned int);
    auto transfer(Fmatrix&, xray::render::render_gl::IRender_DetailModel::fvfVertexOut*, unsigned int, unsigned short*, unsigned int, float, float);
    auto transfer_indices(unsigned short*, unsigned int);
    ~CDetail();
};
} // namespace render_gl
} // namespace render
} // namespace xray
