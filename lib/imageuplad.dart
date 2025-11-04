// import 'dart:io';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:path/path.dart' as path;

// class uploadimg extends StatefulWidget {
//   const uploadimg({super.key});

//   @override
//   State<uploadimg> createState() => _uploadimgState();
// }

// class _uploadimgState extends State<uploadimg> {
//   List<PlatformFile> selectedFiles = [];

//   Future<void> pickFile() async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         allowMultiple: true,
//         type: FileType.any,
//       );

//       if (result != null && result.files.isNotEmpty) {
//         setState(() {
//           selectedFiles = result.files;
//         });
//       } else {
//         setState(() {
//           selectedFiles = [];
//         });
//       }
//     } catch (e) {
//       print("Error picking files: $e");
//     }
//   }

//   bool isImageFile(PlatformFile file) {
//     final ext = path.extension(file.name).toLowerCase();
//     return ['.jpg', '.jpeg', '.png', '.gif'].contains(ext);
//   }

//   Widget _buildFilePreview(PlatformFile file) {
//     if (isImageFile(file) && file.path != null) {
//       return ClipRRect(
//         borderRadius: BorderRadius.circular(12),
//         child: Image.file(
//           File(file.path!),
//           height: 150,
//           width: double.infinity,
//           fit: BoxFit.cover,
//         ),
//       );
//     } else {
//       return const Padding(
//         padding: EdgeInsets.all(8.0),
//         child: Text(
//           'No preview available',
//           style: TextStyle(fontSize: 16, color: Colors.white70),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212), // Dark background
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const Text(
//                   'Upload Your Files',
//                   style: TextStyle(
//                     fontSize: 32,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 30),

//                 // Upload Button
//                 ElevatedButton.icon(
//                   onPressed: pickFile,
//                   icon: const Icon(Icons.upload_file),
//                   label: const Text("Choose Files"),
//                   style: ElevatedButton.styleFrom(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
//                     textStyle: const TextStyle(fontSize: 18),
//                     backgroundColor: Colors.deepPurpleAccent,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 25),

//                 // Display selected files
//                 if (selectedFiles.isNotEmpty)
//                   ListView.separated(
//                     physics: const NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     itemCount: selectedFiles.length,
//                     separatorBuilder: (_, __) => const SizedBox(height: 16),
//                     itemBuilder: (context, index) {
//                       final file = selectedFiles[index];
//                       return Card(
//                         color: const Color(0xFF1E1E1E),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12)),
//                         elevation: 4,
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _buildFilePreview(file),
//                               const SizedBox(height: 8),
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Expanded(
//                                     child: Text(
//                                       file.name,
//                                       style: const TextStyle(
//                                           color: Colors.white, fontSize: 16),
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(
//                                       Icons.highlight_remove_sharp,
//                                       color: Colors.redAccent,
//                                     ),
//                                     onPressed: () {
//                                       setState(() {
//                                         final removedName = file.name;
//                                         selectedFiles.removeAt(index);
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           SnackBar(
//                                             duration:
//                                                 const Duration(seconds: 1),
//                                             content: Text(
//                                                 'Removed file: $removedName'),
//                                           ),
//                                         );
//                                       });
//                                     },
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
