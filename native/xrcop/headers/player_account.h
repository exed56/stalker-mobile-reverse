// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class player_account {
public:
    auto load_account();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    player_account();
    auto set_player_name(char const*);
    auto skip_Import(NET_Packet&);
};
