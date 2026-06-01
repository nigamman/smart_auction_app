import 'participant.dart';

class Auction {
  final String itemName;
  final int startingBid;
  final int duration;

  int highestBid;
  String highestBidder;

  bool isEnded;
  int remainingSeconds;

  List<Participant> participants;

  Auction({
    required this.itemName,
    required this.startingBid,
    required this.duration,
    required this.remainingSeconds,
    required this.participants,
    this.highestBid = 0,
    this.highestBidder = "No Bids Yet",
    this.isEnded = false,
  });
}