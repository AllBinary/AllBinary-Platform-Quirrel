/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer

::SWTUtil <- class(::JObject) {
    static jclassname = "SWTUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_SWTUtil() {
    }

    function jinit_SWTUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SWTUtil();
        return this;
    }
    function staticGet_isSWT() {
        if (!("SWTUtil.isSWT" in ::jstatic)) {
            ::jstatic["SWTUtil.isSWT"] <- false;
            ::jstatic["SWTUtil.isSWT"] <- false;
        }
        return ::jstatic["SWTUtil.isSWT"];
    }
    function staticSet_isSWT(value) {
        ::jstatic["SWTUtil.isSWT"] <- value;
        return value;
    };
    function staticGet_SWT() {
        if (!("SWTUtil.SWT" in ::jstatic)) {
            ::jstatic["SWTUtil.SWT"] <- null;
            ::jstatic["SWTUtil.SWT"] <- "SWT";
        }
        return ::jstatic["SWTUtil.SWT"];
    }
    function staticSet_SWT(value) {
        ::jstatic["SWTUtil.SWT"] <- value;
        return value;
    };
}


