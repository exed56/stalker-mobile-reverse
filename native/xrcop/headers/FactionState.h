// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class FactionState {
public:
    FactionState();
    FactionState(shared_str const&);
    auto ResetStates();
    auto get_actor_goodwill() const;
    auto get_faction_id() const;
    auto get_icon() const;
    auto get_icon_big() const;
    auto get_location() const;
    auto get_name() const;
    auto get_target() const;
    auto get_target_desc() const;
    auto get_war_state1() const;
    auto get_war_state2() const;
    auto get_war_state3() const;
    auto get_war_state4() const;
    auto get_war_state5() const;
    auto get_war_state_hint1() const;
    auto get_war_state_hint2() const;
    auto get_war_state_hint3() const;
    auto get_war_state_hint4() const;
    auto get_war_state_hint5() const;
    auto script_register(lua_State*);
    auto set_actor_goodwill(int);
    auto set_faction_id(char const*);
    auto set_icon(char const*);
    auto set_icon_big(char const*);
    auto set_location(char const*);
    auto set_name(char const*);
    auto set_target(char const*);
    auto set_target_desc(char const*);
    auto set_war_state1(char const*);
    auto set_war_state2(char const*);
    auto set_war_state3(char const*);
    auto set_war_state4(char const*);
    auto set_war_state5(char const*);
    auto set_war_state_hint1(char const*);
    auto set_war_state_hint2(char const*);
    auto set_war_state_hint3(char const*);
    auto set_war_state_hint4(char const*);
    auto set_war_state_hint5(char const*);
    auto update_info();
    ~FactionState();
};
