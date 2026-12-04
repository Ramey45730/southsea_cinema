import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class BasketView extends StatefulWidget {
  const BasketView({super.key});

  @override
  State<BasketView> createState() => _BasketViewState();
}

class _BasketViewState extends State<BasketView> {
  final BasketRepository _basket = BasketRepository.instance;

  void _checkout() {
    setState(_basket.clear);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Checkout complete')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contents = _basket.contents;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Basket'),
      ),
      drawer: const NavDrawer(),
      body: contents.isEmpty
          ? const Center(
              child: Text(
                'Your basket is empty',
                style: TextStyle(color: cinemaFontWhite),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: contents.length,
                    itemBuilder: (context, index) {
                      final item = contents[index];
                      return ListTile(
                        title: Text(
                          item.movie.title,
                          style: const TextStyle(color: cinemaFontWhite),
                        ),
                        subtitle: Text(
                          '${item.quantity} × ${item.movie.formattedPrice}',
                          style: const TextStyle(color: cinemaFontMuted),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '£${item.subtotal.toStringAsFixed(2)}',
                              style: const TextStyle(color: cinemaFontWhite),
                            ),
                            IconButton(
                              tooltip: 'Remove one ${item.movie.title} ticket',
                              icon: const Icon(
                                Icons.remove_circle_outline,
                                color: cinemaBrand,
                              ),
                              onPressed: () {
                                setState(() {
                                  _basket.removeTickets(item.movie.id);
                                });
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              color: cinemaFontWhite,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '£${_basket.total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: cinemaBrand,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        label: 'Clear basket',
                        onPressed: () {
                          setState(_basket.clear);
                        },
                      ),
                      const SizedBox(height: 8),
                      PrimaryButton(
                        label: 'Checkout',
                        onPressed: _checkout,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
