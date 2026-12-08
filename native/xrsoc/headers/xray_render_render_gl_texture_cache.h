// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class texture_cache {
public:
    auto exists(unsigned long);
    auto key(char const*, unsigned int, unsigned int, unsigned int);
    auto load(unsigned long, gli::texture&, unsigned int&, unsigned long&);
    auto peek(unsigned long, unsigned int&, unsigned int&, int&, int&);
    auto store(unsigned long, gli::texture const&, unsigned int, unsigned long);
};
} // namespace render_gl
} // namespace render
} // namespace xray
