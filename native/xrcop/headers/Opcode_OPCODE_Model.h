// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

namespace Opcode {
class OPCODE_Model {
public:
    auto Build(Opcode::OPCODECREATE const&);
    auto Load(IReader*, bool, bool);
    OPCODE_Model();
    auto Save(IWriter*) const;
    ~OPCODE_Model();
};
} // namespace Opcode
