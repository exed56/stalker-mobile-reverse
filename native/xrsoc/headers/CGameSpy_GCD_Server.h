// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_GCD_Server {
public:
    auto AuthUser(int, unsigned int, char*, char*, fastdelegate::FastDelegate<void (int, int, char*)>&, fastdelegate::FastDelegate<void (int, int, char*)>&);
    auto CreateRandomChallenge(char*, int);
    auto DisconnectUser(int);
    auto GetKeyHash(int);
    auto Init();
    auto ReAuthUser(int, int, char*);
    auto ShutDown();
    auto Think();
};
