//
//  GameLevel.swift
//  Myapp
//
//  Created by Dey 2 on 19/8/25.
//

import Foundation
struct GameLevel{
    let correctAnswer: [String]
    let clues: [String]
    let letters: [String]
}

let levels : [GameLevel] =
[
    GameLevel(
        correctAnswer: ["G","R","A","S","S"],
        clues: ["GARDEN","PARK","GREEN","LAWN"],
        letters: ["M","I","S","A","R","V","E","S","T","Q","W","G","J","O"]
    ),
    GameLevel(
        correctAnswer: ["F", "L", "O", "W", "E", "R"],
        clues: ["GARDEN", "ROSE", "TULIP", "PETAL"],
        letters: ["O","A","L","B","R","C","F","D","G","H","W","I","J","E"]
    ),
    GameLevel(
        correctAnswer: ["T", "R", "E", "E"],
        clues: ["FOREST", "OAK", "PINE", "LEAF"],
        letters: ["F","H","I","T","J","E","A","C","B","S","R","D","E","G"]
    ),
    GameLevel(
        correctAnswer: ["W", "A", "T", "E", "R"],
        clues: ["OCEAN", "LAKE", "RIVER", "RAIN"],
        letters: ["E","J","H","W","F","C","A","B","I","T","S","R","D","G"]
    ),
    GameLevel(
        correctAnswer: ["S", "U", "N"],
        clues: ["LIGHT", "DAY", "HEAT", "SUMMER"],
        letters: ["D","S","J","H","A","U","N","E","F","K","B","I","C","G"]
    ),
    GameLevel(
        correctAnswer: ["M", "O", "O", "N"],
        clues: ["NIGHT", "LIGHT", "PHASE", "CRATER"],
        letters: ["H","M","C","B","O","A","E","O","N","I","G","F","D","J"]
    ),
    GameLevel(
        correctAnswer: ["S", "T", "A", "R"],
        clues: ["SKY", "NIGHT", "TWINKLE", "GALAXY"],
        letters: ["H","C","E","K","J","A","T","B","R","I","F","D","S","G"]
    ),
    GameLevel(
        correctAnswer: ["S", "N", "O", "W"],
        clues: ["WINTER", "COLD", "WHITE", "FLAKE"],
        letters: ["N","O","H","F","I","D","S","B","J","E","G","A","C","W"]
    ),
    GameLevel(
        correctAnswer: ["W", "I", "N", "D"],
        clues: ["BLOW", "BREEZE", "STORM", "AIR"],
        letters: ["B","N","C","G","F","E","K","J","I","D","A","W","H","L"]
    ),
    GameLevel(
        correctAnswer: ["R", "A", "I", "N"],
        clues: ["WATER", "STORM", "CLOUD", "WET"],
        letters: ["E","D","N","A","B","J","R","K","F","I","H","L","C","G"]
    ),
    GameLevel(
        correctAnswer: ["C", "H", "A", "M", "E", "L", "E", "O", "N"],
        clues: ["REPTILE", "COLORFUL", "TONGUE", "CAMOUFLAGE"],
        letters: ["T","C","L","H","O","M","E","R","S","D","N","G","A","P"]
    ),
    GameLevel(
        correctAnswer: ["P", "E", "R", "S", "I", "M", "M", "O", "N"],
        clues: ["ORANGE", "SWEET", "JAPAN", "ASTRINGENT"],
        letters: ["T","I","R","G","S","M","A","F","B","N","P","E","M","O"]
    ),
    GameLevel(
        correctAnswer: ["V", "E", "N", "I", "C", "E"],
        clues: ["ITALY", "CANALS", "GONDOLA", "FLOODING"],
        letters: ["O","T","E","L","S","V","C","N","I","A","E","D","G","P"]
    ),
    GameLevel(
        correctAnswer: ["T", "E", "T", "R", "I", "S"],
        clues: ["BLOCKS", "PUZZLE", "RUSSIAN", "LINE CLEAR"],
        letters: ["D","T","N","C","P","U","R","E","O","I","T","B","S","A"]
    ),
    GameLevel(
        correctAnswer: ["H", "A", "R", "P", "S", "I", "C", "H", "O", "R", "D"],
        clues: ["BAROQUE", "KEYBOARD", "PLUCKED", "BACH"],
        letters: ["H","S","A","L","E","K","C","I","O","M","B","R","P","D"]
    ),
    GameLevel(
        correctAnswer: ["B", "L", "A", "D", "E", "R", "U", "N", "N", "E", "R"],
        clues: ["CYBERPUNK", "2049", "HARISON FORD", "REPLICANT"],
        letters: ["U","D","N","L","B","E","A","C","F","H","S","R","G","O"]
    ),
    GameLevel(
        correctAnswer: ["K", "A", "B", "A", "D", "D", "I"],
        clues: ["INDIAN", "WRESTLING", "CONTACT", "TOUCH"],
        letters: ["C","B","S","E","D","I","A","R","K","N","M","T","O","L"]
    ),
    GameLevel(
        correctAnswer: ["G", "A", "L", "I", "L", "E", "O"],
        clues: ["ASTRONOMY", "TELESCOPE", "ITALIAN", "HELIOCENTRIC"],
        letters: ["N","O","E","M","A","F","B","H","I","G","P","D","L","C"]
    ),
    GameLevel(
        correctAnswer: ["P", "A", "E", "L", "L", "A"],
        clues: ["SPANISH", "RICE", "SAFFRON", "SEAFOOD"],
        letters: ["M","S","E","F","R","O","H","N","P","I","A","A","L","G"]
    ),
    GameLevel(
        correctAnswer: ["B", "U", "G", "A", "T", "T", "I"],
        clues: ["SPORTS", "FRENCH", "CHIRON", "SPEED"],
        letters: ["A","I","H","M","O","U","C","L","T","B","P","D","E","G"]
    ),
    GameLevel(
        correctAnswer: ["P", "Y", "T", "H", "O", "N"],
        clues: ["SNAKE", "SCRIPTING", "MACHINE LEARNING", "INDENTATION"],
        letters: ["N","H","M","A","P","D","O","I","Y","T","L","E","C","G"]
    ),
    GameLevel(
        correctAnswer: ["M", "O", "N", "A", "L", "I", "S", "A"],
        clues: ["DA VINCI", "SMILE", "LOUVRE", "RENAISSANCE"],
        letters: ["S","B","F","L","M","N","I","E","D","O","C","H","A","G"]
    ),
    GameLevel(
        correctAnswer: ["C", "H", "E", "S", "S"],
        clues: ["PAWNS", "CHECKMATE", "KING", "64 SQUARES"],
        letters: ["O","B","M","I","H","K","S","E","C","A","F","D","L","G"]
    ),
    GameLevel(
        correctAnswer: ["N", "E", "B", "U", "L", "A"],
        clues: ["SPACE", "GAS", "STAR FORMATION", "GALAXY"],
        letters: ["O","A","I","M","U","E","L","H","F","D","C","B","G","N"]
    )
]
