import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auction_provider.dart';

class AuctionRoomScreen extends StatefulWidget {
  const AuctionRoomScreen({super.key});

  @override
  State<AuctionRoomScreen> createState() =>
      _AuctionRoomScreenState();
}

class _AuctionRoomScreenState
    extends State<AuctionRoomScreen> {
  final nameController = TextEditingController();

  bool dialogShown = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<AuctionProvider>()
          .startAuction();
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void showWinnerDialog(
      AuctionProvider provider) {
    if (dialogShown) return;

    dialogShown = true;

    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          title:
          const Text("Auction Ended"),
          content: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              const Text(
                "Winner",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                provider.auction!
                    .highestBidder,
              ),
              const SizedBox(
                height: 8,
              ),
              Text(
                "₹${provider.auction!.highestBid}",
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                provider.resetAuction();

                Navigator.pop(context);

                Navigator.pop(context);
              },
              child: const Text(
                "OK",
              ),
            )
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider =
    context.watch<AuctionProvider>();

    final auction =
        provider.auction;

    if (auction == null) {
      return const Scaffold(
        body: Center(
          child:
          Text("Auction Not Found"),
        ),
      );
    }

    if (auction.isEnded) {
      showWinnerDialog(provider);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          auction.itemName,
        ),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                    16),
                child: Column(
                  children: [
                    Text(
                      "Time Left",
                      style:
                      Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "${auction.remainingSeconds}s",
                      style:
                      const TextStyle(
                        fontSize: 32,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                    16),
                child: Column(
                  children: [
                    Text(
                      "Highest Bid",
                      style:
                      Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "₹${auction.highestBid}",
                      style:
                      const TextStyle(
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      "Highest Bidder: ${auction.highestBidder}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller:
                    nameController,
                    decoration:
                    const InputDecoration(
                      labelText:
                      "Participant Name",
                      border:
                      OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                ElevatedButton(
                  onPressed: () {
                    provider
                        .addParticipant(
                      nameController.text
                          .trim(),
                    );

                    nameController
                        .clear();
                  },
                  child: const Text(
                    "Add",
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 16,
            ),

            Expanded(
              child: auction
                  .participants
                  .isEmpty
                  ? const Center(
                child: Text(
                  "No Participants Yet",
                ),
              )
                  : ListView.builder(
                itemCount: auction
                    .participants
                    .length,
                itemBuilder:
                    (context,
                    index) {
                  final participant =
                  auction
                      .participants[
                  index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        participant
                            .name,
                      ),
                      subtitle:
                      Text(
                        "Bid: ₹${participant.bid}",
                      ),
                      trailing:
                      ElevatedButton(
                        onPressed: auction.isEnded
                            ? null
                            : () {
                          provider.increaseBid(
                            participant,
                          );
                        },
                        child: const Text(
                          "+ ₹100",
                        ),
                      )
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}