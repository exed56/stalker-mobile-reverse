// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPda {
public:
    auto ActivePDAContactOwners(std::__ndk1::vector<CInventoryOwner*, xalloc<CInventoryOwner*> >&);
    auto ActivePDAContacts(std::__ndk1::vector<CPda*, xalloc<CPda*> >&);
    CPda();
    auto GetOriginalOwner();
    auto GetOwnerObject();
    auto GetPdaFromOwner(IGameObject*);
    auto Load(char const*);
    auto OnH_A_Chield();
    auto OnH_B_Independent(bool);
    auto PlayScriptFunction();
    auto UpdateActiveContacts();
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto load(IReader&);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    ~CPda();
};
