// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace CCar {
class SCarSound {
public:
    auto Destroy();
    auto Drive();
    auto Init();
    SCarSound(CCar*);
    auto SetSoundPosition(resptr_core<CSound, resptrcode_sound>&);
    auto Stall();
    auto Start();
    auto Stop();
    auto SwitchOff();
    auto SwitchOn();
    auto SwitchState(CCar::SCarSound::ESoundState);
    auto TransmissionSwitch();
    auto Update();
    auto UpdateDrive();
    auto UpdateStalling();
    auto UpdateStarting();
    auto UpdateStoping();
    ~SCarSound();
};
} // namespace CCar
