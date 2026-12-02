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
// package org.allbinary.image.opengles

::OpenGLESGL11VBOImageFactory <- class(::OpenGLImageFactory) {
    static jclassname = "OpenGLESGL11VBOImageFactory";
    static jpackage = "org.allbinary.image.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLESGL11VBOImageFactory() {
    }

    function jinit_OpenGLESGL11VBOImageFactory_0() {
        ::OpenGLImageFactory.jinit_OpenGLImageFactory_0.call(this);
        this.initFields_OpenGLESGL11VBOImageFactory();
        return this;
    }
    

    function getInstance_3(image, bitmapFactory, textureFactory) {
        return ::OpenGLESGL10Image().jinit_OpenGLESGL10Image_3(image, bitmapFactory, textureFactory);
    }
}


