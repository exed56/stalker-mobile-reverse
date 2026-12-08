// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class CBlender_LmEbB {
public:
    CBlender_LmEbB();
    auto Compile(xray::render::render_r1::CBlender_Compile&);
    auto CompileFFP(xray::render::render_r1::CBlender_Compile&) const;
    auto CompileProgrammable(xray::render::render_r1::CBlender_Compile&) const;
    auto Load(IReader&, unsigned short);
    auto Save(IWriter&);
    auto canBeLMAPped();
    auto compile_2(xray::render::render_r1::CBlender_Compile&) const;
    auto compile_3(xray::render::render_r1::CBlender_Compile&) const;
    auto compile_ED(xray::render::render_r1::CBlender_Compile&) const;
    auto compile_L(xray::render::render_r1::CBlender_Compile&) const;
    auto getComment();
};
} // namespace render_r1
} // namespace render
} // namespace xray
