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
// package org.allbinary.input.motion.button

::TouchScreenType <- class(::JObject) {
    static jclassname = "TouchScreenType";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    name = null;

    function initFields_TouchScreenType() {
        ;
    }
    

    function jinit_TouchScreenType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchScreenType();
        this.name = name;
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function toString_0() {
        return this.getName_0();
    }
}


