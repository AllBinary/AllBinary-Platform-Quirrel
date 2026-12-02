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
// package org.allbinary.media.graphics.geography.map.racetrack

::CustomMapGeneratorBaseFactory <- class(::JObject) {
    static jclassname = "CustomMapGeneratorBaseFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_CustomMapGeneratorBaseFactory() {
    }
    function staticGet_instance() {
        if (!("CustomMapGeneratorBaseFactory.instance" in ::jstatic)) {
            ::jstatic["CustomMapGeneratorBaseFactory.instance"] <- null;
            ::jstatic["CustomMapGeneratorBaseFactory.instance"] <- ::CustomMapGeneratorBaseFactory().jinit_CustomMapGeneratorBaseFactory_0();
        }
        return ::jstatic["CustomMapGeneratorBaseFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["CustomMapGeneratorBaseFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::CustomMapGeneratorBaseFactory.staticGet_instance();
    }
    

    function jinit_CustomMapGeneratorBaseFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomMapGeneratorBaseFactory();
        return this;
    }
    

    function create_1(raceTrackGeographicMap) {
        return ::CustomMapGeneratorBase().jinit_CustomMapGeneratorBase_0();
    }
}


