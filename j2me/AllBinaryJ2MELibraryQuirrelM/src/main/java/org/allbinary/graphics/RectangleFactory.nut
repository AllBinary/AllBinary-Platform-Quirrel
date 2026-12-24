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

::RectangleFactory <- class(::JObject) {
    static jclassname = "RectangleFactory";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "RectangleFactory"];

    function initFields_RectangleFactory() {
    }

    function jinit_RectangleFactory_0() {
        if (::RectangleFactory.jclinitstate[0] != 3) ::jclinit(::RectangleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RectangleFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::RectangleFactory.jclinitstate[0] != 3) {
            ::jclinit(::RectangleFactory);
            if (!("RectangleFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["RectangleFactory.SINGLETON"] <- null;
                ::jstatic["RectangleFactory.SINGLETON"] <- ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0);
            }
        }
        return ::jstatic["RectangleFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RectangleFactory.jclinitstate[0] != 3) ::jclinit(::RectangleFactory);
        ::jstatic["RectangleFactory.SINGLETON"] <- value;
        return value;
    };
    function staticGet_ARRAY_OF_ARRAYS() {
        if (::RectangleFactory.jclinitstate[0] != 3) {
            ::jclinit(::RectangleFactory);
            if (!("RectangleFactory.ARRAY_OF_ARRAYS" in ::jstatic)) {
                ::jstatic["RectangleFactory.ARRAY_OF_ARRAYS"] <- null;
                ::jstatic["RectangleFactory.ARRAY_OF_ARRAYS"] <- ::jnewarray2(0, 0, null);
            }
        }
        return ::jstatic["RectangleFactory.ARRAY_OF_ARRAYS"];
    }
    function staticSet_ARRAY_OF_ARRAYS(value) {
        if (::RectangleFactory.jclinitstate[0] != 3) ::jclinit(::RectangleFactory);
        ::jstatic["RectangleFactory.ARRAY_OF_ARRAYS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RectangleFactory, ["SINGLETON", "ARRAY_OF_ARRAYS"]);
    }
}


