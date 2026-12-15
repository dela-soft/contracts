class Bank : Model 
{
  Bank(Map data) : base(data)
  {
  }

  string ToString() => BIC;
  
  string? Address => _data.Address;
  string? BIC => _data.Bic;
  string? Name => _data.Name;

  static Bank? FromModel(Map? map)
    => map == null? null : new Bank(map);
}

