// Generated Code Do Not Modify
// package org.allbinary.media.image

::BufferedImageUtil2 <- class(::JObject) {
    static jclassname = "BufferedImageUtil2";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "BufferedImageUtil2"];
    imageUtil = null;

    function initFields_BufferedImageUtil2() {
        this.imageUtil = ::ImageUtil.getInstance_0();
    }

    function jinit_BufferedImageUtil2_0() {
        if (::BufferedImageUtil2.jclinitstate[0] != 3) ::jclinit(::BufferedImageUtil2);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImageUtil2();
        return this;
    }
    function staticGet_instance() {
        if (::BufferedImageUtil2.jclinitstate[0] != 3) {
            ::jclinit(::BufferedImageUtil2);
            if (!("BufferedImageUtil2.instance" in ::jstatic)) {
                ::jstatic["BufferedImageUtil2.instance"] <- null;
                ::jstatic["BufferedImageUtil2.instance"] <- ::BufferedImageUtil2().jinit_BufferedImageUtil2_0();
            }
        }
        return ::jstatic["BufferedImageUtil2.instance"];
    }
    function staticSet_instance(value) {
        if (::BufferedImageUtil2.jclinitstate[0] != 3) ::jclinit(::BufferedImageUtil2);
        ::jstatic["BufferedImageUtil2.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BufferedImageUtil2, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BufferedImageUtil2.staticGet_instance();
    }
    

    function createSpriteImage_1(bufferedImageArray) {
        local columns = bufferedImageArray.len();
        local max = columns;
        local rows = 0;
        if ((bufferedImageArray.len() < columns)) {
            columns = bufferedImageArray.len();
        }
        rows = (::jint(bufferedImageArray.len() / columns));
        if (((bufferedImageArray.len() % columns) != 0)) {
            rows += (rows != 2147483647 ? 1 : -4294967295);
        }
        local bufferedImage = this.imageUtil.create_2((bufferedImageArray[0].getWidth_1(null) * columns), (bufferedImageArray[0].getHeight_1(null) * rows));
        local g = bufferedImage.createGraphics_0();
        local columnIndex = 0;
        local rowIndex = 0;
        for (local index = 0; (index < bufferedImageArray.len()); index++) {
            if (((::jint(index / max) != 0) && ((index % max) == 0))) {
                rowIndex += (rowIndex != 2147483647 ? 1 : -4294967295);
                columnIndex = 0;
            }
            g.drawImage_6(bufferedImageArray[index], (bufferedImageArray[index].getWidth_1(null) * columnIndex), (bufferedImageArray[index].getHeight_1(null) * rowIndex), bufferedImageArray[index].getWidth_1(null), bufferedImageArray[index].getHeight_1(null), null);
            columnIndex += (columnIndex != 2147483647 ? 1 : -4294967295);
        }
        g.dispose_0();
        return bufferedImage;
    }
}


