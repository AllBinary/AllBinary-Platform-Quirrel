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
// package org.allbinary.android.view

::BaseViewWrapper <- class(::JObject) {
    static jclassname = "BaseViewWrapper";
    static jpackage = "org.allbinary.android.view";
    static jinterfaces = " ";
    static jclinitstate = [0, "BaseViewWrapper"];

    function initFields_BaseViewWrapper() {
    }

    function jinit_BaseViewWrapper_0() {
        if (::BaseViewWrapper.jclinitstate[0] != 3) ::jclinit(::BaseViewWrapper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseViewWrapper();
        return this;
    }
    function staticGet_NULL_VIEW_WRAPPER() {
        if (::BaseViewWrapper.jclinitstate[0] != 3) {
            ::jclinit(::BaseViewWrapper);
            if (!("BaseViewWrapper.NULL_VIEW_WRAPPER" in ::jstatic)) {
                ::jstatic["BaseViewWrapper.NULL_VIEW_WRAPPER"] <- null;
                ::jstatic["BaseViewWrapper.NULL_VIEW_WRAPPER"] <- ::BaseViewWrapper().jinit_BaseViewWrapper_0();
            }
        }
        return ::jstatic["BaseViewWrapper.NULL_VIEW_WRAPPER"];
    }
    function staticSet_NULL_VIEW_WRAPPER(value) {
        if (::BaseViewWrapper.jclinitstate[0] != 3) ::jclinit(::BaseViewWrapper);
        ::jstatic["BaseViewWrapper.NULL_VIEW_WRAPPER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BaseViewWrapper, ["NULL_VIEW_WRAPPER"]);
    }
    

    function invalidate_0() {
    }
    

    function postInvalidate_0() {
    }
}


