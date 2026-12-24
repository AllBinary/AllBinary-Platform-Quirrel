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
// package org.allbinary.game.ag.layer.weapon.mine

::MineWeaponResources <- class(::BasicGameResources) {
    static jclassname = "MineWeaponResources";
    static jpackage = "org.allbinary.game.ag.layer.weapon.mine";
    static jinterfaces = " ";
    static jclinitstate = [0, "MineWeaponResources"];
    DROP_TEXT_RESOURCE = null;
    DROP_RESOURCE = null;
    DROP_ICON_RESOURCE = null;

    function initFields_MineWeaponResources() {
        this.DROP_TEXT_RESOURCE = "/mine_drop_text_20_by_20.png";
        this.DROP_RESOURCE = "/mine_drop_20_by_20.png";
        this.DROP_ICON_RESOURCE = "/mine_drop_icon_20_by_20.png";
    }
    function staticGet_instance() {
        if (::MineWeaponResources.jclinitstate[0] != 3) {
            ::jclinit(::MineWeaponResources);
            if (!("MineWeaponResources.instance" in ::jstatic)) {
                ::jstatic["MineWeaponResources.instance"] <- null;
                ::jstatic["MineWeaponResources.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["MineWeaponResources.instance"];
    }
    function staticSet_instance(value) {
        if (::MineWeaponResources.jclinitstate[0] != 3) ::jclinit(::MineWeaponResources);
        ::jstatic["MineWeaponResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MineWeaponResources, ["instance"]);
    }
    

    function getInstance_0() {
        if (::MineWeaponResources.jclinitstate[0] != 3) ::jclinit(::MineWeaponResources);
        if ((::MineWeaponResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::MineWeaponResources.staticSet_instance(::MineWeaponResources().jinit_MineWeaponResources_0());
        }
        return ::MineWeaponResources.staticGet_instance();
    }
    

    function jinit_MineWeaponResources_0() {
        if (::MineWeaponResources.jclinitstate[0] != 3) ::jclinit(::MineWeaponResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_MineWeaponResources();
        local ROOT = "/mine";
        local SMALL = "_20_by_20.png";
        local MEDIUM = SMALL;
        local SIZE_FOUR = SMALL;
        local SIZE_FIVE = SMALL;
        local SIZE_SIX = SMALL;
        local SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX];
        ::BasicGameResources.init_2.call(this, ROOT, SIZE);
        return this;
    }
}


