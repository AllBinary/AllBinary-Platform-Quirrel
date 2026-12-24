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
// package org.allbinary.data.tables

::TableDataFactory <- class(::JObject) {
    static jclassname = "TableDataFactory";
    static jpackage = "org.allbinary.data.tables";
    static jinterfaces = " ";
    static jclinitstate = [0, "TableDataFactory"];
    INTEGER_MAX_VALUE_STRING = null;
    ZERO_STRING = null;

    function initFields_TableDataFactory() {
        this.INTEGER_MAX_VALUE_STRING = ::Integer.toString_1(::Integer.staticGet_MAX_VALUE());
        this.ZERO_STRING = ::CommonPhoneStrings.getInstance_0().ZERO;
    }

    function jinit_TableDataFactory_0() {
        if (::TableDataFactory.jclinitstate[0] != 3) ::jclinit(::TableDataFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TableDataFactory();
        return this;
    }
    function staticGet_instance() {
        if (::TableDataFactory.jclinitstate[0] != 3) {
            ::jclinit(::TableDataFactory);
            if (!("TableDataFactory.instance" in ::jstatic)) {
                ::jstatic["TableDataFactory.instance"] <- null;
                ::jstatic["TableDataFactory.instance"] <- ::TableDataFactory().jinit_TableDataFactory_0();
            }
        }
        return ::jstatic["TableDataFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TableDataFactory.jclinitstate[0] != 3) ::jclinit(::TableDataFactory);
        ::jstatic["TableDataFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TableDataFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TableDataFactory.staticGet_instance();
    }
}


