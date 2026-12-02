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
// package org.allbinary.game.collision

::CollidableBaseBehavior <- class(::JObject) {
    static jclassname = "CollidableBaseBehavior";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " CollidableInterface ";
    logUtil = null;
    commonStrings = null;
    layerCollisionUtil = null;
    collidable = false;

    function initFields_CollidableBaseBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.layerCollisionUtil = ::LayerCollisionUtil.getInstance_0();
        this.collidable = true;
    }
    

    function jinit_CollidableBaseBehavior_1(collidable) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CollidableBaseBehavior();
        this.collidable = collidable;
        return this;
    }
    

    function update_0() {
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function setCollidable_1(collidable) {
        this.collidable = collidable;
    }
    

    function isCollidable_1(ownerLayer) {
        return this.collidable;
    }
    

    function collide_2(ownerLayer, allbinaryCollidableLayer) {
        throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.NOT_IMPLEMENTED).append_1(::CommonLabels.getInstance_0().COLON_SEP).append_1(::jcall(::jgetclass(this), "getName_0")), "toString_0"));
    }
    

    function isCollision_2(ownerLayer, collisionLayer) {
        return this.layerCollisionUtil.isCollision_2(ownerLayer, collisionLayer);
    }
    

    function isCollisionInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        return this.layerCollisionUtil.isCollision_2(ownerLayer, collidableInterfaceCompositeInterface);
    }
    

    function collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function paint_2(ownerLayer, graphics) {
    }
    

    function getCollisionTypeWith_1(layerInterface) {
        return ::CollisionTypeFactory.getInstance_0().NONE;
    }
}


