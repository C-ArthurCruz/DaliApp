using Firebase.Auth;
using Firebase.Database;
using Firebase.Database.Query;

namespace DaliApp
{
    public partial class Registro : ContentPage
    {

        // Agrega tu API key y URL de la base de datos de Firebase
        private string YOUR_FIREBASE_API_KEY = "AIzaSyCo8XE9nri0OFyX9yIpnnOKC8mUBEHPLFs";
        private string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";

        public Registro()
        {
            InitializeComponent();
        }
        private async void OnRegisterClicked(object sender, EventArgs e)
        {
            string email = txtEmail.Text;
            string password = txtPassword.Text;
            string username = txtUsername.Text;

            string YOUR_FIREBASE_API_KEY = "AIzaSyCo8XE9nri0OFyX9yIpnnOKC8mUBEHPLFs";
            string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";





            try
            {
                activityIndicator.IsVisible = true;
                var authProvider = new FirebaseAuthProvider(new FirebaseConfig(YOUR_FIREBASE_API_KEY));
                var authResult = await authProvider.CreateUserWithEmailAndPasswordAsync(email, password);

                // Guardar el nombre de usuario en Firebase Realtime Database
                var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);
                await firebaseClient
                    .Child("usuarios")
                    .Child(authResult.User.LocalId)
                    .Child("username")
                    .PutAsync(username);



                // Registro exitoso
                await DisplayAlert("Registro Exitoso", "Usuario registrado correctamente.", "OK");
                await Navigation.PushAsync(new Login());
            }
            catch (FirebaseAuthException ex)
            {
                // Manejar errores de autenticación
                await DisplayAlert("Error", ex.Reason.ToString(), "OK");
            }
            finally
            {
                activityIndicator.IsVisible = false;
            }
        }

        private async void OnLoginClicked(object sender, EventArgs e)
        {
            await Navigation.PushAsync(new Login());
        }
    }

}
