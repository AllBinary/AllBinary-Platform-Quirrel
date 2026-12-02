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
// package org.allbinary.logic.communication.sql

::AbSqlTablePresentation <- class(::AbSqlBasic) {
    static jclassname = "AbSqlTablePresentation";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";

    function initFields_AbSqlTablePresentation() {
    }
    

    function jinit_AbSqlTablePresentation_1(databaseConnectionInfoInterface) {
        ::AbSqlBasic.jinit_AbSqlBasic_1.call(this, databaseConnectionInfoInterface);
        this.initFields_AbSqlTablePresentation();
        return this;
    }
}


