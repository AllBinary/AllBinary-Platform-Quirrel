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
// package org.allbinary.graphics.opengles.renderer

::AllBinaryRendererBase3 <- class(::JObject) {
    static jclassname = "AllBinaryRendererBase3";
    static jpackage = "org.allbinary.graphics.opengles.renderer";
    static jinterfaces = " ";
    list = null;

    function initFields_AllBinaryRendererBase3() {
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_AllBinaryRendererBase3_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryRendererBase3();
        return this;
    }
    

    function update_1(gl) {
        while ((this.list.size_0() > 0)) {
            local openGLESImage = this.list.removeAt_1(0);
            if ((openGLESImage != null)) {
                openGLESImage.set_1(gl);
            }
        }
    }
    

    function add_1(image) {
        this.list.add_1(image);
    }
}


