class Routes
{
  static string BaseUrl = "host://api";

  static string AccountById(int id) => $"{BaseUrl}/Accounts/{id}";

  static string AddressById(int id) => $"{BaseUrl}/Addresses/{id}";

  static string AddressById(int id) => $"{BaseUrl}/Addresses/{id}";

  static string ClientById(int id) => $"{BaseUrl}/Clients/{id}";

  static string ContractModelById(int id) => $"{BaseUrl}/Contracts/{id}/model";

  static string ContractModels() => $"{BaseUrl}/Contracts/models";
}
