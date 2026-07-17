import 'package:flutter/material.dart';
import '/helper/constants.dart';
import '/helper/show_snack_bar.dart';
import '/models/notification.dart';
import '/widgets/custom_appar.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  static String id = 'NotificationsScreen';

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool isRead = false;

  @override
  Widget build(BuildContext context) {
    NotificationModele notification = NotificationModele(
      id: 1,
      title: 'New Course Available',
      message: 'Check out our new course on Flutter development!',
      date: DateTime.now(),
      isRead: isRead,
    );
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: CustomAppBar(title: 'الإشعارات'),
        body: ListView.builder(
          itemCount: 10, // Replace with your notifications count
          itemBuilder: (context, index) {
            return ListTile(
              leading: Icon(
                notification.isRead
                    ? Icons.mark_email_read
                    : Icons.mark_email_unread,
                color: notification.isRead ? Colors.grey : kPrimaryColor,
              ),
              title: Text(notification.title),
              subtitle: Text(notification.message),
              trailing: Text(
                '${notification.date.hour}:${notification.date.minute}',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              tileColor: notification.isRead ? Colors.white : Colors.grey[200],
              onTap: () {
                setState(() {
                  isRead = true;
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NotificationDetailsScreen(),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class NotificationDetailsScreen extends StatelessWidget {
  const NotificationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'الإشعارات'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Notification Title',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'This is the detailed description of the notification. Here you can provide more information about the notification.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  showSnackBar(context, 'Action performed!');
                },
                child: Text('Perform Action'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
