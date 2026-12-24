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

::GroupFactory <- class(::JObject) {
    static jclassname = "GroupFactory";
    static jpackage = "org.allbinary.game.identification";
    static jinterfaces = " ";
    static jclinitstate = [0, "GroupFactory"];
    logUtil = null;
    NULL_GROUP_ARRAY = null;
    list = null;
    index = 0;

    function initFields_GroupFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.NULL_GROUP_ARRAY = ::jnewarray(0, null);
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.index = 0;
    }

    function jinit_GroupFactory_0() {
        if (::GroupFactory.jclinitstate[0] != 3) ::jclinit(::GroupFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GroupFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GroupFactory.jclinitstate[0] != 3) {
            ::jclinit(::GroupFactory);
            if (!("GroupFactory.instance" in ::jstatic)) {
                ::jstatic["GroupFactory.instance"] <- null;
                ::jstatic["GroupFactory.instance"] <- ::GroupFactory().jinit_GroupFactory_0();
            }
        }
        return ::jstatic["GroupFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GroupFactory.jclinitstate[0] != 3) ::jclinit(::GroupFactory);
        ::jstatic["GroupFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GroupFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GroupFactory.staticGet_instance();
    }
    

    function getNextGroup_0() {
        local group = this.list.objectArray[this.index];
        this.index += (this.index != 2147483647 ? 1 : -4294967295);
        return group;
    }
    

    function getNextGroupByName_1(name) {
        local group = this.getNextGroup_0();
        group.setName_1(name);
        return group;
    }
    

    function init_2(groups, nameArray) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        local TEAM = "Team ";
        this.list.clear_0();
        this.index = 0;
        local size = this.list.size_0();
        local name = null;
        while ((size < ::jint(groups))) {
            name = stringUtil.EMPTY_STRING;
            if ((size < nameArray.len())) {
                name = nameArray[size];
            } else {
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                name = ::jcall(stringMaker.append_1(TEAM).appendint_1(size), "toString_0");
            }
            this.list.add_1(::Group().jinit_Group_2(name, ::jshort((::jint(size + 3)))));
            size += (size != 2147483647 ? 1 : -4294967295);
        }
    }
}


