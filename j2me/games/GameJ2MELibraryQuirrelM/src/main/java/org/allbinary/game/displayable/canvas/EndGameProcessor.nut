/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas

::EndGameProcessor <- class(::Processor) {
    static jclassname = "EndGameProcessor";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameStateFactory = null;
    gameCanvas = null;
    WAIT = 0;

    function initFields_EndGameProcessor() {
        this.gameStateFactory = ::GameStateFactory.getInstance_0();
        ;
        this.WAIT = 5000;
    }
    

    function jinit_EndGameProcessor_1(gameCanvas) {
        ::Processor.jinit_Processor_0.call(this);
        this.initFields_EndGameProcessor();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function process_0() {
        if (this.gameCanvas.isHighScoreSubmitted_0()) {
            if (this.gameCanvas.getGameStateTimeHelper_0().isElapsedTNT_1(this.WAIT)) {
                if ((this.gameCanvas.getGameState_0() == this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)) {
                    local highScoresBase = this.gameCanvas.highScoresHelper;
                    local highScores = highScoresBase.getSelectedHighScores_0();
                    if ((highScores != ::NullHighScoresSingletonFactory.getInstance_0())) {
                        highScoresBase.selectHighScores_0();
                        this.gameCanvas.getRealHighScoresPaintable_0().setHighScores_1(highScores);
                        this.gameCanvas.setGameState_1(this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE);
                        this.gameCanvas.setHighScoresPaintable_1(this.gameCanvas.getRealHighScoresPaintable_0());
                    }
                } else if ((this.gameCanvas.getGameState_0() == this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)) {
                    this.gameCanvas.setGameState_1(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
                    this.gameCanvas.setHighScoresPaintable_1(::NullPaintable.getInstance_0());
                }
            }
        }
    }
}


