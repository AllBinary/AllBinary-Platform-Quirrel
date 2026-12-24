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
// package org.allbinary.game.layer.special

::CollidableDestroyableDamageableLayer <- class(::CollidableCompositeLayer) {
    static jclassname = "CollidableDestroyableDamageableLayer";
    static jpackage = "org.allbinary.game.layer.special";
    static jinterfaces = " DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface ";
    static jclinitstate = [0, "CollidableDestroyableDamageableLayer"];
    groupInterface = null;
    readyForExplosion = false;
    initWidth = 0;
    initHeight = 0;
    initX = 0;
    initY = 0;
    initZ = 0;
    partInterfaceArrayP = null;
    pickupBehavior = null;
    allBinaryGameLayerManagerP = null;
    isDraggable = false;
    isDragged = false;
    isDropped = false;

    function initFields_CollidableDestroyableDamageableLayer() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.partInterfaceArrayP = ::PartInterfaceUtil.getZeroArray_0();
        ;
        this.allBinaryGameLayerManagerP = ::AllBinaryGameLayerManager.getNullInstance_0();
        this.isDraggable = false;
        this.isDragged = false;
        this.isDropped = false;
    }
    function staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER() {
        if (::CollidableDestroyableDamageableLayer.jclinitstate[0] != 3) {
            ::jclinit(::CollidableDestroyableDamageableLayer);
            if (!("CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER" in ::jstatic)) {
                ::jstatic["CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER"] <- null;
                ::jstatic["CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER"];
    }
    function staticSet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(value) {
        if (::CollidableDestroyableDamageableLayer.jclinitstate[0] != 3) ::jclinit(::CollidableDestroyableDamageableLayer);
        ::jstatic["CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER"] <- value;
        return value;
    };
    function staticGet_READYFOREXPLOSION() {
        if (!("CollidableDestroyableDamageableLayer.READYFOREXPLOSION" in ::jstatic)) ::jstatic["CollidableDestroyableDamageableLayer.READYFOREXPLOSION"] <- "ReadyForExplosion: ";
        return ::jstatic["CollidableDestroyableDamageableLayer.READYFOREXPLOSION"];
    }
    function staticSet_READYFOREXPLOSION(value) {
        if (::CollidableDestroyableDamageableLayer.jclinitstate[0] != 3) ::jclinit(::CollidableDestroyableDamageableLayer);
        ::jstatic["CollidableDestroyableDamageableLayer.READYFOREXPLOSION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CollidableDestroyableDamageableLayer, ["NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER", "READYFOREXPLOSION"]);
    }
    

    function getNullInstance_0() {
        if (::CollidableDestroyableDamageableLayer.jclinitstate[0] != 3) ::jclinit(::CollidableDestroyableDamageableLayer);
        if ((::CollidableDestroyableDamageableLayer.staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::CollidableDestroyableDamageableLayer.staticSet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(::CollidableDestroyableDamageableLayer().jinit_CollidableDestroyableDamageableLayer_4(::BasicGroupFactory.getInstance_0().NONE_ARRAY, ::StringUtil.getInstance_0().EMPTY_STRING, ::RectangleFactory.staticGet_SINGLETON(), ::ViewPositionBase.staticGet_NULL_VIEW_POSITION()));
        }
        return ::CollidableDestroyableDamageableLayer.staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER();
    }
    

    function jinit_CollidableDestroyableDamageableLayer_4(groupInterface, name, layerInfo, viewPosition) {
        if (::CollidableDestroyableDamageableLayer.jclinitstate[0] != 3) ::jclinit(::CollidableDestroyableDamageableLayer);
        ::CollidableCompositeLayer.jinit_CollidableCompositeLayer_4.call(this, name, layerInfo, viewPosition, ::CollidableNeverCollideBehaviorFactory.getInstance_0());
        this.initFields_CollidableDestroyableDamageableLayer();
        this.initWidth = layerInfo.getWidth_0();
        this.initHeight = layerInfo.getHeight_0();
        this.groupInterface = groupInterface;
        this.pickupBehavior = ::PickupBehavior.getNullInstance_0();
        return this;
    }
    

    function initPosition_0() {
        this.setPosition_3(this.initX, this.initY, this.initZ);
    }
    

    function initPositionXYZ_3(x, y, z) {
        this.initX = x;
        this.initY = y;
        this.initZ = z;
    }
    

    function paint_1(graphics) {
        ::CollidableCompositeLayer.paint_1.call(this, graphics);
    }
    

    function damage_2(damage, damageType) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getDamage_1(damageType) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function isDestroyed_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function getGroupInterface_0() {
        return this.groupInterface;
    }
    

    function setGroupInterface_1(teamInterface) {
        this.groupInterface = teamInterface;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        if ((this.allBinaryGameLayerManagerP == null)) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
    }
    

    function isReadyForExplosion_0() {
        return this.readyForExplosion;
    }
    

    function setReadyForExplosion_1(isReadyForExplosion) {
        this.readyForExplosion = isReadyForExplosion;
    }
    

    function getInitWidth_0() {
        return this.initWidth;
    }
    

    function getInitHeight_0() {
        return this.initHeight;
    }
    

    function getInitX_0() {
        return this.initX;
    }
    

    function getInitY_0() {
        return this.initY;
    }
    

    function up_0() {
    }
    

    function down_0() {
    }
    

    function right_0() {
    }
    

    function left_0() {
    }
    

    function strafeLeft_0() {
    }
    

    function strafeRight_0() {
    }
    

    function fire_2(layerManager, gameKeyEvent) {
    }
    

    function special1_2(layerManager, gameKeyEvent) {
    }
    

    function special2_2(layerManager, gameKeyEvent) {
    }
    

    function special3_2(layerManager, gameKeyEvent) {
    }
    

    function special4_2(layerManager, gameKeyEvent) {
    }
    

    function special5_2(layerManager, gameKeyEvent) {
    }
    

    function upAnalog_1(yAnalogValue) {
    }
    

    function downAnalog_1(yAnalogValue) {
    }
    

    function rightAnalog_1(xAnalogValue) {
    }
    

    function leftAnalog_1(xAnalogValue) {
    }
    

    function rightTrigger_3(layerManager, gameKeyEvent, xAnalogValue) {
    }
    

    function leftTrigger_3(layerManager, gameKeyEvent, xAnalogValue) {
    }
    

    function onDestroyed_1(destroyedEvent) {
    }
    

    function getPickupBehavior_0() {
        return this.pickupBehavior;
    }
    

    function setPickupBehavior_1(pickupBehavior) {
        this.pickupBehavior = pickupBehavior;
    }
    

    function addPart_1(pickedUpLayerInterfaceFactoryInterface) {
    }
    

    function setPartInterfaceArray_1(partInterfaceArray) {
        this.partInterfaceArrayP = partInterfaceArray;
    }
    

    function getPartInterfaceArray_0() {
        return this.partInterfaceArrayP;
    }
    

    function toStringAppend_1(stringBuffer) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        ::CollidableCompositeLayer.toStringAppend_1.call(this, stringBuffer);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        local groupInterfaceArray = this.getGroupInterface_0();
        local size = groupInterfaceArray.len();
        for (local index = 0; (index < size); index++) {
            stringBuffer.append_1(::jcall(groupInterfaceArray[index], "toString_0"));
            stringBuffer.append_1(commonSeps.COMMA);
        }
        local pickupBehavior = this.getPickupBehavior_0();
        if ((pickupBehavior != null)) {
            stringBuffer.append_1(commonSeps.NEW_LINE);
            stringBuffer.append_1(::jcall(pickupBehavior, "toString_0"));
        }
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(::CollidableDestroyableDamageableLayer.staticGet_READYFOREXPLOSION());
        stringBuffer.appendboolean_1(this.readyForExplosion);
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.commonStrings.INIT);
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.appendint_1(this.initX);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.appendint_1(this.initX);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.appendint_1(this.initZ);
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.toStringAppend_1(stringBuffer);
        return ::jcall(stringBuffer, "toString_0");
    }
}


