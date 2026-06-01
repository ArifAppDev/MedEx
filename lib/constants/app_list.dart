

import 'package:med_ex/assets_helper/app_colors.dart';
import 'package:med_ex/assets_helper/app_icons.dart';
import 'package:med_ex/assets_helper/app_image.dart';

class AppList {
  final List<Map<String, dynamic>> overviewCarditems = [
    {
      'title': "Total Points",
      'pointpercenticePercentile': "450",
      'icon': AppIcons.arrowup,
      'percenticetxt': "16",
      'image': AppImages.overviewone,
      'color': AppColors.cE6FDF2,
      'textcolor': AppColors.c0CAF60,
    },

    {
      'title': "Correct %",
      'pointpercenticePercentile': "78%",
      'icon': AppIcons.arrowdown,
      'percenticetxt': "02",
      'image': AppImages.overviewtwo,
      'color': AppColors.cFCEAEB,
      'textcolor': AppColors.cE03137,
    },
    {
      'title': "Completed %",
      'pointpercenticePercentile': "78%",
      'icon': AppIcons.arrowup,
      'percenticetxt': "02",
      'image': AppImages.overviewthree,
      'color': AppColors.cE6FDF2,
      'textcolor': AppColors.c0CAF60,
    },
    {
      'title': "Percentile",
      'pointpercenticePercentile': "20th",
      'icon': AppIcons.arrowdown,
      'percenticetxt': "02",
      'image': AppImages.overviewfour,
      'color': AppColors.cFCEAEB,
      'textcolor': AppColors.cE03137,
    },
  ];

  final List<Map<String, dynamic>> leaderboardList = [
    {'postion': "1", 'name': "Alex John", 'pointnumber': "950"},

    {'postion': "2", 'name': "Iva Ryan", 'pointnumber': "2020"},

    {'postion': "3", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "4", 'name': "Jerry Helfer", 'pointnumber': "500"},
    {'postion': "5", 'name': "Lorri Warf", 'pointnumber': "900"},
    {'postion': "6", 'name': "Lorri Warf", 'pointnumber': "900"},
    {'postion': "7", 'name': "Jerry Helfer", 'pointnumber': "1200"},
    {'postion': "8", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "9", 'name': "Mary Freund", 'pointnumber': "1300"},
    {'postion': "10", 'name': "Iva Ryan", 'pointnumber': "2000"},
    {'postion': "11", 'name': "Iva Ryan", 'pointnumber': "50"},
    {'postion': "12", 'name': "Iva Ryan", 'pointnumber': "3000"},
    {'postion': "13", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "14", 'name': "Iva Ryan", 'pointnumber': "1050"},
    {'postion': "15", 'name': "Freund", 'pointnumber': "1600"},
    {'postion': "16", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "17", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "18", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "19", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "20", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "21", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "22", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "23", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "24", 'name': "Mary Freund", 'pointnumber': "1000"},
    {'postion': "25", 'name': "Mary Freund", 'pointnumber': "1000"},
  ];

  final List<Map<String, dynamic>> todaysquestlist = [
    {
      'question':
          "A 45-year-old patient presents with chest pain. Which of the following is the most appropriate initial diagnostic test?",
      'ans1': 'A. Chest X-ray',
      'ans2': 'B. ECG',
      'ans3': 'C. Cardiac catheterization',
      'ans4': 'D. CT angiography',
      'ans5': 'E. Angiography',
      'correctedAns': 2,
    },
    {
      'question':
          "Which medication is first-line therapy for rate control in atrial fibrillation with preserved ejection fraction?",
      'ans1': 'A. Digoxin',
      'ans2': 'B. Beta-blockers',
      'ans3': 'C. Amiodarone',
      'ans4': 'D. Flecainide',
      'ans5': 'E. Angiography',
      'correctedAns': 2,
    },
    {
      'question':
          "Which echocardiographic finding is most specific for constrictive pericarditis?",
      'ans1': 'A. Pericardial effusion',
      'ans2': 'B. Ventricular interdependence',
      'ans3': 'C. Left atrial enlargement',
      'ans4': 'D. Mitral regurgitation',
      'ans5': 'E. Angiography',
      'correctedAns': 2,
    },
    {
      'question':
          "Clinical scenario 37: Which of the following is the most appropriate management?",
      'ans1': 'A. Conservative management',
      'ans2': 'B. Pharmacological intervention',
      'ans3': 'C. Surgical intervention',
      'ans4': 'D. Diagnostic workup',
      'ans5': 'E. Angiography',
      'correctedAns': 2,
    },
    {
      'question':
          "A patient with suspected pulmonary embolism has a Wells score of 6.What is the next appropriate step?",
      'ans1': 'A. D-dimer testing',
      'ans2': 'B. CT pulmonary angiography',
      'ans3': 'C. Ventilation-perfusion scan',
      'ans4': 'D. Start empiric anticoagulation only',
      'ans5': 'E. Angiography',
      'correctedAns': 2,
    },
  ];

  final List<Map<String, dynamic>> todayNotificationList = [
    {
      'icon': AppIcons.questunfilled,
      'title': "Daily Quest Pending",
      'subtitle':
          'You haven’t completed today’s quest yet. Complete 5 questions to stay on track.',
      'time': '2h',
    },

    {
      'icon': AppIcons.leaderboard,
      'title': "Leaderboard Update",
      'subtitle':
          'You haven’t completed today’s quest yet. Complete 5 questions to stay on track.',
      'time': '3h',
    },

    {
      'icon': AppIcons.questunfilled,
      'title': "Daily Quest Completed",
      'subtitle': 'Great work! You’ve completed today’s quest.',
      'time': '5h',
    },
  ];

  //================= home location dropdown ===================
  final List<String> programList = [
    'Anesthesiology',
    'Dermatology',
    'Emergency Medicine',
    'Family Medicine',
    'Internal Medicine',
    'Neurology',
    'Obstetrics and Gynecology',
    'Orthopedic Surgery',
    'Otolaryngology',
    'Pediatrics',
    'Physical Medicine and Rehabilitation',
    'Plastic Surgery',
    'Psychiatry',
    'Radiology',
    'Surgery (General)',
  ];

  final List<Map<String, dynamic>> earlierNotificationList = [
    {
      'icon': AppIcons.questunfilled,
      'title': "Daily Quest Completed",
      'subtitle': 'Great work! You’ve completed today’s quest.',
      'time': '5h',
    },

    {
      'icon': AppIcons.questunfilled,
      'title': "Daily Quest Pending",
      'subtitle':
          'You haven’t completed today’s quest yet. Complete 5 questions to stay on track.',
      'time': '2h',
    },
  ];
  final List<Map<String, dynamic>> questionreviewCarditems = [
    {
      'question':
          "A 65-year-old patient presents with acute chest pain, diaphoresis?",
      'catagory': 'Cardiology',
      'yourAns': 'Digoxin',
      'correctAns': 'Immediate cardiac catheterization',
    },
    {
      'question':
          "A 65-year-old patient presents with acute chest pain, diaphoresis?",
      'catagory': 'Cardiology',
      'yourAns': 'Digoxin',
      'correctAns': 'Immediate cardiac catheterization',
    },

    {
      'question':
          "A 65-year-old patient presents with acute chest pain, diaphoresis?",
      'catagory': 'Cardiology',
      'yourAns': 'Digoxin',
      'correctAns': 'Immediate cardiac catheterization',
    },

    {
      'question':
          "A 65-year-old patient presents with acute chest pain, diaphoresis?",
      'catagory': 'Cardiology',
      'yourAns': 'Digoxin',
      'correctAns': 'Immediate cardiac catheterization',
    },
    {
      'question':
          "A 65-year-old patient presents with acute chest pain, diaphoresis?",
      'catagory': 'Cardiology',
      'yourAns': 'Digoxin',
      'correctAns': 'Immediate cardiac catheterization',
    },
  ];

  final List<String> statistics = ['Daily', 'Weekly'];

  final List<Map<String, dynamic>> questionandlist = [
    {
      'question': "What is your primary learning goal?",
      'ans1': 'A. Board exam preparation',
      'ans2': 'B. Clinical knowledge improvement',
      'ans3': 'C. Keeping up with medical literature',
      'ans4': 'D. Keeping up with medical literature',
      'ans5': 'E. All of the above',
    },
    {
      'question': "How much time can you dedicate to daily learning?",
      'ans1': 'A. Less than 15 minutes',
      'ans2': 'B. 15-30 minutes',
      'ans3': 'C. 30-60 minutes',
      'ans4': 'D. More than 60 minutes',
      'ans5': 'E. More than 60 minutes',
    },
    {
      'question':
          "Which areas would you like to focus on? (Select all that apply)",
      'ans1': 'Cardiology',
      'ans2': 'Neurology',
      'ans3': 'Pharmacology',
      'ans4': 'Pharmacology',
      'ans5': 'Surgery',
      'ans6': 'Pediatrics',
    },
    {
      'question': "What is your preferred learning style?",
      'ans1': 'A. Case-based scenarios',
      'ans2': 'B. Direct questions and answers',
      'ans3': 'C. Visual diagrams and images',
      'ans4': 'D. Visual diagrams and images',
      'ans5': 'E. Mixed approach',
    },
  ];

  //================= home location dropdown ===================
  static List<String> questionReviewitems = [
    'Anesthesiology',
    'Dermatology',
    'Emergency Medicine',
    'Psychiatry',
  ];

  final List<String> selectopics = ['Cardiology', 'Neurology'];
}
