import 'package:flutter/material.dart';
import 'package:movie/views/pra.dart';

class SliverAppBarScreen extends StatelessWidget {
  const SliverAppBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Deliver now',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // SvgPicture.asset(
                      //   AppIcons.location,
                      //   height: 14.h,
                      //   width: 14.h,
                      // ),
                      // SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Allama Iqbal Town, Lahore',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            expandedHeight: 169.0,
            floating: false,
            pinned: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  CustomPageView(),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
          ),

          // Persistent Yellow Container directly below the SliverAppBar
          SliverPersistentHeader(
            pinned: true,
            delegate: _YellowContainerDelegate(),
          ),

          // List of items
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  title: Text('Item ${index + 1}'),
                  subtitle: Text('Subtitle for item ${index + 1}'),
                );
              },
              childCount: 50, // Number of list items
            ),
          ),
        ],
      ),
    );
  }
}

// Delegate for the persistent yellow container
class _YellowContainerDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 100; // Minimum height of the container
  @override
  double get maxExtent => 100; // Maximum height of the container

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.yellow,
      alignment: Alignment.center,
      child: const Padding(
        padding: EdgeInsets.only(top: 20),
        child: Text(
          'Yellow Container',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
