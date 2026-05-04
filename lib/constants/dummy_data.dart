import 'package:flutter/material.dart';
import '../models/professional.dart';
import '../models/conversation.dart';
import '../models/message.dart';

class DummyData {
  static final List<Professional> professionals = [
    Professional(
      id: 'p1',
      name: 'Dr. Anjali Mehra',
      title: 'Cardiologist',
      rating: 4.8,
      reviews: 120,
    ),
    Professional(
      id: 'p2',
      name: 'CA Arvind Menon',
      title: 'Tax Advisor',
      rating: 4.9,
      reviews: 85,
    ),
    Professional(
      id: 'p3',
      name: 'Adv. Meera Kapoor',
      title: 'Civil Lawyer',
      rating: 4.7,
      reviews: 95,
    ),
    Professional(
      id: 'p4',
      name: 'Dr. Riddhi Shah',
      title: 'Dermatologist',
      rating: 4.6,
      reviews: 150,
    ),
    Professional(
      id: 'p5',
      name: 'Dr. Anuj Jain',
      title: 'General Physician',
      rating: 4.9,
      reviews: 210,
    ),
  ];

  static final List<Map<String, dynamic>> healthcareCategories = [
    {'name': 'Cardiology', 'icon': Icons.favorite},
    {'name': 'Dermatology', 'icon': Icons.face},
    {'name': 'General', 'icon': Icons.local_hospital},
    {'name': 'Pediatrics', 'icon': Icons.child_care},
    {'name': 'Dentistry', 'icon': Icons.medical_services},
    {'name': 'Orthopedics', 'icon': Icons.accessibility},
    {'name': 'Neurology', 'icon': Icons.psychology},
    {'name': 'Nutrition', 'icon': Icons.restaurant},
  ];

  static final List<Map<String, dynamic>> financeCategories = [
    {'name': 'Tax', 'icon': Icons.receipt},
    {'name': 'Investments', 'icon': Icons.trending_up},
    {'name': 'Audit', 'icon': Icons.fact_check},
    {'name': 'Corporate', 'icon': Icons.business},
    {'name': 'Advisory', 'icon': Icons.lightbulb},
    {'name': 'Wealth', 'icon': Icons.account_balance},
  ];

  static final List<Conversation> conversations = [
    Conversation(
      id: 'c1',
      name: 'Dr. Anjali Mehra',
      lastMessage: 'Your test results are normal.',
      time: '10:30 AM',
      unreadCount: 2,
    ),
    Conversation(
      id: 'c2',
      name: 'CA Arvind Menon',
      lastMessage: 'Please send the Q3 documents.',
      time: 'Yesterday',
      unreadCount: 1,
    ),
    Conversation(
      id: 'c3',
      name: 'Adv. Meera Kapoor',
      lastMessage: 'We have a hearing next week.',
      time: 'Monday',
      unreadCount: 0,
    ),
    Conversation(
      id: 'c4',
      name: 'Dr. Riddhi Shah',
      lastMessage: 'Use the cream twice a day.',
      time: 'Last Week',
      unreadCount: 0,
    ),
  ];

  static final Map<String, List<Message>> messages = {
    'c1': [
      Message(id: 'm1', text: 'Hello Doctor', isMe: true, time: '10:00 AM'),
      Message(id: 'm2', text: 'Hi, how can I help?', isMe: false, time: '10:05 AM'),
      Message(id: 'm3', text: 'Your test results are normal.', isMe: false, time: '10:30 AM'),
    ],
  };
}
