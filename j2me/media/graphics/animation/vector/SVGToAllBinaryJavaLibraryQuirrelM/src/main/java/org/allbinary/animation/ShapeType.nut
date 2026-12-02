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

::ShapeType <- class(::JObject) {
    static jclassname = "ShapeType";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    name = null;

    function initFields_ShapeType() {
        ;
    }
    

    function jinit_ShapeType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShapeType();
        this.name = name;
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
}


