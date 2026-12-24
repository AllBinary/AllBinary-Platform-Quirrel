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

::UnitGameResources <- class(::BasicGameResources) {
    static jclassname = "UnitGameResources";
    static jpackage = "org.allbinary.game.layer.unit";
    static jinterfaces = " ";
    static jclinitstate = [0, "UnitGameResources"];
    NAME = null;
    RESOURCE_ICON_ANIMATION = null;
    RESOURCE_ICON_BUILD = null;
    RESOURCE_ICON = null;
    ICON_SIZE = null;

    function initFields_UnitGameResources() {
        this.NAME = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON_ANIMATION = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON_BUILD = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.ICON_SIZE = "_64_by_64.png";
    }
    function staticGet_ICON() {
        if (!("UnitGameResources.ICON" in ::jstatic)) ::jstatic["UnitGameResources.ICON"] <- "_icon";
        return ::jstatic["UnitGameResources.ICON"];
    }
    function staticSet_ICON(value) {
        if (::UnitGameResources.jclinitstate[0] != 3) ::jclinit(::UnitGameResources);
        ::jstatic["UnitGameResources.ICON"] <- value;
        return value;
    };
    function staticGet_BUILD() {
        if (!("UnitGameResources.BUILD" in ::jstatic)) ::jstatic["UnitGameResources.BUILD"] <- "_build";
        return ::jstatic["UnitGameResources.BUILD"];
    }
    function staticSet_BUILD(value) {
        if (::UnitGameResources.jclinitstate[0] != 3) ::jclinit(::UnitGameResources);
        ::jstatic["UnitGameResources.BUILD"] <- value;
        return value;
    };
    function staticGet_DESTROY() {
        if (!("UnitGameResources.DESTROY" in ::jstatic)) ::jstatic["UnitGameResources.DESTROY"] <- "_destroy";
        return ::jstatic["UnitGameResources.DESTROY"];
    }
    function staticSet_DESTROY(value) {
        if (::UnitGameResources.jclinitstate[0] != 3) ::jclinit(::UnitGameResources);
        ::jstatic["UnitGameResources.DESTROY"] <- value;
        return value;
    };
    function staticGet_ICON_BUILD() {
        if (::UnitGameResources.jclinitstate[0] != 3) {
            ::jclinit(::UnitGameResources);
            if (!("UnitGameResources.ICON_BUILD" in ::jstatic)) {
                ::jstatic["UnitGameResources.ICON_BUILD"] <- null;
                ::jstatic["UnitGameResources.ICON_BUILD"] <- ("_icon" + ::UnitGameResources.staticGet_BUILD());
            }
        }
        return ::jstatic["UnitGameResources.ICON_BUILD"];
    }
    function staticSet_ICON_BUILD(value) {
        if (::UnitGameResources.jclinitstate[0] != 3) ::jclinit(::UnitGameResources);
        ::jstatic["UnitGameResources.ICON_BUILD"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UnitGameResources, ["ICON", "BUILD", "DESTROY", "ICON_BUILD"]);
    }
    

    function jinit_UnitGameResources_0() {
        if (::UnitGameResources.jclinitstate[0] != 3) ::jclinit(::UnitGameResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_UnitGameResources();
        return this;
    }
    

    function append_2(ROOT, sizeString) {
        ::BasicGameResources.append_2.call(this, ROOT, sizeString);
        local string = ::jcall(::GameGraphicsResourceUtil.getInstance_0(), "getName_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::UnitGameResources.staticGet_DESTROY());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(sizeString);
        this.RESOURCE_DESTROY = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(::UnitGameResources.staticGet_ICON());
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        this.RESOURCE_ICON_ANIMATION = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::UnitGameResources.staticGet_ICON());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(this.ICON_SIZE);
        this.RESOURCE_ICON = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::UnitGameResources.staticGet_ICON_BUILD());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
    }
    

    function getString_0() {
        if (::AndroidUtil.isAndroid_0()) {
            return ::GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(::GraphicsFeatureFactory.getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return ::BasicGameResources.getString_0.call(this);
        }
    }
}


