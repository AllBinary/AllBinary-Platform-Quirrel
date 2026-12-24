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

::LogConfigTypes <- class(::JObject) {
    static jclassname = "LogConfigTypes";
    static jpackage = "org.allbinary.logic.communication.log.config.type";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogConfigTypes"];

    function initFields_LogConfigTypes() {
    }
    function staticGet_LOGGING() {
        if (::LogConfigTypes.jclinitstate[0] != 3) {
            ::jclinit(::LogConfigTypes);
            if (!("LogConfigTypes.LOGGING" in ::jstatic)) {
                ::jstatic["LogConfigTypes.LOGGING"] <- null;
                ::jstatic["LogConfigTypes.LOGGING"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["LogConfigTypes.LOGGING"];
    }
    function staticSet_LOGGING(value) {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        ::jstatic["LogConfigTypes.LOGGING"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogConfigTypes, ["LOGGING"]);
    }
    

    function jinit_LogConfigTypes_0() {
        if (::LogConfigTypes.jclinitstate[0] != 3) ::jclinit(::LogConfigTypes);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogConfigTypes();
        return this;
    }
}


