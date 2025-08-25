import 'package:flutter/material.dart';
import 'package:recommendations/model/movie_model.dart';
import 'package:recommendations/pages/details_page.dart';

class MovieCell extends StatelessWidget {
  final MovieModel movieModel;
  const MovieCell({super.key, required this.movieModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => DetailsPage(movieModel: movieModel)));
      },
      child: Stack(children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Image.network(movieModel.imageUrl),
        ),
        Positioned.fill(
          top: null,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black,
                    Colors.black.withAlpha(0),
                  ]),
            ),
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                movieModel.title,
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
