import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class MovieListing extends StatefulWidget {
  final Movie movie;

  const MovieListing({
    super.key,
    required this.movie,
  });

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 1;
  String _bookingMessage = '';
  final BasketRepository _basket = BasketRepository.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              child: Text(
                widget.movie.title,
                style: TextStyle(
                  fontSize: 22,
                  color: cinemaFontWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.movie.description,
              style: const TextStyle(
                color: cinemaFontMuted,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              widget.movie.formattedPrice,
              style: const TextStyle(
                color: cinemaBrand,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            DropdownMenu<int>(
              initialSelection: _ticketQuantity,
              onSelected: (val) => setState(() => _ticketQuantity = val ?? 1),
              dropdownMenuEntries: List.generate(
                  5, (i) => DropdownMenuEntry(value: i + 1, label: '${i + 1}')),
            ),
            const SizedBox(height: 18),
            PrimaryButton(
              label: 'Add to basket',
              onPressed: () {
                setState(() {
                  _basket.addTickets(
                    widget.movie,
                    quantity: _ticketQuantity,
                  );
                  final ticketLabel =
                      _ticketQuantity == 1 ? 'ticket' : 'tickets';
                  _bookingMessage =
                      'Added $_ticketQuantity $ticketLabel to your basket';
                });
              },
            ),
            const SizedBox(height: 12),
            Text(
              _bookingMessage,
              style: const TextStyle(
                color: cinemaFontWhite,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
