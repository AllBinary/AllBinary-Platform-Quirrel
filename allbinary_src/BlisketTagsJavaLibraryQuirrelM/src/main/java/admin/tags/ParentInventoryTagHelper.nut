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
// package admin.tags

::ParentInventoryTagHelper <- class(::JObject) {
    static jclassname = "ParentInventoryTagHelper";
    static jpackage = "admin.tags";
    static jinterfaces = " ";
    static jclinitstate = [0, "ParentInventoryTagHelper"];

    function initFields_ParentInventoryTagHelper() {
    }

    function jinit_ParentInventoryTagHelper_0() {
        if (::ParentInventoryTagHelper.jclinitstate[0] != 3) ::jclinit(::ParentInventoryTagHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ParentInventoryTagHelper();
        return this;
    }
    function staticGet_instance() {
        if (::ParentInventoryTagHelper.jclinitstate[0] != 3) {
            ::jclinit(::ParentInventoryTagHelper);
            if (!("ParentInventoryTagHelper.instance" in ::jstatic)) {
                ::jstatic["ParentInventoryTagHelper.instance"] <- null;
                ::jstatic["ParentInventoryTagHelper.instance"] <- ::ParentInventoryTagHelper().jinit_ParentInventoryTagHelper_0();
            }
        }
        return ::jstatic["ParentInventoryTagHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::ParentInventoryTagHelper.jclinitstate[0] != 3) ::jclinit(::ParentInventoryTagHelper);
        ::jstatic["ParentInventoryTagHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ParentInventoryTagHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ParentInventoryTagHelper.staticGet_instance();
    }
    

    function isValid_2(tagClass, parentTag) {
        if ((parentTag == null)) {
            throw ::Exception().jinit_Exception_1("Must have parent tag.");
        } else if (!(::jinstanceof(parentTag, "HelperTag"))) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Must have at least a ");
            stringBuffer.append_1("tags.HelperTag");
            stringBuffer.append_1(" as parent");
            stringBuffer.append_1("and not: ");
            stringBuffer.append_1(::jcall(::jgetclass(parentTag), "getName_0"));
            throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
        }
    }
}


