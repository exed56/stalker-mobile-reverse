// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CBlender_deffer_flat {
public:
    CBlender_deffer_flat();
    auto Compile(xray::render::render_gl::CBlender_Compile&);
    auto Load(IReader&, unsigned short);
    auto Save(IWriter&);
    ~CBlender_deffer_flat();
};
} // namespace render_gl
} // namespace render
} // namespace xray
