// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_GP {
public:
    CGameSpy_GP();
    auto Connect(shared_str const&, shared_str const&, shared_str const&, void (*)(void**, void*, void*), void*);
    auto DeleteProfile(void (*)(void**, void*, void*), void*);
    auto Disconnect();
    auto GetLoginTicket(char*);
    auto GetUserNicks(shared_str const&, shared_str const&, void (*)(void**, void*, void*), void*);
    auto Init();
    auto NewUser(shared_str const&, shared_str const&, shared_str const&, shared_str const&, void (*)(void**, void*, void*), void*);
    auto OnGameSpyErrorCb(void**, void*, void*);
    auto ProfileSearch(shared_str const&, shared_str const&, shared_str const&, void (*)(void**, void*, void*), void*);
    auto SetUniqueNick(shared_str const&, void (*)(void**, void*, void*), void*);
    auto ShutDown();
    auto SuggestUNicks(shared_str const&, void (*)(void**, void*, void*), void*);
    auto Think();
    auto TryToTranslate(_GPResult const&);
    ~CGameSpy_GP();
};
