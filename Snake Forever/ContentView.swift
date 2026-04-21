//Snake Forever
//By Henrique Ribeiro

import SwiftUI

struct ContentView: View {
    enum Direction {
         case Up, Down, Left, Right, Start
     }
    
    
     let minX = UIScreen.main.bounds.minX
     let maxX = UIScreen.main.bounds.maxX
     let minY = UIScreen.main.bounds.minY
     let maxY = UIScreen.main.bounds.maxY

     func changeRectPos() -> CGPoint {
             let rows = Int(maxX/snakeSize)
             let cols = Int(maxY/snakeSize)
             
             let randomX = Int.random(in: 1..<rows) * Int(snakeSize)
             let randomY = Int.random(in: 1..<cols) * Int(snakeSize)
             
             return CGPoint(x: randomX, y: randomY)
         }
    @State var startPosition: CGPoint = .zero
    @State var swipePosition = 0
    @State var hasGameStarted = false
    @State var hasGameEnded = false
    @State var directions = Direction.Start
    @State var snakePos = [CGPoint(x:0, y: 0)]
    @State var foodPos = CGPoint(x: 0, y: 0)
    @State var powerUpsPos = CGPoint(x: 0, y: 0)
    @State var snakeSize: CGFloat = 20
    @State var showLoseAlert = false
    @State var showQuestionAlert = false
    @State var questionAlertTitle = ""
    @State var showQuestion = false
    @State var showMenu = true
    @State var level = 1
    @State var timer = Timer.publish(every: 0.2, on: .main, in: .common).autoconnect()
    @State var questionNumber = 0
    @State var playerAnswer = ""
    @State var showCredits = false
    @State var showInstructions = false
    
    @State var levelOneQuestions = ["401+115", "3 x 9", "220+100", "10 x 10", "250+250"]
    @State var levelTwoQuestions = ["How many quarters in $1.75?", "How many dimes are in $1.00?", "How many pennies are in 50 cents?", "How many nickles are in 20 cents?", "How many dollars are in 4 quarters?"]
    @State var levelThreeQuestions = ["201 x 3", "834 x 0","300 ÷ 3", "250 ÷ 2", "120 x 4"]
    @State var levelFourQuestions = ["900 x 20", "12 x 500", "1000 ÷ 5", "10000 ÷ 10", "500 x 50"]
    @State var levelFiveQuestions = ["85,904 + 97,509", "5.3 × 43", "1, 5, 25, 125, 625, y", "80% x 40", "2 x 3/11 = y x 1/11" ]
    @State var levelSixQuestions = ["100 x 200 ÷ 2", "100 x 100 ÷ 5", "40 x 40", "200 x 6", "25 x 5" ]
    
    @State var levelOneAnswers = [516, 27, 320, 100, 500]
    @State var levelTwoAnswers = [7,10,50,4,1]
    @State var levelThreeAnswers = [603, 0,100,125,480]
    @State var levelFourAnswers = [18000, 6000, 200, 1000, 25000]
    @State var levelFiveAnswers = [183413, 227.9, 3125, 32, 6]
    @State var levelSixAnswers = [10000, 2000, 1600, 1200, 125]
    @State var points = 0
    
    
    
     func restartGame() {
        level = 1
        questionNumber = 0
        points = 0
        snakePos = [CGPoint(x:0, y: 0)]
        self.foodPos = self.changeRectPos()
        self.snakePos[0] = self.changeRectPos()
        
        
     }
    
        
    func changeDirection () {
            if self.snakePos[0].x < minX || self.snakePos[0].x > maxX && !hasGameEnded {
                hasGameEnded = true
                showLoseAlert = true
                self.timer.upstream.connect().cancel()
                
            }
            else if self.snakePos[0].y < minY || self.snakePos[0].y > maxY  && !hasGameEnded {
                hasGameEnded = true
                showLoseAlert = true
                

            }
            var prev = snakePos[0]
            if directions == .Down {
                self.snakePos[0].y += snakeSize
            } else if directions == .Up {
                self.snakePos[0].y -= snakeSize
            } else if directions == .Left {
                self.snakePos[0].x += snakeSize
            } else {
                self.snakePos[0].x -= snakeSize
            }
            
            for index in 1..<snakePos.count {
                let current = snakePos[index]
                snakePos[index] = prev
                prev = current
            }
        }
    
    var body: some View {
        ZStack{
         ZStack{
            Color(.black)
            .ignoresSafeArea()
            
             if showQuestion {
                
                VStack(alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/, spacing: 100){
                    
                    Text("Level \(level)")
                        .font(.system(size: 50))
                        .fontWeight(.heavy)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                    switch level {
                    case 1:
                        
                        Text("Question \(questionNumber + 1): \(self.levelOneQuestions[self.questionNumber])")
                         .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                         .foregroundColor(.white)
                         .font(.title)
                         .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                            if String(levelOneAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased() {
                                questionAlertTitle = "Correct!"
                                playerAnswer = ""
                                points += 100
                                showQuestionAlert = true
                                self.snakePos.append(self.snakePos[0])
                                    self.foodPos = self.changeRectPos()
                            } else {
                                questionAlertTitle = "Wrong"
                                playerAnswer = ""
                                points -= 100
                                showQuestionAlert = true
                            }
                        })
                        
                        .padding(10)
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        
                        
                    case 2:
                        Text("Question \(questionNumber + 1): \(self.levelTwoQuestions[self.questionNumber])")
                         .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                         .foregroundColor(.white)
                         .font(.title)
                         .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                            if String(levelTwoAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased() {
                                questionAlertTitle = "Correct!"
                                playerAnswer = ""
                                points += 100
                                showQuestionAlert = true
                                self.snakePos.append(self.snakePos[0])
                                    self.foodPos = self.changeRectPos()
                            } else {
                                questionAlertTitle = "Wrong"
                                playerAnswer = ""
                                points -= 100
                                showQuestionAlert = true
                            }
                        })
                        .padding(10)
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        
                    case 3:
                        Text("Question \(questionNumber + 1): \(self.levelThreeQuestions[self.questionNumber])")
                         .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                         .foregroundColor(.white)
                         .font(.title)
                         .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                            if String(levelThreeAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased() {
                                questionAlertTitle = "Correct!"
                                playerAnswer = ""
                                points += 100
                                showQuestionAlert = true
                                self.snakePos.append(self.snakePos[0])
                                    self.foodPos = self.changeRectPos()
                            } else {
                                questionAlertTitle = "Wrong"
                                playerAnswer = ""
                                points -= 100
                                showQuestionAlert = true
                            }
                        })
                        .padding(10)
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        
                    case 4:
                        Text("Question \(questionNumber + 1): \(self.levelFourQuestions[self.questionNumber])")
                         .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                         .foregroundColor(.white)
                         .font(.title)
                         .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                            if String(levelFourAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased() {
                                questionAlertTitle = "Correct!"
                                playerAnswer = ""
                                points += 100
                                showQuestionAlert = true
                                self.snakePos.append(self.snakePos[0])
                                    self.foodPos = self.changeRectPos()
                            } else {
                                questionAlertTitle = "Wrong"
                                points -= 100
                                playerAnswer = ""
                                showQuestionAlert = true
                            }
                        })
                        .padding(10)
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        
                    case 5:
                        Text("Question \(questionNumber + 1): \(self.levelFiveQuestions[self.questionNumber])")
                         .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                         .foregroundColor(.white)
                         .font(.title)
                         .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                            if String(levelFiveAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased() {
                                questionAlertTitle = "Correct!"
                                playerAnswer = ""
                                points += 100
                                showQuestionAlert = true
                                self.snakePos.append(self.snakePos[0])
                                    self.foodPos = self.changeRectPos()
                            } else {
                                questionAlertTitle = "Wrong"
                                points -= 100
                                playerAnswer = ""
                                showQuestionAlert = true
                            }
                        })
                        .padding(10)
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        
                    case 6:
                        Text("Question \(questionNumber + 1): \(self.levelOneQuestions[self.questionNumber])")
                        .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                        .foregroundColor(.white)
                        .font(.title)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                       TextField("Type your answer here.", text: $playerAnswer, onCommit: {
                           if String(levelOneAnswers[self.questionNumber]).lowercased() == playerAnswer.lowercased()  {
                            if questionNumber == levelSixQuestions.count && level == 6 {
                                points += 1000
                                questionAlertTitle = "You've Finished The Game!!!"
                                restartGame()
                                hasGameEnded = true
                                showMenu = true
                            }
                            questionAlertTitle = "Correct!"
                            
                               playerAnswer = ""
                                points += 100
                               showQuestionAlert = true
                               self.snakePos.append(self.snakePos[0])
                                   self.foodPos = self.changeRectPos()
                           } else {
                               questionAlertTitle = "Wrong"
                            points -= 100
                               playerAnswer = ""
                               showQuestionAlert = true
                           }
                       })
                       .padding(10)
                       .textFieldStyle(RoundedBorderTextFieldStyle.init())
                       .frame(width: 350, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                
                    default:
                      Text("Hello")
                    }
                   Spacer()
                 }
                .onAppear() {
                    self.timer.upstream.connect().cancel()
                }
                
            } else if self.showCredits {
                VStack(){
                    Text("Credits")
                       .font(.system(size: 50))
                       .fontWeight(.heavy)
                       .multilineTextAlignment(.center)
                       .foregroundColor(.white)
                        .padding(.bottom, 200)
                    Text("""
Progammed by Henrique Ribeiro
Music by Davy Mosquera
With help From Kumar Charkraborty
""")
                        .font(.system(size: 20))
                        .fontWeight(.heavy)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .padding(.bottom, 150)
                    Button(action: {self.showMenu = true
                        self.showCredits = false
                        restartGame()
                        
                    }, label: {
                        ZStack{
                           Color.red.frame(width: 170, height: 170, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                               .clipShape(Capsule())
                            Color.white.frame(width: 150, height: 150, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                            Text("Back")
                                .font(.title)
                                .fontWeight(.bold)
                            .foregroundColor(.black)

                            
                        }
                    } )
                }
                
            } else if self.showInstructions {
                VStack(){
                    Text("Instructions")
                       .font(.system(size: 50))
                       .fontWeight(.heavy)
                       .multilineTextAlignment(.center)
                       .foregroundColor(.white)
                       .padding(.bottom, 150)
                    Text("""
Once in the game, you swipe the screen up, down, left, or right to make the snake move so that it can eat the apples. You also need to be aware not to hit the edge, or it is GAME OVER! When the snake eats the apple, you get a math question. If you get it right, you move on and get 100 points. If you get it wrong, you'll have to redo the question, but you lose 100 points. The basis of this game is, so you understand the basic math concepts. If you answer all the questions correctly in one level, you move on to the next level.

""")
                        .font(.system(size: 16))
                        .fontWeight(.heavy)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .padding(.bottom, 150)
                Button(action: {self.showMenu = true
                    self.showInstructions = false
                    restartGame()
                    
                }, label: {
                    ZStack{
                       Color.green.frame(width: 170, height: 170, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                           .clipShape(Capsule())
                        Color.white.frame(width: 150, height: 150, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                            .clipShape(Capsule())
                        Text("Back")
                            .font(.title)
                            .fontWeight(.bold)
                        .foregroundColor(.black)
                        }
                    })
                }
                Spacer()
            } else if self.showMenu {
                 VStack(){
                     
                     Text("Snake Forever")
                        .font(.system(size: 50))
                        .fontWeight(.heavy)
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .padding(.bottom, 250)
                     Button(action: {self.hasGameStarted = true
                         self.showMenu = false
                         restartGame()
                         
                     }, label: {
                         ZStack{
                            Color.red.frame(width: 300, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                             Color.white.frame(width: 280, height: 80, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                 .clipShape(Capsule())
                             Text("Start Game")
                                 .font(.title)
                                 .fontWeight(.bold)
                             .foregroundColor(.black)

                             
                         }
                     } )
                    Button(action: {self.showInstructions = true
                        self.showMenu = false
                        restartGame()
                        
                    }, label: {
                        ZStack{
                            Color.green.frame(width: 300, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                            Color.white.frame(width: 280, height: 80, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                            Text("How To Play")
                                .font(.title)
                                .fontWeight(.bold)
                            .foregroundColor(.black)

                            
                        }
                    } )
                    Button(action: {self.showCredits = true
                        self.showMenu = false
                        restartGame()
                        
                    }, label: {
                        ZStack{
                            Color.red.frame(width: 300, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                            Color.white.frame(width: 280, height: 80, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                                .clipShape(Capsule())
                            Text("Credits")
                                .font(.title)
                                .fontWeight(.bold)
                            .foregroundColor(.black)

                            
                        }
                    } )
                     Spacer()
                 }
                 .onAppear() {
                    self.timer.upstream.connect().cancel()
                 }
             
             } else if self.hasGameStarted || self.showMenu {
                ZStack(){
                    
                        
                    ForEach(0..<snakePos.count, id: \.self) {index in
                        Rectangle()
                            .fill(Color.green)
                            .frame(width: self.snakeSize, height: self.snakeSize)
                            .position(self.snakePos[index])
                    }
                    Rectangle()
                        .fill(Color.red)
                        .frame(width: snakeSize, height: snakeSize)
                        .position(foodPos)
             }
                .onAppear() {
                    switch level {
                    case 1 :
                        self.timer = Timer.publish(every: 0.8, on: .main, in: .common).autoconnect()
                    case 2 :
                        self.timer = Timer.publish(every: 0.7, on: .main, in: .common).autoconnect()
                    case 3 :
                        self.timer = Timer.publish(every: 0.6, on: .main, in: .common).autoconnect()
                    case 4 :
                        self.timer = Timer.publish(every: 0.5, on: .main, in: .common).autoconnect()
                    case 5 :
                        self.timer = Timer.publish(every: 0.4, on: .main, in: .common).autoconnect()
                    case 6 :
                        self.timer = Timer.publish(every: 0.3, on: .main, in: .common).autoconnect()
                    default:
                        print("")
                    }
                }
             }
            Spacer()
                .padding(0.0)
            .edgesIgnoringSafeArea(.all)
            
         }
         .gesture(DragGesture()
                 .onChanged { gesture in
                     if self.hasGameStarted {
                         self.startPosition = gesture.location
                         self.hasGameStarted = false
                     }
                 }
                 .onEnded {  gesture in
                     let xDist =  abs(gesture.location.x - self.startPosition.x)
                     let yDist =  abs(gesture.location.y - self.startPosition.y)
                     if self.startPosition.y <  gesture.location.y && yDist > xDist {
                         self.directions = Direction.Down
                     }
                     else if self.startPosition.y >  gesture.location.y && yDist > xDist {
                         self.directions = Direction.Up
                     }
                     else if self.startPosition.x > gesture.location.x && yDist < xDist {
                         self.directions = Direction.Right
                     }
                     else if self.startPosition.x < gesture.location.x && yDist < xDist {
                         self.directions = Direction.Left
                     }
                     self.hasGameStarted.toggle()
                     }
                 )
         
         .alert(isPresented: $showLoseAlert) {
             Alert(title: Text("You Lost!!!!!"), message: Text("You finished with  \(points) points!"), dismissButton: .default(Text("Back to main menu")){
                 restartGame()
                 showLoseAlert = false
                 
                 hasGameEnded = true
                 showMenu = true
                 showQuestion = false
                 
             })
             
         }
         .onAppear() {
             self.foodPos = self.changeRectPos()
             self.snakePos[0] = self.changeRectPos()
        }
         .onReceive(timer) { (_) in
             if self.hasGameStarted == true {
                       self.changeDirection()
                       if self.snakePos[0] == self.foodPos {
                         self.showQuestion = true
                         
                        }
                  }
                }
            ZStack{
                Text("")
            }
            .alert(isPresented: $showQuestionAlert){
                Alert(title: Text("\(questionAlertTitle)"), message: Text("you now have \(points) points"), dismissButton: .default(Text("Continue")){
                    if questionNumber == levelSixQuestions.count && level == 6 {
                        questionAlertTitle = "You've Finished The Game!!!"
                        restartGame()
                        hasGameEnded = true
                        showMenu = true
                    }
                    showQuestionAlert = false
                    showQuestion = false
                    if questionAlertTitle == "Correct!"{
                        questionNumber += 1
                    }
                    if questionNumber == 5 {
                        level += 1
                        questionNumber = 0
                    }
                })
            }
            }
        
         }
         
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

