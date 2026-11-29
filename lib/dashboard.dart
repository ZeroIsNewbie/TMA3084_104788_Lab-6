import 'package:flutter/material.dart';

import 'room_list.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  // Green colour theme
  final Color primaryGreen = const Color(0xFF176B38);
  final Color lightGreen = const Color(0xFF2E9955);

  // Date Picker Variables
  DateTime? checkInDate;
  DateTime? checkOutDate;

  // Slider Variables
  double adults = 3;
  double children = 1;

  // Checkbox Variables
  bool breakfast = false;
  bool airportPickup = true;
  bool spaAccess = false;

  // Radio Button Variable
  String roomView = 'Sea View';

  // Date formatting
  String formatDate(DateTime? date) {
    if (date == null) {
      return 'Select Date';
    }

    return '${date.day}/${date.month}/${date.year}';
  }

  // Check-in Date Picker
  Future<void> selectCheckInDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        checkInDate = picked;

        // Reset checkout if it is before or on the new check-in date
        if (checkOutDate != null && !checkOutDate!.isAfter(picked)) {
          checkOutDate = null;
        }
      });
    }
  }

  // Check-out Date Picker
  Future<void> selectCheckOutDate() async {
    if (checkInDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select check-in date first')),
      );
      return;
    }

    final DateTime minimumDate = checkInDate!.add(const Duration(days: 1));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkOutDate ?? minimumDate,
      firstDate: minimumDate,
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        checkOutDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // App Bar
      appBar: AppBar(
        title: const Text(
          'Hotel Reservation App',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: lightGreen,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Container(
        color: const Color(0xFFF5F9F5),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15),

          child: Column(
            children: [
              // Hotel Image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  'https://www.google.com/imgres?q=ipoh%20hotel&imgurl=https%3A%2F%2Fdynamic-media-cdn.tripadvisor.com%2Fmedia%2Fphoto-o%2F11%2F3b%2F7a%2Ff6%2Fweil-hotel.jpg%3Fw%3D1200%26h%3D-1%26s%3D1&imgrefurl=https%3A%2F%2Fwww.tripadvisor.com.my%2FHotels-g298298-Ipoh_Kinta_District_Perak-Hotels.html&docid=K6cFnf2Ri9ZZfM&tbnid=y5GypH6BugC8tM&vet=12ahUKEwjc3v2I_KyYAxXtcWwGHdPIC_IQnPAOegQIMRAA..i&w=1200&h=801&hcb=2&ved=2ahUKEwjc3v2I_KyYAxXtcWwGHdPIC_IQnPAOegQIMRAA',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 180,
                      width: double.infinity,
                      color: Colors.green[100],
                      child: const Icon(
                        Icons.hotel,
                        size: 60,
                        color: Colors.green,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Reservation Details Card
              Card(
                elevation: 5,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Card Title
                      Text(
                        'Reservation Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: primaryGreen,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Check-in Date
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: selectCheckInDate,
                          icon: const Icon(Icons.calendar_month),
                          label: Text('Check-in: ${formatDate(checkInDate)}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE8F5E9),
                            foregroundColor: primaryGreen,
                            elevation: 0,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Check-out Date
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: selectCheckOutDate,
                          icon: const Icon(Icons.calendar_month),
                          label: Text('Check-out: ${formatDate(checkOutDate)}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE8F5E9),
                            foregroundColor: primaryGreen,
                            elevation: 0,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Adults Slider
                      Text(
                        'Adults: ${adults.toInt()}',
                        style: TextStyle(
                          color: primaryGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      Slider(
                        value: adults,
                        min: 1,
                        max: 5,
                        divisions: 5,
                        activeColor: primaryGreen,
                        inactiveColor: Colors.green[100],
                        label: adults.toInt().toString(),
                        onChanged: (value) {
                          setState(() {
                            adults = value;
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      // Children Slider
                      Text(
                        'Children: ${children.toInt()}',
                        style: TextStyle(
                          color: primaryGreen,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      Slider(
                        value: children,
                        min: 0,
                        max: 5,
                        divisions: 5,
                        activeColor: primaryGreen,
                        inactiveColor: Colors.green[100],
                        label: children.toInt().toString(),
                        onChanged: (value) {
                          setState(() {
                            children = value;
                          });
                        },
                      ),

                      const SizedBox(height: 15),

                      // Extra Services
                      Text(
                        'Extras',
                        style: TextStyle(
                          color: primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      // Breakfast Checkbox
                      CheckboxListTile(
                        title: const Text('Breakfast'),
                        value: breakfast,
                        activeColor: primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.trailing,
                        onChanged: (value) {
                          setState(() {
                            breakfast = value!;
                          });
                        },
                      ),

                      // Airport Pickup Checkbox
                      CheckboxListTile(
                        title: const Text('Airport Pickup'),
                        value: airportPickup,
                        activeColor: primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.trailing,
                        onChanged: (value) {
                          setState(() {
                            airportPickup = value!;
                          });
                        },
                      ),

                      // Spa Access Checkbox
                      CheckboxListTile(
                        title: const Text('Spa Access'),
                        value: spaAccess,
                        activeColor: primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.trailing,
                        onChanged: (value) {
                          setState(() {
                            spaAccess = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      // Room View Radio Button
                      Text(
                        'Room View',
                        style: TextStyle(
                          color: primaryGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // City View
                      RadioListTile<String>(
                        title: const Text('City View'),
                        value: 'City View',
                        groupValue: roomView,
                        activeColor: primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        onChanged: (value) {
                          setState(() {
                            roomView = value!;
                          });
                        },
                      ),

                      // Sea View
                      RadioListTile<String>(
                        title: const Text('Sea View'),
                        value: 'Sea View',
                        groupValue: roomView,
                        activeColor: primaryGreen,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        onChanged: (value) {
                          setState(() {
                            roomView = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 15),

                      // View Available Rooms Button
                      SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),

                          onPressed: () {
                            if (checkInDate == null || checkOutDate == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please select check-in and check-out dates',
                                  ),
                                ),
                              );
                              return;
                            }

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RoomList(),
                              ),
                            );
                          },

                          child: const Text(
                            'View Available Rooms',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
