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

::ThemesData <- class(::JObject) {
    static jclassname = "ThemesData";
    static jpackage = "org.allbinary.logic.visual.theme";
    static jinterfaces = " ";
    NAME = null;

    function initFields_ThemesData() {
        this.NAME = "THEMES_NAME";
    }
    function staticGet_instance() {
        if (!("ThemesData.instance" in ::jstatic)) {
            ::jstatic["ThemesData.instance"] <- null;
            ::jstatic["ThemesData.instance"] <- ::ThemesData().jinit_ThemesData_0();
        }
        return ::jstatic["ThemesData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ThemesData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ThemesData.staticGet_instance();
    }
    

    function jinit_ThemesData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemesData();
        return this;
    }
}


