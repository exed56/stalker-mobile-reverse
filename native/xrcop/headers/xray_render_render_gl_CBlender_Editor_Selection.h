// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CBlender_Editor_Selection {
public:
    CBlender_Editor_Selection();
    auto Compile(xray::render::render_gl::CBlender_Compile&);
    auto CompileForEditor(xray::render::render_gl::CBlender_Compile&);
    auto Load(IReader&, unsigned short);
    auto Save(IWriter&);
    auto canBeLMAPped();
    auto getComment();
};
} // namespace render_gl
} // namespace render
} // namespace xray
