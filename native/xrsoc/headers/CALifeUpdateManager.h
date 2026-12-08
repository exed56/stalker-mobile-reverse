// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeUpdateManager {
public:
    CALifeUpdateManager(IPureServer*, char const*);
    auto add_restriction(unsigned short, unsigned short, RestrictionSpace::ERestrictorTypes const&);
    auto change_level(NET_Packet&);
    auto init_ef_storage() const;
    auto jump_to_level(char const*) const;
    auto load(char const*, bool, bool);
    auto load_game(char const*, bool);
    auto new_game(char const*);
    auto objects_per_update(unsigned int const&);
    auto reload(char const*);
    auto remove_all_restrictions(unsigned short, RestrictionSpace::ERestrictorTypes const&);
    auto remove_restriction(unsigned short, unsigned short, RestrictionSpace::ERestrictorTypes const&);
    auto set_interactive(unsigned short, bool);
    auto set_process_time(int);
    auto set_switch_offline(unsigned short, bool);
    auto set_switch_online(unsigned short, bool);
    auto shedule_Scale() const;
    auto shedule_Update(unsigned int);
    auto teleport_object(unsigned short, unsigned short, unsigned int, _vector3<float> const&);
    auto update();
    auto update_scheduled(bool);
    auto update_switch();
    ~CALifeUpdateManager();
};
