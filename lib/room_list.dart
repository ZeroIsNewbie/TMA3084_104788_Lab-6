import 'package:flutter/material.dart';

// Room Class
class Room {
  String imageUrl;
  String name;
  String details;
  String bedInfo;
  double price;
  int availableRooms;

  Room({
    required this.imageUrl,
    required this.name,
    required this.details,
    required this.bedInfo,
    required this.price,
    required this.availableRooms,
  });
}

class RoomList extends StatefulWidget {
  const RoomList({super.key});

  @override
  State<RoomList> createState() => _RoomListState();
}

class _RoomListState extends State<RoomList> {
  // Room List
  List<Room> rooms = [
    Room(
      imageUrl: 'https://www.google.com/imgres?q=double%20deluxe%20room&imgurl=https%3A%2F%2Fdjmzubtjl6upi.cloudfront.net%2Fwp-content%2Fuploads%2Fsites%2F3%2F2017%2F12%2FDeluxe-Double-Guestroom2.jpg&imgrefurl=https%3A%2F%2Fwww.roxyhotelnyc.com%2Faccommodations%2Fdeluxe-double%2F&docid=J3Y9-jrVSfdorM&tbnid=vSkDm8IgbRcQhM&vet=12ahUKEwjRo7nm-6yYAxWqSmwGHZ9UJ9kQnPAOegQILRAA..i&w=1200&h=800&hcb=2&ved=2ahUKEwjRo7nm-6yYAxWqSmwGHZ9UJ9kQnPAOegQILRAA',
      name: 'Double Deluxe Room',
      details: 'A spacious room with king-sized beds, ensuite bathroom, and a balcony.',
      bedInfo: '2 King Bed',
      price: 300.00,
      availableRooms: 20,
    ),

    Room(
      imageUrl: 'https://image-tc.galaxy.tf/wijpeg-2byfbt4301wltzru2gboecvf6/double-standard-room-double-3-orig.jpg',
      name: 'Double Standard Room',
      details: 'A comfortable room with 2 standard-sized beds and a private bathroom.',
      bedInfo: '2 Standard Beds',
      price: 200.00,
      availableRooms: 50,
    ),

    Room(
      imageUrl: 'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/2c/b0/b8/60/suite-hotels.jpg?w=1200&h=-1&s=1',
      name: 'Suite',
      details: 'A luxurious suite with a separate living area, bedroom, and bathroom.',
      bedInfo: '1 King Bed + Sofa Bed',
      price: 250.00,
      availableRooms: 10,
    ),

    Room(
      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTB2n5355uZXKxPyXtmkvwRu9nZY6V1AutPkrnZqSq73A&s=10',
      name: 'Single Deluxe Room',
      details: 'A spacious room with a king-sized bed and bathroom.',
      bedInfo: '1 King Bed',
      price: 150.00,
      availableRooms: 20,
    ),

    Room(
      imageUrl: 'https://res.cloudinary.com/maistra/image/upload/w_500,c_fill,g_auto,q_auto,dpr_3.0/f_auto/v1700658053/Proprietes/Select/Zagreb/Hotel%20International/22.11.23/23074-09-18%20Hotel%20International%20Rooms/23074-09-18%20Hotel%20International%20Rooms%20Standard%20Single%20Use/Webres%202000px/23074-09-18_Hotel_International_Rooms_Classic_Queen_1_2000px_sivgq2.jpg',
      name: 'Single Standard Room',
      details: 'A comfortable room with a standard-sized bed and bathroom.',
      bedInfo: '1 Standard Bed',
      price: 100.00,
      availableRooms: 50,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: const Text('Hotel Booking Application'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      // Display Room List
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: rooms.length,

        itemBuilder: (context, index) {
          final room = rooms[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            clipBehavior: Clip.antiAlias,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Room Image
                Image.network(
                  room.imageUrl,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 180,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.broken_image,
                        size: 50,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),

                // Room Information
                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Room Name
                      Text(
                        room.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Room Details
                      Text(room.details),

                      const SizedBox(height: 12),

                      // Bed Information
                      Row(
                        children: [
                          const Icon(Icons.bed, color: Colors.green),
                          const SizedBox(width: 8),
                          Text('Bed Info: ${room.bedInfo}'),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Room Price
                      Row(
                        children: [
                          const Icon(Icons.attach_money, color: Colors.green),
                          const SizedBox(width: 8),
                          Text(
                            'Price per night: RM ${room.price.toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Available Rooms
                      Row(
                        children: [
                          const Icon(Icons.meeting_room, color: Colors.green),
                          const SizedBox(width: 8),
                          Text('Available Rooms: ${room.availableRooms}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
