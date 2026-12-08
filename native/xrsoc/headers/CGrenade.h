// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CGrenade {
public:
    auto Action(unsigned short, unsigned int);
    CGrenade();
    auto DeactivateItem();
    auto Destroy();
    auto DiscardState();
    auto DropGrenade();
    auto GetBriefInfo(II_BriefInfo&);
    auto Hit(SHit*);
    auto Load(char const*);
    auto NeedToDestroyObject() const;
    auto OnAnimationEnd(unsigned int);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_A_Independent();
    auto OnH_B_Independent(bool);
    auto PutNextToSlot();
    auto SendHiddenItem();
    auto State(unsigned int, unsigned int);
    auto Throw();
    auto TimePassedAfterIndependant() const;
    auto UpdateCL();
    auto UsedAI_Locations();
    auto Useful() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    ~CGrenade();
};
