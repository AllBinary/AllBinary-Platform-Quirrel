/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media

::ScaleProperties <- class(::JObject) {
    static jclassname = "ScaleProperties";
    static jpackage = "org.allbinary.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScaleProperties"];
    scaleX = 0.0;
    scaleY = 0.0;
    scaleWidth = 0;
    scaleHeight = 0;
    shouldScale = false;

    function initFields_ScaleProperties() {
        this.scaleX = ::jtofloat(1.0);
        this.scaleY = ::jtofloat(1.0);
        ;
        ;
        ;
    }

    function jinit_ScaleProperties_0() {
        if (::ScaleProperties.jclinitstate[0] != 3) ::jclinit(::ScaleProperties);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScaleProperties();
        return this;
    }
    function staticGet_instance() {
        if (::ScaleProperties.jclinitstate[0] != 3) {
            ::jclinit(::ScaleProperties);
            if (!("ScaleProperties.instance" in ::jstatic)) {
                ::jstatic["ScaleProperties.instance"] <- null;
                ::jstatic["ScaleProperties.instance"] <- ::ScaleProperties().jinit_ScaleProperties_0();
            }
        }
        return ::jstatic["ScaleProperties.instance"];
    }
    function staticSet_instance(value) {
        if (::ScaleProperties.jclinitstate[0] != 3) ::jclinit(::ScaleProperties);
        ::jstatic["ScaleProperties.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScaleProperties, ["instance"]);
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().COLON_SEP).appendboolean_1(this.shouldScale).append_1("scaleX: ").appendfloat_1(this.scaleX).append_1("scaleY: ").appendfloat_1(this.scaleY).append_1("scaleWidth: ").appendint_1(this.scaleWidth).append_1("scaleHeight: ").appendint_1(this.scaleHeight), "toString_0");
    }
}


