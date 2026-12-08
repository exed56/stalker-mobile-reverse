// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIXmlInitBase {
public:
    auto ApplyAlign(float&, float&, unsigned int);
    auto ApplyAlignX(float, unsigned int);
    auto ApplyAlignY(float, unsigned int);
    auto AssignColor(char const*, unsigned int);
    CUIXmlInitBase();
    auto GetColor(CUIXml const&, char const*, int, unsigned int);
    auto GetColor(char const*, unsigned int&);
    auto GetFRect(CUIXml const&, char const*, int);
    auto Init3tButton(CUIXml&, char const*, int, CUI3tButton*, bool);
    auto InitAlignment(CUIXml const&, char const*, int, float&, float&, CUIWindow*);
    auto InitAnimatedStatic(CUIXml&, char const*, int, CUIAnimatedStatic*, bool);
    auto InitAutoFrameLineGroup(CUIXml&, char const*, int, CUIWindow*);
    auto InitAutoStaticGroup(CUIXml&, char const*, int, CUIWindow*);
    auto InitButton(CUIXml&, char const*, int, CUIButton*);
    auto InitCheck(CUIXml&, char const*, int, CUICheckButton*, bool);
    auto InitColorDefs();
    auto InitComboBox(CUIXml&, char const*, int, CUIComboBox*);
    auto InitCustomEdit(CUIXml&, char const*, int, CUICustomEdit*, bool);
    auto InitEditBox(CUIXml&, char const*, int, CUIEditBox*, bool);
    auto InitFont(CUIXml const&, char const*, int, unsigned int&, CGameFont*&);
    auto InitFrameLine(CUIXml&, char const*, int, CUIFrameLineWnd*, bool);
    auto InitFrameWindow(CUIXml&, char const*, int, CUIFrameWindow*, bool);
    auto InitListBox(CUIXml&, char const*, int, CUIListBox*, bool);
    auto InitListWnd(CUIXml const&, char const*, int, CUIListWnd*, bool);
    auto InitMultiTexture(CUIXml const&, char const*, int, CUI3tButton*);
    auto InitOptionsItem(CUIXml const&, char const*, int, CUIOptionsItem*);
    auto InitProgressBar(CUIXml&, char const*, int, CUIProgressBar*, bool);
    auto InitProgressShape(CUIXml&, char const*, int, CUIProgressShape*, bool);
    auto InitScrollView(CUIXml&, char const*, int, CUIScrollView*, bool);
    auto InitSound(CUIXml const&, char const*, int, CUI3tButton*);
    auto InitSpin(CUIXml&, char const*, int, CUICustomSpin*, bool);
    auto InitStatic(CUIXml&, char const*, int, CUIStatic*, bool, bool);
    auto InitTabControl(CUIXml&, char const*, int, CUITabControl*, bool, bool);
    auto InitText(CUIXml&, char const*, int, CUILines*);
    auto InitTexture(CUIXml const&, char const*, int, ITextureOwner*, bool);
    auto InitTextureOffset(CUIXml const&, char const*, int, CUIStatic*);
    auto InitTrackBar(CUIXml&, char const*, int, CUITrackBar*, bool);
    auto InitWindow(CUIXml&, char const*, int, CUIWindow*, bool);
};
