// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class demo_info {
public:
    demo_info();
    auto get_author_name() const;
    auto get_game_score() const;
    auto get_game_type() const;
    auto get_map_name() const;
    auto get_map_version() const;
    auto get_player(unsigned int) const;
    auto get_players_count() const;
    auto load_from_game();
    auto read_from_file(CStreamReader*);
    auto script_register(lua_State*);
    auto sort_players(bool (*)(demo_player_info const*, demo_player_info const*));
    auto write_to_file(IWriter*) const;
    ~demo_info();
};
