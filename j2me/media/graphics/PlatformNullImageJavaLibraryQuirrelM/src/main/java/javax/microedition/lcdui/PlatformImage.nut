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
// package javax.microedition.lcdui

//PlatformNullImageJavaLibrary
::PlatformImage <- class(::JObject) {
    static jclassname = "PlatformImage";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";

    function initFields_PlatformImage() {
    }

    function jinit_PlatformImage_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformImage();
        return this;
    }
    

    function getImage_1(graphicsSurface2) {
        return ::NullImage.staticGet_NULL_IMAGE();
    }
    

    function getSurfaceWidth_2(graphicsSurface2, width) {
        return width;
    }
    

    function getSurfaceHeight_2(graphicsSurface2, height) {
        return height;
    }
    

    function getWidth_2(image, width) {
        return width;
    }
    

    function getHeight_2(image, height) {
        return height;
    }
    

    function getGraphics_4(graphicsSurface, width, height, image) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function drawImage_6(image, x, y, anchor, g2, g) {
    }
    

    function drawRegion_10(image, x_src, y_src, width, height, transform, x_dst, y_dst, anchor, g) {
    }
    

    function getRGB_8(argb, offset, scanlength, x, y, width, height, image) {
    }
    

    function setRGB_8(argb, offset, scanlength, x, y, width, height, image) {
    }
    

    function getData_1(image) {
        return ::NullUtil.getInstance_0().NULL_INT_ARRAY;
    }
}


