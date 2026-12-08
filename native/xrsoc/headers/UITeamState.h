// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UITeamState {
public:
    auto AddPlayer(ClientID const&);
    auto CleanupInternal();
    auto Draw();
    auto GetFieldValue(shared_str const&) const;
    auto GetSummaryFrags() const;
    auto Init(CUIXml&, char const*, int);
    auto InitScrollPanels();
    auto ReStoreAllPlayers();
    auto RemovePlayer(ClientID const&);
    auto SetArtefactsCount(int, int);
    auto SortingLessFunction(CUIWindow*, CUIWindow*);
    UITeamState();
    UITeamState(ETeam, UITeamPanels*);
    auto Update();
    auto UpdatePlayer(ClientID const&);
    ~UITeamState();
};
