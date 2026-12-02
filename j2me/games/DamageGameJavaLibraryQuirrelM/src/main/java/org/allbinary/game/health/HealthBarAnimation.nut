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

::HealthBarAnimation <- class(::Animation) {
    static jclassname = "HealthBarAnimation";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " ";
    basicColorFactory = null;
    x2 = 0;
    thickness = 0;
    location = 0;
    allbinaryLayer = null;

    function initFields_HealthBarAnimation() {
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
        this.x2 = 0;
        this.thickness = 0;
        ;
        ;
    }
    

    function jinit_HealthBarAnimation_2(layerInterface, location) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_HealthBarAnimation();
        this.allbinaryLayer = layerInterface;
        this.location = location;
        local basicHudFactory = ::BasicHudFactory.getInstance_0();
        if (((this.location != basicHudFactory.TOPLEFT) && (this.location != basicHudFactory.BOTTOMLEFT))) {
            throw ::Exception().jinit_Exception_1("Location Not Valid");
        }
        if ((layerInterface.getWidth_0() > 40)) {
            this.thickness = 3;
        } else if ((layerInterface.getWidth_0() > 20)) {
            this.thickness = 2;
        } else {
            this.thickness = 1;
        }
        return this;
    }
    

    function onHealthChange_1(newX2) {
        this.x2 = newX2;
        local quarter = ((this.allbinaryLayer.getWidth_0() >> (2 & 31)));
        if ((this.x2 > ::jint(quarter * 3))) {
            this.basicColor = this.basicColorFactory.GREEN;
            this.colorP = ::jcall(this.basicColor, "intValue_0");
        } else if ((this.x2 > ::jint(quarter * 2))) {
            this.basicColor = this.basicColorFactory.YELLOW;
            this.colorP = ::jcall(this.basicColor, "intValue_0");
        } else if ((this.x2 > quarter)) {
            this.basicColor = this.basicColorFactory.ORANGE;
            this.colorP = ::jcall(this.basicColor, "intValue_0");
        } else {
            this.basicColor = this.basicColorFactory.RED;
            this.colorP = ::jcall(this.basicColor, "intValue_0");
        }
    }
    

    function getY_0() {
        local basicHudFactory = ::BasicHudFactory.getInstance_0();
        if ((this.location == basicHudFactory.TOPLEFT)) {
            return (this.allbinaryLayer.getViewPosition_0().getY_0() - 4);
        } else if ((this.location == basicHudFactory.BOTTOMLEFT)) {
            return ::jint(this.allbinaryLayer.getViewPosition_0().getY2_0() + 4);
        }
        return ::jint(-1);
    }
}


