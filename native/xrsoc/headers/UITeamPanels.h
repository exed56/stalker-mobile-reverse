// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UITeamPanels {
public:
    auto AddPlayer(ClientID const&);
    auto Init(char const*, char const*);
    auto InitAllFrames(shared_str const&);
    auto InitAllTeams(shared_str const&);
    auto NeedUpdatePanels();
    auto NeedUpdatePlayers();
    auto RemovePlayer(ClientID const&);
    auto SetArtefactsCount(int, int);
    UITeamPanels();
    auto Update();
    auto UpdateExistingPlayers();
    auto UpdatePanels();
    auto UpdatePlayer(ClientID const&);
    ~UITeamPanels();
};
