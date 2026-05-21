using System.Threading.Tasks;
using Duende.IdentityModel.Client;

namespace WeatherMVC.Services
{
  public interface ITokenService
  {
    Task<TokenResponse> GetToken(string scope);
  }
}