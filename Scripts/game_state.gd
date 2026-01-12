extends Node
class_name GameState

enum gameState {DestroyPhase, TreatPhase, WinPhase, LosePhase, PreGamePhase}

static var state: gameState = gameState.PreGamePhase
