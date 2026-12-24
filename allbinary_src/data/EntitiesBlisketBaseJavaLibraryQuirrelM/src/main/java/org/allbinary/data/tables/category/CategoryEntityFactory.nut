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
// package org.allbinary.data.tables.category

::CategoryEntityFactory <- class(::JObject) {
    static jclassname = "CategoryEntityFactory";
    static jpackage = "org.allbinary.data.tables.category";
    static jinterfaces = " ";
    static jclinitstate = [0, "CategoryEntityFactory"];
    logUtil = null;

    function initFields_CategoryEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::CategoryEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::CategoryEntityFactory);
            if (!("CategoryEntityFactory.instance" in ::jstatic)) {
                ::jstatic["CategoryEntityFactory.instance"] <- null;
                ::jstatic["CategoryEntityFactory.instance"] <- ::CategoryEntityFactory().jinit_CategoryEntityFactory_0();
            }
        }
        return ::jstatic["CategoryEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CategoryEntityFactory.jclinitstate[0] != 3) ::jclinit(::CategoryEntityFactory);
        ::jstatic["CategoryEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CategoryEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CategoryEntityFactory.staticGet_instance();
    }
    

    function jinit_CategoryEntityFactory_0() {
        if (::CategoryEntityFactory.jclinitstate[0] != 3) ::jclinit(::CategoryEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryEntityFactory();
        return this;
    }
    

    function getCategoryEntityInstance_0() {
        try {
            return ::CategoryEntity().jinit_CategoryEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getCategoryEntityInstance()", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


