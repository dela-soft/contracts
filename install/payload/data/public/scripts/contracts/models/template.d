class Template : Model 
{
  Template(Map map) : base(map);

  string ToString() => Name ?? "";

  string? Name => _data.Name;

  static Template? FromModel(Map? map)
    => map == null? null : new Template(map);
}