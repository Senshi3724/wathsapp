import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const dGreen = Color(0XFF2ac0a6);
const dWhite = Colors.white;
const dBlack = Colors.black;

class Chatpage extends StatelessWidget {
  final String senderProfile = "images/avatars/profile1.png";
  const Chatpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: dBlack,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: dWhite, size: 30),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: dWhite, size: 30),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 10.0,
        color: dWhite,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          height: 60,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 43,
                  decoration: const BoxDecoration(
                    color: dGreen,
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                  child: Row(
                    children: const [
                      SizedBox(width: 10),
                      Icon(Icons.insert_emoticon, color: dWhite, size: 25),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      Icon(Icons.upload_outlined, color: dWhite, size: 25),
                      SizedBox(width: 10),
                      Icon(Icons.image, color: dWhite, size: 25),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(left: 25),
                width: 45,
                height: 45,
                decoration: const BoxDecoration(
                  color: dGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic_none_sharp, color: dWhite, size: 25),
              ),
            ],
          ),
        ),
      ),
      body: ChatingSection(senderProfile: senderProfile),
    );
  }
}

// ------------------- CHATING SECTION -------------------
class ChatingSection extends StatelessWidget {
  final String senderProfile;
  const ChatingSection({super.key, required this.senderProfile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: double.infinity,
      decoration: const BoxDecoration(
        color: dWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            Text(
              'Raion Senshi',
              style: GoogleFonts.inter(
                color: Colors.black87,
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'En ligne il y a 15min',
              style: GoogleFonts.inter(
                color: Colors.grey,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 45),
            TextMessage(
              message: 'Hello',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
            TextMessage(
              message: 'See you eyes son show',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
            TextMessage(
              message: 'As tolerably recommend Shameless',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
            TextMessage(
              message: 'She although Cheerful Perceiver',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
            const ImageMessage(
              image: 'images/avatars/profile3.jpg',
              date: '12:50',
              description: 'Least their she you now above going stand forth',
            ),
            AudioMessage(
              date: '12:50',
              senderProfile: senderProfile,
            ),
            TextMessage(
              message: 'Next it draw in draw much bred',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
            TextMessage(
              message: 'Sure that that way gave',
              date: '12:50',
              senderProfile: senderProfile,
              isReceiver: 1,
              isDirect: 0,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- TEXT MESSAGE -------------------
class TextMessage extends StatelessWidget {
  final String message, date, senderProfile;
  final int isReceiver, isDirect;

  const TextMessage({
    Key? key,
    required this.message,
    required this.date,
    required this.senderProfile,
    required this.isReceiver,
    required this.isDirect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          if (isReceiver == 1 && isDirect == 0)
            Container(
              margin: const EdgeInsets.only(right: 15),
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(senderProfile),
                  fit: BoxFit.cover,
                ),
              ),
            )
          else
            const SizedBox(width: 60),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              margin: isReceiver == 1
                  ? const EdgeInsets.only(right: 25)
                  : const EdgeInsets.only(left: 20),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isReceiver == 1 ? dWhite : dGreen,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(15),
                  topRight: const Radius.circular(15),
                  bottomLeft: Radius.circular(isReceiver == 1 ? 15 : 0),
                  bottomRight: Radius.circular(isReceiver == 0 ? 15 : 0),
                ),
              ),
              child: Text(
                message,
                style: GoogleFonts.inter(
                  color: isReceiver == 1 ? dGreen : dWhite,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            date,
            style: GoogleFonts.inter(
              color: dGreen,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------- IMAGE MESSAGE -------------------
class ImageMessage extends StatelessWidget {
  final String image;
  final String date;
  final String description;

  const ImageMessage({
    super.key,
    required this.image,
    required this.date,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(image, width: double.infinity, height: 150, fit: BoxFit.cover),
        ),
        const SizedBox(height: 5),
        Text(description,
            style: GoogleFonts.inter(fontSize: 13, color: Colors.black)),
        const SizedBox(height: 5),
        Text(date,
            style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}

// ------------------- AUDIO MESSAGE (Style uniquement) -------------------
class AudioMessage extends StatelessWidget {
  final String date;
  final String senderProfile;

  const AudioMessage({super.key, required this.date, required this.senderProfile});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Heure + check à gauche
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  date,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: dGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Icon(Icons.check, size: 14, color: dGreen),
              ],
            ),
          ),

          // Bulle audio (image + bouton)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: const BoxDecoration(
              color: dGreen,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.play_arrow, color: dWhite),
                const SizedBox(width: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'images/Soundwaves.jpg',
                    height: 35,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Photo de profil à droite
          CircleAvatar(
            backgroundImage: AssetImage(senderProfile),
            radius: 20,
          ),
        ],
      ),
    );
  }
}
