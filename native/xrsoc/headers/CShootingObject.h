// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CShootingObject {
public:
    CShootingObject();
    auto DumpActiveParams(shared_str const&, CInifile&) const;
    auto FireBullet(_vector3<float> const&, _vector3<float> const&, float, CCartridge const&, unsigned short, unsigned short, bool, int);
    auto FireEnd();
    auto FireStart();
    auto Light_Create();
    auto Light_Destroy();
    auto Light_Render(_vector3<float> const&);
    auto Light_Start();
    auto Load(char const*);
    auto LoadFireParams(char const*);
    auto LoadFlameParticles(char const*, char const*);
    auto LoadLights(char const*, char const*);
    auto LoadShellParticles(char const*, char const*);
    auto OnShellDrop(_vector3<float> const&, _vector3<float> const&);
    auto RenderLight();
    auto SendHitAllowed(IGameObject*);
    auto StartFlameParticles();
    auto StartParticles(CParticlesObject*&, char const*, _vector3<float> const&, _vector3<float> const&, bool);
    auto StartShotParticles();
    auto StartSmokeParticles(_vector3<float> const&, _vector3<float> const&);
    auto StopFlameParticles();
    auto StopLight();
    auto StopParticles(CParticlesObject*&);
    auto UpdateFlameParticles();
    auto UpdateLight();
    auto UpdateParticles(CParticlesObject*&, _vector3<float> const&, _vector3<float> const&);
    auto reinit();
    ~CShootingObject();
};
