// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIStatsPlayerList {
public:
    auto AddField(char const*, float);
    auto AddWindow(CUIWindow*, bool);
    CUIStatsPlayerList();
    auto GetHeader();
    auto GetST_entry(char const*);
    auto GetTeamHeader();
    auto Init(CUIXml&, char const*);
    auto InitHeader(CUIXml&, char const*);
    auto InitTeamHeader(CUIXml&, char const*);
    auto RecalcSize();
    auto SetSpectator(bool);
    auto SetTeam(int);
    auto ShowHeader(bool);
    auto Update();
    ~CUIStatsPlayerList();
};
