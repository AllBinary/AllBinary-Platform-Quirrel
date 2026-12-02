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

::TimedVectorAnimationFactory <- class(::JObject) {
    static jclassname = "TimedVectorAnimationFactory";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " VectorAnimationFactoryInterface ";

    function initFields_TimedVectorAnimationFactory() {
    }

    function jinit_TimedVectorAnimationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimedVectorAnimationFactory();
        return this;
    }
    

    function getInstance_2(points, basicColor) {
        return ::TimedVectorAnimation().jinit_TimedVectorAnimation_3(points, basicColor, ::AnimationBehavior.getInstance_0());
    }
}


