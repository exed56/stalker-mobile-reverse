// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGameDM {
public:
    CUIGameDM();
    auto ChangeTotalMoneyIndicator(char const*);
    auto DisplayMoneyBonus(KillMessageStruct*);
    auto DisplayMoneyChange(char const*);
    auto Init(int);
    auto OnFrame();
    auto Render();
    auto SetClGame(game_cl_GameState*);
    auto SetDemoPlayCaption(char const*);
    auto SetForceRespawnTimeCaption(char const*);
    auto SetFraglimit(int, int);
    auto SetPressBuyMsgCaption(char const*);
    auto SetPressJumpMsgCaption(char const*);
    auto SetRank(short, unsigned char);
    auto SetRoundResultCaption(char const*);
    auto SetSpectatorMsgCaption(char const*);
    auto SetSpectrModeMsgCaption(char const*);
    auto SetTimeMsgCaption(char const*);
    auto SetVoteMessage(char const*);
    auto SetVoteTimeResultMsg(char const*);
    auto SetWarmUpCaption(char const*);
    auto ShowFragList(bool);
    auto ShowPlayersList(bool);
    auto UnLoad();
    auto UpdateTeamPanels();
    ~CUIGameDM();
};
