// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class TiXmlNode {
public:
    auto Clear();
    auto FirstChild(char const*) const;
    auto FirstChildElement() const;
    auto FirstChildElement(char const*) const;
    auto GetDocument() const;
    auto Identify(char const*, TiXmlEncoding);
    auto IterateChildren(TiXmlNode const*) const;
    auto IterateChildren(char const*, TiXmlNode const*) const;
    auto LastChild(char const*) const;
    auto LinkEndChild(TiXmlNode*);
    auto NextSibling(char const*) const;
    auto NextSiblingElement() const;
    auto NextSiblingElement(char const*) const;
    auto PreviousSibling(char const*) const;
    TiXmlNode(TiXmlNode::NodeType);
    ~TiXmlNode();
};
