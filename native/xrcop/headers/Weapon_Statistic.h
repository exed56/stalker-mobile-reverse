// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Weapon_Statistic {
public:
    auto FindHit(unsigned int, std::__ndk1::__wrap_iter<HitData*>&);
    Weapon_Statistic(char const*);
    auto Write(__sFILE*);
    auto WriteLtx(CInifile&, char const*);
    auto add_hit(HitData const&);
    auto net_load(NET_Packet*, victims_table const&, bone_table const&);
    auto net_save(NET_Packet*, victims_table const&, bone_table const&);
    ~Weapon_Statistic();
};
