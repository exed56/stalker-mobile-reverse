// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class demo_player_info {
public:
    demo_player_info();
    auto get_artefacts() const;
    auto get_deaths() const;
    auto get_frags() const;
    auto get_name() const;
    auto get_rank() const;
    auto get_spots() const;
    auto get_team() const;
    auto load_from_player(game_PlayerState*);
    auto read_from_file(CStreamReader*);
    auto script_register(lua_State*);
    auto write_to_file(IWriter*) const;
    ~demo_player_info();
};
