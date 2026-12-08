// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CTexture {
public:
    CTexture();
    auto Load();
    auto PostLoad();
    auto Preload();
    auto Unload();
    auto apply_avi(xray::render::render_gl::CBackend&, unsigned int) const;
    auto apply_load(xray::render::render_gl::CBackend&, unsigned int);
    auto apply_normal(xray::render::render_gl::CBackend&, unsigned int) const;
    auto apply_seq(xray::render::render_gl::CBackend&, unsigned int);
    auto apply_theora(xray::render::render_gl::CBackend&, unsigned int);
    auto desc_update();
    auto ns_load_file(char const*);
    auto surface_get() const;
    auto surface_set(unsigned int, unsigned int, int, int);
    auto video_IsPlaying() const;
    auto video_Pause(int) const;
    auto video_Play(int, unsigned int);
    auto video_Stop() const;
    ~CTexture();
};
} // namespace render_gl
} // namespace render
} // namespace xray
