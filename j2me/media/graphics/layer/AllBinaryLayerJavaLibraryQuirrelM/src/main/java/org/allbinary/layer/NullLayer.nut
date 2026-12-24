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
// package org.allbinary.layer

::NullLayer <- class(::Layer) {
    static jclassname = "NullLayer";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullLayer"];

    function initFields_NullLayer() {
    }
    function staticGet_instance() {
        if (::NullLayer.jclinitstate[0] != 3) {
            ::jclinit(::NullLayer);
            if (!("NullLayer.instance" in ::jstatic)) {
                ::jstatic["NullLayer.instance"] <- null;
                ::jstatic["NullLayer.instance"] <- ::NullLayer().jinit_NullLayer_0();
            }
        }
        return ::jstatic["NullLayer.instance"];
    }
    function staticSet_instance(value) {
        if (::NullLayer.jclinitstate[0] != 3) ::jclinit(::NullLayer);
        ::jstatic["NullLayer.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullLayer, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullLayer.staticGet_instance();
    }
    

    function jinit_NullLayer_0() {
        if (::NullLayer.jclinitstate[0] != 3) ::jclinit(::NullLayer);
        ::Layer.jinit_Layer_2.call(this, 0, 0);
        this.initFields_NullLayer();
        return this;
    }
    

    function paint_1(graphics) {
    }
}


