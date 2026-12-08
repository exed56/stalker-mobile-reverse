// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CAttachmentOwner {
public:
    auto attach(CInventoryItem*);
    auto attached(CInventoryItem const*) const;
    auto attached(shared_str) const;
    auto attachedItem(shared_str&) const;
    auto attachedItem(unsigned long) const;
    auto attachedItem(unsigned short) const;
    auto can_attach(CInventoryItem const*) const;
    auto detach(CInventoryItem*);
    auto net_Destroy();
    auto reattach_items();
    auto reinit();
    auto reload(char const*);
    auto renderable_Render(unsigned int, IRenderable*);
    ~CAttachmentOwner();
};
