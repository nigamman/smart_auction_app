import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auction_provider.dart';
import 'auction_room_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final itemController =
  TextEditingController();

  final bidController =
  TextEditingController();

  final durationController =
  TextEditingController();

  @override
  void dispose() {
    itemController.dispose();
    bidController.dispose();
    durationController.dispose();
    super.dispose();
  }

  void createAuction() {
    final provider =
    context.read<AuctionProvider>();

    final item =
    itemController.text.trim();

    final startingBid =
    int.tryParse(
      bidController.text.trim(),
    );

    final duration =
    int.tryParse(
      durationController.text.trim(),
    );

    if (item.isEmpty) {
      showMessage(
        "Enter item name",
      );
      return;
    }

    if (startingBid == null ||
        startingBid <= 0) {
      showMessage(
        "Enter valid starting bid",
      );
      return;
    }

    if (duration == null ||
        duration <= 0) {
      showMessage(
        "Enter valid duration",
      );
      return;
    }

    provider.createAuction(
      itemName: item,
      startingBid: startingBid,
      duration: duration,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
        const AuctionRoomScreen(),
      ),
    );
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(msg),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Create Auction",
        ),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller:
              itemController,
              decoration:
              const InputDecoration(
                labelText:
                "Item Name",
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(
              controller:
              bidController,
              keyboardType:
              TextInputType
                  .number,
              decoration:
              const InputDecoration(
                labelText:
                "Starting Bid",
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            TextField(
              controller:
              durationController,
              keyboardType:
              TextInputType
                  .number,
              decoration:
              const InputDecoration(
                labelText:
                "Duration (seconds)",
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 24,
            ),

            SizedBox(
              width:
              double.infinity,
              child:
              ElevatedButton(
                onPressed:
                createAuction,
                child:
                const Text(
                  "Start Auction",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}