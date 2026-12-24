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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title

::TitleData <- class(::JObject) {
    static jclassname = "TitleData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.title";
    static jinterfaces = " ";
    static jclinitstate = [0, "TitleData"];
    NAME = null;
    TEXT = null;
    VIEWNAMEKEY = null;
    MAXLEN = 0;

    function initFields_TitleData() {
        this.NAME = "TITLE_NAME";
        this.TEXT = "TITLE_TEXT";
        this.VIEWNAMEKEY = "Title";
        this.MAXLEN = 255;
    }
    function staticGet_instance() {
        if (::TitleData.jclinitstate[0] != 3) {
            ::jclinit(::TitleData);
            if (!("TitleData.instance" in ::jstatic)) {
                ::jstatic["TitleData.instance"] <- null;
                ::jstatic["TitleData.instance"] <- ::TitleData().jinit_TitleData_0();
            }
        }
        return ::jstatic["TitleData.instance"];
    }
    function staticSet_instance(value) {
        if (::TitleData.jclinitstate[0] != 3) ::jclinit(::TitleData);
        ::jstatic["TitleData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TitleData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TitleData.staticGet_instance();
    }
    

    function jinit_TitleData_0() {
        if (::TitleData.jclinitstate[0] != 3) ::jclinit(::TitleData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TitleData();
        return this;
    }
}


