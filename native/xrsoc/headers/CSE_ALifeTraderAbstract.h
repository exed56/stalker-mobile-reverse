// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeTraderAbstract {
public:
    CSE_ALifeTraderAbstract(char const*);
    auto Community() const;
    auto CommunityName() const;
    auto FillProps(char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >&);
    auto OnChangeProfile(PropValue*);
    auto Rank();
    auto Reputation();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto SetRank(int);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto add_offline(std::__ndk1::vector<unsigned short, xalloc<unsigned short> > const&, bool const&);
    auto add_online(bool const&);
    auto character_profile();
    auto init();
    auto object_id() const;
    auto script_register(lua_State*);
    auto set_character_profile(shared_str);
    auto set_specific_character(shared_str);
    auto spawn_supplies();
    auto specific_character();
    auto vfInitInventory();
    ~CSE_ALifeTraderAbstract();
};
