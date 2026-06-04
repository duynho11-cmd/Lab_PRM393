import 'movie.dart';

final List<Movie> movies = [
  Movie(
    id: 1,
    title: 'Toy Adventure',
    posterUrl:
    'https://images.unsplash.com/photo-1558060370-d644479cb6f7?w=800',
    overview:
    'A colorful adventure where toys come alive and help children discover friendship, courage, and imagination.',
    genres: ['Adventure', 'Family', 'Animation'],
    rating: 4.8,
    trailers: [
      Trailer(title: 'Official Trailer', duration: '2:10'),
      Trailer(title: 'Behind the Scenes', duration: '3:25'),
    ],
  ),
  Movie(
    id: 2,
    title: 'Robot Hero',
    posterUrl:
    'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=800',
    overview:
    'A smart little robot protects a city of children and learns the meaning of kindness and teamwork.',
    genres: ['Sci-Fi', 'Kids', 'Action'],
    rating: 4.6,
    trailers: [
      Trailer(title: 'Robot Hero Trailer', duration: '2:40'),
      Trailer(title: 'Character Intro', duration: '1:35'),
    ],
  ),
  Movie(
    id: 3,
    title: 'Magic Bear',
    posterUrl:
    'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?w=800',
    overview:
    'A magical teddy bear takes children on a journey through dreamlands full of music, colors, and lessons.',
    genres: ['Fantasy', 'Family', 'Music'],
    rating: 4.9,
    trailers: [
      Trailer(title: 'Magic Bear Trailer', duration: '2:05'),
      Trailer(title: 'Music Clip', duration: '1:50'),
    ],
  ),
];