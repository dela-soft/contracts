class Term : Model 
{
  Term(Map data) : base(data)
  {
  }

  string ToString() => Name;
  
  int? Id => _data.Id;
  string? Name => _data.Name;
  string? Code => _data.Code;
  string? Group => _data.GroupKey;

  static Term? FromModel(Map? map)
    => map == null? null : new Term(map);
}
