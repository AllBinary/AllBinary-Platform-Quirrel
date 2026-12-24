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
// package org.allbinary.game.identification

::BasicGroupFactory <- class(::JObject) {
    static jclassname = "BasicGroupFactory";
    static jpackage = "org.allbinary.game.identification";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGroupFactory"];
    NAME = null;
    NO_SUCH_GROUP = null;
    GOOD = null;
    ENEMY = null;
    ENEMY_ON_LEVEL = null;
    NONE = null;
    GOOD_ARRAY = null;
    ENEMY_ARRAY = null;
    ENEMY_ON_LEVEL_ARRAY = null;
    NONE_ARRAY = null;

    function initFields_BasicGroupFactory() {
        this.NAME = "GROUP_NAME";
        this.NO_SUCH_GROUP = "No Such Group: ";
        this.GOOD = ::Group().jinit_Group_2("Good Guys", ::jshort(0));
        this.ENEMY = ::Group().jinit_Group_2("Bad Guys", ::jshort(1));
        this.ENEMY_ON_LEVEL = ::Group().jinit_Group_2("Bad Guys on Level", ::jshort(2));
        this.NONE = ::Group().jinit_Group_2("Not On A Team", ::jshort(3));
        this.GOOD_ARRAY = [this.GOOD];
        this.ENEMY_ARRAY = [this.ENEMY];
        this.ENEMY_ON_LEVEL_ARRAY = [this.ENEMY, this.ENEMY_ON_LEVEL];
        this.NONE_ARRAY = [this.NONE];
    }

    function jinit_BasicGroupFactory_0() {
        if (::BasicGroupFactory.jclinitstate[0] != 3) ::jclinit(::BasicGroupFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGroupFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BasicGroupFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicGroupFactory);
            if (!("BasicGroupFactory.instance" in ::jstatic)) {
                ::jstatic["BasicGroupFactory.instance"] <- null;
                ::jstatic["BasicGroupFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["BasicGroupFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicGroupFactory.jclinitstate[0] != 3) ::jclinit(::BasicGroupFactory);
        ::jstatic["BasicGroupFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGroupFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::BasicGroupFactory.jclinitstate[0] != 3) ::jclinit(::BasicGroupFactory);
        if ((::BasicGroupFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::BasicGroupFactory.staticSet_instance(::BasicGroupFactory().jinit_BasicGroupFactory_0());
        }
        return ::BasicGroupFactory.staticGet_instance();
    }
}


