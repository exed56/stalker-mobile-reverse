// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class RELATION_REGISTRY {
public:
    auto Action(CEntityAlive*, CEntityAlive*, RELATION_REGISTRY::ERelationAction);
    auto ChangeCommunityGoodwill(int, unsigned short, int);
    auto ChangeGoodwill(unsigned short, unsigned short, int);
    auto ClearRelations(unsigned short);
    auto FightRegister(unsigned short, unsigned short, ALife::ERelationType, float);
    auto FindFight(unsigned short, bool);
    auto ForceSetCommunityGoodwill(int, unsigned short, int);
    auto ForceSetGoodwill(unsigned short, unsigned short, int);
    auto GetCommunityGoodwill(int, unsigned short) const;
    auto GetCommunityRelation(int, int) const;
    auto GetGoodwill(unsigned short, unsigned short) const;
    auto GetRankRelation(int, int) const;
    auto GetReputationRelation(int, int) const;
    auto GetSpotName(ALife::ERelationType&);
    RELATION_REGISTRY();
    auto SetCommunityGoodwill(int, unsigned short, int);
    auto SetCommunityRelation(int, int, int);
    auto SetGoodwill(unsigned short, unsigned short, int);
    auto UpdateFightRegister();
    auto clear_relation_registry();
    auto fight_registry();
    auto relation_registry();
    ~RELATION_REGISTRY();
};
