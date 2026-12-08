// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWeaponKnife {
public:
    auto Action(unsigned short, unsigned int);
    CWeaponKnife();
    auto Fire2Start();
    auto FireStart();
    auto GetBriefInfo(II_BriefInfo&);
    auto GetVictimPos(CEntityAlive*, _vector3<float>&);
    auto KnifeStrike(_vector3<float> const&, _vector3<float> const&);
    auto Load(char const*);
    auto LoadFireParams(char const*);
    auto MakeShot(_vector3<float> const&, _vector3<float> const&, float);
    auto OnAnimationEnd(unsigned int);
    auto OnKnifeStrike(unsigned int);
    auto OnMotionMark(unsigned int, motion_marks const&);
    auto OnStateSwitch(unsigned int, unsigned int);
    auto RayQueryCallback(collide::rq_result&, void*);
    auto SelectBestHitVictim(_vector3<float> const&, Fmatrix&, _vector3<float>&, Fsphere&);
    auto SelectHitsToShot(buffer_vector<_vector3<float> >&, _vector3<float> const&);
    auto TryPick(_vector3<float> const&, _vector3<float> const&, float);
    auto create_victims_list(std::__ndk1::vector<ISpatial*, xalloc<ISpatial*> >, buffer_vector<CEntityAlive*>&);
    auto fill_shapes_list(CEntityAlive const*, _vector3<float> const&, buffer_vector<std::__ndk1::pair<CWeaponKnife::victim_bone_data, float> >&);
    auto fill_shots_list(buffer_vector<std::__ndk1::pair<CWeaponKnife::victim_bone_data, float> >&, Fsphere const&, buffer_vector<_vector3<float> >&);
    auto get_entity_bones_count(CEntityAlive const*);
    auto make_hit_sort_vectors(_vector3<float>&, float&);
    auto script_register(lua_State*);
    auto shapes_compare_predicate(std::__ndk1::pair<CWeaponKnife::victim_bone_data, float> const&, std::__ndk1::pair<CWeaponKnife::victim_bone_data, float> const&);
    auto state_Attacking(float);
    auto switch2_Attacking(unsigned int);
    auto switch2_Hidden();
    auto switch2_Hiding();
    auto switch2_Idle();
    auto switch2_Showing();
    ~CWeaponKnife();
};
