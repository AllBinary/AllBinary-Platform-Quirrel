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
// package views.generic.inventory

::InventorySearchLoopInfo <- class(::JObject) {
    static jclassname = "InventorySearchLoopInfo";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ";
    lastPage = 0;
    currentPage = 0;
    numberOfResultsOnCurrentPage = 0;
    numberOfResults = 0;
    CURRENT = null;
    NUM = null;
    LAST = null;

    function initFields_InventorySearchLoopInfo() {
        this.lastPage = ::jint(-1);
        this.currentPage = ::jint(-1);
        this.numberOfResultsOnCurrentPage = 0;
        this.numberOfResults = 0;
        this.CURRENT = "current: ";
        this.NUM = " num: ";
        this.LAST = " last: ";
    }

    function jinit_InventorySearchLoopInfo_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventorySearchLoopInfo();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.CURRENT);
        stringBuffer.appendint_1(this.currentPage);
        stringBuffer.append_1(this.NUM);
        stringBuffer.appendint_1(this.numberOfResults);
        stringBuffer.append_1(this.LAST);
        stringBuffer.appendint_1(this.lastPage);
        return ::jcall(stringBuffer, "toString_0");
    }
}


