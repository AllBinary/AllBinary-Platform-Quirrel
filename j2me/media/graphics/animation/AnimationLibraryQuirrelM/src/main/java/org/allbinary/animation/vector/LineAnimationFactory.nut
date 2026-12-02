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
// package org.allbinary.animation.vector

::LineAnimationFactory <- class(::JObject) {
    static jclassname = "LineAnimationFactory";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    basicColor = null;

    function initFields_LineAnimationFactory() {
        ;
    }
    

    function jinit_LineAnimationFactory_1(basicColor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LineAnimationFactory();
        this.basicColor = basicColor;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::LineAnimation().jinit_LineAnimation_1(this.basicColor);
    }
    

    function setInitialScale_1(scaleProperties) {
    }
}


