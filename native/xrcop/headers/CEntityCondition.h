// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CEntityCondition {
public:
    auto AddWound(float, ALife::EHitType, unsigned short);
    auto ApplyBooster(SBooster const&, shared_str const&);
    auto ApplyInfluence(SMedicineInfluenceValues const&, shared_str const&);
    auto BleedingSpeed() const;
    auto BleedingSpeedMask(unsigned int) const;
    CEntityCondition(CEntityAlive*);
    auto CanBeHarmed() const;
    auto ChangeBleeding(float);
    auto ChangeBleedingMask(float, unsigned int);
    auto ChangeCircumspection(float);
    auto ChangeEntityMorale(float);
    auto ChangeHealth(float);
    auto ChangePower(float);
    auto ChangePsyHealth(float);
    auto ChangeRadiation(float);
    auto ClearWounds();
    auto ConditionHit(SHit*);
    auto GetEntityMorale() const;
    auto GetHealthLost() const;
    auto GetMaxPower() const;
    auto GetPower() const;
    auto GetPsyHealth() const;
    auto GetRadiation() const;
    auto GetSatiety() const;
    auto GetWhoHitLastTimeID();
    auto HitOutfitEffect(float, ALife::EHitType, short, float, bool&);
    auto HitPowerEffect(float);
    auto IsLimping() const;
    auto LoadCondition(char const*);
    auto LoadTwoHitsDeathParams(char const*);
    auto SetMaxPower(float);
    auto SetPower(float);
    auto UpdateCondition();
    auto UpdateConditionTime();
    auto UpdateEntityMorale();
    auto UpdateHealth();
    auto UpdatePower();
    auto UpdatePsyHealth();
    auto UpdateRadiation();
    auto UpdateWounds();
    auto load(IReader&);
    auto reinit();
    auto remove_links(IGameObject const*);
    auto save(NET_Packet&);
    ~CEntityCondition();
};
