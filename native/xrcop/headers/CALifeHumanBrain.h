// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeHumanBrain {
public:
    CALifeHumanBrain(CSE_ALifeHumanAbstract*);
    auto on_state_read(NET_Packet&);
    auto on_state_write(NET_Packet&);
    auto script_register(lua_State*);
    ~CALifeHumanBrain();
};
