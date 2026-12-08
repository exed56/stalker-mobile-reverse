// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CALifeOnlineOfflineGroupBrain {
public:
    CALifeOnlineOfflineGroupBrain(CSE_ALifeOnlineOfflineGroup*);
    auto on_location_change();
    auto on_register();
    auto on_state_read(NET_Packet&);
    auto on_state_write(NET_Packet&);
    auto on_switch_offline();
    auto on_switch_online();
    auto on_unregister();
    auto update();
    ~CALifeOnlineOfflineGroupBrain();
};
