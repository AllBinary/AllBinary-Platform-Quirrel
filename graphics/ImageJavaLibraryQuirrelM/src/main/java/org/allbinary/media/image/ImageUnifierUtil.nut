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

::ImageUnifierUtil <- class(::JObject) {
    static jclassname = "ImageUnifierUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageUnifierUtil"];
    logUtil = null;
    imageUtil = null;

    function initFields_ImageUnifierUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.imageUtil = ::ImageUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImageUnifierUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageUnifierUtil);
            if (!("ImageUnifierUtil.instance" in ::jstatic)) {
                ::jstatic["ImageUnifierUtil.instance"] <- null;
                ::jstatic["ImageUnifierUtil.instance"] <- ::ImageUnifierUtil().jinit_ImageUnifierUtil_0();
            }
        }
        return ::jstatic["ImageUnifierUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageUnifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageUnifierUtil);
        ::jstatic["ImageUnifierUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageUnifierUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageUnifierUtil.staticGet_instance();
    }
    

    function jinit_ImageUnifierUtil_0() {
        if (::ImageUnifierUtil.jclinitstate[0] != 3) ::jclinit(::ImageUnifierUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageUnifierUtil();
        return this;
    }
    

    function getDefaultConfiguration_0() {
        local ge = ::GraphicsEnvironment.getLocalGraphicsEnvironment_0();
        local gd = ge.getDefaultScreenDevice_0();
        return gd.getDefaultConfiguration_0();
    }
    

    function getImage_2(bufferedImageArray, imageUnifierProperties) {
        local newBufferedImage = this.imageUtil.create_2(imageUnifierProperties.getWidth_0(), imageUnifierProperties.getHeight_0());
        local commonLabels = ::CommonLabels.getInstance_0();
        this.logUtil.putF_3((((("Setting Image - " + commonLabels.WIDTH_LABEL) + ::jstr(newBufferedImage.getWidth_0())) + commonLabels.HEIGHT_LABEL) + ::jstr(newBufferedImage.getHeight_0())), this, "getImage");
        local g = newBufferedImage.createGraphics_0();
        local columnIndex = 0;
        local rowIndex = 0;
        for (local index = 0; (index < bufferedImageArray.len()); index++) {
            local x = ::jint(::jcall(imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), "intValue_0") * (columnIndex++ == 2147483647 ? (columnIndex -= 4294967296) + 4294967295 : columnIndex - 1));
            local y = ::jint(::jcall(imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), "intValue_0") * rowIndex);
            this.logUtil.putF_3(((((("Adding Image: " + ::jstr(index)) + " x: ") + ::jstr(x)) + " y: ") + ::jstr(y)), this, "getImage");
            g.drawImage_6(bufferedImageArray[index], x, y, ::jcall(imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), "intValue_0"), ::jcall(imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), "intValue_0"), null);
            local totalColumnsMinusOne = (::jint(::jcall(imageUnifierProperties.getColumns_0(), "intValue_0") - 1));
            if ((columnIndex > totalColumnsMinusOne)) {
                rowIndex += (rowIndex != 2147483647 ? 1 : -4294967295);
                columnIndex = 0;
            }
        }
        g.dispose_0();
        return newBufferedImage;
    }
}


