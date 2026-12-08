// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGameSpy_HTTP {
public:
    CGameSpy_HTTP();
    auto CleanUp();
    auto DownloadFile(char const*, char const*, fastdelegate::FastDelegate<void (bool)>&, fastdelegate::FastDelegate<void (unsigned long, unsigned long)>&);
    auto StartUp();
    auto StopDownload();
    auto Think();
    ~CGameSpy_HTTP();
};
