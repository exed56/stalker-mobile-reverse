// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CGrenade {
public:
    auto Action(unsigned short, unsigned int);
    auto DeactivateItem();
    auto Hit(SHit*);
    auto Load(char const*);
    auto NeedToDestroyObject() const;
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Independent(bool);
    auto SendHiddenItem();
    auto UpdateCL();
    auto UsedAI_Locations();
    auto Useful() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    ~CGrenade();
};
