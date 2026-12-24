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
// package org.allbinary.game.combat.damage

::PtsDamageFloaters <- class(::DamageFloaters) {
    static jclassname = "PtsDamageFloaters";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " ";
    static jclinitstate = [0, "PtsDamageFloaters"];
    basicSetColorUtil = null;
    layerInterface = null;
    lastDamage = null;
    lastDamageString = null;
    lastDamageStringSizeArray = null;
    circularIndexUtil = null;
    primitiveLongUtil = null;
    myRandomFactory = null;

    function initFields_PtsDamageFloaters() {
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        ;
        this.lastDamage = ::jnewarray(5, 0);
        this.lastDamageString = ::jnewarray2(5, 0, 0);
        this.lastDamageStringSizeArray = ::jnewarray(5, 0);
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(5);
        ;
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
    }
    function staticGet_basicColorArrayIndexer() {
        if (::PtsDamageFloaters.jclinitstate[0] != 3) {
            ::jclinit(::PtsDamageFloaters);
            if (!("PtsDamageFloaters.basicColorArrayIndexer" in ::jstatic)) {
                ::jstatic["PtsDamageFloaters.basicColorArrayIndexer"] <- null;
                ::jstatic["PtsDamageFloaters.basicColorArrayIndexer"] <- ::BasicColorArrayIndexer().jinit_BasicColorArrayIndexer_1([::BasicColorFactory.getInstance_0().WHITE, ::BasicColorFactory.getInstance_0().RED, ::BasicColorFactory.getInstance_0().YELLOW, ::BasicColorFactory.getInstance_0().BLUE]);
            }
        }
        return ::jstatic["PtsDamageFloaters.basicColorArrayIndexer"];
    }
    function staticSet_basicColorArrayIndexer(value) {
        if (::PtsDamageFloaters.jclinitstate[0] != 3) ::jclinit(::PtsDamageFloaters);
        ::jstatic["PtsDamageFloaters.basicColorArrayIndexer"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PtsDamageFloaters, ["basicColorArrayIndexer"]);
    }
    

    function jinit_PtsDamageFloaters_1(layerInterface) {
        if (::PtsDamageFloaters.jclinitstate[0] != 3) ::jclinit(::PtsDamageFloaters);
        ::DamageFloaters.jinit_DamageFloaters_0.call(this);
        this.initFields_PtsDamageFloaters();
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(100000);
        this.layerInterface = layerInterface;
        local CHAR_ARRAY = ::CharArrayFactory.getInstance_0().getZeroCharArray_0();
        for (local index = ::jint(this.lastDamageString.len() - 1); (index >= 0); index--) {
            this.lastDamageString[index] = CHAR_ARRAY;
        }
        return this;
    }
    

    function add_1(damage) {
        local index = this.circularIndexUtil.getIndex_0();
        this.lastDamage[index] = damage;
        this.lastDamageString[index] = this.primitiveLongUtil.getCharArray_1(this.lastDamage[index]);
        this.lastDamageStringSizeArray[index] = this.primitiveLongUtil.getCurrentTotalDigits_0();
        this.circularIndexUtil.next_0();
    }
    

    function paint_1(graphics) {
        local viewPosition = this.layerInterface.getViewPosition_0();
        local x = viewPosition.getX_0();
        local y = viewPosition.getY_0();
        for (local index = ::jint(this.lastDamage.len() - 1); (index >= 0); index--) {
            if ((this.lastDamage[index] != 0)) {
                local delta = ::jint(10 * (::jint(index + 2)));
                this.basicSetColorUtil.setBasicColorP_2(graphics, ::PtsDamageFloaters.staticGet_basicColorArrayIndexer().get_0());
                graphics.drawChars_6(this.lastDamageString[index], 0, this.lastDamageStringSizeArray[index], ::jint(x - this.myRandomFactory.getNextInt_1(delta)), ::jint(y - delta), 0);
                ::PtsDamageFloaters.staticGet_basicColorArrayIndexer().next_0();
            }
            this.lastDamage[index] = 0;
        }
    }
}


