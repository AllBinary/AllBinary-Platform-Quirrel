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
// package org.allbinary.logic.visual.theme

::ThemeData <- class(::JObject) {
    static jclassname = "ThemeData";
    static jpackage = "org.allbinary.logic.visual.theme";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThemeData"];
    NAME = null;
    PATH = null;
    PREVIEW_IMAGE_NAME = null;
    PREVIEW_IMAGE_PATH = null;

    function initFields_ThemeData() {
        this.NAME = "THEME_NAME";
        this.PATH = "THEME_PATH";
        this.PREVIEW_IMAGE_NAME = "THEME_PREVIEW_IMAGE_NAME";
        this.PREVIEW_IMAGE_PATH = "THEME_PREVIEW_IMAGE_PATH";
    }
    function staticGet_instance() {
        if (::ThemeData.jclinitstate[0] != 3) {
            ::jclinit(::ThemeData);
            if (!("ThemeData.instance" in ::jstatic)) {
                ::jstatic["ThemeData.instance"] <- null;
                ::jstatic["ThemeData.instance"] <- ::ThemeData().jinit_ThemeData_0();
            }
        }
        return ::jstatic["ThemeData.instance"];
    }
    function staticSet_instance(value) {
        if (::ThemeData.jclinitstate[0] != 3) ::jclinit(::ThemeData);
        ::jstatic["ThemeData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThemeData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThemeData.staticGet_instance();
    }
    

    function jinit_ThemeData_0() {
        if (::ThemeData.jclinitstate[0] != 3) ::jclinit(::ThemeData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemeData();
        return this;
    }
}


