import 'package:e_commerce/models/shoe.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {
  //list of shoes for sale sasa lele
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Zoom FREAAK',
      price: '236',
      description: 'the forward-thinking design of his latest signature shoe',
      imagePath: 'assets/images/zoom_freak.png',
    ),

    Shoe(
      name: 'Air Jordans',
      price: '220',
      imagePath: 'assets/images/jordans.png',
      description: 'youve got the hops and the speed lace up ',
    ),
    Shoe(
      name: 'Kyrie 6',
      price: '190',
      imagePath: 'assets/images/kyrie6.png',
      description:
          'bouncy cushioning is paired with soft yet supportive foam for resilience',
    ),
    Shoe(
      name: 'KD Treys',
      price: '240',
      imagePath: 'assets/images/kd_treys.png',
      description: 'the forward-thinking design of his latest signature shoe',
    ),
  ];
  //list of items in user cart
  List<Shoe> userCart = [];

  // get list of shoes for sasa lele
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
