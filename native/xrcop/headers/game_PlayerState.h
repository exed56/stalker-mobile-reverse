// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class game_PlayerState {
public:
    auto HasOldID(unsigned short);
    auto SetGameID(unsigned short);
    auto clear();
    game_PlayerState(NET_Packet*);
    auto getName() const;
    auto net_Export(NET_Packet&, int);
    auto net_Import(NET_Packet&);
    auto resetFlag(unsigned short);
    auto script_register(lua_State*);
    auto setFlag(unsigned short);
    auto setName(char const*);
    auto skip_Import(NET_Packet&);
    auto testFlag(unsigned short) const;
    ~game_PlayerState();
};
