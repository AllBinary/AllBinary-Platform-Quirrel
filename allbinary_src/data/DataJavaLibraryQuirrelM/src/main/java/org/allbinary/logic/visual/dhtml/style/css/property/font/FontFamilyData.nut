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
// package org.allbinary.logic.visual.dhtml.style.css.property.font

::FontFamilyData <- class(::JObject) {
    static jclassname = "FontFamilyData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property.font";
    static jinterfaces = " ";
    static jclinitstate = [0, "FontFamilyData"];
    NAME = null;
    VALUE = null;

    function initFields_FontFamilyData() {
        this.NAME = "FONT_FAMILY_NAME";
        this.VALUE = "font-family";
    }
    function staticGet_instance() {
        if (::FontFamilyData.jclinitstate[0] != 3) {
            ::jclinit(::FontFamilyData);
            if (!("FontFamilyData.instance" in ::jstatic)) {
                ::jstatic["FontFamilyData.instance"] <- null;
                ::jstatic["FontFamilyData.instance"] <- ::FontFamilyData().jinit_FontFamilyData_0();
            }
        }
        return ::jstatic["FontFamilyData.instance"];
    }
    function staticSet_instance(value) {
        if (::FontFamilyData.jclinitstate[0] != 3) ::jclinit(::FontFamilyData);
        ::jstatic["FontFamilyData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FontFamilyData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FontFamilyData.staticGet_instance();
    }
    

    function jinit_FontFamilyData_0() {
        if (::FontFamilyData.jclinitstate[0] != 3) ::jclinit(::FontFamilyData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FontFamilyData();
        return this;
    }
}


