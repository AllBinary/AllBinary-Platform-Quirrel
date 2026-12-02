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
// package admin.tags

::AbTagData <- class(::JObject) {
    static jclassname = "AbTagData";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_AbTagData() {
    }
    function staticGet_PARENT() {
        if (!("AbTagData.PARENT" in ::jstatic)) {
            ::jstatic["AbTagData.PARENT"] <- null;
            ::jstatic["AbTagData.PARENT"] <- "TAG_PARENT";
        }
        return ::jstatic["AbTagData.PARENT"];
    }
    function staticSet_PARENT(value) {
        ::jstatic["AbTagData.PARENT"] <- value;
        return value;
    };
    

    function jinit_AbTagData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbTagData();
        return this;
    }
}


