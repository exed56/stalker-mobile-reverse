// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class cdkey_ban_list {
public:
    auto ban_player(xrClientData const*, int, xrClientData const*);
    auto ban_player_ll(char const*, int, xrClientData const*);
    cdkey_ban_list();
    auto erase_expired_ban_items();
    auto is_player_banned(char const*, shared_str&);
    auto load();
    auto print_ban_list(char const*);
    auto save();
    auto unban_player_by_index(unsigned long);
    ~cdkey_ban_list();
};
