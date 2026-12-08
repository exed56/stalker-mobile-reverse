// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace gamespy_gp {
class account_manager {
public:
    account_manager(CGameSpy_GP*);
    auto create_profile(char const*, char const*, char const*, char const*, mixed_delegate<void (bool, char const*), 2>);
    auto delete_profile(mixed_delegate<void (bool, char const*), 2>);
    auto delete_profile_cb(void**, void*, void*);
    auto get_account_profiles(char const*, char const*, mixed_delegate<void (unsigned int, char const*), 4>);
    auto get_account_profiles_raw(parameters_tuple2<shared_str, shared_str> const&, mixed_delegate<void (unsigned int, char const*), 4>);
    auto get_found_profiles() const;
    auto get_suggested_unicks() const;
    auto get_verify_error_descr() const;
    auto is_email_searching_active() const;
    auto is_get_account_profiles_active() const;
    auto is_suggest_unique_nicks_active() const;
    auto new_user_cb(void**, void*, void*);
    auto only_log_creation_cb(bool, char const*);
    auto only_log_found_email(bool, char const*);
    auto only_log_profdel_cb(bool, char const*);
    auto only_log_profiles(unsigned int, char const*);
    auto only_log_suggestions(unsigned int, char const*);
    auto reinit_email_searching();
    auto reinit_get_account_profiles();
    auto reinit_suggest_unique_nicks();
    auto release_account_profiles(unsigned int, char const*);
    auto release_found_email(bool, char const*);
    auto release_suggest_uniqie_nicks(unsigned int, char const*);
    auto script_register(lua_State*);
    auto search_for_email(char const*, mixed_delegate<void (bool, char const*), 5>);
    auto search_for_email_raw(parameters_tuple1<shared_str> const&, mixed_delegate<void (bool, char const*), 5>);
    auto search_profile_cb(void**, void*, void*);
    auto stop_fetching_account_profiles();
    auto stop_searching_email();
    auto stop_suggest_unique_nicks();
    auto suggest_unique_nicks(char const*, mixed_delegate<void (unsigned int, char const*), 3>);
    auto suggest_unique_nicks_raw(parameters_tuple1<shared_str> const&, mixed_delegate<void (unsigned int, char const*), 3>);
    auto unicks_suggestion_cb(void**, void*, void*);
    auto user_nicks_cb(void**, void*, void*);
    auto verify_email(char const*);
    auto verify_nick(char const*);
    auto verify_password(char const*);
    auto verify_unique_nick(char const*);
    ~account_manager();
};
} // namespace gamespy_gp
