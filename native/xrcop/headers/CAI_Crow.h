// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAI_Crow {
public:
    CAI_Crow();
    auto CreateSkeleton();
    auto Die(IGameObject*);
    auto Hit(SHit*);
    auto HitImpulse(float, _vector3<float>&, _vector3<float>&);
    auto HitSignal(float, _vector3<float>&, IGameObject*, short);
    auto Load(char const*);
    auto OnHitEndPlaying(CBlend*);
    auto UpdateCL();
    auto UpdateWorkload(float);
    auto UsedAI_Locations();
    auto create_physic_shell();
    auto init();
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto net_Spawn(CSE_Abstract*);
    auto renderable_Render(unsigned int, IRenderable*);
    auto script_register(lua_State*);
    auto shedule_Update(unsigned int);
    auto state_DeathFall();
    auto state_Flying(float);
    auto switch2_DeathDead();
    auto switch2_DeathFall();
    auto switch2_FlyIdle();
    auto switch2_FlyUp();
    ~CAI_Crow();
};
