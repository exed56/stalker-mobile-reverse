// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class UILoadingScreen {
public:
    auto Draw();
    auto Initialize();
    auto IsShown() const;
    auto SetLevelLogo(char const*);
    auto SetStageTip(char const*, char const*, char const*);
    auto SetStageTitle(char const*);
    auto Show(bool);
    UILoadingScreen();
    auto Update(int, int);
};
