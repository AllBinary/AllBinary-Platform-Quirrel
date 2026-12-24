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
// package org.allbinary.game.layer.unit

::Unit3DecalGameResources <- class(::BasicGameResources) {
    static jclassname = "Unit3DecalGameResources";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    static jclinitstate = [0, "Unit3DecalGameResources"];

    function initFields_Unit3DecalGameResources() {
    }
    function staticGet_instance() {
        if (::Unit3DecalGameResources.jclinitstate[0] != 3) {
            ::jclinit(::Unit3DecalGameResources);
            if (!("Unit3DecalGameResources.instance" in ::jstatic)) {
                ::jstatic["Unit3DecalGameResources.instance"] <- null;
                ::jstatic["Unit3DecalGameResources.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["Unit3DecalGameResources.instance"];
    }
    function staticSet_instance(value) {
        if (::Unit3DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit3DecalGameResources);
        ::jstatic["Unit3DecalGameResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Unit3DecalGameResources, ["instance"]);
    }
    

    function getInstance_0() {
        if (::Unit3DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit3DecalGameResources);
        if ((::Unit3DecalGameResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::Unit3DecalGameResources.staticSet_instance(::Unit3DecalGameResources().jinit_Unit3DecalGameResources_0());
        }
        return ::Unit3DecalGameResources.staticGet_instance();
    }
    

    function jinit_Unit3DecalGameResources_0() {
        if (::Unit3DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit3DecalGameResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_Unit3DecalGameResources();
        local ROOT = "/unit_decal";
        local SMALL = "_40_by_40.png";
        local MEDIUM = SMALL;
        local SIZE_FOUR = SMALL;
        local SIZE_FIVE = SMALL;
        local SIZE_SIX = SMALL;
        local SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX];
        ::BasicGameResources.init_2.call(this, ROOT, SIZE);
        return this;
    }
    

    function append_2(ROOT, sizeString) {
        ::BasicGameResources.append_2.call(this, ROOT, sizeString);
    }
    

    function getString_0() {
        if (::AndroidUtil.isAndroid_0()) {
            return ::GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(::GraphicsFeatureFactory.getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return ::BasicGameResources.getString_0.call(this);
        }
    }
}


