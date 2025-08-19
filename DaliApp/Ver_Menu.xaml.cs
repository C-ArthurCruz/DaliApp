using Firebase.Database;
using Microsoft.Maui.Controls;
using System;
using System.Linq;
using System.Threading.Tasks;
using DaliApp.Helpers;
using Firebase.Database.Query;

namespace DaliApp
{
    public partial class Ver_Menu : ContentPage
    {
        private double currentScale = 1;
        private double startScale = 1;
        private double xOffset = 0;
        private double yOffset = 0;

        public Ver_Menu()
        {
            InitializeComponent();
        }

        private async void OnViewMenuImageClicked(object sender, EventArgs e)
        {
            await DisplayImage("menu");
        }

        private async void OnViewSpecialsImageClicked(object sender, EventArgs e)
        {
            await DisplayImage("specials");
        }

        private async void OnViewDailyMenuImageClicked(object sender, EventArgs e)
        {
            await DisplayImage("dailyMenu");
        }

        private async Task DisplayImage(string category)
        {
            var imageUrl = await GetImageUrlFromDatabase(category);
            if (!string.IsNullOrEmpty(imageUrl))
            {
                displayImage.Source = ImageSource.FromUri(new Uri(imageUrl));
                imageScrollView.IsVisible = true;
            }
            else
            {
                await DisplayAlert("Error", "No se encontró la imagen.", "OK");
                imageScrollView.IsVisible = false;
            }
        }

        private async Task<string> GetImageUrlFromDatabase(string category)
        {
            try
            {
                var firebaseClient = new FirebaseClient(FirebaseHelper.FirebaseDatabaseUrl);
                var images = await firebaseClient
                    .Child("imagenes")
                    .Child(category)
                    .OnceAsync<dynamic>();

                // Log de la cantidad de imágenes recuperadas
                Console.WriteLine($"Recuperadas {images.Count} imágenes para la categoría {category}");

                var validImages = images
                    .Where(img => img?.Object != null && img.Object.Url != null)
                    .ToList();

                // Log de la cantidad de imágenes válidas
                Console.WriteLine($"Imágenes válidas después del filtro: {validImages.Count}");

                if (!validImages.Any())
                {
                    return null;
                }

                var highestNumberImage = validImages
                    .OrderByDescending(img => int.TryParse(img.Key, out int key) ? key : int.MinValue)
                    .FirstOrDefault();

                // Log de la imagen con la clave más alta
                Console.WriteLine($"Imagen con la clave más alta: {highestNumberImage?.Key}, URL: {highestNumberImage?.Object?.Url}");

                return highestNumberImage?.Object?.Url;
            }
            catch (Exception ex)
            {
                // Log del error en caso de excepción
                Console.WriteLine($"Error al obtener la URL de la imagen: {ex.Message}");
                return null;
            }
        }

        void OnPinchUpdated(object sender, PinchGestureUpdatedEventArgs e)
        {
            if (e.Status == GestureStatus.Started)
            {
                startScale = displayImage.Scale;
                displayImage.AnchorX = 0;
                displayImage.AnchorY = 0;
            }

            if (e.Status == GestureStatus.Running)
            {
                currentScale = Math.Max(1, startScale * e.Scale);

                double renderedX = displayImage.X + xOffset;
                double deltaX = renderedX / Width;
                double deltaWidth = Width / (displayImage.Width * startScale);
                double originX = (e.ScaleOrigin.X - deltaX) * deltaWidth;

                double renderedY = displayImage.Y + yOffset;
                double deltaY = renderedY / Height;
                double deltaHeight = Height / (displayImage.Height * startScale);
                double originY = (e.ScaleOrigin.Y - deltaY) * deltaHeight;

                double targetX = xOffset - (originX * displayImage.Width) * (currentScale - startScale);
                double targetY = yOffset - (originY * displayImage.Height) * (currentScale - startScale);

                displayImage.TranslationX = Math.Max(Math.Min(0, targetX), -displayImage.Width * (currentScale - 1));
                displayImage.TranslationY = Math.Max(Math.Min(0, targetY), -displayImage.Height * (currentScale - 1));

                displayImage.Scale = currentScale;
            }

            if (e.Status == GestureStatus.Completed)
            {
                xOffset = displayImage.TranslationX;
                yOffset = displayImage.TranslationY;
            }
        }
    }
}