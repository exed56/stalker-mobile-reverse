// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CMonsterHitMemory {
public:
    auto add_hit(IGameObject*, EHitSide);
    auto get_last_hit_dir();
    auto get_last_hit_object() const;
    auto get_last_hit_position() const;
    auto get_last_hit_time() const;
    auto init_external(CBaseMonster*, unsigned int);
    auto is_hit(IGameObject const*);
    auto remove_hit_info(IGameObject const*);
    auto remove_non_actual();
    auto update();
};
