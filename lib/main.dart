// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For clipboard

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket Booking Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/booking': (context) => const BookingScreen(),
        '/result': (context) => const ResultScreen(),
      },
    );
  }
}

//
// ────────────────────────────────
//  HOME SCREEN
// ────────────────────────────────
//
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Ticket Home'),
        backgroundColor: scheme.primary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.movie_creation_outlined,
                  size: 100, color: Colors.redAccent),
              const SizedBox(height: 16),
              const Text(
                'Welcome to Movie Ticket Booking 🎬',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Book tickets easily, check what’s playing, or see upcoming releases!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                icon: const Icon(Icons.local_movies),
                label: const Text('Book a Ticket'),
                onPressed: () => Navigator.pushNamed(context, '/booking'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Now Showing'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Now Showing: Avengers, Inception...')),
                  );
                },
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                icon: const Icon(Icons.schedule),
                label: const Text('Upcoming Movies'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Upcoming: Inside Out 2, Gladiator II...')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// ────────────────────────────────
//  BOOKING SCREEN
// ────────────────────────────────
//
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedMovie;
  String? _selectedTime;
  final TextEditingController _seatController = TextEditingController();

  final List<String> _movies = [
    'Avengers: Endgame',
    'Inception',
    'Interstellar',
    'Oppenheimer',
    'Inside Out 2',
  ];

  final List<String> _showTimes = [
    '10:00 AM',
    '1:30 PM',
    '4:30 PM',
    '7:00 PM',
    '9:30 PM',
  ];

  @override
  void dispose() {
    _seatController.dispose();
    super.dispose();
  }

  void _bookTicket() {
    if (_formKey.currentState!.validate()) {
      final details =
          '🎬 Movie: $_selectedMovie\n🕒 Showtime: $_selectedTime\n💺 Seat: ${_seatController.text}';
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Booking Confirmed!')),
      );

      // Navigate to result screen
      Navigator.pushNamed(context, '/result', arguments: details);
    }
  }

  void _resetForm() {
    setState(() {
      _selectedMovie = null;
      _selectedTime = null;
      _seatController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Your Ticket'),
        backgroundColor: scheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text('Select Movie:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedMovie,
                hint: const Text('Choose a movie'),
                items: _movies
                    .map((movie) =>
                        DropdownMenuItem(value: movie, child: Text(movie)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedMovie = value),
                validator: (value) =>
                    value == null ? 'Please select a movie' : null,
              ),
              const SizedBox(height: 16),
              const Text('Select Showtime:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedTime,
                hint: const Text('Choose a showtime'),
                items: _showTimes
                    .map((time) =>
                        DropdownMenuItem(value: time, child: Text(time)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedTime = value),
                validator: (value) =>
                    value == null ? 'Please select a showtime' : null,
              ),
              const SizedBox(height: 16),
              const Text('Enter Seat Number:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _seatController,
                decoration: const InputDecoration(
                  hintText: 'e.g., A12',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter seat number' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                icon: const Icon(Icons.confirmation_number),
                label: const Text('Confirm Booking'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: scheme.primary,
                    foregroundColor: Colors.white),
                onPressed: _bookTicket,
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Form'),
                onPressed: _resetForm,
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                icon: const Icon(Icons.local_offer),
                label: const Text('View Offers'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Today’s Offer: 20% off on Oppenheimer tickets!')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// ────────────────────────────────
//  RESULT SCREEN
// ────────────────────────────────
//
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    final String bookingInfo = (args is String) ? args : '—';
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Summary'),
        backgroundColor: scheme.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Your Booking Details:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: SelectableText(bookingInfo,
                    style: const TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.copy),
              label: const Text('Copy Booking Info'),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: bookingInfo));
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Copied to clipboard')));
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Book Another Ticket'),
              onPressed: () => Navigator.pushNamed(context, '/booking'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.home),
              label: const Text('Back to Home'),
              onPressed: () =>
                  Navigator.popUntil(context, ModalRoute.withName('/')),
            ),
          ],
        ),
      ),
    );
  }
}
