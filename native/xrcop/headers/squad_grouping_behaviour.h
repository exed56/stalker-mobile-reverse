// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class squad_grouping_behaviour {
public:
    auto first_nearest(_vector3<float>&);
    auto next_nearest(_vector3<float>&);
    auto nomore_nearest();
    auto set_squad(CMonsterSquad*);
    squad_grouping_behaviour(CEntity*, _vector3<float>, _vector3<float>, float);
    auto update();
};
