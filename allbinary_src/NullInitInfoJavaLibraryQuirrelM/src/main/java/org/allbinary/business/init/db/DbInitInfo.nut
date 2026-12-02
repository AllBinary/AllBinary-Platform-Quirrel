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
// package org.allbinary.business.init.db

//import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
::DbInitInfo <- class(::DbConnectionInfo) {
    static jclassname = "DbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_DbInitInfo() {
    }
    

    function jinit_DbInitInfo_2(initFileName, read) {
        ::DbConnectionInfo.jinit_DbConnectionInfo_0.call(this);
        this.initFields_DbInitInfo();
        return this;
    }
    

    function getUrl_0() {
        local url = ::DbConnectionInfo.getUrl_0.call(this);
        ::PreLogUtil.put_3(("Url: " + url), this, "getUrl");
        return url;
    }
    

    function write_0() {
    }
    

    function load_0() {
    }
    

    function setHasRead_1(value) {
    }
}


