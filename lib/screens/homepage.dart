import 'package:flutter/material.dart';
import 'package:pertemuan6/widgets/gridview.dart';
import 'package:pertemuan6/widgets/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Katalog Wisata',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 76, 0, 252),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white, 
            labelStyle: TextStyle(
              fontWeight: FontWeight.bold, 
              fontSize: 16,
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.bold, 
              fontSize: 16,
            ),
            indicatorColor: Colors.white, 
            indicatorWeight: 3,
            tabs: [
              Tab(
                icon: Icon(Icons.list, color: Colors.white),
                text: 'List View',
              ),
              Tab(
                icon: Icon(Icons.grid_on, color: Colors.white),
                text: 'Grid View',
              ),
            ],
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                'https://images.tokopedia.net/blog-tokopedia-com/uploads/2018/11/danau-kelimutu.jpg',
              ),
              fit: BoxFit.cover,
              opacity: 1.0,  
            ),
          ),
          child: TabBarView(
            children: [
              buildListView(),
              buildGridview(),
            ],
          ),
        ),
      ),
    );
  }
}
