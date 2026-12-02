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
// package org.allbinary.animation

::VectorAnimationFactory <- class(::JObject) {
    static jclassname = "VectorAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " VectorAnimationFactoryInterface ";

    function initFields_VectorAnimationFactory() {
    }

    function jinit_VectorAnimationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorAnimationFactory();
        return this;
    }
    

    function getInstance_2(points, basicColor) {
        return ::VectorAnimation().jinit_VectorAnimation_3(points, basicColor, ::AnimationBehavior.getInstance_0());
    }
}


