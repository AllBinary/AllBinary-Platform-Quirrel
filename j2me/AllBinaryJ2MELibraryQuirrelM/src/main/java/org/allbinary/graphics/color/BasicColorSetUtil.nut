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

::BasicColorSetUtil <- class(::JObject) {
    static jclassname = "BasicColorSetUtil";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicColorSetUtil"];

    function initFields_BasicColorSetUtil() {
    }
    function staticGet_instance() {
        if (::BasicColorSetUtil.jclinitstate[0] != 3) {
            ::jclinit(::BasicColorSetUtil);
            if (!("BasicColorSetUtil.instance" in ::jstatic)) {
                ::jstatic["BasicColorSetUtil.instance"] <- null;
                ::jstatic["BasicColorSetUtil.instance"] <- ::BasicColorSetUtil().jinit_BasicColorSetUtil_0();
            }
        }
        return ::jstatic["BasicColorSetUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicColorSetUtil.jclinitstate[0] != 3) ::jclinit(::BasicColorSetUtil);
        ::jstatic["BasicColorSetUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicColorSetUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicColorSetUtil.staticGet_instance();
    }
    

    function jinit_BasicColorSetUtil_0() {
        if (::BasicColorSetUtil.jclinitstate[0] != 3) ::jclinit(::BasicColorSetUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColorSetUtil();
        return this;
    }
    

    function setBasicColorP_2(graphics, basicColor) {
        graphics.setColor_1(::jcall(basicColor, "intValue_0"));
    }
    

    function setBasicColorP3_3(graphics, basicColor, value) {
        graphics.setColor_1(value);
    }
}


