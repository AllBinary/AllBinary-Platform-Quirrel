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
// package org.allbinary.input.motion.button

::TouchButtonLocationHelper <- class(::JObject) {
    static jclassname = "TouchButtonLocationHelper";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    totalColumns = 0;
    totalRows = 0;
    columnsRemainder = 0;
    rowsRemainder = 0;
    columnsRemainderHalf = 0;
    rowsRemainderHalf = 0;

    function initFields_TouchButtonLocationHelper() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_TouchButtonLocationHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchButtonLocationHelper();
        local buttonSize = ::CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE;
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.totalColumns = ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(displayInfo.getLastWidth_0()), (::jtofloat(buttonSize)).tofloat())));
        this.totalRows = ::Math.round_1(::jtofloat(::jfdiv(::jtofloat(displayInfo.getLastHeight_0()), (::jtofloat(buttonSize)).tofloat())));
        this.columnsRemainder = (displayInfo.getLastWidth_0() % buttonSize);
        this.columnsRemainderHalf = ((this.columnsRemainder >> (1 & 31)));
        this.rowsRemainder = (displayInfo.getLastHeight_0() % buttonSize);
        this.rowsRemainderHalf = ((this.rowsRemainder >> (1 & 31)));
        return this;
    }
    

    function getTotalColumns_0() {
        return this.totalColumns;
    }
    

    function getTotalRows_0() {
        return this.totalRows;
    }
    

    function getColumnsRemainder_0() {
        return this.columnsRemainder;
    }
    

    function getRowsRemainder_0() {
        return this.rowsRemainder;
    }
    

    function getColumnsRemainderHalf_0() {
        return this.columnsRemainderHalf;
    }
    

    function getRowsRemainderHalf_0() {
        return this.rowsRemainderHalf;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("totalColumns: ");
        stringBuffer.appendint_1(this.totalColumns);
        stringBuffer.append_1(" totalRows: ");
        stringBuffer.appendint_1(this.totalRows);
        stringBuffer.append_1(" columnsRemainder: ");
        stringBuffer.appendint_1(this.columnsRemainder);
        stringBuffer.append_1(" rowsRemainder: ");
        stringBuffer.appendint_1(this.rowsRemainder);
        stringBuffer.append_1(" columnsRemainderHalf: ");
        stringBuffer.appendint_1(this.columnsRemainderHalf);
        stringBuffer.append_1(" rowsRemainderHalf: ");
        stringBuffer.appendint_1(this.rowsRemainderHalf);
        return ::jcall(stringBuffer, "toString_0");
    }
}


