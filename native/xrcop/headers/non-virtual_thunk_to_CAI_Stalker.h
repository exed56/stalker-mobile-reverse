// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CAI_Stalker {
public:
    auto AllowItemToTrade(CInventoryItem const*, SInvItemPlace const&) const;
    auto GetWeaponAccuracy() const;
    auto Load(char const*);
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnItemDrop(CInventoryItem*, bool);
    auto OnItemTake(CInventoryItem*);
    auto ResetScriptData(void*);
    auto UpdateAvailableDialogs(CPhraseDialogManager*);
    auto UpdateCL();
    auto _construct();
    auto bfAssignAnimation(CScriptEntityAction*);
    auto bfAssignMovement(CScriptEntityAction*);
    auto bfAssignObject(CScriptEntityAction*);
    auto bfAssignWatch(CScriptEntityAction*);
    auto can_attach(CInventoryItem const*) const;
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto feel_vision_isRelevant(IGameObject*);
    auto load(IReader&);
    auto missile_throw_force();
    auto net_Destroy();
    auto net_Spawn(CSE_Abstract*);
    auto on_weapon_hide(CWeapon*);
    auto on_weapon_shot_remove(CWeapon*);
    auto on_weapon_shot_start(CWeapon*);
    auto on_weapon_shot_stop();
    auto on_weapon_shot_update();
    auto reinit();
    auto reload(char const*);
    auto renderable_Render(unsigned int, IRenderable*);
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    auto spawn_supplies();
    auto unlimited_ammo();
    auto use_default_throw_force();
    auto use_throw_randomness();
    ~CAI_Stalker();
};
