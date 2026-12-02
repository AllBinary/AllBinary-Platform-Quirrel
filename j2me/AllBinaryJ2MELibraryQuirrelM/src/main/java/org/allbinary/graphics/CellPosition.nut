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
// package org.allbinary.graphics

::CellPosition <- class(::V) {
    static jclassname = "CellPosition";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    id = 0;
    column = 0;
    row = 0;

    function initFields_CellPosition() {
        ;
        ;
        ;
    }
    

    function jinit_CellPosition_4(column, row, columns, rows) {
        ::V.jinit_V_0.call(this);
        this.initFields_CellPosition();
        this.column = column;
        this.row = row;
        this.id = ::jint((::jint(row * columns)) + column);
        return this;
    }
    

    function getColumn_0() {
        return this.column;
    }
    

    function getRow_0() {
        return this.row;
    }
    

    function toString_0() {
        return ::CellPosition.toStringColRow_2(this.getColumn_0(), this.getRow_0());
    }
    

    function toStringCellPosition_1(basicGeographicMapCellPosition) {
        return ::CellPosition.toStringColRow_2(basicGeographicMapCellPosition.getColumn_0(), basicGeographicMapCellPosition.getRow_0());
    }
    

    function toStringColRow_2(i_column, i_row) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuffer.append_1(commonSeps.PARENTHESIS_OPEN);
        stringBuffer.appendint_1(i_column);
        stringBuffer.append_1(commonSeps.COMMA);
        stringBuffer.appendint_1(i_row);
        stringBuffer.append_1(commonSeps.PARENTHESIS_CLOSE);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getId_0() {
        return this.id;
    }
}


