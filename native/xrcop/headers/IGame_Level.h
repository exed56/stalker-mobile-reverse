// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class IGame_Level {
public:
    auto DumpStatistics(IGameFont&, IPerformanceAlert*);
    IGame_Level();
    auto LL_CheckTextures();
    auto Load(unsigned int);
    auto OnFrame();
    auto OnRender();
    auto SetEntity(IGameObject*);
    auto SetViewEntity(IGameObject*);
    auto SoundEvent_Dispatch();
    auto SoundEvent_OnDestDestroy(Feel::Sound*);
    auto SoundEvent_Register(resptr_core<CSound, resptrcode_sound> const&, float);
    auto net_Stop();
    ~IGame_Level();
};
