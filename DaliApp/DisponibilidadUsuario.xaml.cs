using Firebase.Database;
using Microsoft.Maui.Controls;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Threading.Tasks;
using DaliApp.Models;

namespace DaliApp;

public partial class DisponibilidadUsuario : ContentPage
{
    private readonly FirebaseClient firebaseClient;
    private string _userID;

    public DisponibilidadUsuario(string _userId)
    {
        InitializeComponent();
        _userID = _userId;
        firebaseClient = new FirebaseClient("https://daliapp-53fbe-default-rtdb.firebaseio.com/");
    }

    private async void OnVerDisponibilidadClicked(object sender, EventArgs e)
    {
        DateTime selectedDate = FechaPicker.Date;
        string formattedDate = selectedDate.ToString("dd-MM-yyyy");

        // Recupera las mesas disponibles de Firebase para la fecha seleccionada
        var mesas = await firebaseClient
            .Child("Mesasss")
            .OnceAsync<Dictionary<string, Dictionary<string, bool>>>();

        // Oculta todos los botones de mesas antes de mostrar los disponibles
        ButtonMesa1.IsVisible = false;
        ButtonMesa2.IsVisible = false;
        ButtonMesa3.IsVisible = false;
        ButtonMesa4.IsVisible = false;
        ButtonMesa5.IsVisible = false;
        ButtonMesa6.IsVisible = false;
        ButtonMesa7.IsVisible = false;
        ButtonMesa8.IsVisible = false;

        // Revisa cada mesa y actualiza la visibilidad de los botones correspondientes
        foreach (var mesa in mesas)
        {
            // Agregar depuración para verificar los datos recuperados
            Console.WriteLine($"Mesa: {mesa.Key}, Data: {string.Join(", ", mesa.Object.Select(d => $"{d.Key}: {d.Value}"))}");

            foreach (var dateEntry in mesa.Object)
            {
                // Agregar depuración para verificar la comparación de fechas
                Console.WriteLine($"Comparando {dateEntry.Key} con {formattedDate}");

                if (dateEntry.Key == formattedDate && dateEntry.Value.TryGetValue("available", out bool isAvailable) && isAvailable)
                {
                    switch (mesa.Key)
                    {
                        case "uno":
                            ButtonMesa1.IsVisible = true;
                            break;
                        case "dos":
                            ButtonMesa2.IsVisible = true;
                            break;
                        case "tres":
                            ButtonMesa3.IsVisible = true;
                            break;
                        case "cuatro":
                            ButtonMesa4.IsVisible = true;
                            break;
                        case "cinco":
                            ButtonMesa5.IsVisible = true;
                            break;
                        case "seis":
                            ButtonMesa6.IsVisible = true;
                            break;
                        case "siete":
                            ButtonMesa7.IsVisible = true;
                            break;
                        case "ocho":
                            ButtonMesa8.IsVisible = true;
                            break;
                    }
                }
            }
        }
    }
}







