import 'package:doctorhub_app/core/utils/assets_paths/assets_images.dart';
import 'package:doctorhub_app/features/inbox/data/models/conversation_model.dart';
import 'package:doctorhub_app/features/inbox/data/models/message_model.dart';

/// Centralised mock data for the Inbox / Messaging feature.
/// Mirrors the real-app pattern in [HomeMockData] and [MyAppointmentMockData].
abstract class InboxMockData {
  // ── Conversation list (Inbox screen) ───────────────────────────────────────

  static const List<ConversationModel> conversations = [
    ConversationModel(
      id: 'conv_1',
      doctorName: 'Dr. Randy Wigham',
      speciality: 'General Practitioner',
      imagePath: PngImages.doctorImg,
      lastMessage: 'Good morning, how do you feel today?',
      lastMessageTime: '09:41',
      unreadCount: 3,
      isOnline: true,
    ),
    ConversationModel(
      id: 'conv_2',
      doctorName: 'Dr. Jack Sulhan',
      speciality: 'Cardiologist',
      imagePath: PngImages.doctorImage,
      lastMessage: 'Please send me the lab results.',
      lastMessageTime: 'Yesterday',
      unreadCount: 1,
      isOnline: false,
    ),
    ConversationModel(
      id: 'conv_3',
      doctorName: 'Dr. Nona Stanton',
      speciality: 'Pediatrician',
      imagePath: PngImages.doctorImg,
      lastMessage: "Your child's vaccination is due next week.",
      lastMessageTime: 'Mon',
      unreadCount: 0,
      isOnline: true,
    ),
    ConversationModel(
      id: 'conv_4',
      doctorName: 'Dr. Helen Lyons',
      speciality: 'Neurologist',
      imagePath: PngImages.doctorImage,
      lastMessage: 'The MRI report looks normal.',
      lastMessageTime: 'Sun',
      unreadCount: 0,
      isOnline: false,
    ),
    ConversationModel(
      id: 'conv_5',
      doctorName: 'Dr. Steven Lewis',
      speciality: 'Dentist',
      imagePath: PngImages.doctorImg,
      lastMessage: 'Avoid hard food for 3 days.',
      lastMessageTime: 'Sat',
      unreadCount: 0,
      isOnline: false,
    ),
    ConversationModel(
      id: 'conv_6',
      doctorName: 'Dr. Walter Scott',
      speciality: 'Orthopedic',
      imagePath: PngImages.doctorImage,
      lastMessage: 'The X-ray shows minor inflammation.',
      lastMessageTime: 'Fri',
      unreadCount: 0,
      isOnline: false,
    ),
    ConversationModel(
      id: 'conv_7',
      doctorName: 'Dr. Alicia Van Parte',
      speciality: 'Dermatologist',
      imagePath: PngImages.doctorImg,
      lastMessage: 'Apply the cream twice daily.',
      lastMessageTime: 'Thu',
      unreadCount: 0,
      isOnline: false,
    ),
  ];

  // ── Chat with Dr. Randy Wigham (conv_1) ────────────────────────────────────

  static final List<MessageModel> randyWighamMessages = [
    MessageModel(
      id: 'msg_1',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 0),
      isMe: false,
      type: MessageType.text,
      text: 'Good morning! How can I help you today?',
    ),
    MessageModel(
      id: 'msg_2',
      senderId: 'me',
      timestamp: DateTime(2024, 6, 10, 9, 2),
      isMe: true,
      type: MessageType.text,
      text:
          'Good morning Dr. Randy. I have been experiencing some chest tightness since last night.',
    ),
    MessageModel(
      id: 'msg_3',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 4),
      isMe: false,
      type: MessageType.text,
      text:
          'I see. Can you describe the sensation? Is it sharp or a dull pressure? Does it radiate to your arm or jaw?',
    ),
    MessageModel(
      id: 'msg_4',
      senderId: 'me',
      timestamp: DateTime(2024, 6, 10, 9, 6),
      isMe: true,
      type: MessageType.text,
      text:
          "It's more of a dull pressure. No radiation. It gets slightly worse when I take a deep breath.",
    ),
    MessageModel(
      id: 'msg_5',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 8),
      isMe: false,
      type: MessageType.text,
      text:
          'That sounds like it could be musculoskeletal or possibly mild acid reflux. Could you share a photo of any visible symptoms or your recent medication list?',
    ),
    MessageModel(
      id: 'msg_6',
      senderId: 'me',
      timestamp: DateTime(2024, 6, 10, 9, 10),
      isMe: true,
      type: MessageType.images,
      imageUrls: [
        PngImages.doctorImg,
        PngImages.doctorImage,
        PngImages.doctorImg,
        PngImages.doctorImage,
      ],
    ),
    MessageModel(
      id: 'msg_7',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 12),
      isMe: false,
      type: MessageType.text,
      text:
          'Thank you for the images. Please also send me the last blood-panel report if you have it.',
    ),
    MessageModel(
      id: 'msg_8',
      senderId: 'me',
      timestamp: DateTime(2024, 6, 10, 9, 14),
      isMe: true,
      type: MessageType.file,
      fileName: 'Blood_Panel_Report_June2024.pdf',
      fileSize: '2.4 MB',
    ),
    MessageModel(
      id: 'msg_9',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 20),
      isMe: false,
      type: MessageType.text,
      text:
          'Your blood panel looks mostly normal. Slightly elevated CRP suggests mild inflammation. I recommend Ibuprofen 400 mg after meals for 3 days and avoid strenuous activity. If symptoms persist, please come in for an ECG.',
    ),
    MessageModel(
      id: 'msg_10',
      senderId: 'me',
      timestamp: DateTime(2024, 6, 10, 9, 22),
      isMe: true,
      type: MessageType.text,
      text: 'Understood. Thank you so much, Doctor!',
    ),
    MessageModel(
      id: 'msg_11',
      senderId: 'dr_randy',
      timestamp: DateTime(2024, 6, 10, 9, 41),
      isMe: false,
      type: MessageType.text,
      text:
          'Good morning, how do you feel today? Any improvement after the medication?',
    ),
  ];

  // ── Doctor contact list (Create New Message screen) ────────────────────────

  static const List<ConversationModel> doctorContacts = [
    ConversationModel(
      id: 'contact_1',
      doctorName: 'Dr. Randy Wigham',
      speciality: 'General Practitioner',
      imagePath: PngImages.doctorImg,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: true,
    ),
    ConversationModel(
      id: 'contact_2',
      doctorName: 'Dr. Jack Sulhan',
      speciality: 'Cardiologist',
      imagePath: PngImages.doctorImage,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: false,
    ),
    ConversationModel(
      id: 'contact_3',
      doctorName: 'Dr. Nona Stanton',
      speciality: 'Pediatrician',
      imagePath: PngImages.doctorImg,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: true,
    ),
    ConversationModel(
      id: 'contact_4',
      doctorName: 'Dr. Helen Lyons',
      speciality: 'Neurologist',
      imagePath: PngImages.doctorImage,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: false,
    ),
    ConversationModel(
      id: 'contact_5',
      doctorName: 'Dr. Steven Lewis',
      speciality: 'Dentist',
      imagePath: PngImages.doctorImg,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: false,
    ),
    ConversationModel(
      id: 'contact_6',
      doctorName: 'Dr. Walter Scott',
      speciality: 'Orthopedic',
      imagePath: PngImages.doctorImage,
      lastMessage: '',
      lastMessageTime: '',
      isOnline: false,
    ),
  ];

  /// Mock gallery image paths for the media picker.
  static const List<String> galleryImages = [
    PngImages.doctorImg,
    PngImages.doctorImage,
    PngImages.doctorImg,
    PngImages.doctorImage,
    PngImages.doctorImg,
    PngImages.doctorImage,
    PngImages.doctorImg,
    PngImages.doctorImage,
    PngImages.doctorImg,
  ];
}
