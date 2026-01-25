import 'package:demo_project/models/movie.dart';
import 'package:flutter/material.dart';


class MovieDetailPage extends StatefulWidget{
  final Movie movie;
  const MovieDetailPage({required this.movie,super.key});
  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}
class _MovieDetailPageState extends State<MovieDetailPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.movie.title),
      ),
      body: Column(
        children: [
          Image(image: NetworkImage(widget.movie.posterUrl),width: 500,height: 450,),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6.0,
            runSpacing: 4.0,
            children: widget.movie.genres.map((genre) => Chip(
              label: Text(genre),
              backgroundColor: Colors.blue.shade50,
              visualDensity: VisualDensity.compact,
            )).toList(),
          ),
          Text(widget.movie.overview),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
              ),
              Expanded(
                flex: 1,
                child: IconButton(onPressed: (){}, icon: Icon(Icons.share)),
              ),
              Expanded(
                flex: 1,
                child: IconButton(onPressed: (){}, icon: Icon(Icons.star)),
              )
            ],
          )
        ],
      )
    );
  }
}
