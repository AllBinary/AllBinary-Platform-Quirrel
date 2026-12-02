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
// package org.allbinary.logic.control.validate

::ValidatorBase <- class(::JObject) {
    static jclassname = "ValidatorBase";
    static jpackage = "org.allbinary.logic.control.validate";
    static jinterfaces = " ValidatorBaseInterface ";

    function initFields_ValidatorBase() {
    }
    function staticGet_instance() {
        if (!("ValidatorBase.instance" in ::jstatic)) {
            ::jstatic["ValidatorBase.instance"] <- null;
            ::jstatic["ValidatorBase.instance"] <- ::ValidatorBase().jinit_ValidatorBase_0();
        }
        return ::jstatic["ValidatorBase.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ValidatorBase.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ValidatorBase.staticGet_instance();
    }
    

    function jinit_ValidatorBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ValidatorBase();
        return this;
    }
    

    function isValid_0() {
        return ::BooleanFactory.getInstance_0().TRUE;
    }
    

    function validationInfo_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function toHashtable_0() {
        return ::StdUtil.getInstance_0().NULL_TABLE;
    }
    

    function toList_0() {
        return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
    }
}


