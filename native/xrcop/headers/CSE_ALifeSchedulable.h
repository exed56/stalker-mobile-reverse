// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_ALifeSchedulable {
public:
    CSE_ALifeSchedulable(char const*);
    auto ef_anomaly_type() const;
    auto ef_creature_type() const;
    auto ef_detector_type() const;
    auto ef_weapon_type() const;
    auto init();
    auto need_update(CSE_ALifeDynamicObject*);
    auto script_register(lua_State*);
    ~CSE_ALifeSchedulable();
};
