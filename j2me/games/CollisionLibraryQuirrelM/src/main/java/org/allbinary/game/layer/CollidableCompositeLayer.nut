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
// package org.allbinary.game.layer

::CollidableCompositeLayer <- class(::AllBinaryGameLayer) {
    static jclassname = "CollidableCompositeLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " CollidableInterfaceCompositeInterface ";
    static jclinitstate = [0, "CollidableCompositeLayer"];
    collidableInferface = null;

    function initFields_CollidableCompositeLayer() {
        this.collidableInferface = ::CollidableNeverCollideBehaviorFactory.getInstance_0().createBehavior_0();
    }
    function staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER() {
        if (::CollidableCompositeLayer.jclinitstate[0] != 3) {
            ::jclinit(::CollidableCompositeLayer);
            if (!("CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER" in ::jstatic)) {
                ::jstatic["CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER"] <- null;
                ::jstatic["CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER"];
    }
    function staticSet_NULL_COLLIDABLE_COMPOSITE_LAYER(value) {
        if (::CollidableCompositeLayer.jclinitstate[0] != 3) ::jclinit(::CollidableCompositeLayer);
        ::jstatic["CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CollidableCompositeLayer, ["NULL_COLLIDABLE_COMPOSITE_LAYER"]);
    }
    

    function getNullInstance_0() {
        if (::CollidableCompositeLayer.jclinitstate[0] != 3) ::jclinit(::CollidableCompositeLayer);
        if ((::CollidableCompositeLayer.staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::CollidableCompositeLayer.staticSet_NULL_COLLIDABLE_COMPOSITE_LAYER(::CollidableCompositeLayer().jinit_CollidableCompositeLayer_4(::StringUtil.getInstance_0().EMPTY_STRING, ::RectangleFactory.staticGet_SINGLETON(), ::ViewPositionBase.staticGet_NULL_VIEW_POSITION(), ::CollidableNeverCollideBehaviorFactory.getInstance_0()));
        }
        return ::CollidableCompositeLayer.staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER();
    }
    

    function jinit_CollidableCompositeLayer_4(name, layerInfo, viewPosition, collidableBaseBehaviorFactory) {
        if (::CollidableCompositeLayer.jclinitstate[0] != 3) ::jclinit(::CollidableCompositeLayer);
        ::AllBinaryGameLayer.jinit_AllBinaryGameLayer_3.call(this, name, layerInfo, viewPosition);
        this.initFields_CollidableCompositeLayer();
        if ((collidableBaseBehaviorFactory != ::CollidableNeverCollideBehaviorFactory.getInstance_0())) {
            this.setCollidableInferface_1(collidableBaseBehaviorFactory.createBehavior_0());
        }
        return this;
    }
    

    function getArtificialIntelligenceInterface_0() {
        ::ForcedLogUtil.log_2(this.commonStrings.NOT_IMPLEMENTED, this);
        return ::ArtificialIntelligence.getInstance_0();
    }
    

    function getCollidableInferface_0() {
        return this.collidableInferface;
    }
    

    function setCollidableInferface_1(collidableInferface) {
        this.collidableInferface = collidableInferface;
    }
    

    function implmentsCollidableInterface_0() {
        return true;
    }
    

    function toStringAppend_1(stringBuffer) {
        local commonSeps = ::CommonSeps.getInstance_0();
        ::AllBinaryGameLayer.toStringAppend_1.call(this, stringBuffer);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(::jcall(this.getCollidableInferface_0(), "toString_0"));
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.toStringAppend_1(stringBuffer);
        return ::jcall(stringBuffer, "toString_0");
    }
}


