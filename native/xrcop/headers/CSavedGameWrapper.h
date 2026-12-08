// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSavedGameWrapper {
public:
    CSavedGameWrapper(char const*);
    auto actor_health() const;
    auto has_metadata() const;
    auto level_id() const;
    auto level_name() const;
    auto read_saved_game(IReader&, std::__ndk1::vector<unsigned char, xalloc<unsigned char> >&);
    auto saved_game_exist(char const*);
    auto saved_game_full_name(char const*, char (&) [8192], char const*);
    auto script_register(lua_State*);
    auto spawn_matches(IReader&);
    auto valid_saved_game(IReader&);
    auto valid_saved_game(char const*);
};
