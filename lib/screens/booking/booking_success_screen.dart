import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_colors.dart';
import '../../app/routes.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/booking_model.dart';
import '../../models/package_model.dart';
import '../../providers/booking_provider.dart';

class BookingSuccessScreen extends StatefulWidget {
  final PackageModel package;
  final int travellers;
  final int total;

  const BookingSuccessScreen({
    super.key,
    required this.package,
    required this.travellers,
    required this.total,
  });

  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen> {
  bool saved = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!saved) {
      saved = true;
      context.read<BookingProvider>().addBooking(
            BookingModel(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              title: widget.package.title,
              date: DateTime.now().add(const Duration(days: 30)),
              travellers: widget.travellers,
              amount: widget.total,
              status: 'Confirmed',
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 54,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.check_rounded, size: 64),
              ),
              const SizedBox(height: 24),
              const Text(
                'Booking Confirmed!',
                style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              Text(
                'Your ${widget.package.title} trip has been successfully booked.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              CustomButton(
                text: 'Back to Home',
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.main,
                  (_) => false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
