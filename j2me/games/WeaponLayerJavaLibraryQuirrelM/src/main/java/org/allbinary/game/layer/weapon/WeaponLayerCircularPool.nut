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
// package org.allbinary.game.layer.weapon

::WeaponLayerCircularPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "WeaponLayerCircularPool";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " ";

    function initFields_WeaponLayerCircularPool() {
    }
    

    function jinit_WeaponLayerCircularPool_0() {
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_WeaponLayerCircularPool();
        return this;
    }
    

    function getInstanceWeaponLayer_8(sourceLayerInterface, x, y, z, angle, otherAngle, weaponProperties, scoreable) {
        local weaponLayer = ::AllBinaryLayerCircularPool.getNextInstance_0.call(this);
        weaponLayer.initXYZ_3(x, y, z);
        weaponLayer.init_5(sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable);
        return weaponLayer;
    }
}


