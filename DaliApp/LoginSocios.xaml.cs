using Firebase.Auth;
using Firebase.Database;
using Microsoft.Maui.Controls;
using Firebase.Database.Query;
using System.Collections.Generic;
using System;
using System.Linq;
using System.Threading.Tasks;

namespace DaliApp
{
    public partial class LoginSocios : ContentPage
    {
        private List<string> correctImages = new List<string> { "cat1.jpg", "cat2.jpg", "cat3.jpg" };

        public LoginSocios()
        {
            InitializeComponent();
        }

        private async void OnLoginClicked(object sender, EventArgs e)
        {
            var captchaPopup = new CaptchaPopup(correctImages, async (isCaptchaVerified) =>
            {
                if (isCaptchaVerified)
                {
                    string email = txtEmail.Text;
                    string password = txtPassword.Text;

                    string YOUR_FIREBASE_API_KEY = "AIzaSyCo8XE9nri0OFyX9yIpnnOKC8mUBEHPLFs";
                    string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";


                    if (email.Equals("daliapp071@gmail.com", StringComparison.OrdinalIgnoreCase))
                    {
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
                            await Navigation.PushAsync(new ReserUsuario(usuario));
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
                    else
                    {
                        // Aquí colocas la lógica para mostrar un mensaje de error
                        await DisplayAlert("Error", "Correo electrónico inválido", "OK");
                    }
                }
            });

            await Navigation.PushModalAsync(captchaPopup);
        }
    }
}
