// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTrade {
public:
    CTrade(CInventoryOwner*);
    auto CanTrade();
    auto GetItemPrice(CInventoryItem*, bool, bool);
    auto GetPartner();
    auto GetPartnerInventory();
    auto GetPartnerTrade();
    auto GetTradeInv(CTrade::SInventoryOwner);
    auto OnPerformTrade(unsigned int, unsigned int);
    auto RemovePartner();
    auto SetPartner(CEntity*);
    auto StartTrade();
    auto StartTradeEx(CInventoryOwner*);
    auto StopTrade();
    auto TradeCB(bool);
    auto TransferItem(CInventoryItem*, bool, bool);
    auto UpdateTrade();
    ~CTrade();
};
