// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace gamespy_gp {
class login_manager {
public:
    auto delete_profile_obj();
    auto forgot_password(char const*);
    auto get_current_profile() const;
    auto get_email_from_registry();
    auto get_nick_from_registry();
    auto get_password_from_registry();
    auto get_remember_me_from_registry();
    auto login(char const*, char const*, char const*, mixed_delegate<void (gamespy_gp::profile const*, char const*), 1>);
    auto login_cb(void**, void*, void*);
    login_manager(CGameSpy_Full*);
    auto login_offline(char const*, mixed_delegate<void (gamespy_gp::profile const*, char const*), 1>);
    auto login_raw(parameters_tuple3<shared_str, shared_str, shared_str> const&, mixed_delegate<void (gamespy_gp::profile const*, char const*), 1>);
    auto logout();
    auto only_log_login(gamespy_gp::profile const*, char const*);
    auto reinit_connection_tasks();
    auto release_login(gamespy_gp::profile const*, char const*);
    auto save_email_to_registry(char const*);
    auto save_nick_to_registry(char const*);
    auto save_password_to_registry(char const*);
    auto save_remember_me_to_registry(bool);
    auto script_register(lua_State*);
    auto set_unique_nick(char const*, mixed_delegate<void (gamespy_gp::profile const*, char const*), 1>);
    auto set_unique_nick_raw(parameters_tuple1<shared_str> const&, mixed_delegate<void (gamespy_gp::profile const*, char const*), 1>);
    auto setunick_cb(void**, void*, void*);
    auto stop_login();
    auto stop_setting_unique_nick();
    auto wslogin_cb(GHTTPResult, WSLoginResponse*, void*);
    ~login_manager();
};
} // namespace gamespy_gp
