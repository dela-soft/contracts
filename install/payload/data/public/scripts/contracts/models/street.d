class Street : Model 
{
  Street(Map data) : base(data)
  {
  }

  string ToString() => FullName ?? "";
  
  string? FullName => string.AddPrefix(Type, Name);
  string? Name => _data.Name;
  string? Type => _data.Type;

  static Street? FromModel(Map? map)
    => map == null? null : new Street(map);
}