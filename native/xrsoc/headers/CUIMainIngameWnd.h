// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMainIngameWnd {
public:
    auto AnimateContacts(bool);
    CUIMainIngameWnd();
    auto DestroyFlashingIcons();
    auto Draw();
    auto DrawMainIndicatorsForInventory();
    auto DrawZoneMap();
    auto Init();
    auto InitFlashingIcons(CUIXml*);
    auto IsZoneMapShown();
    auto OnConnected();
    auto OnSectorChanged(unsigned long);
    auto ReceiveNews(GAME_NEWS_DATA const*);
    auto RenderQuickInfos();
    auto SetFlashIconState_(CUIMainIngameWnd::EFlashingIcons, bool);
    auto SetMPChatLog(CUIWindow*, CUIWindow*);
    auto SetPickUpItem(CInventoryItem*);
    auto SetWarningIconColor(CUIMainIngameWnd::EWarningIcons, unsigned int);
    auto SetWarningIconColorUI(CUIStatic*, unsigned int);
    auto ShowZoneMap(bool);
    auto TurnOffWarningIcon(CUIMainIngameWnd::EWarningIcons);
    auto Update();
    auto UpdateBoosterIndicators(std::__ndk1::map<EBoostParams, SBooster, std::__ndk1::less<EBoostParams>, xalloc<std::__ndk1::pair<EBoostParams const, SBooster> > > const&);
    auto UpdateFlashingIcons();
    auto UpdateMainIndicators();
    auto UpdatePickUpItem();
    auto UpdateQuickSlots();
    auto UpdateZoneMap();
    auto ns_setup_game_icon(char const*, float, bool, bool);
    auto reset_ui();
    ~CUIMainIngameWnd();
};
