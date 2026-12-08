// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UIPlayerItem {
public:
    auto GetPlayerCheckPoints() const;
    auto Init(CUIXml&, char const*, int);
    auto InitIconParams(CUIXml&);
    auto InitTextParams(CUIXml&);
    UIPlayerItem();
    UIPlayerItem(ETeam, ClientID const&, UITeamState*, UITeamPanels*);
    auto Update();
};
