import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testbloc/bloc/favourite_app/favourite_bloc.dart';
import 'package:testbloc/bloc/favourite_app/favourite_event.dart';
import 'package:testbloc/bloc/favourite_app/favourite_state.dart';
import 'package:testbloc/models/favourite_item_model.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  bool isChecked = false;

  @override
  void initState() {
    super.initState();
    // Ensure Bloc is available before accessing context
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavouriteBloc>().add(FetchFavouriteList());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: const Text(
          'Favourite Screen',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        actions: [
          BlocBuilder<FavouriteBloc, FavouriteState>(
            builder: (context, state) {
              return Visibility(
                visible: state.tempFavouriteList.isNotEmpty ? true : false,
                child: IconButton(
                  onPressed: () {
                    context.read<FavouriteBloc>().add(DeleteItem());
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<FavouriteBloc, FavouriteState>(
        builder: (context, state) {
          if (state.listStatus == ListStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.listStatus == ListStatus.failure) {
            return const Center(child: Text('Something went wrong'));
          } else if (state.listStatus == ListStatus.success) {
            if (state.favouriteList.isEmpty) {
              return const Center(child: Text('No favourites found'));
            }

            return ListView.builder(
              itemCount: state.favouriteList.length,
              itemBuilder: (context, index) {
                final item = state.favouriteList[index];

                return ListTile(
                  leading: Checkbox(
                    value: state.tempFavouriteList.contains(item)
                        ? true
                        : false,
                    onChanged: (value) {
                      if (value!) {
                        context.read<FavouriteBloc>().add(
                          SelectItem(item: item),
                        );
                      } else {
                        context.read<FavouriteBloc>().add(
                          UnSelectItem(item: item),
                        );
                      }
                    },
                  ),
                  title: Text(
                    item.value ?? '',
                    style: TextStyle(
                      decoration: isChecked ? TextDecoration.lineThrough : null,
                      color: isChecked ? Colors.red : Colors.black,
                    ),
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      final itemModel = FavouriteItemModel(
                        id: item.id,
                        value: item.value,
                        isFavourite: !item.isFavourite,
                      );
                      context.read<FavouriteBloc>().add(
                        FavouriteItem(item: itemModel),
                      );
                    },
                    icon: Icon(
                      item.isFavourite
                          ? Icons.favorite
                          : Icons.favorite_outline,
                      color: Colors.black,
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
