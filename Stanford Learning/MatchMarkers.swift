//
//  MatchMarkers.swift
//  Stanford Learning
//
//  Created by Samyack on 03/03/26.
//
import SwiftUI

enum Match{
    case nomatch
    case exact
    case inexact
}


struct MatchMarkers: View{
    var matches: [Match]
    var body: some View {
        HStack{
            VStack{
                matchMarker(peg: 0)
                matchMarker(peg: 1)
            }
            VStack{
                matchMarker(peg: 2)
                matchMarker(peg: 3)

            }
        }
    }
    func matchMarker(peg: Int) -> some View {
        let exactCount = matches.count{ $0 == .exact}
        let foundCount: Int = matches.count{ $0 != .nomatch}
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2).aspectRatio(1,contentMode: .fit)
    }
    
}



#Preview {
    MatchMarkers(matches: [.exact, .inexact, .nomatch])
}
