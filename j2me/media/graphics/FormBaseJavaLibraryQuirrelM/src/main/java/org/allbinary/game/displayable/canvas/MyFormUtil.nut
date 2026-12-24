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

::MyFormUtil <- class(::JObject) {
    static jclassname = "MyFormUtil";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "MyFormUtil"];
    logUtil = null;
    commonStrings = null;
    popupMenuRectangle = null;

    function initFields_MyFormUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.popupMenuRectangle = ::RectangleFactory.staticGet_SINGLETON();
    }

    function jinit_MyFormUtil_0() {
        if (::MyFormUtil.jclinitstate[0] != 3) ::jclinit(::MyFormUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyFormUtil();
        return this;
    }
    function staticGet_instance() {
        if (::MyFormUtil.jclinitstate[0] != 3) {
            ::jclinit(::MyFormUtil);
            if (!("MyFormUtil.instance" in ::jstatic)) {
                ::jstatic["MyFormUtil.instance"] <- null;
                ::jstatic["MyFormUtil.instance"] <- ::MyFormUtil().jinit_MyFormUtil_0();
            }
        }
        return ::jstatic["MyFormUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MyFormUtil.jclinitstate[0] != 3) ::jclinit(::MyFormUtil);
        ::jstatic["MyFormUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyFormUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MyFormUtil.staticGet_instance();
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local features = ::Features.getInstance_0();
        local isOpenGL = features.isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL);
        local TOTAL_CHAR_WIDTH = ((::SWTJOGLProcessor.getInstance_0().isJOGL_0() && isOpenGL) ? 2 : 3);
        local width = ::MyFontProcessor.defaultStringWidth_2(font, TOTAL_CHAR_WIDTH);
        local pointFactory = ::PointFactory.getInstance_0();
        if ((displayInfo.getLastHeight_0() < 320)) {
            this.popupMenuRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(0, 25), width, ::jint((::jint(font.getHeight_0() * 4)) + 2));
        } else {
            this.popupMenuRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(0, ::jint(displayInfo.getLastHalfHeight_0() - 70)), width, (::jint(font.getHeight_0() * 5)));
        }
    }
    

    function getPopupMenuRectangle_0() {
        return this.popupMenuRectangle;
    }
}


