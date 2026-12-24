/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.animation

::ShapeTypeFactory <- class(::JObject) {
    static jclassname = "ShapeTypeFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "ShapeTypeFactory"];
    KEY_LINE = null;
    KEY_CIRCLE = null;
    KEY_RECTANGLE = null;
    KEY_RECT = null;
    LINE = null;
    CIRCLE = null;
    RECTANGLE = null;

    function initFields_ShapeTypeFactory() {
        this.KEY_LINE = "line";
        this.KEY_CIRCLE = "circle";
        this.KEY_RECTANGLE = "rectangle";
        this.KEY_RECT = "rect";
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::ShapeTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::ShapeTypeFactory);
            if (!("ShapeTypeFactory.instance" in ::jstatic)) {
                ::jstatic["ShapeTypeFactory.instance"] <- null;
                ::jstatic["ShapeTypeFactory.instance"] <- ::ShapeTypeFactory().jinit_ShapeTypeFactory_0();
            }
        }
        return ::jstatic["ShapeTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ShapeTypeFactory.jclinitstate[0] != 3) ::jclinit(::ShapeTypeFactory);
        ::jstatic["ShapeTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ShapeTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ShapeTypeFactory.staticGet_instance();
    }
    

    function jinit_ShapeTypeFactory_0() {
        if (::ShapeTypeFactory.jclinitstate[0] != 3) ::jclinit(::ShapeTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShapeTypeFactory();
        this.LINE = ::ShapeType().jinit_ShapeType_1(this.KEY_LINE);
        this.CIRCLE = ::ShapeType().jinit_ShapeType_1(this.KEY_CIRCLE);
        this.RECTANGLE = ::ShapeType().jinit_ShapeType_1(this.KEY_RECTANGLE);
        return this;
    }
}


