// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CHangingLamp {
public:
    CHangingLamp();
    auto Center(_vector3<float>&) const;
    auto CopySpawnInit();
    auto CreateBody(CSE_ALifeObjectHangingLamp*);
    auto Hit(SHit*);
    auto Init();
    auto Load(char const*);
    auto Radius() const;
    auto RespawnInit();
    auto SpawnInitPhysics(CSE_Abstract*);
    auto TurnOff();
    auto TurnOn();
    auto UpdateCL();
    auto UsedAI_Locations();
    auto load(IReader&);
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Save(NET_Packet&);
    auto net_SaveRelevant();
    auto net_Spawn(CSE_Abstract*);
    auto save(NET_Packet&);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    auto ts_set_light(float, float, Fcolor const&);
    ~CHangingLamp();
};
