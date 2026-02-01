import 'package:flutter/material.dart';
import 'courseCard.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Refactored: Using a Model class instead of raw Maps
  static const List<Course> courses = [
    Course(
      title: 'Full Stack Web Development with Python, Django, React & AI',
      image: 'https://cdn.ostad.app/course/cover/2025-12-08T14-31-25.697Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg',
      batch: 'ব্যাচ ১১',
      seats: '৬ আসন বাকি',
      days: '৬ দিন বাকি',
    ),
    Course(
      title: 'Mastering DevOps: From Fundamentals to Advanced Practices',
      image: 'https://cdn.ostad.app/course/cover/2025-01-23T12-32-14.452Z-Untitled-1%20(1)%20(1).jpg',
      batch: 'ব্যাচ ৬',
      seats: '৮১ আসন বাকি',
      days: '৪০ দিন বাকি',
    ),
    Course(
      title: 'Full Stack Web Development with PHP, Laravel, Vue Js & AI',
      image: 'https://cdn.ostad.app/course/cover/2024-12-23T06-07-44.087Z-Course%20Thumbnail%2016.jpg',
      batch: 'ব্যাচ ৭',
      seats: '৬০ আসন বাকি',
      days: '৩৯ দিন বাকি',
    ),
    Course(
      title: 'Full Stack Web Development with JavaScript (MERN) & AI',
      image: 'https://cdn.ostad.app/course/cover/2025-12-08T14-25-01.527Z-Course-Thumbnail-12.jpg',
      batch: 'ব্যাচ ১৩',
      seats: '৬৫ আসন বাকি',
      days: '৪১ দিন বাকি',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder helps us calculate the exact aspect ratio for the cards
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Calculate card width to ensure they look exactly like the design
              final double cardWidth = (constraints.maxWidth - 12) / 2;
              const double cardHeight = 310; // Fixed height to match your design
              final double childAspectRatio = cardWidth / cardHeight;

              return GridView.builder(
                itemCount: courses.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Strictly 2 columns
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) {
                  return CourseCard(course: courses[index]);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

// Data Model Class
class Course {
  final String title;
  final String image;
  final String batch;
  final String seats;
  final String days;

  const Course({
    required this.title,
    required this.image,
    required this.batch,
    required this.seats,
    required this.days,
  });
}