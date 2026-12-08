// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHUDManager {
public:
    auto AddGrenade_ForMark(CGrenade*);
    CHUDManager();
    auto GetCurrentRayQuery();
    auto HitMarked(_vector3<float> const&);
    auto Load();
    auto OnConnected();
    auto OnDisconnected();
    auto OnEvent(CEvent*, unsigned long, unsigned long);
    auto OnFrame();
    auto OnUIReset();
    auto RenderActiveItemUI();
    auto RenderActiveItemUIQuery();
    auto RenderUI();
    auto Render_First(unsigned int);
    auto Render_Last(unsigned int);
    auto SetCrosshairDisp(float, float);
    auto SetGrenadeMarkType(char const*);
    auto SetHitmarkType(char const*);
    auto ShowCrosshair(bool);
    auto Update_GrenadeView(_vector3<float>&);
    auto net_Relcase(IGameObject*);
    ~CHUDManager();
};
