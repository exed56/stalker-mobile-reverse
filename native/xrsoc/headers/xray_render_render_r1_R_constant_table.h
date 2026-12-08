// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_r1 {
class R_constant_table {
public:
    auto clear();
    auto equal(xray::render::render_r1::R_constant_table&);
    auto fatal(char const*);
    auto get(char const*, unsigned short) const;
    auto get(shared_str const&, unsigned short) const;
    auto merge(xray::render::render_r1::R_constant_table*);
    auto parse(void*, unsigned int);
    ~R_constant_table();
};
} // namespace render_r1
} // namespace render
} // namespace xray
