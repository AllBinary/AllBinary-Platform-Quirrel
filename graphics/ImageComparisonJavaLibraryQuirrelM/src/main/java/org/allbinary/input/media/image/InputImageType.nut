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
// package org.allbinary.input.media.image

::InputImageType <- class(::JObject) {
    static jclassname = "InputImageType";
    static jpackage = "org.allbinary.input.media.image";
    static jinterfaces = " ";
    name = null;
    index = 0;

    function initFields_InputImageType() {
        ;
        ;
    }
    function staticGet_hashMap() {
        if (!("InputImageType.hashMap" in ::jstatic)) {
            ::jstatic["InputImageType.hashMap"] <- null;
            ::jstatic["InputImageType.hashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
        }
        return ::jstatic["InputImageType.hashMap"];
    }
    function staticSet_hashMap(value) {
        ::jstatic["InputImageType.hashMap"] <- value;
        return value;
    };
    function staticGet_TYPE_VECTOR() {
        if (!("InputImageType.TYPE_VECTOR" in ::jstatic)) {
            ::jstatic["InputImageType.TYPE_VECTOR"] <- null;
            ::jstatic["InputImageType.TYPE_VECTOR"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        return ::jstatic["InputImageType.TYPE_VECTOR"];
    }
    function staticSet_TYPE_VECTOR(value) {
        ::jstatic["InputImageType.TYPE_VECTOR"] <- value;
        return value;
    };
    function staticGet_CAPTURE() {
        if (!("InputImageType.CAPTURE" in ::jstatic)) {
            ::jstatic["InputImageType.CAPTURE"] <- null;
            ::jstatic["InputImageType.CAPTURE"] <- ::InputImageType().jinit_InputImageType_2("Capture", 0);
        }
        return ::jstatic["InputImageType.CAPTURE"];
    }
    function staticSet_CAPTURE(value) {
        ::jstatic["InputImageType.CAPTURE"] <- value;
        return value;
    };
    function staticGet_COMPARISON() {
        if (!("InputImageType.COMPARISON" in ::jstatic)) {
            ::jstatic["InputImageType.COMPARISON"] <- null;
            ::jstatic["InputImageType.COMPARISON"] <- ::InputImageType().jinit_InputImageType_2("Comparison", 1);
        }
        return ::jstatic["InputImageType.COMPARISON"];
    }
    function staticSet_COMPARISON(value) {
        ::jstatic["InputImageType.COMPARISON"] <- value;
        return value;
    };
    function staticGet_MOTION() {
        if (!("InputImageType.MOTION" in ::jstatic)) {
            ::jstatic["InputImageType.MOTION"] <- null;
            ::jstatic["InputImageType.MOTION"] <- ::InputImageType().jinit_InputImageType_2("Motion", 2);
        }
        return ::jstatic["InputImageType.MOTION"];
    }
    function staticSet_MOTION(value) {
        ::jstatic["InputImageType.MOTION"] <- value;
        return value;
    };
    

    function jinit_InputImageType_2(name, index) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputImageType();
        this.name = name;
        this.index = index;
        ::InputImageType.staticGet_TYPE_VECTOR().add_1(this);
        ::InputImageType.staticGet_hashMap().put_2(this.getName_0(), this);
        return this;
    }
    

    function toString_0() {
        return ("ImageType: " + this.getName_0());
    }
    

    function getName_0() {
        return this.name;
    }
    

    function getInstance_1(imageTypeString) {
        return ::InputImageType.staticGet_hashMap().get_1(imageTypeString);
    }
    

    function getAllAsVector_0() {
        return ::InputImageType.staticGet_TYPE_VECTOR();
    }
    

    function getIndex_0() {
        return this.index;
    }
}


