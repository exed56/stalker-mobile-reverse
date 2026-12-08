// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SPHNetState {
public:
    auto net_Export(NET_Packet&);
    auto net_Import(IReader&);
    auto net_Import(NET_Packet&);
    auto net_Load(IReader&);
    auto net_Load(IReader&, _vector3<float> const&, _vector3<float> const&);
    auto net_Load(NET_Packet&);
    auto net_Load(NET_Packet&, _vector3<float> const&, _vector3<float> const&);
    auto net_Save(NET_Packet&);
    auto net_Save(NET_Packet&, _vector3<float> const&, _vector3<float> const&);
};
