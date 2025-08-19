using Firebase.Auth;
using Firebase.Database;
using Microsoft.Maui;
using Microsoft.Maui.Controls;
using Firebase.Database.Query;
using System;
using System.Threading.Tasks;
using DaliApp.Models;

namespace DaliApp;

public partial class DisponibilidadRest : ContentPage
{
    private string _userID;
    private string selectedTable = string.Empty;
    private DateTime selectedDate;
    private readonly FirebaseClient firebaseClient;

    public DisponibilidadRest(string _userId)
    {
        InitializeComponent();
        _userID = _userId;
        firebaseClient = new FirebaseClient("https://daliapp-53fbe-default-rtdb.firebaseio.com/");
        datePicker.DateSelected += DatePicker_DateSelected;
    }

    private void DatePicker_DateSelected(object sender, DateChangedEventArgs e)
    {
        selectedDate = e.NewDate;
    }

    private void OnButtonClicked(object sender, EventArgs e)
    {
        if (sender is Button button)
        {
            selectedTable = button.Text;
            SelectedTableLabel.Text = $"Mesa seleccionada: {selectedTable}";
        }
    }

    private async void OnLiberarButtonClicked(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(selectedTable) && selectedDate != default(DateTime))
        {
            var table = await firebaseClient
                .Child("Mesasss")
                .Child(selectedTable)
                .Child(selectedDate.ToString("dd-MM-yyyy"))
                .OnceSingleAsync<Table>();

            if (table != null && table.available)
            {
                await DisplayAlert("Error", "Esta mesa ya está liberada, seleccione otra.", "OK");
            }
            else
            {
                await firebaseClient
                    .Child("Mesasss")
                    .Child(selectedTable)
                    .Child(selectedDate.ToString("dd-MM-yyyy"))
                    .PutAsync(new Table { available = true });

                await DisplayAlert("Éxito", $"La mesa {selectedTable} ha sido liberada", "OK");

                selectedTable = string.Empty;
                SelectedTableLabel.Text = string.Empty;
            }
        }
        else
        {
            await DisplayAlert("Error", "Por favor, selecciona una mesa y una fecha primero.", "OK");
        }
    }

    public class Table
    {
        public bool available { get; set; }
        public string userId { get; set; }
    }
}

