/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package admin.taghelpers

::BasicTable <- class(::JObject) {
    static jclassname = "BasicTable";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " BasicTableInterface ";
    commonStrings = null;

    function initFields_BasicTable() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_BasicTable_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTable();
        return this;
    }
    

    function drop_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function create_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function restore_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function backup_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


