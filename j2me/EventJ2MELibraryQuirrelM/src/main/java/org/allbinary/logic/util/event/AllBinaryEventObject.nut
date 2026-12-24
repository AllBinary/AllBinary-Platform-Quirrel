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
// package org.allbinary.logic.util.event

::AllBinaryEventObject <- class(::JObject) {
    static jclassname = "AllBinaryEventObject";
    static jpackage = "org.allbinary.logic.util.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryEventObject"];
    source = null;

    function initFields_AllBinaryEventObject() {
        ;
    }
    function staticGet_NULL_EVENT() {
        if (::AllBinaryEventObject.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryEventObject);
            if (!("AllBinaryEventObject.NULL_EVENT" in ::jstatic)) {
                ::jstatic["AllBinaryEventObject.NULL_EVENT"] <- null;
                ::jstatic["AllBinaryEventObject.NULL_EVENT"] <- ::AllBinaryEventObject().jinit_AllBinaryEventObject_1(::NullUtil.getInstance_0().NULL_OBJECT);
            }
        }
        return ::jstatic["AllBinaryEventObject.NULL_EVENT"];
    }
    function staticSet_NULL_EVENT(value) {
        if (::AllBinaryEventObject.jclinitstate[0] != 3) ::jclinit(::AllBinaryEventObject);
        ::jstatic["AllBinaryEventObject.NULL_EVENT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryEventObject, ["NULL_EVENT"]);
    }
    

    function jinit_AllBinaryEventObject_1(anyType) {
        if (::AllBinaryEventObject.jclinitstate[0] != 3) ::jclinit(::AllBinaryEventObject);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryEventObject();
        this.source = anyType;
        return this;
    }
    

    function getSource_0() {
        return this.source;
    }
    

    function setSource_1(source) {
        this.source = source;
    }
}


