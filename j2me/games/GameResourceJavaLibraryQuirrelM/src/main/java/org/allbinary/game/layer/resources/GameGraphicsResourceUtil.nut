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
// package org.allbinary.game.layer.resources

::GameGraphicsResourceUtil <- class(::JObject) {
    static jclassname = "GameGraphicsResourceUtil";
    static jpackage = "org.allbinary.game.layer.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameGraphicsResourceUtil"];
    logUtil = null;
    SPRITE = null;
    QUARTER = null;
    name = null;

    function initFields_GameGraphicsResourceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.SPRITE = "_sprite";
        this.QUARTER = "_quarter";
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    function staticGet_instance() {
        if (::GameGraphicsResourceUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameGraphicsResourceUtil);
            if (!("GameGraphicsResourceUtil.instance" in ::jstatic)) {
                ::jstatic["GameGraphicsResourceUtil.instance"] <- null;
                ::jstatic["GameGraphicsResourceUtil.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GameGraphicsResourceUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameGraphicsResourceUtil.jclinitstate[0] != 3) ::jclinit(::GameGraphicsResourceUtil);
        ::jstatic["GameGraphicsResourceUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameGraphicsResourceUtil, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GameGraphicsResourceUtil.jclinitstate[0] != 3) ::jclinit(::GameGraphicsResourceUtil);
        if ((::GameGraphicsResourceUtil.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GameGraphicsResourceUtil.staticSet_instance(::GameGraphicsResourceUtil().jinit_GameGraphicsResourceUtil_0());
        }
        return ::GameGraphicsResourceUtil.staticGet_instance();
    }
    

    function jinit_GameGraphicsResourceUtil_0() {
        if (::GameGraphicsResourceUtil.jclinitstate[0] != 3) ::jclinit(::GameGraphicsResourceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameGraphicsResourceUtil();
        try {
            this.name = this.getString_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function getString_0() {
        local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
        local graphicsFeature = graphicsFeatureFactory.NONE;
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS;
        } else if (features.isFeature_1(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.SPRITE_FULL_GRAPHICS;
        } else if (features.isFeature_1(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) {
            graphicsFeature = graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS;
        } else if (features.isFeature_1(graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY)) {
            graphicsFeature = graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY;
        }
        return this.getStringForFeature_1(graphicsFeature);
    }
    

    function getStringForFeature_1(graphicsFeature) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        local features = ::Features.getInstance_0();
        if (features.isFeature_1(graphicsFeatureFactory.VECTOR_GRAPHICS)) {
        } else if (features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            if (((graphicsFeature == graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) || (graphicsFeature == graphicsFeatureFactory.IMAGE_ROTATION_ON_THE_FLY))) {
            } else if ((graphicsFeature == graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)) {
                stringBuffer.append_1(this.SPRITE);
            } else if ((graphicsFeature == graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS)) {
                stringBuffer.append_1(this.QUARTER);
                stringBuffer.append_1(this.SPRITE);
            } else {
                throw ::Exception().jinit_Exception_1("None/Unknown Sub Image Resource Type Specified");
            }
        } else if (::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            stringBuffer.append_1(::CanvasStrings.getInstance_0().OBJ_MODEL);
        } else {
            throw ::Exception().jinit_Exception_1("None/Unknown Main Image Resource Type Specified");
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getName_0() {
        return this.name;
    }
}


