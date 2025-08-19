using Firebase.Database;
using Firebase.Database.Query;
using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.Maui.Controls;
using DaliApp.Models;

namespace DaliApp;

public partial class ReservasPendientes : ContentPage
{
    private ObservableCollection<Reserva> _reservas = new ObservableCollection<Reserva>();
    private Reserva _selectedReserva;
    private string _userId_;

    public ReservasPendientes(string userId)
    {
        InitializeComponent();
        _userId_ = userId;
    }

    private async void OnLoadReservasClicked(object sender, EventArgs e)
    {
        string username = userNameEntry.Text; // Obtener el nombre de usuario del TextBox
        if (!string.IsNullOrEmpty(username))
        {
            await LoadReservasFromFirebase(username);
        }
    }

    private async Task LoadReservasFromFirebase(string username)
    {
        try
        {
            string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";
            var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);

            var userReservas = await firebaseClient
                .Child("reservasss")
                .Child(username)  // Usar el nombre de usuario para acceder directamente a sus reservas
                .OnceAsync<Reserva>();

            _reservas.Clear();

            foreach (var reserva in userReservas)
            {
                _reservas.Add(new Reserva
                {
                    Dia = reserva.Object.Dia,
                    Hora = reserva.Object.Hora,
                    NumeroDeMesa = reserva.Object.NumeroDeMesa,
                    NumeroDeLugares = reserva.Object.NumeroDeLugares
                });
            }

            listView.ItemsSource = _reservas;
            btnAceptar.IsEnabled = _reservas.Count > 0; // Habilitar el botón "Aceptar" si hay reservas cargadas
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", $"Error al cargar las reservas para el usuario {username}: {ex.Message}", "OK");
        }
    }

    private void OnReservaSelected(object sender, SelectedItemChangedEventArgs e)
    {
        _selectedReserva = e.SelectedItem as Reserva;
    }

    private async void OnAceptarClicked(object sender, EventArgs e)
    {
        if (_selectedReserva != null)
        {
            string username = userNameEntry.Text;

            // Convertir el día de la reserva a DateTime
            DateTime diaOriginal = DateTime.ParseExact(_selectedReserva.Dia, "dd/MM/yyyy", null);

            // Eliminar la reserva de Firebase
            await EliminarReservaFirebase(username, _selectedReserva);

            // Poner disponible de nuevo la mesa en Firebase
            await HacerMesaDisponibleFirebase(_selectedReserva.NumeroDeMesa, diaOriginal);

            // Eliminar la reserva de la colección y desactivar el botón "Aceptar" si no hay más reservas
            _reservas.Remove(_selectedReserva);
            _selectedReserva = null;
            listView.SelectedItem = null; // Deseleccionar el elemento en ListView
            btnAceptar.IsEnabled = _reservas.Count > 0;

            await DisplayAlert("Éxito", "Reserva eliminada y mesa puesta disponible", "OK");
        }
        else
        {
            await DisplayAlert("Error", "No se ha seleccionado ninguna reserva", "OK");
        }
    }

    private async Task EliminarReservaFirebase(string username, Reserva reserva)
    {
        try
        {
            string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";
            var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);

            var reservaToDelete = (await firebaseClient
                .Child("reservasss")
                .Child(username)
                .OnceAsync<Reserva>())
                .FirstOrDefault(a => a.Object.Dia == reserva.Dia && a.Object.Hora == reserva.Hora && a.Object.NumeroDeMesa == reserva.NumeroDeMesa);

            if (reservaToDelete != null)
            {
                await firebaseClient.Child("reservasss").Child(username).Child(reservaToDelete.Key).DeleteAsync();
            }
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", $"Error al eliminar la reserva: {ex.Message}", "OK");
        }
    }

    private async Task HacerMesaDisponibleFirebase(string numeroDeMesa, DateTime diaOriginal)
    {
        try
        {
            string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/";
            var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);

            // Poner disponible la mesa en la fecha original
            await firebaseClient
                .Child("Mesasss")
                .Child(numeroDeMesa)
                .Child(diaOriginal.ToString("dd-MM-yyyy"))
                .PutAsync(new { available = true });

            // Agregar un año a la fecha original
            var diaModificado = diaOriginal.AddYears(1);

            // Poner disponible la mesa en la nueva fecha
            await firebaseClient
                .Child("Mesasss")
                .Child(numeroDeMesa)
                .Child(diaModificado.ToString("dd-MM-yyyy"))
                .PutAsync(new { available = true });
        }
        catch (Exception ex)
        {
            await DisplayAlert("Error", $"Error al poner disponible la mesa: {ex.Message}", "OK");
        }
    }
}


