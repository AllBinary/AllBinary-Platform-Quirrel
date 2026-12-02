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
// package org.allbinary.input.media.image.capture

::ProcessingFrameIndexFactory <- class(::JObject) {
    static jclassname = "ProcessingFrameIndexFactory";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " ";

    function initFields_ProcessingFrameIndexFactory() {
    }
    function staticGet_currentFrame() {
        if (!("ProcessingFrameIndexFactory.currentFrame" in ::jstatic)) {
            ::jstatic["ProcessingFrameIndexFactory.currentFrame"] <- 0;
            ::jstatic["ProcessingFrameIndexFactory.currentFrame"] <- 0;
        }
        return ::jstatic["ProcessingFrameIndexFactory.currentFrame"];
    }
    function staticSet_currentFrame(value) {
        ::jstatic["ProcessingFrameIndexFactory.currentFrame"] <- value;
        return value;
    };
    

    function jinit_ProcessingFrameIndexFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ProcessingFrameIndexFactory();
        return this;
    }
    

    function next_0() {
        return (::ProcessingFrameIndexFactory.staticSet_currentFrame((::ProcessingFrameIndexFactory.staticGet_currentFrame() + 1)) - 1);
    }
}


