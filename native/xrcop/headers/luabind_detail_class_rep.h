// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class class_rep {
public:
    auto add_base_class(luabind::detail::class_rep::base_info const&);
    auto allocate(lua_State*) const;
    auto cache_operators(lua_State*);
    class_rep(lua_State*, char const*);
    class_rep(luabind::type_id const&, char const*, lua_State*);
    auto constructor_dispatcher(lua_State*);
    auto has_operator_in_lua(lua_State*, int);
    auto lua_settable_dispatcher(lua_State*);
    auto shared_init(lua_State*);
    auto static_class_gettable(lua_State*);
    auto super_callback(lua_State*);
    ~class_rep();
};
} // namespace detail
} // namespace luabind
