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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

::LogoData <- class(::JObject) {
    static jclassname = "LogoData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogoData"];
    NAME = null;
    IMAGEPATH = null;
    IMAGEFILENAME = null;
    IMAGE = null;

    function initFields_LogoData() {
        this.NAME = "LOGO_NAME";
        this.IMAGEPATH = "LOGO_IMAGE_PATH";
        this.IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME";
        this.IMAGE = "LOGO_IMAGE";
    }
    function staticGet_instance() {
        if (::LogoData.jclinitstate[0] != 3) {
            ::jclinit(::LogoData);
            if (!("LogoData.instance" in ::jstatic)) {
                ::jstatic["LogoData.instance"] <- null;
                ::jstatic["LogoData.instance"] <- ::LogoData().jinit_LogoData_0();
            }
        }
        return ::jstatic["LogoData.instance"];
    }
    function staticSet_instance(value) {
        if (::LogoData.jclinitstate[0] != 3) ::jclinit(::LogoData);
        ::jstatic["LogoData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogoData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogoData.staticGet_instance();
    }
    

    function jinit_LogoData_0() {
        if (::LogoData.jclinitstate[0] != 3) ::jclinit(::LogoData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogoData();
        return this;
    }
}


