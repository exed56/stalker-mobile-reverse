// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CActor {
public:
    auto GetWeaponAccuracy() const;
    auto IR_OnControllerAttitudeChange(_vector3<float>);
    auto IR_OnControllerHold(int, ControllerAxisState const&);
    auto IR_OnControllerPress(int, ControllerAxisState const&);
    auto IR_OnControllerRelease(int, ControllerAxisState const&);
    auto IR_OnKeyboardHold(int);
    auto IR_OnKeyboardPress(int);
    auto IR_OnKeyboardRelease(int);
    auto IR_OnMouseMove(int, int);
    auto IR_OnMouseWheel(float, float);
    auto IsTalkEnabled();
    auto Load(char const*);
    auto LostPdaContact(CInventoryOwner*);
    auto MaxCarryWeight() const;
    auto Name() const;
    auto NewPdaContact(CInventoryOwner*);
    auto OnDisableInfo(shared_str) const;
    auto OnEvent(NET_Packet&, unsigned short);
    auto OnItemBelt(CInventoryItem*, SInvItemPlace const&);
    auto OnItemDrop(CInventoryItem*, bool);
    auto OnItemDropUpdate();
    auto OnItemRuck(CInventoryItem*, SInvItemPlace const&);
    auto OnItemTake(CInventoryItem*);
    auto OnReceiveInfo(shared_str) const;
    auto ReceivePhrase(intrusive_ptr<CPhraseDialog, intrusive_base>&);
    auto UpdateAvailableDialogs(CPhraseDialogManager*);
    auto _construct();
    auto can_attach(CInventoryItem const*) const;
    auto feel_sound_new(IGameObject*, int, resptr_core<CSound_UserData, resptr_base<CSound_UserData> > const&, _vector3<float> const&, float);
    auto feel_touch_contact(IGameObject*);
    auto feel_touch_delete(IGameObject*);
    auto feel_touch_new(IGameObject*);
    auto is_on_ground();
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
    auto renderable_ShadowGenerate();
    auto save(NET_Packet&);
    auto shedule_Update(unsigned int);
    auto spawn_supplies();
    auto unlimited_ammo();
    auto use_bolts() const;
    auto use_default_throw_force();
    ~CActor();
};
