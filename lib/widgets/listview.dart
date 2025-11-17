import 'package:flutter/material.dart';
import 'package:pertemuan6/models/wisata.dart';
import 'package:pertemuan6/screens/detailpage.dart';

Widget buildListView() {
  Wisata bebas = Wisata();
  return ListView.builder(
    itemCount: bebas.datawisata.length,
    itemBuilder: (context, index) {
      final tampung = bebas.datawisata[index];
      return Card(
        margin: const EdgeInsets.all(6),
        elevation: 3,
        child: ListTile(
          contentPadding: const EdgeInsets.all(8),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 80,
              height: 100,
              child: Image.network(
                tampung['gambar']!,
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(
            tampung['judul']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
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
        ),
      );
    },
  );
}
