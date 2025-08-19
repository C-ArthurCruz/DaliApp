using Firebase.Storage;
using Firebase.Database;
using Firebase.Database.Query;
using Microsoft.Maui.Controls;
using System;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using DaliApp.Helpers;

namespace DaliApp
{
    public partial class Subir_Menu : ContentPage
    {
        private string menuImagePath;
        private string specialsImagePath;
        private string dailyMenuImagePath;

        public Subir_Menu()
        {
            InitializeComponent();
        }

        private async void OnSelectMenuImageClicked(object sender, EventArgs e)
        {
            var result = await FilePicker.PickAsync(new PickOptions
            {
                PickerTitle = "Seleccionar Imagen de Menu",
                FileTypes = FilePickerFileType.Images
            });

            if (result != null)
            {
                menuImagePath = result.FullPath;
                menuImage.Source = ImageSource.FromFile(menuImagePath);
            }
        }

        private async void OnSelectSpecialsImageClicked(object sender, EventArgs e)
        {
            var result = await FilePicker.PickAsync(new PickOptions
            {
                PickerTitle = "Seleccionar Imagen de Especiales",
                FileTypes = FilePickerFileType.Images
            });

            if (result != null)
            {
                specialsImagePath = result.FullPath;
                specialsImage.Source = ImageSource.FromFile(specialsImagePath);
            }
        }

        private async void OnSelectDailyMenuImageClicked(object sender, EventArgs e)
        {
            var result = await FilePicker.PickAsync(new PickOptions
            {
                PickerTitle = "Seleccionar Imagen de Menu del Dia",
                FileTypes = FilePickerFileType.Images
            });

            if (result != null)
            {
                dailyMenuImagePath = result.FullPath;
                dailyMenuImage.Source = ImageSource.FromFile(dailyMenuImagePath);
            }
        }

        private async void OnUploadImagesClicked(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(menuImagePath) && string.IsNullOrEmpty(specialsImagePath) && string.IsNullOrEmpty(dailyMenuImagePath))
            {
                await DisplayAlert("Error", "Por favor, seleccione al menos una imagen antes de subir.", "OK");
                return;
            }

            // Subir solo las imágenes que han sido seleccionadas
            if (!string.IsNullOrEmpty(menuImagePath))
            {
                await UploadImageToFirebase(menuImagePath, "menu");
            }

            if (!string.IsNullOrEmpty(specialsImagePath))
            {
                await UploadImageToFirebase(specialsImagePath, "specials");
            }

            if (!string.IsNullOrEmpty(dailyMenuImagePath))
            {
                await UploadImageToFirebase(dailyMenuImagePath, "dailyMenu");
            }

            await DisplayAlert("Éxito", "Las imágenes se han subido correctamente.", "OK");
        }

        private async Task UploadImageToFirebase(string filePath, string category)
        {
            var stream = File.Open(filePath, FileMode.Open);

            // Obtener el contador actual (si es necesario para el nombre del archivo)
            var counter = await GetCounterValue(category);
            var fileName = counter.ToString(); // Utilizar el contador como nombre de archivo

            // Subir la imagen a Firebase Storage en la carpeta correspondiente
            var storageImage = await new FirebaseStorage(FirebaseHelper.FirebaseStorageUrl)
                .Child(category)
                .Child(fileName)
                .PutAsync(stream);

            string imageUrl = storageImage;

            // Guardar la URL en la base de datos
            await StoreImageUrlInDatabase(fileName, category, imageUrl);

            // Incrementar el contador en la base de datos (si es necesario para nuevos nombres de archivos)
            await IncrementCounter(category);
        }

        private async Task StoreImageUrlInDatabase(string fileName, string category, string imageUrl)
        {
            var firebaseClient = new FirebaseClient(FirebaseHelper.FirebaseDatabaseUrl);

            // Verificar si ya existe una imagen para la categoría y archivo especificados
            var existingImage = await firebaseClient
                .Child("imagenes")
                .Child(category)
                .Child(fileName)
                .OnceSingleAsync<dynamic>();

            if (existingImage != null)
            {
                // Si existe, eliminar la imagen anterior de Firebase Storage
                var storage = new FirebaseStorage(FirebaseHelper.FirebaseStorageUrl);
                var storageRef = storage.Child(category).Child(fileName);
                await storageRef.DeleteAsync();
            }

            // Actualizar la URL en la base de datos
            await firebaseClient
                .Child("imagenes")
                .Child(category)
                .Child(fileName)
                .PutAsync(new { Url = imageUrl });
        }

        private async Task<int> GetCounterValue(string category)
        {
            var firebaseClient = new FirebaseClient(FirebaseHelper.FirebaseDatabaseUrl);
            try
            {
                var counter = await firebaseClient
                    .Child("counters")
                    .Child(category)
                    .OnceSingleAsync<int>();
                return counter;
            }
            catch (FirebaseException ex)
            {
                // Si no existe el contador, inicializarlo en 0
                if (ex.ResponseData == "null")
                {
                    return 0;
                }
                throw;
            }
        }

        private async Task IncrementCounter(string category)
        {
            var firebaseClient = new FirebaseClient(FirebaseHelper.FirebaseDatabaseUrl);
            var counter = await GetCounterValue(category);
            await firebaseClient
                .Child("counters")
                .Child(category)
                .PutAsync(counter + 1);
        }
    }
}