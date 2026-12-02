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
// package org.allbinary.game.displayable.canvas

::BasicPopupMenuPaintable <- class(::Paintable) {
    static jclassname = "BasicPopupMenuPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " UpdateMyFontInterface ";
    basicSetColorUtil = null;
    drawStringUtil = null;
    label = null;
    foregroundBasicColor = null;
    myFontProcessor = null;
    rectangle = null;
    BORDER = 0;
    heightOffset = 0;
    offset = 0;
    animationInterface = null;

    function initFields_BasicPopupMenuPaintable() {
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.drawStringUtil = ::DrawVerticalStringUtil.getInstance_0();
        ;
        ;
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        ;
        this.BORDER = 0;
        this.heightOffset = 0;
        this.offset = 0;
        this.animationInterface = null;
    }
    function staticGet_NAME() {
        if (!("BasicPopupMenuPaintable.NAME" in ::jstatic)) {
            ::jstatic["BasicPopupMenuPaintable.NAME"] <- null;
            ::jstatic["BasicPopupMenuPaintable.NAME"] <- "MENU";
        }
        return ::jstatic["BasicPopupMenuPaintable.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["BasicPopupMenuPaintable.NAME"] <- value;
        return value;
    };
    

    function jinit_BasicPopupMenuPaintable_3(rectangle, backgroundBasicColor, foregroundBasicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_BasicPopupMenuPaintable();
        this.foregroundBasicColor = foregroundBasicColor;
        this.label = ::BasicPopupMenuPaintable.staticGet_NAME();
        this.rectangle = rectangle;
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
            this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        } else {
            this.animationInterface = ::RectangleFilledAnimation().jinit_RectangleFilledAnimation_3(this.rectangle.getWidth_0(), this.rectangle.getHeight_0(), ::BasicColorFactory.getInstance_0().TRANSPARENT_GREY);
        }
        this.init_1(rectangle);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        local features = ::Features.getInstance_0();
        local isOpenGL = features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL);
        this.drawStringUtil.updateMeasurement_2(graphics, this.label);
        local BORDER = 0;
        if ((::J2MEUtil.isHTML_0() || isOpenGL)) {
            BORDER = ::jint(::MyFontProcessor.defaultCharWidth_1(font) / 2);
        } else if (((::AndroidUtil.isAndroid_0() || ::J2MEUtil.isJ2SE_0()) || ::SWTUtil.staticGet_isSWT())) {
            BORDER = ::MyFontProcessor.defaultCharWidth_1(font);
        } else {
            BORDER = ::jint(::MyFontProcessor.defaultCharWidth_1(font) * 2);
        }
        this.BORDER = BORDER;
        this.heightOffset = ::jint(this.rectangle.getHeight_0() - (::jint(font.getHeight_0() * ::jcall(::BasicPopupMenuPaintable.staticGet_NAME(), "length_0"))));
        if (::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            this.heightOffset = ::jint(this.heightOffset - ::jint(font.getHeight_0() + 2));
            if (::AndroidUtil.isAndroid_0()) {
                this.heightOffset = font.getHeight_0();
            } else {
                this.heightOffset = ::jint(this.heightOffset - ::jint(font.getHeight_0() + 2));
            }
        }
        this.offset = ::jint(((this.heightOffset >> (1 & 31))) + ((::SWTJOGLProcessor.getInstance_0().isJOGL_0() ? 4 : 0)));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function init_1(rectangle) {
        this.rectangle = rectangle;
        local width = this.rectangle.getWidth_0();
        local height = this.rectangle.getHeight_0();
        if ((::J2MEUtil.isJ2ME_0() || ::J2MEUtil.isHTML_0())) {
        } else {
            local rectangleFilledAnimation = this.animationInterface;
            rectangleFilledAnimation.setWidth_1(width);
            rectangleFilledAnimation.setHeight_1(height);
        }
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local point = this.rectangle.getPoint_0();
        local x = point.getX_0();
        local y = point.getY_0();
        local width = this.rectangle.getWidth_0();
        local height = this.rectangle.getHeight_0();
        this.animationInterface.paintXY_3(graphics, x, y);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.foregroundBasicColor);
        this.drawStringUtil.paintVerticle_5(graphics, this.label, ::jint(x + this.BORDER), ::jint(y + this.offset), 0);
        graphics.drawRect_4(x, y, width, height);
    }
}


