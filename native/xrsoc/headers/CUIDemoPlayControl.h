// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDemoPlayControl {
public:
    CUIDemoPlayControl();
    auto Init();
    auto InitAllPlayers();
    auto InitRewindTypeList();
    auto OnDecresaseSpeed(CUIWindow*, void*);
    auto OnIncreaseSpeed(CUIWindow*, void*);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnPlayPause(CUIWindow*, void*);
    auto OnRepeatRewind(CUIWindow*, void*);
    auto OnRestart(CUIWindow*, void*);
    auto OnRewindPlayerSelected(CUIWindow*, void*);
    auto OnRewindTypeSelected(CUIWindow*, void*);
    auto OnRewindUntil(CUIWindow*, void*);
    auto SendMessage(CUIWindow*, short, void*);
    auto StopRewind();
    auto UIStartRewind();
    auto UIStopRewindCb();
    auto Update();
    ~CUIDemoPlayControl();
};
