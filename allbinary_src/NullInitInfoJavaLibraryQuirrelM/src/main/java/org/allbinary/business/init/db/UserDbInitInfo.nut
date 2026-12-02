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

::UserDbInitInfo <- class(::DbInitInfo) {
    static jclassname = "UserDbInitInfo";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_UserDbInitInfo() {
    }
    

    function jinit_UserDbInitInfo_0() {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, null, false);
        this.initFields_UserDbInitInfo();
        return this;
    }
    

    function jinit_UserDbInitInfo_1(read) {
        ::DbInitInfo.jinit_DbInitInfo_2.call(this, null, false);
        this.initFields_UserDbInitInfo();
        return this;
    }
}


