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

::PointFactory <- class(::JObject) {
    static jclassname = "PointFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "PointFactory"];
    ZERO_ZERO = null;

    function initFields_PointFactory() {
        this.ZERO_ZERO = this.createXYZ_3(0, 0, 0);
    }
    function staticGet_instance() {
        if (::PointFactory.jclinitstate[0] != 3) {
            ::jclinit(::PointFactory);
            if (!("PointFactory.instance" in ::jstatic)) {
                ::jstatic["PointFactory.instance"] <- null;
                ::jstatic["PointFactory.instance"] <- ::PointFactory().jinit_PointFactory_0();
            }
        }
        return ::jstatic["PointFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PointFactory.jclinitstate[0] != 3) ::jclinit(::PointFactory);
        ::jstatic["PointFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PointFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PointFactory.staticGet_instance();
    }
    

    function init_0() {
    }
    

    function jinit_PointFactory_0() {
        if (::PointFactory.jclinitstate[0] != 3) ::jclinit(::PointFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointFactory();
        return this;
    }
    

    function createXY_2(x, y) {
        return ::GPoint().jinit_GPoint_3(x, y, 0);
    }
    

    function createXYZ_3(x, y, z) {
        return ::GPoint().jinit_GPoint_3(x, y, z);
    }
}


