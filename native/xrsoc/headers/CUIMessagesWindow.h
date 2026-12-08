// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMessagesWindow {
public:
    auto AddChatMessage(shared_str const&, shared_str const&) const;
    auto AddIconedPdaMessage(GAME_NEWS_DATA const*);
    auto AddLogMessage(KillMessageStruct&) const;
    auto AddLogMessage(shared_str const&) const;
    CUIMessagesWindow();
    auto Init(float, float, float, float);
    auto PendingMode(bool);
    auto Show(bool);
};
