// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CUIDragItem {
public:
    CUIDragItem(CUICellItem*);
    auto Draw();
    auto GetPosition();
    auto Init(FactoryPtr<IUIShader> const&, _rect<float> const&, _rect<float> const&);
    auto OnFrame();
    auto OnMouseAction(float, float, EUIMessages);
    auto OnRender();
    auto SetBackList(CUIDragDropListEx*);
    auto SetCustomDraw(ICustomDrawDragItem*);
    ~CUIDragItem();
};
