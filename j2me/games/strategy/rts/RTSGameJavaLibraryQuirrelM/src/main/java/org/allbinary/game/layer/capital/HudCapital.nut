/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.capital

::HudCapital <- class(::Capital) {
    static jclassname = "HudCapital";
    static jpackage = "org.allbinary.game.layer.capital";
    static jinterfaces = " ";
    capitalGraphic = null;

    function initFields_HudCapital() {
        ;
    }
    

    function jinit_HudCapital_1(moneyGraphic) {
        ::Capital.jinit_Capital_0.call(this);
        this.initFields_HudCapital();
        this.capitalGraphic = moneyGraphic;
        return this;
    }
    

    function removeMoney_1(points) {
        ::Capital.removeMoney_1.call(this, points);
        this.capitalGraphic.reduce_1(points);
    }
    

    function getTotalMoney_0() {
        return this.capitalGraphic.get_0();
    }
    

    function addMoney_1(points) {
        ::Capital.addMoney_1.call(this, points);
        this.capitalGraphic.add_1(points);
    }
}


