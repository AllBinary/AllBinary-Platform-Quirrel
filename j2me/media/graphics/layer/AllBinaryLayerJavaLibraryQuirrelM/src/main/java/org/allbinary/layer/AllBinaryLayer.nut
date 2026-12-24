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
// package org.allbinary.layer

::AllBinaryLayer <- class(::Layer) {
    static jclassname = "AllBinaryLayer";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " LayerInterface ";
    static jclinitstate = [0, "AllBinaryLayer"];
    viewPositionEvent = null;
    halfWidth = 0;
    halfHeight = 0;
    name = null;
    viewPosition = null;

    function initFields_AllBinaryLayer() {
        this.viewPositionEvent = ::ViewPositionEvent().jinit_ViewPositionEvent_1(this);
        ;
        ;
        ;
        this.viewPosition = ::ViewPositionBase.staticGet_NULL_VIEW_POSITION();
    }
    function staticGet_NULL_ALLBINARY_LAYER() {
        if (::AllBinaryLayer.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryLayer);
            if (!("AllBinaryLayer.NULL_ALLBINARY_LAYER" in ::jstatic)) {
                ::jstatic["AllBinaryLayer.NULL_ALLBINARY_LAYER"] <- null;
                ::jstatic["AllBinaryLayer.NULL_ALLBINARY_LAYER"] <- ::AllBinaryLayer().jinit_AllBinaryLayer_3(::StringUtil.getInstance_0().EMPTY_STRING, ::RectangleFactory.staticGet_SINGLETON(), ::ViewPositionBase.staticGet_NULL_VIEW_POSITION());
            }
        }
        return ::jstatic["AllBinaryLayer.NULL_ALLBINARY_LAYER"];
    }
    function staticSet_NULL_ALLBINARY_LAYER(value) {
        if (::AllBinaryLayer.jclinitstate[0] != 3) ::jclinit(::AllBinaryLayer);
        ::jstatic["AllBinaryLayer.NULL_ALLBINARY_LAYER"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("AllBinaryLayer.TYPE" in ::jstatic)) ::jstatic["AllBinaryLayer.TYPE"] <- "Type: ";
        return ::jstatic["AllBinaryLayer.TYPE"];
    }
    function staticSet_TYPE(value) {
        if (::AllBinaryLayer.jclinitstate[0] != 3) ::jclinit(::AllBinaryLayer);
        ::jstatic["AllBinaryLayer.TYPE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryLayer, ["NULL_ALLBINARY_LAYER", "TYPE"]);
    }
    

    function jinit_AllBinaryLayer_3(name, rectangle, viewPosition) {
        if (::AllBinaryLayer.jclinitstate[0] != 3) ::jclinit(::AllBinaryLayer);
        ::Layer.jinit_Layer_2.call(this, rectangle.getWidth_0(), rectangle.getHeight_0());
        this.initFields_AllBinaryLayer();
        local localName = null;
        localName = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(name).append_1(::CommonSeps.getInstance_0().COLON).append_1(::Integer.toHexString_1(::jcall(::TsUtil.getInstance_0(), "hashCode_1", this))), "toString_0");
        this.name = localName;
        local point = rectangle.getPoint_0();
        this.setPosition_3(point.getX_0(), point.getY_0(), point.getZ_0());
        this.setHalfWidth_1(((this.getWidth_0() >> (1 & 31))));
        this.setHalfHeight_1(((this.getHeight_0() >> (1 & 31))));
        this.viewPosition = viewPosition;
        this.viewPosition.setAllbinaryLayer_1(this);
        return this;
    }
    

    function setPosition_3(x, y, z) {
        ::Layer.setPosition_3.call(this, x, y, z);
    }
    

    function moveDXYZ_3(dx, dy, dz) {
        ::Layer.moveDXYZ_3.call(this, dx, dy, dz);
    }
    

    function getXP_0() {
        return ::Layer.getXP_0.call(this);
    }
    

    function getYP_0() {
        return ::Layer.getYP_0.call(this);
    }
    

    function getZP_0() {
        return ::Layer.getZP_0.call(this);
    }
    

    function getWidth_0() {
        return ::Layer.getWidth_0.call(this);
    }
    

    function getHeight_0() {
        return ::Layer.getHeight_0.call(this);
    }
    

    function setVisible_1(visible) {
        ::Layer.setVisible_1.call(this, visible);
    }
    

    function isVisible_0() {
        return ::Layer.isVisible_0.call(this);
    }
    

    function paint_1(graphics) {
        ::Layer.paint_1.call(this, graphics);
    }
    

    function onChangeEvent_1(layerManagerEvent) {
    }
    

    function paintThreed_1(graphics) {
    }
    

    function release_0() {
    }
    

    function getX2_0() {
        return ::jint(this.getXP_0() + this.getWidth_0());
    }
    

    function getY2_0() {
        return ::jint(this.getYP_0() + this.getHeight_0());
    }
    

    function getZ2_0() {
        return ::jint(((this.getZP_0() + this.getDepth_0())));
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setHalfWidth_1(halfWidth) {
        this.halfWidth = halfWidth;
    }
    

    function getHalfWidth_0() {
        return this.halfWidth;
    }
    

    function setHalfHeight_1(halfHeight) {
        this.halfHeight = halfHeight;
    }
    

    function getHalfHeight_0() {
        return this.halfHeight;
    }
    

    function getHalfDepth_0() {
        return (::jint(this.getDepth_0()) / 2);
    }
    

    function getViewPosition_0() {
        return this.viewPosition;
    }
    

    function setViewPosition_1(viewPosition) {
        this.viewPosition = viewPosition;
    }
    

    function getGroupInterface_0() {
        return ::BasicGroupFactory.getInstance_0().NONE_ARRAY;
    }
    

    function implmentsTickableInterface_0() {
        return false;
    }
    

    function implmentsGameInputInterface_0() {
        return false;
    }
    

    function implmentsArtificialIntelligenceCompositeInterface_0() {
        return false;
    }
    

    function implmentsCollidableInterface_0() {
        return false;
    }
    

    function implementsThreedInterface_0() {
        return ::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0();
    }
    

    function getType_0() {
        return ::jint(-1);
    }
    

    function getMultiPlayerType_0() {
        return ::jint(-1);
    }
    

    function toStringAppend_1(stringBuffer) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(commonSeps.COLON);
        stringBuffer.append_1(::AllBinaryLayer.staticGet_TYPE());
        stringBuffer.appendint_1(this.getType_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.appendint_1(this.getXP_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.appendint_1(this.getYP_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.appendint_1(this.getZP_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.getWidth_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.getHeight_0());
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.toStringAppend_1(stringBuffer);
        return ::jcall(stringBuffer, "toString_0");
    }
}


