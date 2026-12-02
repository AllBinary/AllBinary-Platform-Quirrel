/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.behavior.topview

::CharacterFrictionProperties <- class(::FrictionProperties) {
    static jclassname = "CharacterFrictionProperties";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    WATER_FRICTION_NOMINATOR = 0;
    AIR_FRICTION_NOMINATOR = 0;
    COLLISION_FRICTION_NOMINATOR = 0;

    function initFields_CharacterFrictionProperties() {
        ;
        ;
        ;
    }
    

    function jinit_CharacterFrictionProperties_3(airFriction, waterFriction, collisionFriction) {
        ::FrictionProperties.jinit_FrictionProperties_0.call(this);
        this.initFields_CharacterFrictionProperties();
        this.AIR_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - airFriction);
        this.COLLISION_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - collisionFriction);
        this.WATER_FRICTION_NOMINATOR = ::jint(::FrictionData.getFrictionDenominator_0() - waterFriction);
        return this;
    }
    

    function getWATER_FRICTION_NOMINATOR_0() {
        return this.WATER_FRICTION_NOMINATOR;
    }
    

    function getAIR_FRICTION_NOMINATOR_0() {
        return this.AIR_FRICTION_NOMINATOR;
    }
    

    function getCOLLISION_FRICTION_NOMINATOR_0() {
        return this.COLLISION_FRICTION_NOMINATOR;
    }
}


