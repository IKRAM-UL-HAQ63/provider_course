import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/favorite_provider.dart';

class MyfavoriteItemsScreen extends StatefulWidget {
  const MyfavoriteItemsScreen({super.key});

  @override
  State<MyfavoriteItemsScreen> createState() => _MyfavoriteItemsScreenState();
}

class _MyfavoriteItemsScreenState extends State<MyfavoriteItemsScreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorite Screen',
          style: TextStyle(fontSize: 20, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyfavoriteItemsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: favoriteProvider.selectedItem.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Consumer<FavoriteProvider>(
                    builder: (context, value, child) {
                      return ListTile(
                        onTap: () {
                          value.toggleFavorite(index);
                        },
                        title: Text("Item " + (value.selectedItem[index] +1).toString()),
                        trailing: Icon(
                          value.selectedItem.contains(index)
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

