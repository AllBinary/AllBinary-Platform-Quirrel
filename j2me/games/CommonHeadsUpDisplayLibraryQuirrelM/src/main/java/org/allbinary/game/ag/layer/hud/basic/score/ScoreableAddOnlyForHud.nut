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
// package org.allbinary.game.ag.layer.hud.basic.score

::ScoreableAddOnlyForHud <- class(::Scoreable) {
    static jclassname = "ScoreableAddOnlyForHud";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.score";
    static jinterfaces = " ";
    scoreHudWidget = null;

    function initFields_ScoreableAddOnlyForHud() {
        ;
    }
    

    function jinit_ScoreableAddOnlyForHud_1(scoreVectorGraphic) {
        ::Scoreable.jinit_Scoreable_1.call(this, 0);
        this.initFields_ScoreableAddOnlyForHud();
        this.scoreHudWidget = scoreVectorGraphic;
        this.getScoreHudWidget_0().set_1(0);
        return this;
    }
    

    function removePoints_1(points) {
    }
    

    function addPoints_1(points) {
        ::Scoreable.addPoints_1.call(this, points);
        this.getScoreHudWidget_0().add_1(points);
    }
    

    function getScoreHudWidget_0() {
        return this.scoreHudWidget;
    }
}


