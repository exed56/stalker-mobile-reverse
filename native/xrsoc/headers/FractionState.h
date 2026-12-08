// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class FractionState {
public:
    FractionState();
    FractionState(shared_str const&);
    auto get_actor_goodwill() const;
    auto get_fraction_id() const;
    auto get_icon() const;
    auto get_icon_big() const;
    auto get_location() const;
    auto get_name() const;
    auto get_target() const;
    auto get_target_desc() const;
    auto script_register(lua_State*);
    auto set_actor_goodwill(int);
    auto set_fraction_id(char const*);
    auto set_icon(char const*);
    auto set_icon_big(char const*);
    auto set_location(char const*);
    auto set_name(char const*);
    auto set_target(char const*);
    auto set_target_desc(char const*);
    auto update_info();
    ~FractionState();
};
