//
//  CodeBreaker.swift
//  Stanford Learning
//
//  Created by Samyack on 03/03/26.
//

import Foundation
import SwiftUI

typealias Peg = Color

struct CodeBreaker{
    var masterCode: Code = Code(kind: .master)
    var guess :Code = Code(kind: .guess)
    var attempts: [Code] = []
    var pegChoices: [Peg] = [.red, .green, .blue, .yellow]
    
   mutating func attemptGuess(){
        var attempt = guess
        attempt.kind = .guess
        attempts.append(attempt)
    }
    
   mutating func changeGuessPeg( at index: Int){
        let existingPeg = guess.pegs[index]
        if let indexOfExistingPegInPegsChoices = pegChoices.firstIndex(of: existingPeg){
            let newPeg = pegChoices[(indexOfExistingPegInPegsChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        }
        else{
            guess.pegs[index] = pegChoices.first ?? Code.missing
        }
    }
    
}

struct Code{
    var kind : Kind
    var pegs: [Peg] = [.green, .red, .red, .yellow]
    
    static let missing: Peg = Color.clear
    
    enum Kind{
        case master
        case guess
        case attempt
        case unknown
    }
    
}

