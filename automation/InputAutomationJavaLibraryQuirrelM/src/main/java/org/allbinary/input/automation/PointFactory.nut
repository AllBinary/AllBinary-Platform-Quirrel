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
// package org.allbinary.input.automation

::PointFactory <- class(::JObject) {
    static jclassname = "PointFactory";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " ";
    static jclinitstate = [0, "PointFactory"];

    function initFields_PointFactory() {
    }
    function staticGet_pointArray() {
        if (::PointFactory.jclinitstate[0] != 3) {
            ::jclinit(::PointFactory);
            if (!("PointFactory.pointArray" in ::jstatic)) {
                ::jstatic["PointFactory.pointArray"] <- null;
                ::jstatic["PointFactory.pointArray"] <- ::jnewarray2(3000, 3000, null);
            }
        }
        return ::jstatic["PointFactory.pointArray"];
    }
    function staticSet_pointArray(value) {
        if (::PointFactory.jclinitstate[0] != 3) ::jclinit(::PointFactory);
        ::jstatic["PointFactory.pointArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PointFactory, ["pointArray"]);
    }
    

    function jinit_PointFactory_0() {
        if (::PointFactory.jclinitstate[0] != 3) ::jclinit(::PointFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointFactory();
        return this;
    }
    

    function getInstance_2(x, y) {
        if (::PointFactory.jclinitstate[0] != 3) ::jclinit(::PointFactory);
        local point = ::PointFactory.staticGet_pointArray()[x][y];
        if ((point == null)) {
            ::PointFactory.staticGet_pointArray()[x][y] = ::Point().jinit_Point_2(x, y);
            point = ::PointFactory.staticGet_pointArray()[x][y];
        }
        return point;
    }
}


