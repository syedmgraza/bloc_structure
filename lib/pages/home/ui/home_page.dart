import 'package:bloc_example1/pages/home/ui/product_tile_widgit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cart/ui/cart.dart';
import '../../whishlist/ui/wishlist.dart';
import '../bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeBloc homeBloc = HomeBloc();

  @override
  void initState() {
    homeBloc.add(HomeInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: homeBloc,

      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,

      listener: (context, state) {
        if (state is HomeNavigateToCartPageActionState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Cart()),
          );
        } else if (state is HomeNavigateToWishListPageActionState) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => WishList()),
          );
        }
        else if(state is HomeProductItemCartedActionState){
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('carted')));
        }
        else if(state is HomeProductItemWishListedActionState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('wish listed')));
        }
      },

      builder: (context, state) {
        switch (state.runtimeType) {

          case HomeLoadingState:
            return Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );

          case HomeLoadedSuccessState:
            final successState=state as HomeLoadedSuccessState;
            return Scaffold(
              appBar: AppBar(
                title: Text('Home Page'),
                backgroundColor: Colors.teal,
                actions: [
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeWishlistButtonNavigateEvent());
                    },
                    icon: Icon(Icons.favorite_border),
                  ),
                  IconButton(
                    onPressed: () {
                      homeBloc.add(HomeCartButtonNavigateEvent());
                    },
                    icon: Icon(Icons.shopping_cart_outlined),
                  ),
                ],
              ),
              body: ListView.builder(itemCount: successState.products.length,
                  itemBuilder:(context,index){
                return ProductTileWidget(
                  homeBloc: homeBloc,
                    productDataModel:successState.products[index]);
              }),
            );

          case HomeErrorState:
            return Scaffold(
              body: Center(child: Text('Error')),
            );

          default:
            return SizedBox();
        }
      },
    );
  }
}
