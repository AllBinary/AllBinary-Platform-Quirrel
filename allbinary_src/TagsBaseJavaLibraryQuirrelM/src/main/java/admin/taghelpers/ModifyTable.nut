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

::ModifyTable <- class(::JObject) {
    static jclassname = "ModifyTable";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ModifyTableInterface ";
    commonStrings = null;
    tagStrings = null;

    function initFields_ModifyTable() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.tagStrings = ::TagStrings.getInstance_0();
    }

    function jinit_ModifyTable_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ModifyTable();
        return this;
    }
    

    function insert_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function delete_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function update_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


