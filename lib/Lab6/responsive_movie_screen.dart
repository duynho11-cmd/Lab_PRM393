import 'package:flutter/material.dart';

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

class ResponsiveMovieScreen extends StatefulWidget {
  const ResponsiveMovieScreen({super.key});

  @override
  State<ResponsiveMovieScreen> createState() =>
      _ResponsiveMovieScreenState();
}

class _ResponsiveMovieScreenState
    extends State<ResponsiveMovieScreen> {

  final List<Movie> allMovies = [
    Movie(
      title: 'Avengers',
      year: 2019,
      genres: ['Action'],
      posterUrl:
      'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500',
      rating: 4.8,
    ),
    Movie(
      title: 'Frozen',
      year: 2013,
      genres: ['Animation', 'Family'],
      posterUrl:
      'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?w=500',
      rating: 4.5,
    ),
    Movie(
      title: 'Joker',
      year: 2019,
      genres: ['Drama'],
      posterUrl:
      'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',
      rating: 4.7,
    ),
    Movie(
      title: 'Toy Story',
      year: 1995,
      genres: ['Animation', 'Comedy'],
      posterUrl:
      'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500',
      rating: 4.9,
    ),
  ];

  final List<String> genres = [
    'Action',
    'Drama',
    'Comedy',
    'Animation',
    'Family',
  ];

  final Set<String> selectedGenres = {};

  String searchQuery = '';
  String selectedSort = 'A-Z';

  @override
  Widget build(BuildContext context) {

    List<Movie> visibleMovies = allMovies.where((movie) {

      final matchesSearch =
      movie.title.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      final matchesGenre =
          selectedGenres.isEmpty ||
              movie.genres.any(
                    (g) => selectedGenres.contains(g),
              );

      return matchesSearch && matchesGenre;
    }).toList();

    switch (selectedSort) {
      case 'A-Z':
        visibleMovies.sort(
              (a, b) => a.title.compareTo(b.title),
        );
        break;

      case 'Z-A':
        visibleMovies.sort(
              (a, b) => b.title.compareTo(a.title),
        );
        break;

      case 'Year':
        visibleMovies.sort(
              (a, b) => b.year.compareTo(a.year),
        );
        break;

      case 'Rating':
        visibleMovies.sort(
              (a, b) => b.rating.compareTo(a.rating),
        );
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lab 6 - Responsive Movie Browser',
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Find a Movie',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                decoration: const InputDecoration(
                  hintText: 'Search movie...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: genres.map((genre) {

                  final selected =
                  selectedGenres.contains(genre);

                  return FilterChip(
                    label: Text(genre),
                    selected: selected,
                    onSelected: (value) {

                      setState(() {

                        if (selected) {
                          selectedGenres.remove(genre);
                        } else {
                          selectedGenres.add(genre);
                        }
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  const Text(
                    'Sort:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(width: 16),

                  DropdownButton<String>(
                    value: selectedSort,
                    items: const [

                      DropdownMenuItem(
                        value: 'A-Z',
                        child: Text('A-Z'),
                      ),

                      DropdownMenuItem(
                        value: 'Z-A',
                        child: Text('Z-A'),
                      ),

                      DropdownMenuItem(
                        value: 'Year',
                        child: Text('Year'),
                      ),

                      DropdownMenuItem(
                        value: 'Rating',
                        child: Text('Rating'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedSort = value!;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {

                    if (constraints.maxWidth < 800) {

                      return ListView.builder(
                        itemCount: visibleMovies.length,
                        itemBuilder: (context, index) {

                          final movie =
                          visibleMovies[index];

                          return Card(
                            margin:
                            const EdgeInsets.only(
                                bottom: 12),
                            child: ListTile(
                              leading: Image.network(
                                movie.posterUrl,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                              title: Text(movie.title),
                              subtitle: Text(
                                '${movie.year} • ⭐ ${movie.rating}',
                              ),
                            ),
                          );
                        },
                      );
                    }

                    return GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      children: visibleMovies.map((movie) {

                        return Card(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              Expanded(
                                child: Image.network(
                                  movie.posterUrl,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Padding(
                                padding:
                                const EdgeInsets.all(8),
                                child: Text(
                                  movie.title,
                                  style: const TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),

                              Padding(
                                padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 8),
                                child: Text(
                                  '${movie.year} • ⭐ ${movie.rating}',
                                ),
                              ),

                              const SizedBox(height: 8),
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}