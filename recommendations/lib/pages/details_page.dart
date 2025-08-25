import 'package:flutter/material.dart';
import 'package:recommendations/component/moviecell.dart';
import 'package:recommendations/model/movie_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DetailsPage extends StatefulWidget {
  final MovieModel movieModel;
  const DetailsPage({super.key, required this.movieModel});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late final Future<dynamic> relatedMovieFuture;
  @override
  void initState() {
    relatedMovieFuture = Supabase.instance.client.rpc("get_related_movies",
        params: {
          'embedding': widget.movieModel.embedding,
          'movie_id': widget.movieModel.id
        });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movieModel.title)),
      body: ListView(
        children: [
          Image.network(widget.movieModel.imageUrl),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(widget.movieModel.releaseDate,
                    style: TextStyle(color: Colors.grey)),
                SizedBox(height: 8),
                Text(widget.movieModel.title, style: TextStyle(fontSize: 16)),
                SizedBox(height: 8),
                Text(widget.movieModel.overview),
                SizedBox(height: 8),
              ],
            ),
          ),
          FutureBuilder(
            future: relatedMovieFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CircularProgressIndicator());
              }
              final movies = List<Map<String, dynamic>>.from(snapshot.data)
                  .map(MovieModel.fromMap)
                  .toList();
              return Wrap(
                children: movies
                    .map((movie) => InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    DetailsPage(movieModel: movie)));
                          },
                          child: FractionallySizedBox(
                            widthFactor: 0.5,
                            child: MovieCell(movieModel: movie),
                          ),
                        ))
                    .toList(),
              );
            },
          )
        ],
      ),
    );
  }
}
