namespace DaliApp;

public partial class CaptchaPopup : ContentPage
{
    public List<string> CorrectImages { get; set; }
    public List<string> SelectedImages { get; set; }
    public Action<bool> OnCaptchaVerified { get; set; }

    public CaptchaPopup(List<string> correctImages, Action<bool> onCaptchaVerified)
    {
        InitializeComponent();
        CorrectImages = correctImages;
        SelectedImages = new List<string>();
        OnCaptchaVerified = onCaptchaVerified;
        LoadCaptchaImages();
    }

    private void LoadCaptchaImages()
    {
        var images = new List<string>
            {
                "cat1.jpg", "dog1.jpg", "cat2.jpg", "dog2.jpg", "cat3.jpg", "dog3.jpg"
            };

        Random rnd = new Random();
        images = images.OrderBy(x => rnd.Next()).ToList(); // Mezcla aleatoriamente las imágenes

        CaptchaGrid.Children.Clear();

        int index = 0;

        for (int i = 0; i < 2; i++)
        {
            for (int j = 0; j < 3; j++)
            {
                if (index < images.Count)
                {
                    var imageName = images[index]; // Usamos una variable temporal para capturar el nombre de la imagen
                    var image = new Image
                    {
                        Source = ImageSource.FromFile(imageName),
                        WidthRequest = 100,
                        HeightRequest = 100
                    };
                    image.GestureRecognizers.Add(new TapGestureRecognizer
                    {
                        Command = new Command(() => OnImageTapped(image, imageName)), // Usamos la variable temporal aquí
                        NumberOfTapsRequired = 1
                    });
                    CaptchaGrid.Children.Add(image);
                    Grid.SetRow(image, i);
                    Grid.SetColumn(image, j);
                    index++;
                }
            }
        }
    }

    private void OnImageTapped(Image image, string imageName)
    {
        if (SelectedImages.Contains(imageName))
        {
            SelectedImages.Remove(imageName);
            image.Opacity = 1;
        }
        else
        {
            SelectedImages.Add(imageName);
            image.Opacity = 0.5;
        }
    }

    private async void OnVerifyCaptchaClicked(object sender, EventArgs e)
    {
        if (VerifyCaptcha())
        {
            await DisplayAlert("Correcto", "CAPTCHA verificado correctamente. Puedes continuar.", "OK");
            OnCaptchaVerified?.Invoke(true);
            await Navigation.PopModalAsync();
        }
        else
        {
            await DisplayAlert("Incorrecto", "La selección de imágenes es incorrecta. Inténtalo de nuevo.", "OK");
            SelectedImages.Clear();
            foreach (var child in CaptchaGrid.Children)
            {
                if (child is Image img)
                {
                    img.Opacity = 1;
                }
            }
            LoadCaptchaImages(); // Mezcla las imágenes nuevamente
        }
    }

    private bool VerifyCaptcha()
    {
        return CorrectImages.All(img => SelectedImages.Contains(img)) &&
               SelectedImages.All(img => CorrectImages.Contains(img));
    }
}
