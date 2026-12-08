// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAgentLocationManager {
public:
    auto add(intrusive_ptr<CDangerLocation, intrusive_base>);
    auto danger(CCoverPoint const*, CAI_Stalker*) const;
    auto make_suitable(CAI_Stalker*, CCoverPoint const*) const;
    auto remove_links(IGameObject*);
    auto remove_old_danger_covers();
    auto suitable(CAI_Stalker*, CCoverPoint const*, bool) const;
    auto update();
};
