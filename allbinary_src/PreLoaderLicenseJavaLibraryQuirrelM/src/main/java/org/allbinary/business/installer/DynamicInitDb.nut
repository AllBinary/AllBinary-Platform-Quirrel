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
// package org.allbinary.business.installer

//Warning you must have sql root access
::DynamicInitDb <- class(::InitDb) {
    static jclassname = "DynamicInitDb";
    static jpackage = "org.allbinary.business.installer";
    static jinterfaces = " ";

    function initFields_DynamicInitDb() {
    }
    

    function jinit_DynamicInitDb_1(abeClientInformation) {
        ::InitDb.jinit_InitDb_0.call(this);
        this.initFields_DynamicInitDb();
        this.setHelper_1(::InitDbHelperFactory.getInstance_1(abeClientInformation));
        return this;
    }
    

    function jinit_DynamicInitDb_2(abeClientInformation, databaseConnectionInfoInterface) {
        ::InitDb.jinit_InitDb_0.call(this);
        this.initFields_DynamicInitDb();
        this.setHelper_1(::InitDbHelperFactory.getInstance_2(abeClientInformation, databaseConnectionInfoInterface));
        return this;
    }
}


