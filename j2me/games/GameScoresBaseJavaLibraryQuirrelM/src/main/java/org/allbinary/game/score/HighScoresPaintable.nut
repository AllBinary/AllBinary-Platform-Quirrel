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

::HighScoresPaintable <- class(::Paintable) {
    static jclassname = "HighScoresPaintable";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ColorChangeListener UpdateMyFontInterface ";
    displayInfoSingleton = null;
    myFontProcessor = null;
    basicColor = null;
    highScores = null;
    anchor = 0;
    charHeight = 0;

    function initFields_HighScoresPaintable() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        this.highScores = ::NullHighScoresSingletonFactory.getInstance_0();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        ;
    }
    

    function jinit_HighScoresPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_HighScoresPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function onEvent_1(eventObject) {
        local colorChangeEvent = eventObject;
        this.basicColor = colorChangeEvent.getBasicColorP_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local width = this.displayInfoSingleton.getLastWidth_0();
        local height = this.displayInfoSingleton.getLastHeight_0();
        graphics.setColor_1(::jcall(this.getBasicColorP_0(), "intValue_0"));
        local heading = this.highScores.getHeading_0();
        local topScoresWidth = ((graphics.getFont_0().stringWidth_1(heading) >> (1 & 31)));
        local charHeight = this.charHeight;
        graphics.drawString_4(heading, ::jint(((width >> (1 & 31))) - topScoresWidth), charHeight, this.anchor);
        graphics.drawString_4(this.highScores.getColumnOneHeading_0(), 10, ::jint(charHeight * 3), this.anchor);
        local columnTwoHeading = this.highScores.getColumnTwoHeading_0();
        local columnTwoHeadingWidth = graphics.getFont_0().stringWidth_1(columnTwoHeading);
        graphics.drawString_4(columnTwoHeading, ::jint(::jint(width - 10) - columnTwoHeadingWidth), ::jint(charHeight * 3), this.anchor);
        local index = 4;
        local largestSecondColumnWidth = columnTwoHeadingWidth;
        local list = this.highScores.getList_0();
        local size = list.size_0();
        local vectorIndex = 0;
        local highScore = null;
        while (((vectorIndex < size) && (::jint(charHeight * index) < ::jint(height - (::jint(charHeight * 2)))))) {
            highScore = list.objectArray[vectorIndex];
            local nextScoreWidth = graphics.getFont_0().stringWidth_1(highScore.getScoreString_0());
            if ((nextScoreWidth > largestSecondColumnWidth)) {
                largestSecondColumnWidth = nextScoreWidth;
            }
            vectorIndex += (vectorIndex != 2147483647 ? 1 : -4294967295);
        }
        vectorIndex = 0;
        while (((vectorIndex < size) && (::jint(charHeight * index) < ::jint(height - (::jint(charHeight * 2)))))) {
            highScore = list.objectArray[vectorIndex];
            graphics.drawString_4(::jcall(highScore, "getName_0"), 10, ::jint(charHeight * index), this.anchor);
            graphics.drawString_4(highScore.getScoreString_0(), ::jint(::jint(width - 10) - largestSecondColumnWidth), ::jint(charHeight * index), this.anchor);
            index += (index != 2147483647 ? 1 : -4294967295);
            vectorIndex += (vectorIndex != 2147483647 ? 1 : -4294967295);
        }
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setHighScores_1(highScores) {
        this.highScores = highScores;
    }
}


