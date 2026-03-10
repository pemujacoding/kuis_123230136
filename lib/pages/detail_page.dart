import 'package:flutter/material.dart';
import 'package:kuis_123230136/models/product.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.model});
  final Product model;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool? like = false;

  void changeLike() {
    like = !like!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Product Detail Page"),
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          actions: [
            IconButton(
                onPressed: () {
                  changeLike();
                },
                icon: Icon(Icons.favorite))
          ]),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.model.image,
                  height: 500,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 10),

              /// Name
              Text(
                widget.model.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Type
              Text(
                (widget.model.price).toString(),
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),
              Text(widget.model.description),

              const SizedBox(height: 10),

              /// Habitat,
              const Text(
                "Category",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Chip(
                label: Text(widget.model.category,
                    style: const TextStyle(fontSize: 12)),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
