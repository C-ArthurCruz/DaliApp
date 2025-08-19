using Firebase.Database;
using Firebase.Auth;
using Microsoft.Maui.Controls;
using Firebase.Database.Query;
using Microsoft.Extensions.DependencyInjection;
using FirebaseAuth;



namespace DaliApp;


public partial class WelcomePage : ContentPage
{

    private string _userId;
    public WelcomePage(string username)
    {
        InitializeComponent();
        lblUserName.Text = $"{username}";
        _userId = username;
    }
    private async void OpenMenuButton_Clicked(object sender, EventArgs e)
    {
        // Verificar si sender es nulo
        if (sender is Button button)
        {
            // Aquí debes definir el contenido de tu menú lateral desplegable
            var menuItems = new List<string> { "Contactos", "Acerca de", "Cerrar sesión" };

            // Crear un ListView para representar las opciones del menú
            var listView = new ListView();
            listView.ItemsSource = menuItems;

            // Manejar el evento ItemTapped para cerrar el menú cuando se selecciona una opción
            listView.ItemTapped += async (listSender, listArgs) =>
            {
                // Aquí puedes manejar la opción seleccionada
                var selectedItem = (string)listArgs.Item;
                if (selectedItem == "Cerrar sesión")
                {
                    // Realizar el proceso de cierre de sesión
                    // Por ejemplo, puedes limpiar la información de autenticación y regresar a la página de inicio de sesión
                    // Cerrar la sesión del usuario actual

                    try
                    {
                        // Eliminar el token de autenticación almacenado localmente
                        await SecureStorage.SetAsync("AuthToken", string.Empty);
                        // El usuario ha cerrado sesión correctamente
                        // Puedes redirigirlo a otra página o realizar otras acciones necesarias
                        // Redirigir a la página de inicio de sesión
                        await Navigation.PushAsync(new Login());

                        // Cerrar el menú
                       // await button.Navigation?.PopModalAsync();
                    }
                    catch (Exception ex)
                    {
                        // Maneja cualquier error que pueda ocurrir al cerrar sesión
                        Console.WriteLine($"Error al cerrar sesión: {ex.Message}");
                    }

                     
                }
                else
                {
                    // Aquí puedes manejar otras opciones del menú
                    // Por ejemplo, puedes navegar a una página específica o realizar otras acciones
                    await DisplayAlert("Opción seleccionada", $"Seleccionaste: {selectedItem}", "OK");

                    // Cerrar el menú
                    await button.Navigation?.PopModalAsync();
                }
            };

            // Colocar el ListView dentro de un StackLayout o cualquier otro contenedor que desees
            var menuContent = new StackLayout
            {
                Children = { listView }
            };

            // Crear una nueva página para el menú desplegable
            var menuPage = new ContentPage
            {
                Content = menuContent
            };

            // Mostrar el menú desplegable como una página modal
            await button.Navigation?.PushModalAsync(menuPage);
        }
    }

    private async void LogoutButton_Clicked(object sender, EventArgs e)
    {
        // Aquí deberías cerrar la sesión del usuario actual
        // Por ejemplo, utilizando FirebaseAuth
        // await FirebaseAuth.SignOutAsync();
        // Una vez cerrada la sesión, puedes redirigir al usuario a la página de inicio de sesión
        // Aquí asumimos que LoginPage es la página de inicio de sesión
        await Navigation.PushAsync(new Login());
    }

    private async void ReserveButton_Clicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new ReservasPage(_userId));
    }

    private async void CheckAvailabilityButton_Clicked(object sender, EventArgs e)
    {
        
    }

    private void ViewMenuButton_Clicked(object sender, EventArgs e)
    {

    }

    private void MakePaymentButton_Clicked(object sender, EventArgs e)
    {

    }
}