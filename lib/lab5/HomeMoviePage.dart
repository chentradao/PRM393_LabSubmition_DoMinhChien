import 'package:flutter/material.dart';

import '../models/movie.dart';
import 'MovieDetailPage.dart';

List<Movie> movies = [
  Movie(
      '001',
      'Avenger: Endgame',
      'https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_SX300.jpg',
      '''Adrift in space with no food or water, Tony Stark sends a message to Pepper Potts as his oxygen supply starts to dwindle. Meanwhile, the remaining Avengers -- Thor, Black Widow, Captain America and Bruce Banner -- must figure out a way to bring back their vanquished allies for an epic showdown with Thanos -- the evil demigod who decimated the planet and the universe.''',
      ['Action', 'Adventure', 'Drama'],
      8.4,
      []),
  Movie(
      '002',
      'Ant-Man and the Wasp: Quantumania',
      'https://m.media-amazon.com/images/M/MV5BODZhNzlmOGItMWUyYS00Y2Q5LWFlNzMtM2I2NDFkM2ZkYmE1XkEyXkFqcGdeQXVyMTU5OTA4NTIz._V1_SX300.jpg',
      '''Scott Lang and Hope Van Dyne, along with Hope's parents Janet Van Dyne and Hank Pym, and Scott's daughter Cassie Lang, are accidentally sucked into the Quantum Realm. Together, they must find a way to escape, but what secrets is Janet hiding? And who is the mysterious Kang the Conqueror, a man who has an interesting connection to the Avengers?''',
      ['Action', 'Adventure', 'Comedy'],
      6.1,
      []),
  Movie(
      '003',
      'The Godfather',
      'https://m.media-amazon.com/images/M/MV5BM2MyNjYxNmUtYTAwNi00MTYxLWJmNWYtYzZlODY3ZTk3OTFlXkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_SX300.jpg',
      '''The aging patriarch of an organized crime dynasty in postwar New York City transfers control of his clandestine empire to his reluctant youngest son.''',
      ['Crime', 'Drama'],
      9.2,
      []),
  Movie(
      '004',
      'The Dark Knight',
      'https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_SX300.jpg',
      '''When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.''',
      ['Action', 'Crime', 'Drama'],
      9.0,
      []),
];

class HomeMoviePage extends StatefulWidget {
  const HomeMoviePage({super.key});
  @override
  State<HomeMoviePage> createState() => _HomeMoviePageState();
}

class _HomeMoviePageState extends State<HomeMoviePage> {
  void navigateMovieDetail(Movie movie) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => MovieDetailPage(movie: movie)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Movies'),
      ),
      body: ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return SizedBox(
              height: 220,
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(4), bottomLeft: Radius.circular(4)),
                        child: Image.network(
                          movie.posterUrl,
                          fit: BoxFit.cover,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(movie.title,
                                style: Theme.of(context).textTheme.titleLarge,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6.0,
                              runSpacing: 4.0,
                              children: movie.genres.map((genre) => Chip(
                                label: Text(genre),
                                backgroundColor: Colors.blue.shade50,
                                visualDensity: VisualDensity.compact,
                              )).toList(),
                            ),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber, size: 20),
                                    const SizedBox(width: 5),
                                    Text(movie.rating.toString(), style: Theme.of(context).textTheme.titleSmall),
                                  ],
                                ),
                                IconButton(
                                    onPressed: () => navigateMovieDetail(movie),
                                    icon: Icon(Icons.navigate_next))
                              ],
                            )
                          ],                          
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          }),
    );
  }
}
