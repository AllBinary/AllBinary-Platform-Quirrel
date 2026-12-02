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

::TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory <- class(::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory() {
    }
    

    function jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0() {
        ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1.call(this, "OpenGL TouchButton Animations");
        this.initFields_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.initImageCache_2.call(this, ::OpenGLImageCacheFactory.getInstance_0(), level);
    }
    

    function isFeature_0() {
        if (::Features.getInstance_0().isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
}


