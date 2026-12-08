// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CBlender_Screen_SET {
public:
    CBlender_Screen_SET();
    auto Compile(xray::render::render_gl::CBlender_Compile&);
    auto CompileFixed(xray::render::render_gl::CBlender_Compile&);
    auto CompileProgrammed(xray::render::render_gl::CBlender_Compile&);
    auto Load(IReader&, unsigned short);
    auto Save(IWriter&);
    auto getComment();
};
} // namespace render_gl
} // namespace render
} // namespace xray
