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

::Aggression <- class(::JObject) {
    static jclassname = "Aggression";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    ram = null;
    projectile = null;
    drops = null;

    function initFields_Aggression() {
        this.ram = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
        this.projectile = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
        this.drops = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
    }
    

    function jinit_Aggression_3(ram, projectile, drops) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Aggression();
        this.setRam_1(ram);
        this.setProjectile_1(projectile);
        this.setDrops_1(drops);
        return this;
    }
    

    function getRam_0() {
        return this.ram;
    }
    

    function setRam_1(ram) {
        this.ram = ram;
    }
    

    function getProjectile_0() {
        return this.projectile;
    }
    

    function setProjectile_1(projectile) {
        this.projectile = projectile;
    }
    

    function getDrops_0() {
        return this.drops;
    }
    

    function setDrops_1(drops) {
        this.drops = drops;
    }
}


