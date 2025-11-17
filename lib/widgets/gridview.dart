import 'package:flutter/material.dart';
import 'package:pertemuan6/models/wisata.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildGridview() {
  Wisata bebas = Wisata();
  return GridView.builder(
    itemCount: bebas.datawisata.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final tampung = bebas.datawisata[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(
                judul: tampung['judul']!,
                gambar: tampung['gambar']!,
                deskripsi: tampung['deskripsi']!,
              ),
            ),
          );
        },
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: Image.network(
                    tampung['gambar']!,
                    fit: BoxFit.cover,
                  ),
                  ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  tampung['judul']!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold),               
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
