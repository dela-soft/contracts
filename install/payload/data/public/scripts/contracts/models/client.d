class Client : Model
{
  Client(Map data) : base(data)
  {
  }
  
  string ToString() => GetName(0);

  Account? Account => Account.FromModel(_data.DefaultAccount);
  City? City => JureAddress?.City;
  Address? JureAddress => Address.FromModel(_data.JureAddress);
  Address? MailAddress => Address.FromModel(_data.MailAddress);

  string? Phone => _data.Phone;
  string? Fax => _data.Fax;
  string? EMail => _data.EMail;
  string? WWW => _data.WWW;

  static Client? FromModel(Map? map)
    => map == null? null : new Client(map);

  static Client? For(DocSide side) => side switch
  {
    DocSide.Default => FromContext(),
    DocSide.Self or 
    DocSide.Partner => FromDocSide(side),
    _ => null,
  };

  static Client? FromContext()
  {
    var table = Editor.ActiveTable?.SourceName;
    if(table == "clients")
    {
      var id = Editor.ActiveTable?.Field("id");
      return GetById(id);
    }

    if(table == "contracts")
    {
      var id = Editor.ActiveTable?.Field("client.Id");
      return GetById(id);
    }

    return new Client(##client ?? {});
  }
  
  static Client? FromDocSide(DocSide side) => App.ContextType switch 
  {
    ContextType.Contract => Contract.ClientFromDocSide(side),
    ContextType.Template => Contract.ClientFromDocSide(side),
    _ => null, 
  };
  
  static Client? get Current => FromContext();

  int get Id => _data.Id ?? 0;
  string get FullName => GetName(0);

  string GetName(int mode)
  {
    var name = mode switch
    {
      0 => _data.name ?? "",
      1 => _data.shortName ?? "",
      _ => _data.iconName ?? "",
    };
    
    if(_data.expandName)
    {
      var form = mode switch 
      {
        0 => _data?.legalForm?.name,
        1 => _data?.legalForm?.shortName,
        _ => null,
      };
      
      if(!string.IsNullOrWhiteSpace(form))
      {
        name = $"{form.Trim()} {name}";
      }
    }
    
    return name;
  }
  
  string? GetRegCode(string code)
  {
    return App.GetLabelId(code) switch 
    {
      1 => Data.regCode1,
      2 => Data.regCode2,
      3 => Data.regCode3,
      _ => null,
    };
  }

  static HttpCache _cache = new HttpCache(
    id => "Client",
    id => Routes.ClientById(id),
    model => FromModel(model)
  );

  static Client? GetById(int? id) 
    => id == null ? null : _cache.Get<Client>(id);
}
