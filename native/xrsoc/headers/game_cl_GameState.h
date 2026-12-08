// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_cl_GameState {
public:
    auto GetClientIDByOrderID(unsigned int);
    auto GetPlayerByGameID(unsigned int);
    auto GetPlayerByOrderID(unsigned int);
    auto GetPlayersCount() const;
    auto OnConnected();
    auto OnGameMessage(NET_Packet&);
    auto OnKeyboardPress(int);
    auto OnKeyboardRelease(int);
    auto OnSwitchPhase(unsigned int, unsigned int);
    auto SendPickUpEvent(unsigned short, unsigned short);
    auto StartStopMenu(CUIDialogWnd*, bool);
    auto TranslateGameMessage(unsigned int, NET_Packet&);
    game_cl_GameState();
    auto lookat_player();
    auto net_import_GameTime(NET_Packet&);
    auto net_import_state(NET_Packet&);
    auto net_import_update(NET_Packet&);
    auto net_signal(NET_Packet&);
    auto set_type_name(char const*);
    auto shedule_Update(unsigned int);
    auto sv_EventSend(NET_Packet&);
    auto sv_GameEventGen(NET_Packet&);
    auto u_EventGen(NET_Packet&, unsigned short, unsigned short);
    auto u_EventSend(NET_Packet&);
    ~game_cl_GameState();
};
