using System.Windows;

namespace HelloWorld
{
    public partial class MainWindow : Window
    {
        private readonly Message[] messages = new[]
        {
            new Message { Text = "Hello World!", Subtitle = "Welcome to my colorful web page", Emoji = "👋" },
            new Message { Text = "Greetings!", Subtitle = "You clicked the button!", Emoji = "🎉" },
            new Message { Text = "Hi There!", Subtitle = "Having fun yet?", Emoji = "😄" },
            new Message { Text = "Howdy!", Subtitle = "Click again for more!", Emoji = "🌟" },
            new Message { Text = "Bonjour!", Subtitle = "That's French for Hello!", Emoji = "🥐" },
            new Message { Text = "Hola!", Subtitle = "Now we're speaking Spanish!", Emoji = "🌮" },
            new Message { Text = "Ciao!", Subtitle = "Italian greetings are the best!", Emoji = "🍕" },
            new Message { Text = "Namaste!", Subtitle = "Peace and love to you!", Emoji = "🙏" }
        };

        private int currentIndex = 0;

        public MainWindow()
        {
            InitializeComponent();
        }

        private void ChangeMessageButton_Click(object sender, RoutedEventArgs e)
        {
            currentIndex = (currentIndex + 1) % messages.Length;
            var currentMessage = messages[currentIndex];

            TitleText.Text = currentMessage.Text;
            SubtitleText.Text = currentMessage.Subtitle;
            EmojiText.Text = currentMessage.Emoji;
        }

        private record Message
        {
            public required string Text { get; init; }
            public required string Subtitle { get; init; }
            public required string Emoji { get; init; }
        }
    }
}
