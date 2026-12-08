// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CController {
public:
    CController();
    auto CheckSpecParams(unsigned int);
    auto Die(IGameObject*);
    auto FreeFromControl();
    auto HitEntity(CEntity const*, float, float, _vector3<float>&, ALife::EHitType, bool);
    auto InitThink();
    auto Load(char const*);
    auto OnFreedFromControl(CEntity const*);
    auto TranslateActionToPathParams();
    auto UpdateCL();
    auto UpdateControlled();
    auto can_psy_fire();
    auto can_tube_fire();
    auto control_hit();
    auto create_base_controls();
    auto draw_fire_particles();
    auto head_orientation() const;
    auto is_community_friend_overrides(CEntityAlive const*) const;
    auto is_relation_enemy(CEntityAlive const*) const;
    auto load_friend_community_overrides(char const*);
    auto net_Destroy();
    auto net_Relcase(IGameObject*);
    auto net_Spawn(CSE_Abstract*);
    auto play_control_sound_hit();
    auto play_control_sound_start();
    auto psy_fire();
    auto reinit();
    auto reload(char const*);
    auto script_register(lua_State*);
    auto set_controlled_task(unsigned int);
    auto set_mental_state(CController::EMentalState);
    auto set_psy_fire_delay_default();
    auto set_psy_fire_delay_zero();
    auto shedule_Update(unsigned int);
    auto test_covers();
    auto tube_fire();
    auto tube_ready() const;
    ~CController();
};
