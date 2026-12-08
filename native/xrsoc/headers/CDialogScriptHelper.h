// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CDialogScriptHelper {
public:
    auto Action(CGameObject const*, CGameObject const*, char const*, char const*) const;
    auto Action(CGameObject const*, char const*, char const*) const;
    auto AddAction(char const*);
    auto AddDisableInfo(char const*);
    auto AddDontHasInfo(char const*);
    auto AddGiveInfo(char const*);
    auto AddHasInfo(char const*);
    auto AddPrecondition(char const*);
    auto CheckInfo(CInventoryOwner const*) const;
    auto GetScriptText(char const*, CGameObject const*, CGameObject const*, char const*, char const*);
    auto Load(CUIXml*, TiXmlNode*);
    auto Precondition(CGameObject const*, CGameObject const*, char const*, char const*, char const*) const;
    auto Precondition(CGameObject const*, char const*, char const*) const;
    auto SetScriptText(char const*);
    auto TransferInfo(CInventoryOwner const*) const;
    auto script_register(lua_State*);
};
