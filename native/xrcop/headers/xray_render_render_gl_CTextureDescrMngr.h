// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CTextureDescrMngr {
public:
    auto GetBumpName(shared_str const&) const;
    auto GetDetailTexture(shared_str const&, char const*&, xray::render::render_gl::R_constant_setup*&) const;
    auto GetMaterial(shared_str const&) const;
    auto GetTextureUsage(shared_str const&, bool&, bool&) const;
    auto Load();
    auto LoadLTX(char const*, bool);
    auto LoadTHM(char const*, bool);
    auto UnLoad();
    auto UseSteepParallax(shared_str const&) const;
    ~CTextureDescrMngr();
};
} // namespace render_gl
} // namespace render
} // namespace xray
