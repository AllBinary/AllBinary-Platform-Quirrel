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
// package org.allbinary.input.motion.button

::TouchButtonFactory <- class(::JObject) {
    static jclassname = "TouchButtonFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    static jclinitstate = [0, "TouchButtonFactory"];
    LIST = null;
    list = null;
    savedList = null;
    saved = false;

    function initFields_TouchButtonFactory() {
        this.LIST = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.list = this.LIST;
        this.savedList = this.LIST;
        this.saved = false;
    }
    function staticGet_SINGLETON() {
        if (::TouchButtonFactory.jclinitstate[0] != 3) {
            ::jclinit(::TouchButtonFactory);
            if (!("TouchButtonFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["TouchButtonFactory.SINGLETON"] <- null;
                ::jstatic["TouchButtonFactory.SINGLETON"] <- ::TouchButtonFactory().jinit_TouchButtonFactory_0();
            }
        }
        return ::jstatic["TouchButtonFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::TouchButtonFactory.jclinitstate[0] != 3) ::jclinit(::TouchButtonFactory);
        ::jstatic["TouchButtonFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TouchButtonFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::TouchButtonFactory.staticGet_SINGLETON();
    }
    

    function jinit_TouchButtonFactory_0() {
        if (::TouchButtonFactory.jclinitstate[0] != 3) ::jclinit(::TouchButtonFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TouchButtonFactory();
        return this;
    }
    

    function defaultList_0() {
        this.list = this.LIST;
        this.toggle_2(false, this.LIST);
    }
    

    function toggle_2(save, list) {
        if ((list != ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0())) {
            this.savedList = list;
            if (!this.saved) {
                this.list = this.savedList;
            }
        } else {
            if (save) {
                if (!this.saved) {
                    this.saved = true;
                    this.savedList = this.list;
                    this.list = this.LIST;
                } else {
                }
            } else {
                this.list = this.savedList;
                this.saved = false;
            }
        }
    }
    

    function setList_1(list) {
        if ((list == null)) {
            throw ::Exception().jinit_Exception_1("Null List");
        }
        this.list = list;
    }
    

    function getList_0() {
        return this.list;
    }
}


