// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTAGameClCaptionsManager {
public:
    CTAGameClCaptionsManager();
    auto CanCallBuy(bool);
    auto CanCallBuySpawn(bool);
    auto CanSpawn(bool);
    auto ConvertTime2String(char (&) [64], unsigned int);
    auto Init(game_cl_CaptureTheArtefact*, CUIGameCTA*);
    auto ResetCaptions();
    auto SetTimeLimit(unsigned int, unsigned int);
    auto SetWarmupTime(unsigned int, unsigned int);
    auto SetWinnerTeam(ETeam);
    auto ShowCaptions();
    auto ShowInProgressCaptions();
    auto ShowPendingCaptions();
    auto ShowScoreCaptions();
    ~CTAGameClCaptionsManager();
};
