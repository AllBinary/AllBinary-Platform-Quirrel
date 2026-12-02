// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media

::ImageIOUtil <- class(::JObject) {
    static jclassname = "ImageIOUtil";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";

    function initFields_ImageIOUtil() {
    }

    function jinit_ImageIOUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageIOUtil();
        return this;
    }
    

    function read_1(file) {
        return ::ImageIO.read_1(::AbFileNativeUtil.get_1(file));
    }
    

    function write_3(renderedImage, name, file) {
        return ::ImageIO.write_3(renderedImage, name, ::AbFileNativeUtil.get_1(file));
    }
}


