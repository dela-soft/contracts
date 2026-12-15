class App
{
  static ContextType ContextType => ##contextType switch
  {
    "contracts" => ContextType.Contract,
    "reports" => ContextType.Reports,
    "templates" => ContextType.Template,
    _ => ContextType.Default,
  };
 
  static Client Client => new Client(##app.client ?? {});
  
  static List? _labelNames = null;
  static List get LabelNames => _labelNames ??= [
    string(##app.regCode1Label).ToLower(),
    string(##app.regCode2Label).ToLower(),
    string(##app.regCode3Label).ToLower()
  ];
  
  static int? GetLabelId(string name)
  {
    var ndx = LabelNames.IndexOf(name.ToLower());
    return ndx==-1? null : ndx + 1;
  }
  
  static string? RegLabel1 => ##app.regCode1Label;
  static string? RegLabel2 => ##app.regCode2Label;
  static string? RegLabel3 => ##app.regCode3Label;
  
  static string? get UserName => ##user;
}

