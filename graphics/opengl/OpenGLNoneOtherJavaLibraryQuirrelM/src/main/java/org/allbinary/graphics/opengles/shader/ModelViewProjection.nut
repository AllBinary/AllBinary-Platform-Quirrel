/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.opengles.shader

::ModelViewProjection <- class(::JObject) {
    static jclassname = "ModelViewProjection";
    static jpackage = "org.allbinary.graphics.opengles.shader";
    static jinterfaces = " ";

    function initFields_ModelViewProjection() {
    }

    function jinit_ModelViewProjection_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ModelViewProjection();
        return this;
    }
    function staticGet_instance() {
        if (!("ModelViewProjection.instance" in ::jstatic)) {
            ::jstatic["ModelViewProjection.instance"] <- null;
            ::jstatic["ModelViewProjection.instance"] <- ::ModelViewProjection().jinit_ModelViewProjection_0();
        }
        return ::jstatic["ModelViewProjection.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ModelViewProjection.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ModelViewProjection.staticGet_instance();
    }
    

    function get_0() {
        return ::NullUtil.getInstance_0().NULL_FLOAT_ARRAY;
    }
}


