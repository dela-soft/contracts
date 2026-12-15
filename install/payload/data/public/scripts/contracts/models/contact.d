class Contact : Model
{
  Contact(Map data) : base(data)
  {
  }

  string ToString() => Name ?? Position;

  static Contact? FromModel(Map? map)
    => map == null? null : new Contact(map);
    
  string? Department => _data.Department;
  string? Name => _data.Name;
  string? Operating => _data.Operating;
  string? Position => _data.Position;
}