// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace luabind {
namespace detail {
class function_object_impl<gamespy_gp {
public:
    auto account_manager* (CMainMenu::*)(), luabind::meta::type_list<gamespy_gp::account_manager*, CMainMenu&>, luabind::meta::type_list<> >::entry_point(lua_State*);
    auto login_manager* (CMainMenu::*)(), luabind::meta::type_list<gamespy_gp::login_manager*, CMainMenu&>, luabind::meta::type_list<> >::entry_point(lua_State*);
    auto profile const* (gamespy_gp::login_manager::*)() const, luabind::meta::type_list<gamespy_gp::profile const*, gamespy_gp::login_manager const&>, luabind::meta::type_list<> >::entry_point(lua_State*);
};
} // namespace detail
} // namespace luabind
