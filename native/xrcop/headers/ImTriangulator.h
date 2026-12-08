// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class ImTriangulator {
public:
    auto BuildEars();
    auto BuildNodes(ImVec2 const*, int);
    auto BuildReflexes();
    auto FlipNodeList();
    auto GetNextTriangle(unsigned int*);
    auto Init(ImVec2 const*, int, void*);
    auto IsEar(int, int, int, ImVec2 const&, ImVec2 const&, ImVec2 const&) const;
    auto ReclassifyNode(ImTriangulatorNode*);
};
