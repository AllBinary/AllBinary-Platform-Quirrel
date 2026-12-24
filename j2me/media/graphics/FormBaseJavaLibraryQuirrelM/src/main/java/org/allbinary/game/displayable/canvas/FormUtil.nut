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

::FormUtil <- class(::JObject) {
    static jclassname = "FormUtil";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "FormUtil"];

    function initFields_FormUtil() {
    }

    function jinit_FormUtil_0() {
        if (::FormUtil.jclinitstate[0] != 3) ::jclinit(::FormUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FormUtil();
        return this;
    }
    function staticGet_instance() {
        if (::FormUtil.jclinitstate[0] != 3) {
            ::jclinit(::FormUtil);
            if (!("FormUtil.instance" in ::jstatic)) {
                ::jstatic["FormUtil.instance"] <- null;
                ::jstatic["FormUtil.instance"] <- ::FormUtil().jinit_FormUtil_0();
            }
        }
        return ::jstatic["FormUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FormUtil.jclinitstate[0] != 3) ::jclinit(::FormUtil);
        ::jstatic["FormUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FormUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FormUtil.staticGet_instance();
    }
    

    function createFormRectangle_0() {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local pointFactory = ::PointFactory.getInstance_0();
        local rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(30, 10), ::jint(displayInfo.getLastWidth_0() - 30), ::jint(displayInfo.getLastHeight_0() - 35));
        return rectangle;
    }
}


