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

::CellPositionFactory <- class(::JObject) {
    static jclassname = "CellPositionFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "CellPositionFactory"];
    logUtil = null;
    NONE = null;
    cellPositionArray = null;
    columns = 0;
    rows = 0;

    function initFields_CellPositionFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NONE = ::CellPosition().jinit_CellPosition_4(::jint(-1), ::jint(-1), ::jint(-1), ::jint(-1));
        this.cellPositionArray = ::jnewarray2(0, 0, null);
        ;
        ;
    }
    function staticGet_SINGLETON() {
        if (::CellPositionFactory.jclinitstate[0] != 3) {
            ::jclinit(::CellPositionFactory);
            if (!("CellPositionFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["CellPositionFactory.SINGLETON"] <- null;
                ::jstatic["CellPositionFactory.SINGLETON"] <- ::CellPositionFactory().jinit_CellPositionFactory_0();
            }
        }
        return ::jstatic["CellPositionFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::CellPositionFactory.jclinitstate[0] != 3) ::jclinit(::CellPositionFactory);
        ::jstatic["CellPositionFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CellPositionFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::CellPositionFactory.staticGet_SINGLETON();
    }
    

    function jinit_CellPositionFactory_0() {
        if (::CellPositionFactory.jclinitstate[0] != 3) ::jclinit(::CellPositionFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CellPositionFactory();
        return this;
    }
    

    function init_2(columns, rows) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Init: columns: ");
        stringBuffer.appendint_1(columns);
        stringBuffer.append_1(" rows: ");
        stringBuffer.appendint_1(rows);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, commonStrings.INIT);
        this.cellPositionArray = ::jnewarray2(columns, rows, null);
        this.columns = columns;
        this.rows = rows;
        for (local column = 0; (column < columns); column++) {
            for (local row = 0; (row < rows); row++) {
                this.createInstance_2(column, row);
            }
        }
    }
    

    function getInstanceColRow_2(i_column, i_row) {
        try {
            return this.cellPositionArray[i_column][i_row];
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1("columns: ").appendint_1(this.getColumns_0()).append_1(" rows: ").appendint_1(this.getRows_0()).append_1(" col: ").appendint_1(i_column).append_1(" row: ").appendint_1(i_row), "toString_0"), this, commonStrings.GET_INSTANCE, e);
            return this.NONE;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createInstance_2(i_column, i_row) {
        local cellPositionCanBeNull = this.cellPositionArray[i_column][i_row];
        if ((cellPositionCanBeNull == null)) {
            cellPositionCanBeNull = ::CellPosition().jinit_CellPosition_4(i_column, i_row, this.columns, this.rows);
            this.cellPositionArray[i_column][i_row] = cellPositionCanBeNull;
        }
        return cellPositionCanBeNull;
    }
    

    function getColumns_0() {
        return this.columns;
    }
    

    function getRows_0() {
        return this.rows;
    }
}


