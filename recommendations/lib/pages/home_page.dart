import 'package:flutter/material.dart';
import 'package:recommendations/component/moviecell.dart';
import 'package:recommendations/model/movie_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final movieFuture =
        Supabase.instance.client.from('movies').select().order('release_date');
    return Scaffold(
      body: FutureBuilder(
        future: movieFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final movies = snapshot.data!.map(MovieModel.fromMap).toList();
          return ListView.builder(
            itemCount: movies.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCell(movieModel: movie);
            },
          );
        },
      ),
    );
  }
}
