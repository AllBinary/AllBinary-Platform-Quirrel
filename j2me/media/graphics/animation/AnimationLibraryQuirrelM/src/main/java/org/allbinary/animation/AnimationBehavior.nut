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
// package org.allbinary.animation

::AnimationBehavior <- class(::JObject) {
    static jclassname = "AnimationBehavior";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_AnimationBehavior() {
    }

    function jinit_AnimationBehavior_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationBehavior();
        return this;
    }
    function staticGet_instance() {
        if (!("AnimationBehavior.instance" in ::jstatic)) {
            ::jstatic["AnimationBehavior.instance"] <- null;
            ::jstatic["AnimationBehavior.instance"] <- ::AnimationBehavior().jinit_AnimationBehavior_0();
        }
        return ::jstatic["AnimationBehavior.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AnimationBehavior.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AnimationBehavior.staticGet_instance();
    }
    

    function reset_0() {
    }
}


