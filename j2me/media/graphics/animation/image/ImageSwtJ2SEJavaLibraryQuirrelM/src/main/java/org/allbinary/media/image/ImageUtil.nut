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

::ImageUtil <- class(::JObject) {
    static jclassname = "ImageUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageUtil"];
    logUtil = null;
    commonStrings = null;
    commonSeps = null;
    IIOIMAGE_POOL_NAME = null;
    CREATE_BUFFERED_IMAGE = null;

    function initFields_ImageUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME";
        this.CREATE_BUFFERED_IMAGE = "createBufferedImage";
    }
    function staticGet_instance() {
        if (::ImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImageUtil);
            if (!("ImageUtil.instance" in ::jstatic)) {
                ::jstatic["ImageUtil.instance"] <- null;
                ::jstatic["ImageUtil.instance"] <- ::ImageUtil().jinit_ImageUtil_0();
            }
        }
        return ::jstatic["ImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageUtil.jclinitstate[0] != 3) ::jclinit(::ImageUtil);
        ::jstatic["ImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageUtil.staticGet_instance();
    }
    

    function jinit_ImageUtil_0() {
        if (::ImageUtil.jclinitstate[0] != 3) ::jclinit(::ImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageUtil();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function create_2(width, height) {
        local display = ::BareMain.staticGet_shell().getDisplay_0();
        return ::EclipseImage().jinit_EclipseImage_3(display, width, height);
    }
    

    function createBufferedImage_3(bufferedImageArray, percent, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        local bufferedImage = null;
        local imageData = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData_0();
            local newWidth = ((::jint(imageData.width * percent) / 100));
            local newHeight = ((::jint(imageData.height * percent) / 100));
            scaledBufferedImageArray[index] = this.createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImage2_3(bufferedImageArray, percent, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        local bufferedImage = null;
        local imageData = null;
        for (local index = 0; (index < size); index++) {
            bufferedImage = bufferedImageArray[index];
            imageData = bufferedImage.getImageData_0();
            local newWidth = ::jd2i((::jtofloat(::jtofloat(imageData.width) * percent)));
            local newHeight = ::jd2i((::jtofloat(::jtofloat(imageData.height) * percent)));
            scaledBufferedImageArray[index] = this.createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImage3_4(bufferedImageArray, width, height, scale) {
        local size = bufferedImageArray.len();
        local scaledBufferedImageArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            scaledBufferedImageArray[index] = this.createBufferedImage5_4(bufferedImageArray[index], width, height, scale);
        }
        return scaledBufferedImageArray;
    }
    

    function createBufferedImage4_3(bufferedImage, newWidth, newHeight) {
        return this.createBufferedImage5_4(bufferedImage, newWidth, newHeight, true);
    }
    

    function createBufferedImage5_4(bufferedImage, newWidth, newHeight, scale) {
        return this.createBufferedImage6_5(bufferedImage, newWidth, newHeight, scale, false);
    }
    

    function createBufferedImage6_5(bufferedImage, newWidth, newHeight, scale, allowTranslate) {
        local imageData = bufferedImage.getImageData_0();
        local width = ::jtofloat(imageData.width);
        local height = ::jtofloat(imageData.height);
        local d_newWidth = ::jtofloat(newWidth);
        local d_newHeight = ::jtofloat(newHeight);
        local widthRatio = ::jtofloat((width != 0 ? d_newWidth / width : ::jfdiv(d_newWidth, width)));
        local heightRatio = ::jtofloat((height != 0 ? d_newHeight / height : ::jfdiv(d_newHeight, height)));
        local ratioX = ::jtofloat(1.0);
        local ratioY = ::jtofloat(1.0);
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().appendfloat_1(width).append_1(this.commonSeps.FORWARD_SLASH).appendfloat_1(height).append_1(this.commonSeps.COLON).appendint_1(newWidth).append_1(this.commonSeps.FORWARD_SLASH).appendint_1(newHeight).append_1(this.commonSeps.COLON).appendfloat_1(widthRatio).append_1(this.commonSeps.FORWARD_SLASH).appendfloat_1(heightRatio), "toString_0"), this, this.CREATE_BUFFERED_IMAGE);
        local dx = 0.0;
        local dy = 0.0;
        if ((!scale && allowTranslate)) {
            dx = ::jtofloat(((::jtofloat(::jtofloat(newWidth) - width)) / (2.0).tofloat()));
            dy = ::jtofloat(((::jtofloat(::jtofloat(newHeight) - height)) / (2.0).tofloat()));
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Translate dx: ").appendfloat_1(dx).append_1(" dy: ").appendfloat_1(dy), "toString_0"), this, this.CREATE_BUFFERED_IMAGE);
        }
        local newBufferedImage = ::EclipseImage().jinit_EclipseImage_3(::BareMain.staticGet_shell().getDisplay_0(), newWidth, newHeight);
        local gc = ::GC().jinit_GC_1(newBufferedImage);
        local affineTransform = ::Transform().jinit_Transform_1(gc.getDevice_0());
        affineTransform.scale_2(ratioX, ratioY);
        affineTransform.translate_2(dx, dy);
        gc.setTransform_1(affineTransform);
        gc.setAntialias_1(::SWT.staticGet_ON());
        gc.setInterpolation_1(::SWT.staticGet_HIGH());
        gc.drawImage_9(bufferedImage, 0, 0, bufferedImage.getBounds_0().width, bufferedImage.getBounds_0().height, 0, 0, newWidth, newHeight);
        gc.dispose_0();
        return newBufferedImage;
    }
    

    function drawTransformedImage_6(image, parent, dx, dy, width, height) {
        local imageCanvas = ::EclipseCanvas().jinit_EclipseCanvas_2(parent, ::SWT.staticGet_NONE());
        imageCanvas.addPaintListener_1(::ImageUtil_ImageUtil_Anon_drawTransformedImage_1().jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5(dx, dy, image, width, height));
        return imageCanvas;
    }
    

    function toString_1(bufferedImage) {
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local imageData = bufferedImage.getImageData_0();
        stringBuffer.append_1(" org.eclipse.swt.graphics.Image: ");
        stringBuffer.append_1(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(imageData.width);
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(imageData.height);
        stringBuffer.append_1(" Type: ");
        stringBuffer.appendint_1(imageData.type_);
        return ::jcall(stringBuffer, "toString_0");
    }
}

::ImageUtil_ImageUtil_Anon_drawTransformedImage_1 <- class(::PaintListener) {
    static jclassname = "ImageUtil_ImageUtil_Anon_drawTransformedImage_1";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;
    image = null;
    width = 0;
    height = 0;

    function initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_ImageUtil_ImageUtil_Anon_drawTransformedImage_1_5(dx, dy, image, width, height) {
            ::PaintListener.jinit_PaintListener_0.call(this);
            this.initFields_ImageUtil_ImageUtil_Anon_drawTransformedImage_1();
            this.dx = dx;
            this.dy = dy;
            this.image = image;
            this.width = width;
            this.height = height;
            return this;
        }
        

        function paintControl_1(event) {
        if (event != null && !::jinstanceof(event, "EclipsePaintEvent")) return ::PaintListener.paintControl_1.call(this, event);
            local gc = event.gc;
            local affineTransform = ::Transform().jinit_Transform_1(gc.getDevice_0());
            affineTransform.translate_2(this.dx, this.dy);
            gc.setAntialias_1(::SWT.staticGet_ON());
            gc.setInterpolation_1(::SWT.staticGet_HIGH());
            gc.drawImage_9(this.image, 0, 0, this.image.getBounds_0().width, this.image.getBounds_0().height, 0, 0, this.width, this.height);
        }
}


