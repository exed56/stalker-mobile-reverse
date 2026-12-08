// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIGameLog {
public:
    auto AddChatMessage(char const*, char const*);
    auto AddLogMessage(KillMessageStruct&);
    auto AddLogMessage(char const*);
    auto AddPdaMessage();
    CUIGameLog();
    auto SetTextAtrib(CGameFont*, unsigned int);
    auto Update();
};
