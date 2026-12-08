// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class non-virtual thunk to CPHElement {
public:
    auto cv2bone_Xfrom(Fquaternion const&, _vector3<float> const&, Fmatrix&);
    auto cv2obj_Xfrom(Fquaternion const&, _vector3<float> const&, Fmatrix&);
    auto get_AngularVel(_vector3<float>&) const;
    auto get_LinearVel(_vector3<float>&) const;
    auto get_State(SPHNetState&);
    auto mass_Center() const;
    auto net_Export(NET_Packet&);
    auto net_Import(NET_Packet&);
    auto numberOfGeoms() const;
    auto set_DisableParams(SAllDDOParams const&);
    auto set_State(SPHNetState const&);
    ~CPHElement();
};
