/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::SelectAdvancedRTSLayerVisitorFactory <- class(::JObject) {
    static jclassname = "SelectAdvancedRTSLayerVisitorFactory";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " SelectRTSLayerVisitorFactoryInterface ";
    static jclinitstate = [0, "SelectAdvancedRTSLayerVisitorFactory"];

    function initFields_SelectAdvancedRTSLayerVisitorFactory() {
    }
    function staticGet_instance() {
        if (::SelectAdvancedRTSLayerVisitorFactory.jclinitstate[0] != 3) {
            ::jclinit(::SelectAdvancedRTSLayerVisitorFactory);
            if (!("SelectAdvancedRTSLayerVisitorFactory.instance" in ::jstatic)) {
                ::jstatic["SelectAdvancedRTSLayerVisitorFactory.instance"] <- null;
                ::jstatic["SelectAdvancedRTSLayerVisitorFactory.instance"] <- ::SelectAdvancedRTSLayerVisitorFactory().jinit_SelectAdvancedRTSLayerVisitorFactory_0();
            }
        }
        return ::jstatic["SelectAdvancedRTSLayerVisitorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SelectAdvancedRTSLayerVisitorFactory.jclinitstate[0] != 3) ::jclinit(::SelectAdvancedRTSLayerVisitorFactory);
        ::jstatic["SelectAdvancedRTSLayerVisitorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SelectAdvancedRTSLayerVisitorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SelectAdvancedRTSLayerVisitorFactory.staticGet_instance();
    }
    

    function jinit_SelectAdvancedRTSLayerVisitorFactory_0() {
        if (::SelectAdvancedRTSLayerVisitorFactory.jclinitstate[0] != 3) ::jclinit(::SelectAdvancedRTSLayerVisitorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SelectAdvancedRTSLayerVisitorFactory();
        return this;
    }
    

    function create_1(selectedRTSLayersPlayerGameInput) {
        return ::SelectAdvancedRTSLayerVisitor().jinit_SelectAdvancedRTSLayerVisitor_1(selectedRTSLayersPlayerGameInput);
    }
}


