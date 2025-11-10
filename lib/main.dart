import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// 🎬 Movie Ticket Booking App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Ticket Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Movie model
class Movie {
  final String title;
  final String director;

  const Movie({required this.title, required this.director});
}

/// Home Page displaying movies
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Movie> movies = const [
    Movie(title: "RRR", director: "S. S. Rajamouli"),
    Movie(title: "Jawan", director: "Atlee"),
    Movie(title: "Vikram", director: "Lokesh Kanagaraj"),
    Movie(title: "KGF Chapter 2", director: "Prashanth Neel"),
    Movie(title: "Leo", director: "Lokesh Kanagaraj"),
    Movie(title: "Pushpa: The Rise", director: "Sukumar"),
    Movie(title: "Pathaan", director: "Siddharth Anand"),
    Movie(title: "Baahubali: The Beginning", director: "S. S. Rajamouli"),
    Movie(title: "Drishyam 2", director: "Abhishek Pathak"),
    Movie(title: "Chennai Express", director: "Rohit Shetty"),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Ticket Booking"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Now Showing 🎥",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final movie = movies[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: ListTile(
                      leading:
                          const Icon(Icons.movie, color: Colors.redAccent),
                      title: Text(movie.title),
                      subtitle: Text("Director: ${movie.director}"),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingForm(movies: movies),
                    ),
                  );
                },
                icon: const Icon(Icons.local_activity),
                label: const Text("Book Tickets"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// StatefulWidget: Booking Form
class BookingForm extends StatefulWidget {
  final List<Movie> movies;
  const BookingForm({super.key, required this.movies});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ticketsController = TextEditingController();

  String? _selectedMovie;
  String _confirmationMessage = "";

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _confirmationMessage =
            "🎟️ Booking Confirmed!\nThank you, ${_nameController.text}!\nMovie: '$_selectedMovie'\nTickets: ${_ticketsController.text}\nEnjoy the show! 🍿";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Booking submitted for $_selectedMovie")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Ticket Booking Form"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty) ? "Enter your name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email Address",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your email";
                  }
                  if (!value.contains("@")) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Select Movie",
                  border: OutlineInputBorder(),
                ),
                items: widget.movies
                    .map((movie) => DropdownMenuItem(
                          value: movie.title,
                          child: Text(movie.title),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMovie = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a movie" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ticketsController,
                decoration: const InputDecoration(
                  labelText: "Number of Tickets",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter number of tickets";
                  }
                  if (int.tryParse(value) == null || int.parse(value) <= 0) {
                    return "Enter a valid number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _submitForm,
                child: const Text("Book Now"),
              ),
              const SizedBox(height: 20),
              if (_confirmationMessage.isNotEmpty)
                Center(
                  child: Text(
                    _confirmationMessage,
                    style: TextStyle(
                      fontSize: 16,
                      color: scheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}