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
// package org.allbinary.game.health

::HealthBarTwodAnimation <- class(::HealthBarAnimation) {
    static jclassname = "HealthBarTwodAnimation";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " ";

    function initFields_HealthBarTwodAnimation() {
    }
    

    function jinit_HealthBarTwodAnimation_2(layerInterface, location) {
        ::HealthBarAnimation.jinit_HealthBarAnimation_2.call(this, layerInterface, location);
        this.initFields_HealthBarTwodAnimation();
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
        local ax = this.allbinaryLayer.getViewPosition_0().getX_0();
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.basicColor, this.colorP);
        graphics.fillRect_4(ax, ::jint(this.getY_0() - 1), this.x2, this.thickness);
    }
}


