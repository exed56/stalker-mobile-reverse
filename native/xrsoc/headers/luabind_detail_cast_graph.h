// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class cast_graph {
public:
    auto cast(void*, unsigned long, unsigned long, unsigned long, void const*) const;
    cast_graph();
    auto insert(unsigned long, unsigned long, void* (*)(void*));
    ~cast_graph();
};
} // namespace detail
} // namespace luabind
