// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class class_base {
public:
    auto add_base(luabind::type_id const&, void* (*)(void*));
    auto add_cast(unsigned long, unsigned long, void* (*)(void*));
    auto add_default_member(luabind::detail::registration*);
    auto add_inner_scope(luabind::scope&);
    auto add_member(luabind::detail::registration*);
    auto add_static_constant(char const*, int);
    class_base(char const*);
    auto init(luabind::type_id const&, unsigned long, luabind::type_id const&, unsigned long);
    auto name() const;
};
} // namespace detail
} // namespace luabind
