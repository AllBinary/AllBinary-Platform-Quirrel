// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable

::ScreenRelationalUtil <- class(::JObject) {
    static jclassname = "ScreenRelationalUtil";
    static jpackage = "org.allbinary.graphics.displayable";
    static jinterfaces = " ";

    function initFields_ScreenRelationalUtil() {
    }

    function jinit_ScreenRelationalUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenRelationalUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("ScreenRelationalUtil.instance" in ::jstatic)) {
            ::jstatic["ScreenRelationalUtil.instance"] <- null;
            ::jstatic["ScreenRelationalUtil.instance"] <- ::ScreenRelationalUtil().jinit_ScreenRelationalUtil_0();
        }
        return ::jstatic["ScreenRelationalUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ScreenRelationalUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ScreenRelationalUtil.staticGet_instance();
    }
    

    function getScaleImage_1(image) {
        return this.getScaleWH_2(image.getWidth_0(), image.getHeight_0());
    }
    

    function getScaleWH_2(aWidth, aHeight) {
        return this.getScaleWHA_3(aWidth, aHeight, 20);
    }
    

    function getScaleWHA_3(aWidth, aHeight, add) {
        local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        local last = displayInfoSingleton.getLast_0();
        local width = ::jtofloat(last[displayInfoSingleton.WIDTH]);
        local height = ::jtofloat(last[displayInfoSingleton.HEIGHT]);
        local largestSize = width;
        if ((largestSize < height)) {
            largestSize = height;
        }
        local scale = ::jtofloat(::jfdiv((largestSize), (::jtofloat(aWidth)).tofloat()));
        return scale;
    }
    

    function getScaledHeight_2(aWidth, aHeight) {
        return ::jd2i((::jtofloat(this.getScaleWH_2(aWidth, aHeight) * ::jtofloat(aHeight))));
    }
    

    function getScaledHeightAdd_3(aWidth, aHeight, add) {
        return ::jd2i((::jtofloat(this.getScaleWHA_3(aWidth, aHeight, add) * ::jtofloat(aHeight))));
    }
}


