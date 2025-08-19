using System.Collections.Generic;

namespace DaliApp;

public partial class ReserUsuario : ContentPage
{
    private string _userId;

    public ReserUsuario(string username)
    {
        InitializeComponent();
        lblUserName.Text = username;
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
                    // Aquí asumimos que tienes un método llamado Logout que realiza esta operación
                    await Navigation.PopToRootAsync(); // Esto regresa a la página principal
                                                       // Deshabilitar la navegación de regreso a esta página
                    Navigation.RemovePage(this);
                }
                else
                {
                    // Aquí puedes manejar otras opciones del menú
                    // Por ejemplo, puedes navegar a una página específica o realizar otras acciones
                    await DisplayAlert("Opción seleccionada", $"Seleccionaste: {selectedItem}", "OK");
                }

                // Cerrar el menú
                ((ListView)listSender).SelectedItem = null; // Desmarcar el elemento seleccionado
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

    private async void ReservacionesButton_Clicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new ReservasPendientes(_userId));
    }

    private async void DisponibilidadMesasButton_Clicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new DisponibilidadRest(_userId));
    }

    private async void EditarMenuButton_Clicked(object sender, EventArgs e)
    {
        await Navigation.PushAsync(new Subir_Menu());  
    }

    
}
