// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponAmmo {
public:
    auto Cost() const;
    auto Get(CCartridge&);
    auto Load(char const*);
    auto OnH_B_Chield();
    auto OnH_B_Independent(bool);
    auto UpdateCL();
    auto Useful() const;
    auto Weight() const;
    auto can_make_killing(CInventory const*) const;
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto renderable_Render(unsigned int, IRenderable*);
};
