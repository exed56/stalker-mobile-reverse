// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class R_constant_table {
public:
    auto clear();
    auto equal(xray::render::render_gl::R_constant_table&);
    auto fatal(char const*);
    auto get(char const*, unsigned short) const;
    auto get(shared_str const&, unsigned short) const;
    auto merge(xray::render::render_gl::R_constant_table*);
    auto parse(void*, unsigned int);
    ~R_constant_table();
};
} // namespace render_gl
} // namespace render
} // namespace xray
