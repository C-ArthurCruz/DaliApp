using Firebase.Auth;
using Firebase.Database;
using Microsoft.Maui;
using Microsoft.Maui.Controls;
using Firebase.Database.Query;
using System.Text.Json;
using System.Text;
using System.Net.Http;

namespace DaliApp;

public partial class Login : ContentPage
{
    public Login()
    {
        InitializeComponent();
        var htmlSource = new HtmlWebViewSource
        {
          Html = @"
            <html>
            <head>
              <script src='https://js.hcaptcha.com/1/api.js' async defer></script>
              <script type='text/javascript'>
                function obtenerTokenHCaptcha() {
                  return hcaptcha.getResponse();
                }
                function onCaptchaSuccess(token) {
                  // Utilizar un mensaje de consola o invocar un endpoint de tu app con el token
                  console.log('Captcha Resuelto: ' + token); // Esto es solo para propósitos de depuración
                  // Puedes llamar aquí a una función de C# si configuras la comunicación entre el WebView y tu app
                }
              </script>
            </head>
            <body>
              <form action='?' method='POST'>
                <div class='h-captcha' data-sitekey='64b4876d-8470-48fb-b7e2-447aa01036f7' data-callback='onCaptchaSuccess'></div>
                <br/>
              </form>
            </body>
            </html>"
        };

        webViewCaptcha.Source = htmlSource;

    }

    private async void OnLoginClicked(object sender, EventArgs e)
    {


        //var response = await httpClient.PostAsync("http://localhost:5145/CaptchaVerification/verify", content);


        await IniciarSesion();
        // Verificar el token del captcha antes de iniciar sesión
       /* var captchaVerificado = await VerificarTokenCaptcha();
        if (captchaVerificado)
        {
            // Continuar con el proceso de inicio de sesión después de la verificación del captcha
            await IniciarSesion();
        }
        else
        {
            await DisplayAlert("Error", "La verificación del Captcha falló.", "OK");
        }*/
    }

    /*
    private async Task<bool> VerificarTokenCaptcha()
    {
        var tokenCaptcha = await webViewCaptcha.EvaluateJavaScriptAsync("obtenerTokenHCaptcha()");

        if (!string.IsNullOrEmpty(tokenCaptcha))
        {
            var httpClient = new HttpClient();
            var requestUri = "https://localhost:7144/api/captcha/verify-captcha"; // Asegúrate de que la URL sea correcta

            // Preparar el contenido JSON con el token
            var content = new StringContent(JsonSerializer.Serialize(new { Token = tokenCaptcha }), Encoding.UTF8, "application/json");

            // Enviar solicitud POST con el token en formato JSON
            var response = await httpClient.PostAsync(requestUri, content);

            if (response.IsSuccessStatusCode)
            {
                // Leer la respuesta del servidor y decidir basado en ella
                var responseContent = await response.Content.ReadAsStringAsync();
                var verificationResult = JsonSerializer.Deserialize<CaptchaVerificationResult>(responseContent);
                return verificationResult?.Success ?? false;
            }
        }
        else
        {
            await DisplayAlert("Error", "Por favor, complete el captcha.", "OK");
        }
        return false;
    }

    // Clase auxiliar para deserializar la respuesta del servidor
    private class CaptchaVerificationResult
    {
        public bool Success { get; set; }
    }*/

    private async Task IniciarSesion()
    {
        // Este método contiene tu lógica de inicio de sesión existente
        // El token ha sido verificado correctamente, procede con la lógica de inicio de sesión
        // Si la verificación del reCAPTCHA es exitosa, continuar con el inicio de sesión
        string email = txtEmail.Text;
        string password = txtPassword.Text;
        string YOUR_FIREBASE_API_KEY = "AIzaSyCo8XE9nri0OFyX9yIpnnOKC8mUBEHPLFs";
        string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";

        try
        {
            // Mostrar indicador de actividad mientras se procesa el inicio de sesión
            activityIndicator.IsVisible = true;

            // Iniciar sesión con el correo electrónico y la contraseña proporcionados
            var authProvider = new FirebaseAuthProvider(new FirebaseConfig(YOUR_FIREBASE_API_KEY));
            var authResult = await authProvider.SignInWithEmailAndPasswordAsync(email, password);

            // Obtener el nombre de usuario del nodo "username" en la base de datos de Firebase
            var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);
            var usuario = await firebaseClient
                .Child("usuarios")
                .Child(authResult.User.LocalId)
                .Child("username")
                .OnceSingleAsync<string>();

            // Inicio de sesión exitoso, redirigir a la página de bienvenida
            await Navigation.PushAsync(new WelcomePage(usuario));
        }
        catch (FirebaseAuthException ex)
        {
            // Manejar errores de inicio de sesión
            await DisplayAlert("Error", ex.Reason.ToString(), "OK");
        }
        finally
        {
            // Ocultar el indicador de actividad después de que se complete el proceso de inicio de sesión
            activityIndicator.IsVisible = false;
        }
    }

    

    /*private async Task<bool> VerificarCaptchaAsync(string captchaToken)
    {
        var baseUrl = "http://localhost:5145/CaptchaVerification/verify"; // Asegúrate de que la URL sea correcta
        var captchaResponse = new { Token = captchaToken };
        using (var httpClient = new HttpClient())
        {
            var json = JsonSerializer.Serialize(captchaResponse);
            var content = new StringContent(json, Encoding.UTF8, "application/json");

            // Asegúrate de que el método HTTP y el endpoint coincidan con lo que tu backend espera.
            var response = await httpClient.PostAsync(baseUrl, content);
            return response.IsSuccessStatusCode;
        }
    }*/


    private async void OnRegisterClicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new Registro());
    }
}