import 'dart:async';

import 'package:flutter/material.dart';

import '../models/auction.dart';
import '../models/participant.dart';

class AuctionProvider extends ChangeNotifier {
  Auction? auction;

  Timer? _timer;

  void createAuction({
    required String itemName,
    required int startingBid,
    required int duration,
  }) {
    auction = Auction(
      itemName: itemName,
      startingBid: startingBid,
      duration: duration,
      remainingSeconds: duration,
      participants: [],
      highestBid: startingBid,
    );

    notifyListeners();
  }

  void addParticipant(String name) {
    if (auction == null) return;

    if (name.trim().isEmpty) return;

    final alreadyExists =
    auction!.participants.any(
          (e) =>
      e.name.toLowerCase() ==
          name.toLowerCase(),
    );

    if (alreadyExists) return;

    auction!.participants.add(
      Participant(
        name: name,
        bid: auction!.startingBid,
      ),
    );

    notifyListeners();
  }

  void startAuction() {
    if (auction == null) return;

    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (auction == null) return;

        if (auction!.remainingSeconds > 0) {
          auction!.remainingSeconds--;

          notifyListeners();
        } else {
          endAuction();
        }
      },
    );
  }

  void increaseBid(Participant participant) {
    if (auction == null) return;

    if (auction!.isEnded) return;

    participant.bid += 100;

    if (participant.bid >
        auction!.highestBid) {
      auction!.highestBid =
          participant.bid;

      auction!.highestBidder =
          participant.name;
    }

    notifyListeners();
  }

  void endAuction() {
    _timer?.cancel();

    if (auction == null) return;

    auction!.isEnded = true;

    notifyListeners();
  }

  void resetAuction() {
    _timer?.cancel();

    auction = null;

    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}