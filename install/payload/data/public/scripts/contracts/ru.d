include "index.d"
include "../common/ru"

string get НАИМ_ОРГ(int mode = 0) 
  => App.Client.GetName(mode);

string get КОНТРАГЕНТ(int mode = 0, int? id = null)
  => id == null
    ? Client.Current?.GetName(mode) ?? ""
    : Client.GetById(id) ?? "";
  
string get ПОЛЬЗОВАТЕЛЬ 
  => App.UserName ?? "";

string СТОРОНА(DocSide side, int mode = 0)
  => Client.FromDocSide(side)?.GetName(mode) ?? "";

string СТОРОНА_ФИО(DocSide side, string nameCase = "И")
  => ПАДЕЖ_ФИО(Contract.Current?.GetDocSideContact(side)?.Name ?? "", nameCase);

string СТОРОНА_ДЛЖ(DocSide side, string postCase = "И")
  => ПАДЕЖ_ДЛЖ(Contract.Current?.GetDocSideContact(side)?.Position ?? "", postCase);

string СТОРОНА_ОСН(DocSide side)
  => Contract.Current?.GetDocSideContact(side)?.Operating ?? "___________________";

string get АДРЕС(DocSide side = DocSide.Default)
  => Client.For(side)?.JureAddress ?? "";

string get ПОЧТ_АДРЕС(DocSide side = DocSide.Default)
  => Client.For(side)?.MailAddress ?? "";

string get ТЕЛЕФОН(DocSide side = DocSide.Default)
  => Client.For(side)?.Phone ?? "";

string get ФАКС(DocSide side = DocSide.Default)
  => Client.For(side)?.Fax ?? "";

string? get ГОРОД(DocSide side = DocSide.Default) 
  => Client.For(side)?.City?.FullName;

string get УНП(DocSide side = DocSide.Default) 
  => Client.For(side)?.GetRegCode("унп") ?? "";

string get ОКПО(DocSide side = DocSide.Default) 
  => Client.For(side)?.GetRegCode("окпо") ?? "";

string get РНПСВ(DocSide side = DocSide.Default) 
  => Client.For(side)?.GetRegCode("рнпсв") ?? "";

string get СЧЕТ(DocSide side = DocSide.Default) 
  => Account.For(side)?.Number ?? "";

string get БИК(DocSide side = DocSide.Default) 
  => Account.For(side)?.Bank?.BIC ?? "";

string get БАНК(DocSide side = DocSide.Default) 
  => Account.For(side)?.Bank?.Name ?? "";

string get БАНК_АДРЕС(DocSide side = DocSide.Default) 
  => Account.For(side)?.Bank?.Address ?? "";

string НОМЕР_ДОГОВОРА => Contract.Current?.Number ?? "";
date? ДАТА_ДОГОВОРА => Contract.Current?.Date;
date? ДАТА_НАЧАЛА => Contract.Current?.StartDate;
date? ДАТА_ОКОНЧАНИЯ => Contract.Current?.EndDate;
string ФОРМАТ_ДОГОВОРА => Contract.Current?.Template.Name ?? "";

string УСЛОВИЕ_НАЧАЛА => Contract.Current?.BeginDateTerm?.Name ?? "";
string УСЛОВИЕ_ОКОНЧАНИЯ => Contract.Current?.EndDateTerm?.Name ?? "";
string УСЛОВИЕ_ПРОДЛЕНИЯ => Contract.Current?.ProlongTerm?.Name ?? "";
string ЦЕЛЬ_ДОГОВОРА => Contract.Current?.TargetTerm?.Name ?? "";
string УСЛОВИЕ_ОПЛАТЫ => Contract.Current?.PayClauseTerm?.Name ?? "";
string СРОК_ОПЛАТЫ => Contract.Current?.DateOfPayTerm?.Name ?? "";
string ИСТОЧНИК_ФИНАНС => Contract.Current?.FundingSourceTerm?.Name ?? "";
string ПРОЦЕДУРА_ЗАКУПКИ => Contract.Current?.PurchaseTerm?.Name ?? "";
string СРОК_ОБЯЗАТЕЛЬСТВ => Contract.Current?.LiabilityTerm?.Name ?? "";
string ВАРИАНТ_ОПЛАТЫ => Contract.Current?.CostTerm?.Name ?? "";


