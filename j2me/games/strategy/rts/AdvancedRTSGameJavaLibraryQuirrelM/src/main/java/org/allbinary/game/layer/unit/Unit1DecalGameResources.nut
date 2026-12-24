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

::Unit1DecalGameResources <- class(::BasicGameResources) {
    static jclassname = "Unit1DecalGameResources";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    static jclinitstate = [0, "Unit1DecalGameResources"];

    function initFields_Unit1DecalGameResources() {
    }
    function staticGet_instance() {
        if (::Unit1DecalGameResources.jclinitstate[0] != 3) {
            ::jclinit(::Unit1DecalGameResources);
            if (!("Unit1DecalGameResources.instance" in ::jstatic)) {
                ::jstatic["Unit1DecalGameResources.instance"] <- null;
                ::jstatic["Unit1DecalGameResources.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["Unit1DecalGameResources.instance"];
    }
    function staticSet_instance(value) {
        if (::Unit1DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit1DecalGameResources);
        ::jstatic["Unit1DecalGameResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Unit1DecalGameResources, ["instance"]);
    }
    

    function getInstance_0() {
        if (::Unit1DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit1DecalGameResources);
        if ((::Unit1DecalGameResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::Unit1DecalGameResources.staticSet_instance(::Unit1DecalGameResources().jinit_Unit1DecalGameResources_0());
        }
        return ::Unit1DecalGameResources.staticGet_instance();
    }
    

    function jinit_Unit1DecalGameResources_0() {
        if (::Unit1DecalGameResources.jclinitstate[0] != 3) ::jclinit(::Unit1DecalGameResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_Unit1DecalGameResources();
        local ROOT = "/unit_decal";
        local SMALL = "_20_by_20.png";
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


