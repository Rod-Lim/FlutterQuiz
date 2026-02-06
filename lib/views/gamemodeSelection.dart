import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ModeSelection extends StatelessWidget {

  const ModeSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mode Quiz',
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(100, 0, 157, 255),
      ),
      body: Column(
          mainAxisAlignment: .start,
          children: [
            Text(
              "Mode selection",
              style: TextStyle(
                fontSize: 28,
              ),
            ),
            GameModeCard(title: "Random mode", description: "launch a random quiz", inputLabel: "Number of questions", hasNumberOfQuestionSelection: true),
            GameModeCard(title: "Select a quiz", description: "Select a quiz in our selection"),
            GameModeCard(title: "Create or update a quiz", description: "Be creative and make a quiz for your friends !")
          ],
        ),
    );
  }
}

class TitleSection extends StatelessWidget {

  const TitleSection({super.key});


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Color.fromARGB(11, 0, 157, 255),
      ),
      child: Center(
        child: Text(
          'Mode Quiz',
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }
}

class GameModeCard extends StatelessWidget {
  final String title;
  final String description;
  final String? inputLabel;
  final bool hasNumberOfQuestionSelection;

  const GameModeCard({
    super.key,
    required this.title, 
    required this.description, 
    this.inputLabel, 
    this.hasNumberOfQuestionSelection = false
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10.0), // Espace autour de la carte
      padding: const EdgeInsets.all(15.0), // Espace intérieur
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey, // Couleur de la bordure
          width: 2.0, // Épaisseur de la bordure
        ),
        borderRadius: BorderRadius.circular(10.0), // Coins arrondis
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              textAlign: TextAlign.start,
              style: TextStyle(
                color: Colors.black,
                fontSize: 28,
              ),  
            ),
            Text(
              textAlign: TextAlign.start,
              description,
              style: TextStyle(
                fontSize: 16
              ),
            ),
            if (hasNumberOfQuestionSelection)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('numberInput'),
                      decoration: InputDecoration(
                        labelText: inputLabel ?? "Nombre de questions", // Label intégré
                        hintText: "Entrez un nombre", // Texte d'aide (optionnel)
                        border: OutlineInputBorder(), // Bordure
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
      )
    );
  }
}
