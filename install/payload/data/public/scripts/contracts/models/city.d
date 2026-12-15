class City : Model 
{
  City(Map data) : base(data)
  {
  }

  string ToString() => FullName ?? "";
  
  string? FullName => string.AddPrefix(Type, Name);
  string? Name => _data.Name;
  string? Type => _data.Type;

  static City? FromModel(Map? map)
    => map == null? null : new City(map);
}