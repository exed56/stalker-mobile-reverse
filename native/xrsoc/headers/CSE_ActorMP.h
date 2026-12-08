// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ActorMP {
public:
    CSE_ActorMP(char const*);
    auto Net_Relevant();
    auto STATE_Read(NET_Packet&, unsigned short);
    auto STATE_Write(NET_Packet&);
    auto UPDATE_Read(NET_Packet&);
    auto UPDATE_Write(NET_Packet&);
    auto fill_state(actor_mp_state&);
    auto on_death(CSE_Abstract*);
};
