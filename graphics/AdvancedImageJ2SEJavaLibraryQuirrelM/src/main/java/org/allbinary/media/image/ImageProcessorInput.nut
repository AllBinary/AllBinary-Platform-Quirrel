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
// package org.allbinary.media.image

::ImageProcessorInput <- class(::JObject) {
    static jclassname = "ImageProcessorInput";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    bufferedImageArray = null;
    files = null;

    function initFields_ImageProcessorInput() {
        ;
        ;
    }
    

    function jinit_ImageProcessorInput_2(files, bufferedImageArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageProcessorInput();
        this.bufferedImageArray = bufferedImageArray;
        this.files = files;
        return this;
    }
    

    function getBufferedImageArray_0() {
        return this.bufferedImageArray;
    }
    

    function getFiles_0() {
        return this.files;
    }
}


