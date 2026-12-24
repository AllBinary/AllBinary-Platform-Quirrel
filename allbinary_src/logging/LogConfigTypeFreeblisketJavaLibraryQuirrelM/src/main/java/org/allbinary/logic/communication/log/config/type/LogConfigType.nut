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
// package org.allbinary.logic.communication.log.config.type

::LogConfigType <- class(::JObject) {
    static jclassname = "LogConfigType";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigType"];
    logUtil = null;
    name = null;
    description = null;

    function initFields_LogConfigType() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    function staticGet_availableLogConfigTypes() {
        if (::LogConfigType.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigType);
            if (!("LogConfigType.availableLogConfigTypes" in ::jstatic)) {
                ::jstatic["LogConfigType.availableLogConfigTypes"] <- null;
                ::jstatic["LogConfigType.availableLogConfigTypes"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["LogConfigType.availableLogConfigTypes"];
    }
    function staticSet_availableLogConfigTypes(value) {
        if (::LogConfigType.jclinitstate[0] != 3) ::jclinit(::LogConfigType);
        ::jstatic["LogConfigType.availableLogConfigTypes"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigType, ["availableLogConfigTypes"]);
    }
    

    function jinit_LogConfigType_2(name, description) {
        if (::LogConfigType.jclinitstate[0] != 3) ::jclinit(::LogConfigType);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigType();
        this.name = name;
        this.description = description;
        ::LogConfigType.staticGet_availableLogConfigTypes().add_1(this);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function setDescription_1(value) {
        this.description = value;
    }
}


