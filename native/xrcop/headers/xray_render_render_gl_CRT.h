// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class CRT {
public:
    auto create(char const*, unsigned int, unsigned int, _D3DFORMAT, unsigned int, unsigned int, _flags<unsigned int>);
    auto destroy();
    auto reset_begin();
    auto reset_end();
    auto resolve_into(xray::render::render_gl::CRT&) const;
    auto set_slice_read(int);
    auto set_slice_write(unsigned int, int);
    ~CRT();
};
} // namespace render_gl
} // namespace render
} // namespace xray
