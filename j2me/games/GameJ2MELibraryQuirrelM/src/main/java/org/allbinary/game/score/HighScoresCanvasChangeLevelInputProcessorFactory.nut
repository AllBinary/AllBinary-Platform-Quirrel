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
// package org.allbinary.game.score

::HighScoresCanvasChangeLevelInputProcessorFactory <- class(::JObject) {
    static jclassname = "HighScoresCanvasChangeLevelInputProcessorFactory";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " HighScoresCanvasInputProcessorFactoryInterface ";

    function initFields_HighScoresCanvasChangeLevelInputProcessorFactory() {
    }

    function jinit_HighScoresCanvasChangeLevelInputProcessorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HighScoresCanvasChangeLevelInputProcessorFactory();
        return this;
    }
    

    function getInstance_1(highScoresCanvas) {
        return ::HighScoresCanvasLevelChangeInputProcessor().jinit_HighScoresCanvasLevelChangeInputProcessor_1(highScoresCanvas);
    }
}


