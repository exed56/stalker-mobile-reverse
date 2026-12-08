// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class Player_Statistic {
public:
    auto FindPlayersWeapon(char const*);
    Player_Statistic(char const*);
    auto Write(__sFILE*);
    auto WriteLtx(CInifile&, char const*);
    auto create_bone_table(bone_table&);
    auto create_victims_table(victims_table&);
    auto net_load(NET_Packet*);
    auto net_save(NET_Packet*);
    ~Player_Statistic();
};
