// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CCharacterInfo {
public:
    auto ActorDialogs() const;
    auto Bio() const;
    auto IconName() const;
    auto Init(CSE_ALifeTraderAbstract*);
    auto InitSpecificCharacter(shared_str);
    auto InitXmlIdToIndex();
    auto Load(shared_str);
    auto Name() const;
    auto Profile() const;
    auto SetCommunity(int);
    auto SetRank(int);
    auto SetReputation(int);
    auto StartDialog() const;
    auto load(IReader&);
    auto load_shared(char const*);
    auto save(NET_Packet&);
};
