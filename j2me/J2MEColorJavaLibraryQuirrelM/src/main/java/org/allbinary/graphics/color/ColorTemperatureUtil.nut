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
// package org.allbinary.graphics.color

::ColorTemperatureUtil <- class(::JObject) {
    static jclassname = "ColorTemperatureUtil";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorTemperatureUtil"];
    basicColorFactory = null;

    function initFields_ColorTemperatureUtil() {
        this.basicColorFactory = ::BasicColorFactory.getInstance_0();
    }

    function jinit_ColorTemperatureUtil_0() {
        if (::ColorTemperatureUtil.jclinitstate[0] != 3) ::jclinit(::ColorTemperatureUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorTemperatureUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ColorTemperatureUtil.jclinitstate[0] != 3) {
            ::jclinit(::ColorTemperatureUtil);
            if (!("ColorTemperatureUtil.instance" in ::jstatic)) {
                ::jstatic["ColorTemperatureUtil.instance"] <- null;
                ::jstatic["ColorTemperatureUtil.instance"] <- ::ColorTemperatureUtil().jinit_ColorTemperatureUtil_0();
            }
        }
        return ::jstatic["ColorTemperatureUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorTemperatureUtil.jclinitstate[0] != 3) ::jclinit(::ColorTemperatureUtil);
        ::jstatic["ColorTemperatureUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorTemperatureUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorTemperatureUtil.staticGet_instance();
    }
    

    function getBasicColor_1(thirdTemp) {
        local basicColor = this.basicColorFactory.RED;
        if ((thirdTemp > 3700)) {
            basicColor = this.basicColorFactory.PURPLE;
        } else if ((thirdTemp > 3200)) {
            basicColor = this.basicColorFactory.BLUE;
        } else if ((thirdTemp > 2700)) {
            basicColor = this.basicColorFactory.PUCE;
        } else if ((thirdTemp > 2200)) {
            basicColor = this.basicColorFactory.WHITE;
        } else if ((thirdTemp > 1700)) {
            basicColor = this.basicColorFactory.GREEN;
        } else if ((thirdTemp > 1200)) {
            basicColor = this.basicColorFactory.YELLOW;
        } else if ((thirdTemp > 700)) {
            basicColor = this.basicColorFactory.ORANGE;
        }
        return basicColor;
    }
}


