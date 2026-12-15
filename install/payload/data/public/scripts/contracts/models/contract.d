class Contract : Model
{
  Contract(Map data) : base(data);
  
  string ToString() => "Договор";

  string? Number => GetNumber();
  date? Date => _data.Date;
  date? StartDate => _data.start;
  date? EndDate => _data.end;

  Contact? Executor => Contact.FromModel(Data.Executor);
  Account? PartnerAccount => Account.FromModel(Data.PartnerAccount);
  Contact? PartnerContact => Contact.FromModel(Data.PartnerContact);
  Account? SelfAccount => Account.FromModel(Data.SelfAccount);
  Contact? SelfContact => Contact.FromModel(Data.SelfContact);
  Template? Template => Template.FromModel(Data.Template);

  static Contract? FromModel(Map? map)
    => map == null? null : new Contract(map);

  static Contract? FromContext()
  {
    var table = Editor.ActiveTable?.SourceName;
    if(table == "contracts")
    {
      if(Editor.ActiveTable.IsExpanded)
        return FromModel(Editor.ActiveTable.Row);
      return GetById(Editor.ActiveTable.Field("id"));
    }

    var model = App.ContextType switch
    {
      ContextType.Contract => ##context,
      ContextType.Template => ##contract,
      _ => ##contract,
    };
    
    return GetById(model?.id);
  }
  
  static Contract? Current => FromContext();
  
  static Client? ClientFromDocSide(DocSide side) => side switch 
  {
    DocSide.Self => App.Client,
    DocSide.Partner => Current?.Partner,
    _ => null, 
  };
  
  static Account? AccountFromDocSide(DocSide side) => side switch 
  {
    DocSide.Self => Current?.SelfAccount,
    DocSide.Partner => Current?.PartnerAccount,
    _ => null, 
  };
  
  Client? Partner => Client.FromModel(Data.Client);

  Contact? GetDocSideContact(DocSide side) => side switch 
  {
    DocSide.Self => SelfContact,
    DocSide.Partner => PartnerContact,
    _ => null, 
  };

  /// Номер договора
  string GetNumber() 
  {
    return string.Join("-", [_data?.No, _data?.NoExtra]
      .Where(s => !string.IsNullOrEmpty(s)));
  }

  /// Условие начала действия договора
  Term? BeginDateTerm => Term.FromModel(_data.BeginDateTerm);
  /// Условие окончания действия договора
  Term? EndDateTerm => Term.FromModel(_data.EndDateTerm);
  /// Условие продления договора
  Term? ProlongTerm => Term.FromModel(_data?.Prolong);
  /// Условие продления срока действия договора
  Term? PayClauseTerm => Term.FromModel(_data?.PayClause);
  /// Цель договора
  Term? TargetTerm => Term.FromModel(_data?.Target);
  /// Срок оплаты
  Term? DateOfPayTerm => Term.FromModel(_data?.DateOfPay);
  /// Источник финансирования
  Term? FundingSourceTerm => Term.FromModel(_data?.FundingSource);
  /// Вариант оплаты
  Term? CostTerm => Term.FromModel(_data?.CostTerm);
  /// Процедура закупки
  Term? PurchaseTerm => Term.FromModel(_data?.Purchase);
  /// Срок обязательств
  Term? LiabilityTerm => Term.FromModel(_data?.liabilityTerm);
  
  static HttpCache _cache = new HttpCache(
    id => "Contract",
    id => Routes.ContractModelById(id),
    model => FromModel(model)
  );

  static Contract? GetById(int? id)
    => id == null? null : _cache.Get<Contract>(id);

  static string? GetRawModels(List<Map> recs)
  {
    var ids = recs.Select(r => r.id);
    
    var url = Routes.ContractModels();
    var r = http(url, {
      method: "post",
      body: { ids: ids }
    });
    
    if (r.status != 200)
    {
      print($"status: {r.status}, url: {url}");
      return null;
    }

    return r.text();
  }
}
