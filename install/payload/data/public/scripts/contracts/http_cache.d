/// HTTP + обёртка JSON → значение; ключ кэша задаётся лямбдой (можно один слот или префикс+id).
class HttpCache
{
  var _key;
  var _url;
  var _wrap;
  int? _id;

  HttpCache(var key, var url, var wrap)
  {
    _key = key;
    _url = url;
    _wrap = wrap;
  }

  T? Get<T>(int? id)
  {
    if (id == null || id <= 0)
      return null;

    var key = _key(id);
    if (_id == id && System.Cache.Has(key))
      return System.Cache.Get(key) as T;

    var url = _url(id);
    var r = http(url);
    if (r.status != 200)
    {
      print($"status: {r.status}, url: {url}");
      return null;
    }

    var v = _wrap(r.json());
    System.Cache.Set(key, v);
    _id = id;
    return v as T;
  }
}
