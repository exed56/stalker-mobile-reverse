// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CInventoryBox {
public:
    auto AddAvailableItems(std::__ndk1::vector<CInventoryItem*, xalloc<CInventoryItem*> >&) const;
    CInventoryBox();
    auto OnEvent(NET_Packet&, unsigned short);
    auto SE_update_status();
    auto UpdateCL();
    auto can_take() const;
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto set_can_take(bool);
    auto set_closed(bool, char const*);
    auto use(IGameObject*);
    ~CInventoryBox();
};
