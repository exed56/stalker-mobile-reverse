// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEatableItem {
public:
    CEatableItem();
    auto CanDelete() const;
    auto Load(char const*);
    auto OnH_A_Independent();
    auto OnH_B_Independent(bool);
    auto SetRemainingUses(unsigned char);
    auto UseBy(CEntityAlive*);
    auto Useful() const;
    auto Weight() const;
    auto _construct();
    auto load(IReader&);
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    ~CEatableItem();
};
