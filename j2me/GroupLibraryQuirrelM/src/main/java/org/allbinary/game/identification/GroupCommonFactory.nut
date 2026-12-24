/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::GroupCommonFactory <- class(::JObject) {
    static jclassname = "GroupCommonFactory";
    static jpackage = "org.allbinary.game.identification";
    static jinterfaces = " ";
    static jclinitstate = [0, "GroupCommonFactory"];
    ID = null;
    GROUP_NAME_LABEL = null;
    ID_LABEL = null;
    ADDING_LABEL = null;
    TO_LABEL = null;

    function initFields_GroupCommonFactory() {
        this.ID = ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(10);
        this.GROUP_NAME_LABEL = "Group Name: ";
        this.ID_LABEL = " Id: ";
        this.ADDING_LABEL = "Adding: ";
        this.TO_LABEL = " to: ";
    }

    function jinit_GroupCommonFactory_0() {
        if (::GroupCommonFactory.jclinitstate[0] != 3) ::jclinit(::GroupCommonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GroupCommonFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GroupCommonFactory.jclinitstate[0] != 3) {
            ::jclinit(::GroupCommonFactory);
            if (!("GroupCommonFactory.instance" in ::jstatic)) {
                ::jstatic["GroupCommonFactory.instance"] <- null;
                ::jstatic["GroupCommonFactory.instance"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GroupCommonFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GroupCommonFactory.jclinitstate[0] != 3) ::jclinit(::GroupCommonFactory);
        ::jstatic["GroupCommonFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GroupCommonFactory, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GroupCommonFactory.jclinitstate[0] != 3) ::jclinit(::GroupCommonFactory);
        if ((::GroupCommonFactory.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GroupCommonFactory.staticSet_instance(::GroupCommonFactory().jinit_GroupCommonFactory_0());
        }
        return ::GroupCommonFactory.staticGet_instance();
    }
}


