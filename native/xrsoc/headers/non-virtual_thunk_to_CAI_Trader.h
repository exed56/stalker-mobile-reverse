// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CAI_Trader {
public:
    auto AllowItemToTrade(CInventoryItem const*, SInvItemPlace const&) const;
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto UpdateCL();
    auto _construct();
    auto bfAssignSound(CScriptEntityAction*);
    auto can_attach(CInventoryItem const*) const;
    auto load(IReader&);
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto reinit();
    auto reload(char const*);
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    auto spawn_supplies();
    auto use_bolts() const;
    ~CAI_Trader();
};
