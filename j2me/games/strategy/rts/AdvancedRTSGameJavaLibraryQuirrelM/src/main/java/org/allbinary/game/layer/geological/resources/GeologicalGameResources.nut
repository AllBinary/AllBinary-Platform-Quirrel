/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

::GeologicalGameResources <- class(::BasicGameResources) {
    static jclassname = "GeologicalGameResources";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeologicalGameResources"];

    function initFields_GeologicalGameResources() {
    }
    function staticGet_instance() {
        if (::GeologicalGameResources.jclinitstate[0] != 3) {
            ::jclinit(::GeologicalGameResources);
            if (!("GeologicalGameResources.instance" in ::jstatic)) {
                ::jstatic["GeologicalGameResources.instance"] <- null;
                ::jstatic["GeologicalGameResources.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GeologicalGameResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GeologicalGameResources.jclinitstate[0] != 3) ::jclinit(::GeologicalGameResources);
        ::jstatic["GeologicalGameResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeologicalGameResources, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GeologicalGameResources.jclinitstate[0] != 3) ::jclinit(::GeologicalGameResources);
        if ((::GeologicalGameResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GeologicalGameResources.staticSet_instance(::GeologicalGameResources().jinit_GeologicalGameResources_0());
        }
        return ::GeologicalGameResources.staticGet_instance();
    }
    

    function jinit_GeologicalGameResources_0() {
        if (::GeologicalGameResources.jclinitstate[0] != 3) ::jclinit(::GeologicalGameResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_GeologicalGameResources();
        local ROOT = "/resource";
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


