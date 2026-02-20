import '../model/notification_model.dart';

final List<AppNotification> notifications = [
  AppNotification(
    title: 'Order Delivered',
    description: 'Your coffee has been delivered successfully.',
    time: '5 min ago',
    icon: 'assets/icons/delivery.png',
  ),
  AppNotification(
    title: 'Buy 1 Get 1 Free',
    description: 'Limited time coffee offer.',
    time: '2 days ago',
    icon: 'assets/icons/offer.png',
  ),
];
