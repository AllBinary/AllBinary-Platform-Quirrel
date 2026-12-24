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
// package org.allbinary.logic.system.security.licensing

::AbeClientInformationData <- class(::JObject) {
    static jclassname = "AbeClientInformationData";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbeClientInformationData"];
    KEY = null;
    NAME = null;
    VERSION = null;
    SPECIALNAME = null;
    LICENSEID = null;
    LICENSE_TYPE = null;
    PREVIOUSLICENSEID = null;
    OSNAME = null;
    OSARCH = null;
    OSVERSION = null;
    OS = null;
    HARDWARE = null;
    LICENSESERVERS = null;
    NEWLICENSE = null;
    ISNEW = null;
    SPECIAL = null;

    function initFields_AbeClientInformationData() {
        this.KEY = "KEY";
        this.NAME = "NAME";
        this.VERSION = "VERSION";
        this.SPECIALNAME = "SPECIALNAME";
        this.LICENSEID = "LICENSEID";
        this.LICENSE_TYPE = "LICENSETYPE";
        this.PREVIOUSLICENSEID = "PREVIOUSLICENSEID";
        this.OSNAME = "OSNAME";
        this.OSARCH = "OSARCH";
        this.OSVERSION = "OSVERSION";
        this.OS = "OS";
        this.HARDWARE = "HARDWARE";
        this.LICENSESERVERS = "LICENSESERVERS";
        this.NEWLICENSE = "NEWLICENSE";
        this.ISNEW = "ISNEW";
        this.SPECIAL = "SPECIAL";
    }
    function staticGet_instance() {
        if (::AbeClientInformationData.jclinitstate[0] != 3) {
            ::jclinit(::AbeClientInformationData);
            if (!("AbeClientInformationData.instance" in ::jstatic)) {
                ::jstatic["AbeClientInformationData.instance"] <- null;
                ::jstatic["AbeClientInformationData.instance"] <- ::AbeClientInformationData().jinit_AbeClientInformationData_0();
            }
        }
        return ::jstatic["AbeClientInformationData.instance"];
    }
    function staticSet_instance(value) {
        if (::AbeClientInformationData.jclinitstate[0] != 3) ::jclinit(::AbeClientInformationData);
        ::jstatic["AbeClientInformationData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeClientInformationData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbeClientInformationData.staticGet_instance();
    }
    

    function jinit_AbeClientInformationData_0() {
        if (::AbeClientInformationData.jclinitstate[0] != 3) ::jclinit(::AbeClientInformationData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeClientInformationData();
        return this;
    }
}


