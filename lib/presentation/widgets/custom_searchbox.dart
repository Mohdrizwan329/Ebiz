// import 'package:flutter/material.dart';

// class CustomSearchBox extends StatelessWidget {
//   final TextEditingController? controller;
//   final String hintText;
//   final ValueChanged<String>? onChanged;

//   const CustomSearchBox({
//     Key? key,
//     this.controller,
//     this.hintText = "Search for cards",
//     this.onChanged,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 47,
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.grey.shade400),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: controller,
//               onChanged: onChanged,
//               decoration: InputDecoration(
//                 hintText: hintText,
//                 hintStyle: TextStyle(color: Colors.grey.shade600),
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//           const Icon(Icons.search, color: Colors.grey),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CustomSearchBox extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Function(String) onChanged;

  const CustomSearchBox({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 47,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
              ),
            ),
          ),
          const Icon(Icons.search),
        ],
      ),
    );
  }
}
