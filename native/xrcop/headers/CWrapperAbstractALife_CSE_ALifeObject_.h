// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CWrapperAbstractALife<CSE_ALifeObject> {
public:
    auto FillProps_static(CSE_ALifeObject*, char const*, std::__ndk1::vector<PropItem*, xalloc<PropItem*> >*);
    auto STATE_Read_static(CSE_ALifeObject*, NET_Packet*, unsigned short);
    auto STATE_Write_static(CSE_ALifeObject*, NET_Packet*);
    auto can_save_static(CSE_ALifeObject const*);
    auto can_switch_offline_static(CSE_ALifeObject const*);
    auto can_switch_online_static(CSE_ALifeObject const*);
    auto init_static(CSE_ALifeObject*);
    auto interactive_static(CSE_ALifeObject const*);
    auto used_ai_locations_static(CSE_ALifeObject const*);
};
