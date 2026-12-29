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

::GeographicPathData <- class(::JObject) {
    static joriginalname_GeographicPathData = "org.allbinary.media.graphics.geography.map.PathData";
    static jclassname = "GeographicPathData";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicPathData"];
    OFFSET = 0;

    function initFields_GeographicPathData() {
        this.OFFSET = 400;
    }

    function jinit_GeographicPathData_0() {
        if (::GeographicPathData.jclinitstate[0] != 3) ::jclinit(::GeographicPathData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicPathData();
        return this;
    }
    function staticGet_instance() {
        if (::GeographicPathData.jclinitstate[0] != 3) {
            ::jclinit(::GeographicPathData);
            if (!("GeographicPathData.instance" in ::jstatic)) {
                ::jstatic["GeographicPathData.instance"] <- null;
                ::jstatic["GeographicPathData.instance"] <- ::GeographicPathData().jinit_GeographicPathData_0();
            }
        }
        return ::jstatic["GeographicPathData.instance"];
    }
    function staticSet_instance(value) {
        if (::GeographicPathData.jclinitstate[0] != 3) ::jclinit(::GeographicPathData);
        ::jstatic["GeographicPathData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicPathData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeographicPathData.staticGet_instance();
    }
}


