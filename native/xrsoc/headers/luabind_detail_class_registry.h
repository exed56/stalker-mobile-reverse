// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class class_registry {
public:
    auto add_class(luabind::type_id const&, luabind::detail::class_rep*);
    class_registry(lua_State*);
    auto find_class(luabind::type_id const&) const;
    auto get_registry(lua_State*);
    ~class_registry();
};
} // namespace detail
} // namespace luabind
