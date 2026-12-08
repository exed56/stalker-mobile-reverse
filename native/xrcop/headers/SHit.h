// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class SHit {
public:
    auto GenHeader(unsigned short, unsigned short);
    auto Read_Packet(NET_Packet);
    auto Read_Packet_Cont(NET_Packet);
    SHit();
    SHit(float, _vector3<float>&, IGameObject*, unsigned short, _vector3<float>, float, ALife::EHitType, float, bool);
    auto Write_Packet(NET_Packet&);
    auto Write_Packet_Cont(NET_Packet&);
    auto invalidate();
    auto is_valide() const;
};
