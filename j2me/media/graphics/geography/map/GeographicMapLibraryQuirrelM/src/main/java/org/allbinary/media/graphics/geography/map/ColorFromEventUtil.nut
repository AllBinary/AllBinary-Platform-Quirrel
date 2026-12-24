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
// package org.allbinary.media.graphics.geography.map

::ColorFromEventUtil <- class(::JObject) {
    static jclassname = "ColorFromEventUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorFromEventUtil"];
    YELLOW = null;
    COLOR_INT = 0;

    function initFields_ColorFromEventUtil() {
        this.YELLOW = ::BasicColorFactory.getInstance_0().YELLOW;
        this.COLOR_INT = ::jcall(this.YELLOW, "intValue_0");
    }

    function jinit_ColorFromEventUtil_0() {
        if (::ColorFromEventUtil.jclinitstate[0] != 3) ::jclinit(::ColorFromEventUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorFromEventUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ColorFromEventUtil.jclinitstate[0] != 3) {
            ::jclinit(::ColorFromEventUtil);
            if (!("ColorFromEventUtil.instance" in ::jstatic)) {
                ::jstatic["ColorFromEventUtil.instance"] <- null;
                ::jstatic["ColorFromEventUtil.instance"] <- ::ColorFromEventUtil().jinit_ColorFromEventUtil_0();
            }
        }
        return ::jstatic["ColorFromEventUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorFromEventUtil.jclinitstate[0] != 3) ::jclinit(::ColorFromEventUtil);
        ::jstatic["ColorFromEventUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorFromEventUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorFromEventUtil.staticGet_instance();
    }
    

    function getForegroundColor_1(gameCanvasInterface) {
        local color = this.YELLOW;
        local geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0();
        local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        if ((geographicMapInterface != null)) {
            local foregroundBasicColor = geographicMapInterface.getForegroundBasicColor_0();
            color = foregroundBasicColor;
        }
        return color;
    }
}


