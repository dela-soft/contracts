class Model
{
  Map _data = {};
  Map Data => _data;

  Model(Map? data)
  {
    _data = data ?? {};
  }

  string ToString() => $"<<{GetType()}>: {_data}";
  
  static bool _isShortModel(Map map)
    => map.Count() == 1 && map.HasExact("id");
}
