using Firebase.Auth;
using Firebase.Database;
using Microsoft.Maui;
using Microsoft.Maui.Controls;
using Firebase.Database.Query;
using System;
using System.Threading.Tasks;
using DaliApp.Models;

namespace DaliApp;

public partial class ReservasPage : ContentPage
{
    private string _userId_;
    public DateTime FechaReserva { get; set; }
    public TimeSpan HoraReserva { get; set; }

    public ReservasPage(string _userId)
	{
		InitializeComponent();
        _userId_ = _userId;
        // Establecer la fecha y hora predeterminadas
        FechaReserva = DateTime.Now.Date;
        HoraReserva = DateTime.Now.TimeOfDay;
    }

    private async void ConfirmarReserva_Clicked(object sender, EventArgs e)
    {
        // Verificar si los campos de mesas y lugares están vacíos
        if (string.IsNullOrWhiteSpace(mesasEntry.Text) || string.IsNullOrWhiteSpace(lugaresEntry.Text))
        {
            // Mostrar mensaje de alerta
            await DisplayAlert("Incompleto", "Termine de seleccionar su reserva", "OK");
            return; // Salir del método
        }

        // Convertir los valores de mesas y lugares a números enteros
        int mesas, lugares;
        if (!int.TryParse(mesasEntry.Text, out mesas) || !int.TryParse(lugaresEntry.Text, out lugares))
        {
            // Mostrar mensaje de alerta si los valores no son válidos
            await DisplayAlert("Error", "Los valores de mesas y lugares deben ser números enteros", "OK");
            return; // Salir del método
        }

        // Crear una nueva reserva asociada al UID del usuario
        var reserva = new Reserva
        {
            
            Dia = FechaReserva.ToString("dd/MM/yyyy"),
            Hora = HoraReserva.ToString(@"hh\:mm"),
            NumeroDeMesas = mesas,
            NumeroDeLugares = lugares
        };

        // Enviar los datos de reserva a Firebase Realtime Database
        await EnviarReservaFirebase(reserva);

        // Mostrar mensaje de confirmación
        await DisplayAlert("Éxito", "Reserva confirmada", "OK");
    }

    private async Task EnviarReservaFirebase(Reserva reserva)
    {
        string YOUR_FIREBASE_API_KEY = "AIzaSyCo8XE9nri0OFyX9yIpnnOKC8mUBEHPLFs";
        string YOUR_FIREBASE_DATABASE_URL = "https://daliapp-53fbe-default-rtdb.firebaseio.com/"

;

        // Inicializar FirebaseClient
        var firebaseClient = new FirebaseClient(YOUR_FIREBASE_DATABASE_URL);

        // Enviar los datos de reserva a Firebase Realtime Database bajo el UID del usuario
        await firebaseClient
            .Child("reservas")
            .Child(_userId_) // Utilizar el UID del usuario como clave
            .PostAsync(reserva);
    }
}