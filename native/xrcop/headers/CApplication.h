// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CApplication {
public:
    CApplication(char const*, GameModule*, std::__ndk1::array<RendererModule*, 2ul> const&);
    auto HideSplash();
    auto InitializeDiscord();
    auto Run();
    auto ShowSplash(bool);
    auto SplashProc();
    auto UpdateDiscordStatus();
    ~CApplication();
};
