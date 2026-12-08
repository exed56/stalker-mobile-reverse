// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CTorch {
public:
    CTorch();
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnH_A_Chield();
    auto OnH_B_Independent(bool);
    auto OnMoveToSlot(SInvItemPlace const&);
    auto Switch();
    auto Switch(bool);
    auto SwitchNightVision();
    auto SwitchNightVision(bool, bool);
    auto UpdateCL();
    auto activate_physic_shell();
    auto afterDetach();
    auto can_be_attached() const;
    auto create_physic_shell();
    auto enable(bool);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto script_register(lua_State*);
    auto setup_physic_shell();
    auto torch_active() const;
    ~CTorch();
};
