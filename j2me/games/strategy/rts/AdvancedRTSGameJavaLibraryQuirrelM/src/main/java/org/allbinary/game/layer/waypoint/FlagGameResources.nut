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
// package org.allbinary.game.layer.waypoint

::FlagGameResources <- class(::BasicGameResources) {
    static jclassname = "FlagGameResources";
    static jpackage = "org.allbinary.game.layer.waypoint";
    static jinterfaces = " ";
    static jclinitstate = [0, "FlagGameResources"];
    NAME = null;
    RESOURCE_ICON_ANIMATION = null;
    RESOURCE_ICON_BUILD = null;
    RESOURCE_ICON = null;
    ICON_SIZE = null;

    function initFields_FlagGameResources() {
        this.NAME = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON_ANIMATION = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON_BUILD = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_ICON = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.ICON_SIZE = "_64_by_64.png";
    }
    function staticGet_ICON() {
        if (!("FlagGameResources.ICON" in ::jstatic)) ::jstatic["FlagGameResources.ICON"] <- "_icon";
        return ::jstatic["FlagGameResources.ICON"];
    }
    function staticSet_ICON(value) {
        if (::FlagGameResources.jclinitstate[0] != 3) ::jclinit(::FlagGameResources);
        ::jstatic["FlagGameResources.ICON"] <- value;
        return value;
    };
    function staticGet_BUILD() {
        if (!("FlagGameResources.BUILD" in ::jstatic)) ::jstatic["FlagGameResources.BUILD"] <- "_build";
        return ::jstatic["FlagGameResources.BUILD"];
    }
    function staticSet_BUILD(value) {
        if (::FlagGameResources.jclinitstate[0] != 3) ::jclinit(::FlagGameResources);
        ::jstatic["FlagGameResources.BUILD"] <- value;
        return value;
    };
    function staticGet_DESTROY() {
        if (!("FlagGameResources.DESTROY" in ::jstatic)) ::jstatic["FlagGameResources.DESTROY"] <- "_destroy";
        return ::jstatic["FlagGameResources.DESTROY"];
    }
    function staticSet_DESTROY(value) {
        if (::FlagGameResources.jclinitstate[0] != 3) ::jclinit(::FlagGameResources);
        ::jstatic["FlagGameResources.DESTROY"] <- value;
        return value;
    };
    function staticGet_ICON_BUILD() {
        if (::FlagGameResources.jclinitstate[0] != 3) {
            ::jclinit(::FlagGameResources);
            if (!("FlagGameResources.ICON_BUILD" in ::jstatic)) {
                ::jstatic["FlagGameResources.ICON_BUILD"] <- null;
                ::jstatic["FlagGameResources.ICON_BUILD"] <- ("_icon" + ::FlagGameResources.staticGet_BUILD());
            }
        }
        return ::jstatic["FlagGameResources.ICON_BUILD"];
    }
    function staticSet_ICON_BUILD(value) {
        if (::FlagGameResources.jclinitstate[0] != 3) ::jclinit(::FlagGameResources);
        ::jstatic["FlagGameResources.ICON_BUILD"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FlagGameResources, ["ICON", "BUILD", "DESTROY", "ICON_BUILD"]);
    }
    

    function jinit_FlagGameResources_0() {
        if (::FlagGameResources.jclinitstate[0] != 3) ::jclinit(::FlagGameResources);
        ::BasicGameResources.jinit_BasicGameResources_0.call(this);
        this.initFields_FlagGameResources();
        return this;
    }
    

    function append_2(ROOT, sizeString) {
        ::BasicGameResources.append_2.call(this, ROOT, sizeString);
        local string = ::jcall(::GameGraphicsResourceUtil.getInstance_0(), "getName_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::FlagGameResources.staticGet_DESTROY());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(sizeString);
        this.RESOURCE_DESTROY = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(::FlagGameResources.staticGet_ICON());
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        this.RESOURCE_ICON_ANIMATION = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::FlagGameResources.staticGet_ICON());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(this.ICON_SIZE);
        this.RESOURCE_ICON = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(::FlagGameResources.staticGet_ICON_BUILD());
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
    }
}


