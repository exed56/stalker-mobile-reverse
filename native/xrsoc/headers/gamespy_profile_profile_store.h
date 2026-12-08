// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace gamespy_profile {
class profile_store {
public:
    auto get_awards() const;
    auto get_best_scores() const;
    auto load_current_profile(mixed_delegate<void (bool, char const*), 6>, mixed_delegate<void (bool, char const*), 6>);
    auto script_register(lua_State*);
    auto stop_loading();
};
} // namespace gamespy_profile
