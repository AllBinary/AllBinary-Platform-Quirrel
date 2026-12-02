// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::ABCustomImageItem <- class(::ABCustomItem) {
    static jclassname = "ABCustomImageItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";
    yOffset = 0;

    function initFields_ABCustomImageItem() {
        this.yOffset = 0;
    }
    

    function jinit_ABCustomImageItem_6(label, image, layout, altText, basicColor, yOffset) {
        ::ABCustomItem.jinit_ABCustomItem_3.call(this, label, basicColor, basicColor);
        this.initFields_ABCustomImageItem();
        return this;
    }
    

    function getImage_0() {
        return ::NullImage.staticGet_NULL_IMAGE();
    }
}


