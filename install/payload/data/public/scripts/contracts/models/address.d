class Address : Model
{
  Address(Map data) : base(data)
  {
  }

  string ToString() => _getDisplay();

  City? City => City.FromModel(_data.City);
  Street? Street => Street.FromModel(_data.Street);

  string? Appartment => _data.Appartment;
  string? Building => _data.Building;
  string? Corpus => _data.Corpus;
  string? Room => _data.Room;

  string? Display => _getDisplay();

  static Address? FromModel(Map? map)
  {
    if(map == null)
      return null;
 
    return _isShortModel(map)
      ? _cache.Get<Address>(map.id)  
      : new Address(map);
  }
  
  static HttpCache _cache = new HttpCache(
    id => "Address",
    id => Routes.AddressById(id),
    model => FromModel(model)
  );

  string? _getDisplay()
  {
    var city = City.FullName;
    var street = Street.FullName;
    var appartment = string.AddPrefix("пом.", Appartment);
    var building = string.AddPrefix("д.", Building);
    var corpus = string.AddPrefix("корп.", Room);
    var room = string.AddPrefix("кв.", Room);
    return string.Join(", ", [city, street, building, corpus, appartment, room]);
  }
}