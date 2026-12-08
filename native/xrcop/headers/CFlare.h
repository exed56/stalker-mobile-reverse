// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CFlare {
public:
    auto ActivateFlare();
    auto DropFlare();
    auto FirePoint(_vector3<float>&);
    auto IsFlareActive();
    auto Load(char const*);
    auto OnAnimationEnd(unsigned int);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto ParticlesMatrix(Fmatrix&);
    auto SwitchOff();
    auto SwitchOn();
    auto UpdateCL();
    auto UpdateXForm();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
};
