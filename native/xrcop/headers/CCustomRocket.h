// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCustomRocket {
public:
    CCustomRocket();
    auto Contact(_vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto ObjectContactCallback(bool&, bool, dContact&, SGameMtl*, SGameMtl*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto PhDataUpdate(float);
    auto PhTune(float);
    auto PlayContact();
    auto SetLaunchParams(Fmatrix const&, _vector3<float> const&, _vector3<float> const&);
    auto StartEngine();
    auto StartEngineParticles();
    auto StartFlyParticles();
    auto StartFlying();
    auto StartLights();
    auto StopEngine();
    auto StopEngineParticles();
    auto StopFlyParticles();
    auto StopFlying();
    auto StopLights();
    auto UpdateCL();
    auto UpdateEngine();
    auto UpdateEnginePh();
    auto UpdateLights();
    auto UpdateParticles();
    auto activate_physic_shell();
    auto create_physic_shell();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto reload(char const*);
    ~CCustomRocket();
};
