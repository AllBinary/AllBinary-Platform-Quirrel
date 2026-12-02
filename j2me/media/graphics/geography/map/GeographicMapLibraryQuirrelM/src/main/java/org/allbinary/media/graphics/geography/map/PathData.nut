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
// package org.allbinary.media.graphics.geography.map

::PathData <- class(::JObject) {
    static jclassname = "PathData";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    OFFSET = 0;

    function initFields_PathData() {
        this.OFFSET = 400;
    }

    function jinit_PathData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathData();
        return this;
    }
    function staticGet_instance() {
        if (!("PathData.instance" in ::jstatic)) {
            ::jstatic["PathData.instance"] <- null;
            ::jstatic["PathData.instance"] <- ::PathData().jinit_PathData_0();
        }
        return ::jstatic["PathData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PathData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PathData.staticGet_instance();
    }
}


