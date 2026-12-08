// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace xray {
namespace render {
namespace render_gl {
class R_occlusion {
public:
    auto occq_begin(unsigned int&);
    auto occq_create(unsigned int);
    auto occq_destroy();
    auto occq_drop(unsigned int&);
    auto occq_end(unsigned int&);
    auto occq_get(unsigned int&);
    auto occq_release(unsigned int&);
    auto occq_try_get(unsigned int&, unsigned int&);
    ~R_occlusion();
};
} // namespace render_gl
} // namespace render
} // namespace xray
