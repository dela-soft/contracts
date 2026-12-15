class Account : Model 
{
  Account(Map data) : base(data)
  {
  }

  string ToString() => Number;
  
  string? Number => _data.Number;
  string? Note => _data.Note;
  Bank? Bank => Bank.FromModel(_data.Bank);

  static Account? FromModel(Map? map)
  {
    if(map == null)
      return null;

    return _isShortModel(map)
      ? _cache.Get<Account>(map.id)  
      : new Account(map);
  }

  static Account? For(DocSide side) => side switch 
  {
    DocSide.Default => FromContext(),
    DocSide.Self or 
    DocSide.Partner => FromDocSide(side),
    _ => null,
  };

  static Account? FromContext() => App.ContextType switch
  {
    ContextType.Reports => App.Client?.Account,
////    ContextType.Contract => Contract.AccountFromDocSide(side),
    ContextType.Template => App.Client?.Account,
    _ => null,
  };
  
  static Account? FromDocSide(DocSide side) => App.ContextType switch 
  {
    ContextType.Contract => Contract.AccountFromDocSide(side),
    ContextType.Template => Contract.AccountFromDocSide(side),
    _ => null, 
  };
  
  static HttpCache _cache = new HttpCache(
    id => "Account",
    id => Routes.AccountById(id),
    model => FromModel(model)
  );
}