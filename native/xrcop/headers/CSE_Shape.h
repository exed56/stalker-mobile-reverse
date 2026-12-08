// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class CSE_Shape {
public:
    CSE_Shape();
    auto assign_shapes(CShapeData::shape_def*, unsigned int);
    auto cform_read(NET_Packet&);
    auto cform_write(NET_Packet&);
    auto script_register(lua_State*);
    ~CSE_Shape();
};
