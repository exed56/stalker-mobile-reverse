// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCustomOutfit {
public:
    auto AddBonesProtection(char const*);
    auto ApplySkinModel(CActor*, bool, bool);
    auto BonePassBullet(int);
    CCustomOutfit();
    auto GetBoneArmor(short) const;
    auto GetDefHitTypeProtection(ALife::EHitType) const;
    auto GetHitTypeProtection(ALife::EHitType, short) const;
    auto GetPowerLoss() const;
    auto Hit(float, ALife::EHitType);
    auto HitThroughArmor(float, short, float, bool&, ALife::EHitType);
    auto Load(char const*);
    auto OnH_A_Chield();
    auto OnMoveToRuck(SInvItemPlace const&);
    auto OnMoveToSlot(SInvItemPlace const&);
    auto ReloadBonesProtection();
    auto ef_equipment_type() const;
    auto get_artefact_count() const;
    auto install_upgrade_impl(char const*, bool);
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto ns_upgrade_key(char const*, char, char const*, char const*);
    auto script_register(lua_State*);
};
