//
//  ContentView.swift
//  StateCraft
//
//  Created by Meryem Eroğlu on 20.08.2025.
//

import SwiftUI
struct MoveImage: View {
    let move: String
    var body: some View {
        Text(move)
            .font(.system(size: 90))
            .multilineTextAlignment(.center)
    }
}

struct ContentView: View {
    @State private var score: Int = 0
    @State private var appChoice = Int.random(in: 0...2)
    @State private var shouldWin = Bool.random()
    @State private var round: Int = 0
    @State private var showingEndGame: Bool = false
    @State private var pressedButton: Int? = nil
    
    let moves = ["👊🏻", "✋🏻", "✌🏻"]
    
    var body: some View {
        ZStack {
            RadialGradient(
                stops: [
                    .init(color: Color(red: 0.1, green: 0.2, blue: 0.1), location: 0.3),
                    .init(color: Color(red: 0.7, green: 0.5, blue: 0.16), location: 0.3)
                ],
                center: .bottom, startRadius: 200, endRadius: 700
            )
            .ignoresSafeArea()
        
            VStack {
                Spacer()
                Text("Rock Paper Scissors")
                    .font(.system(size: 50))
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                Spacer()
                Text("Round: \(round + 1)/10")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Spacer()
                VStack {
                    Text(moves[appChoice])
                        .font(.system(size: 180))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 10)
                    
                    Text(shouldWin ? "You need to WIN!" : "You need to LOSE!")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(shouldWin ? .green : .red)
                        .foregroundStyle(.primary)
          
                    Text("Score: \(score)")
                        .font(.title2.bold())
                        .padding(.top, 10)
                        .foregroundColor(.white)
                }
                Spacer()
   
                HStack {
                    ForEach(0..<moves.count, id: \.self) { i in
                        Button(action: {
                            withAnimation(.easeInOut(duration: 0.2)) {
                                pressedButton = i
                            }
                            playerMove(i)
                            // 0.2 sn sonra animasyonu geri al
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    pressedButton = nil
                                }
                            }
                        }) {
                            Text(moves[i])
                                .font(.system(size: 110))
                                .scaleEffect(pressedButton == i ? 0.8 : 1.0)
                        }
                    }
                }
                .padding(.bottom, 40)
                .alert("GAME OVER!", isPresented: $showingEndGame){
                    Button("Play Again", action: resetGame)
                    Button("Continue", action: continueGame)
                }message: {
                    Text("Your score is \(score) out of \(round).")
                }
            }
        }
    }
    
    func newTurn() {
        appChoice = Int.random(in: 0...2)
        shouldWin = Bool.random()
    }
    
    func doesBeat(_ first: Int, _ second: Int) -> Bool {
        return (first == 0 && second == 2) || // Taş makası yener
               (first == 1 && second == 0) || // Kağıt taşı yener
               (first == 2 && second == 1)    // Makas kağıdı yener
    }

    func playerMove(_ player: Int) {
        let correct: Bool
        
        if shouldWin {
            // oyuncunun app'i yenmesi lazım
            correct = doesBeat(player, appChoice)
        } else {
            // oyuncunun app'e yenilmesi lazım
            correct = doesBeat(appChoice, player)
        }
        
        if correct {
            score += 1
        } else {
            score = max(score - 1, 0)
        }
        
        #if DEBUG
        print("""
            --- ROUND \(round + 1) ---
            App choice: \(appChoice) (\(moves[appChoice]))
            Player choice: \(player) (\(moves[player]))
            ShouldWin: \(shouldWin ? "WIN" : "LOSE")
            Correct: \(correct)
            Score before: \(score)
            """)
        #endif
        
        round += 1
        if round == 10 {
            showingEndGame = true
        } else {
            newTurn()
        }
    }

    func resetGame() {
        score = 0
        round = 0
        shouldWin = Bool.random()
        appChoice = Int.random(in: 0...2)
    }
    func continueGame() {
        // skor değişmeden oyunu devam ettirme
        round = 0
        shouldWin = Bool.random()
        appChoice = Int.random(in: 0...2)
    }
}

#Preview {
    ContentView()
}
