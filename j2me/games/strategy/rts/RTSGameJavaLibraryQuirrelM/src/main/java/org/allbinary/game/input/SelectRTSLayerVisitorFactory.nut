/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.input

::SelectRTSLayerVisitorFactory <- class(::JObject) {
    static jclassname = "SelectRTSLayerVisitorFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " SelectRTSLayerVisitorFactoryInterface ";
    static jclinitstate = [0, "SelectRTSLayerVisitorFactory"];

    function initFields_SelectRTSLayerVisitorFactory() {
    }
    function staticGet_instance() {
        if (::SelectRTSLayerVisitorFactory.jclinitstate[0] != 3) {
            ::jclinit(::SelectRTSLayerVisitorFactory);
            if (!("SelectRTSLayerVisitorFactory.instance" in ::jstatic)) {
                ::jstatic["SelectRTSLayerVisitorFactory.instance"] <- null;
                ::jstatic["SelectRTSLayerVisitorFactory.instance"] <- ::SelectRTSLayerVisitorFactory().jinit_SelectRTSLayerVisitorFactory_0();
            }
        }
        return ::jstatic["SelectRTSLayerVisitorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SelectRTSLayerVisitorFactory.jclinitstate[0] != 3) ::jclinit(::SelectRTSLayerVisitorFactory);
        ::jstatic["SelectRTSLayerVisitorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SelectRTSLayerVisitorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SelectRTSLayerVisitorFactory.staticGet_instance();
    }
    

    function jinit_SelectRTSLayerVisitorFactory_0() {
        if (::SelectRTSLayerVisitorFactory.jclinitstate[0] != 3) ::jclinit(::SelectRTSLayerVisitorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SelectRTSLayerVisitorFactory();
        return this;
    }
    

    function create_1(selectedRTSLayersPlayerGameInput) {
        return ::SelectRTSLayerVisitor().jinit_SelectRTSLayerVisitor_0();
    }
}


