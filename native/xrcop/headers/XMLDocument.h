// Reconstructed from exported symbol table (OpenXRay build, AArch64).
// Return types are not present in symbols; "auto" is a placeholder.

class XMLDocument {
public:
    auto CheckUniqueAttrib(TiXmlNode const*, char const*, char const*);
    auto ClearInternal();
    auto GetErrorDesc() const;
    auto GetNodesNum(TiXmlNode const*, char const*, bool) const;
    auto GetNodesNum(char const*, unsigned long, char const*) const;
    auto IsErrored() const;
    auto Load(char const*, char const*, bool);
    auto Load(char const*, char const*, char const*, bool);
    auto Load(char const*, char const*, char const*, char const*, bool);
    auto NavigateToNode(TiXmlNode const*, char const*, unsigned long) const;
    auto NavigateToNode(char const*, unsigned long) const;
    auto NavigateToNodeWithAttribute(char const*, char const*, char const*) const;
    auto Read(TiXmlNode const*, char const*) const;
    auto Read(TiXmlNode const*, char const*, unsigned long, char const*) const;
    auto Read(char const*, unsigned long, char const*) const;
    auto ReadAttrib(TiXmlNode const*, char const*, char const*) const;
    auto ReadAttrib(TiXmlNode const*, char const*, unsigned long, char const*, char const*) const;
    auto ReadAttrib(char const*, unsigned long, char const*, char const*) const;
    auto ReadAttribFlt(TiXmlNode const*, char const*, float) const;
    auto ReadAttribFlt(TiXmlNode const*, char const*, unsigned long, char const*, float) const;
    auto ReadAttribFlt(char const*, unsigned long, char const*, float) const;
    auto ReadAttribInt(TiXmlNode const*, char const*, int) const;
    auto ReadAttribInt(TiXmlNode const*, char const*, unsigned long, char const*, int) const;
    auto ReadAttribInt(char const*, unsigned long, char const*, int) const;
    auto ReadFlt(TiXmlNode const*, char const*, unsigned long, float) const;
    auto ReadFlt(TiXmlNode const*, float) const;
    auto ReadFlt(char const*, unsigned long, float) const;
    auto ReadInt(TiXmlNode const*, char const*, unsigned long, int) const;
    auto ReadInt(TiXmlNode const*, int) const;
    auto ReadInt(char const*, unsigned long, int) const;
    auto ScaleAttr(TiXmlNode const*, char const*, float) const;
    auto SearchForAttribute(TiXmlNode const*, char const*, char const*, char const*) const;
    auto SearchForAttribute(char const*, unsigned long, char const*, char const*, char const*) const;
    auto Set(char const*, bool);
    XMLDocument();
    ~XMLDocument();
};
