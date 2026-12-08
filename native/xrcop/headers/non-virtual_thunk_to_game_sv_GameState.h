// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to game_sv_GameState {
public:
    auto Create(shared_str&);
    auto IsPointFreezed(RPoint*);
    auto IsVotingEnabled();
    auto IsVotingEnabled(unsigned short);
    auto MapRotation_AddMap(char const*, char const*);
    auto MapRotation_ListMaps();
    auto OnDestroyObject(unsigned short);
    auto OnHit(unsigned short, unsigned short, NET_Packet&);
    auto OnPlayerConnect(ClientID);
    auto OnPlayerDisconnect(ClientID, char*, unsigned short);
    auto OnRender();
    auto OnRoundEnd();
    auto OnRoundStart();
    auto OnSwitchPhase(unsigned int, unsigned int);
    auto SaveMapList();
    auto SetPointFreezed(RPoint*);
    auto Update();
    auto add_restriction(NET_Packet&, unsigned short);
    auto assign_RP(CSE_Abstract*, game_PlayerState*);
    auto change_level(NET_Packet&, ClientID);
    auto get_alive_count(unsigned int);
    auto get_children(ClientID);
    auto get_client(unsigned short);
    auto get_eid(unsigned short);
    auto get_entity_from_eid(unsigned short);
    auto get_id(ClientID);
    auto get_id_2_eid(ClientID);
    auto get_name_id(ClientID);
    auto get_players_count();
    auto level_name(shared_str const&) const;
    auto load_game(NET_Packet&, ClientID);
    auto net_Export_GameTime(NET_Packet&);
    auto net_Export_State(NET_Packet&, ClientID);
    auto net_Export_Update(NET_Packet&, ClientID, ClientID);
    auto on_death(CSE_Abstract*, CSE_Abstract*);
    auto reload_game(NET_Packet&, ClientID);
    auto remove_all_restrictions(NET_Packet&, unsigned short);
    auto remove_restriction(NET_Packet&, unsigned short);
    auto save_game(NET_Packet&, ClientID);
    auto signal_Syncronize();
    auto switch_distance(NET_Packet&, ClientID);
    auto teleport_object(NET_Packet&, unsigned short);
    ~game_sv_GameState();
};
