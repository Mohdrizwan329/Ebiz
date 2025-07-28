// import 'package:enlog/presentation/providers/destination_providers.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class DestinationDetailScreen extends ConsumerWidget {
//   const DestinationDetailScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final destinationsAsync = ref.watch(destinationProvider);

//     return Scaffold(
//       body: destinationsAsync.when(
//         data: (destinations) {
//           final destination = destinations[0];

//           return Stack(
//             children: [
//               Image.network(
//                 destination.imageUrl,
//                 height: MediaQuery.of(context).size.height * 0.65,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//               Positioned(
//                 top: 60,
//                 left: 20,
//                 right: 20,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Icon(Icons.arrow_back_ios, color: Colors.white),
//                     Icon(Icons.favorite_border, color: Colors.white),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: 150,
//                 left: 20,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     if (destination.isOnSale)
//                       Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.green,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Text(
//                           'ON SALE',
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ),
//                     SizedBox(height: 8),
//                     Text(
//                       destination.title,
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on, color: Colors.white, size: 16),
//                         SizedBox(width: 5),
//                         Text(
//                           destination.location,
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: 70,
//                 left: 0,
//                 right: 0,
//                 child: SizedBox(
//                   height: 90,
//                   child: ListView.builder(
//                     itemCount: destinations.length,
//                     scrollDirection: Axis.horizontal,
//                     padding: EdgeInsets.symmetric(horizontal: 16),
//                     itemBuilder: (_, index) {
//                       return Container(
//                         margin: EdgeInsets.only(right: 12),
//                         width: 80,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           image: DecorationImage(
//                             image: NetworkImage(destinations[index].imageUrl),
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               Positioned(
//                 bottom: 10,
//                 left: MediaQuery.of(context).size.width / 2 - 30,
//                 child: CircleAvatar(
//                   backgroundColor: Colors.indigo,
//                   radius: 30,
//                   child: Icon(Icons.flight, color: Colors.white),
//                 ),
//               ),
//             ],
//           );
//         },
//         loading: () => Center(child: CircularProgressIndicator()),
//         error: (e, _) => Center(child: Text("Error: $e")),
//       ),
//     );
//   }
// }
