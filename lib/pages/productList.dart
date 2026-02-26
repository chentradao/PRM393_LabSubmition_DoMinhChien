import 'package:flutter/material.dart';
import 'package:demo_project/models/product.dart';
import 'package:demo_project/services/GlobalStateService.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/CategoryMenu.dart';

class ProductListPage extends ConsumerWidget {
  const ProductListPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: CategoryMenu(),
          title: const Text('Product list'),
          actions: [
            TextButton(onPressed: (){
              ref.read(loginState.notifier).state =! ref.watch(loginState);
            },
                child: Text(ref.watch(loginState)?"Logout":"Login")
            ),
          ],
          backgroundColor: Colors.green[200],
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.green[200],
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          ],
        ),
        body: const ProductDetail(),
      ),
    );
  }
}

List<Product> productList = [
  Product(
    'name01',
    'description01',
    100000,
    true,
    'https://tse1.mm.bing.net/th/id/OIP.ccYuEd3iaWmn1JuweT27jAHaEx?rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
  Product(
    'name02',
    'description02',
    200000,
    true,
    'https://tse1.mm.bing.net/th/id/OIP.ccYuEd3iaWmn1JuweT27jAHaEx?rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
  Product(
    'name03',
    'description03',
    300000,
    false,
    'https://tse1.mm.bing.net/th/id/OIP.ccYuEd3iaWmn1JuweT27jAHaEx?rs=1&pid=ImgDetMain&o=7&rm=3',
  ),
];

class ProductDetail extends StatefulWidget {
  const ProductDetail({super.key});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int _selectedIndex = 0;

  void _tappedIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if(_selectedIndex == 0){
      Navigator.pushReplacementNamed(context, '/login');
    }
    else if(_selectedIndex == 1) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void changeFavouriteState(int index) {
    setState(() {
      productList[index].setFavourite = !productList[index].getIsFavourite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (context, index) {
        final product = productList[index];
        return Container(
          width: 300,
          height: 300,
          child: Card(
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Image.network(product.getImgURL),
                ),
                Expanded(child: Column(
                  children: [
                    Text(product.getName),
                    Text(product.getDescription),
                    Text(product.getPrice.toString()),
                    IconButton(onPressed: ()=>changeFavouriteState(index), icon: Icon(Icons.favorite,color: product.getIsFavourite? Colors.red:Colors.grey,))
                  ],
                ))
              ],
            )
          ),
        );
      },
    );
  }
}
