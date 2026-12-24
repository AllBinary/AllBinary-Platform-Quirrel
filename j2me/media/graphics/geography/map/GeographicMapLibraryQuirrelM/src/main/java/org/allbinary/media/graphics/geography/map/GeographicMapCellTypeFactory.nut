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

::GeographicMapCellTypeFactory <- class(::JObject) {
    static jclassname = "GeographicMapCellTypeFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapCellTypeFactory"];
    logUtil = null;
    geographicMapCellTypeArray = null;

    function initFields_GeographicMapCellTypeFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.geographicMapCellTypeArray = ::jnewarray(512, null);
    }

    function jinit_GeographicMapCellTypeFactory_0() {
        if (::GeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GeographicMapCellTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellTypeFactory);
            if (!("GeographicMapCellTypeFactory.instance" in ::jstatic)) {
                ::jstatic["GeographicMapCellTypeFactory.instance"] <- null;
                ::jstatic["GeographicMapCellTypeFactory.instance"] <- ::GeographicMapCellTypeFactory().jinit_GeographicMapCellTypeFactory_0();
            }
        }
        return ::jstatic["GeographicMapCellTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GeographicMapCellTypeFactory.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellTypeFactory);
        ::jstatic["GeographicMapCellTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeographicMapCellTypeFactory.staticGet_instance();
    }
    

    function get_1(type_) {
        return this.geographicMapCellTypeArray[type_];
    }
    

    function getGeographicMapCellTypeArray_0() {
        return this.geographicMapCellTypeArray;
    }
    

    function getStartType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getEndType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getEmptyType_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isPath_1(cellType) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


