// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCarLights {
public:
    CCarLights();
    auto Init(CCar*);
    auto IsLight(unsigned short);
    auto ParseDefinitions();
    auto SwitchHeadLights();
    auto TurnOffHeadLights();
    auto TurnOnHeadLights();
    auto Update();
    auto findLight(unsigned short, SCarLight*&);
    ~CCarLights();
};
