// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CPhysicObject {
public:
    auto AddElement(CPhysicsElement*, int);
    CPhysicObject();
    auto CalculateInterpolationParams();
    auto CreateBody(CSE_ALifeObjectPhysic*);
    auto CreatePhysicsShell(CSE_Abstract*);
    auto CreateSkeleton(CSE_ALifeObjectPhysic*);
    auto InitServerObject(CSE_Abstract*);
    auto Interpolate();
    auto Load(char const*);
    auto NetSync();
    auto PHObjectPositionUpdate();
    auto PH_A_CrPr();
    auto PH_B_CrPr();
    auto PH_I_CrPr();
    auto RunStartupAnim(CSE_Abstract*);
    auto SpawnInitPhysics(CSE_Abstract*);
    auto UpdateCL();
    auto UsedAI_Locations();
    auto anim_time_get();
    auto anim_time_set(float);
    auto coop_physics_export();
    auto create_collision_model();
    auto get_collision_hit_callback();
    auto get_door_vectors(_vector3<float>&, _vector3<float>&) const;
    auto interpolate_states(net_update_PItem const&, net_update_PItem const&, SPHNetState&);
    auto is_ai_obstacle() const;
    auto net_Destroy();
    auto net_Export(NET_Packet&);
    auto net_Export_PH_Params(NET_Packet&, SPHNetState&, CSE_ALifeObjectPhysic::mask_num_items&);
    auto net_Import(NET_Packet&);
    auto net_Import_PH_Params(NET_Packet&, net_update_PItem&, CSE_ALifeObjectPhysic::mask_num_items&);
    auto net_Save(NET_Packet&);
    auto net_SaveRelevant();
    auto net_Spawn(CSE_Abstract*);
    auto play_bones_sound();
    auto run_anim_back();
    auto run_anim_forward();
    auto script_register(lua_State*);
    auto set_collision_hit_callback(ICollisionHitCallback*);
    auto set_door_ignore_dynamics();
    auto shedule_Update(unsigned int);
    auto stop_anim();
    auto stop_bones_sound();
    auto unset_door_ignore_dynamics();
    ~CPhysicObject();
};
