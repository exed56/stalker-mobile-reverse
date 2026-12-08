// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIMapWnd {
public:
    auto ActivatePropertiesBox(CUIWindow*);
    auto Activated();
    auto AddMapToRender(CUICustomMap*);
    CUIMapWnd(UIHint*);
    auto Draw();
    auto DrawHint();
    auto GetIdxByName(shared_str const&);
    auto GetMapByIdx(unsigned short);
    auto HideCurHint();
    auto HideHint(CUIWindow*);
    auto Hint(shared_str const&);
    auto Init(char const*, char const*, bool);
    auto MapLocationRelcase(CMapLocation*);
    auto MoveMap(_vector2<float> const&);
    auto MoveScrollH(float);
    auto MoveScrollV(float);
    auto OnBtnActor_Push(CUIWindow*, void*);
    auto OnBtnLegend_Push(CUIWindow*, void*);
    auto OnBtnZoomLess_Push(CUIWindow*, void*);
    auto OnBtnZoomMore_Push(CUIWindow*, void*);
    auto OnBtnZoomReset_Push(CUIWindow*, void*);
    auto OnControllerAction(int, ControllerAxisState const&, EUIMessages);
    auto OnKeyboardAction(int, EUIMessages);
    auto OnMouseAction(float, float, EUIMessages);
    auto OnScrollH(CUIWindow*, void*);
    auto OnScrollV(CUIWindow*, void*);
    auto RemoveMapToRender(CUICustomMap*);
    auto Reset();
    auto ResetActionPlanner();
    auto SendMessage(CUIWindow*, short, void*);
    auto SetTargetMap(CUICustomMap*, _vector2<float> const&, bool);
    auto SetTargetMap(CUICustomMap*, bool);
    auto SetTargetMap(shared_str const&, _vector2<float> const&, bool);
    auto SetTargetMap(shared_str const&, bool);
    auto SetZoom(float);
    auto Show(bool);
    auto ShowHint(bool);
    auto ShowHintSpot(CMapSpot*);
    auto ShowHintStr(CUIWindow*, char const*);
    auto ShowHintTask(CGameTask*, CUIWindow*);
    auto SpotSelected(CUIWindow*);
    auto Update();
    auto UpdateNav();
    auto UpdateScroll();
    auto UpdateZoom(bool);
    auto ViewActor();
    auto ViewGlobalMap();
    auto ViewZoomIn();
    auto ViewZoomOut();
    auto init_xml_nav(CUIXml&, char const*, bool);
    ~CUIMapWnd();
};
