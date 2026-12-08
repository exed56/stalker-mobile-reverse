// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_Single {
public:
    auto Create(shared_str&);
    auto OnCreate(unsigned short);
    auto OnDetach(unsigned short, unsigned short);
    auto OnTouch(unsigned short, unsigned short, int);
    auto Update();
    auto add_restriction(NET_Packet&, unsigned short);
    auto change_level(NET_Packet&, ClientID);
    auto level_name(shared_str const&) const;
    auto load_game(NET_Packet&, ClientID);
    auto on_death(CSE_Abstract*, CSE_Abstract*);
    auto reload_game(NET_Packet&, ClientID);
    auto remove_all_restrictions(NET_Packet&, unsigned short);
    auto remove_restriction(NET_Packet&, unsigned short);
    auto save_game(NET_Packet&, ClientID);
    auto sls_default();
    auto switch_distance(NET_Packet&, ClientID);
    auto teleport_object(NET_Packet&, unsigned short);
    ~game_sv_Single();
};
