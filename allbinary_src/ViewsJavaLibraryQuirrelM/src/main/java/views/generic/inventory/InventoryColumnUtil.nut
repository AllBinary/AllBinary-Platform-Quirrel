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
// package views.generic.inventory

::InventoryColumnUtil <- class(::JObject) {
    static jclassname = "InventoryColumnUtil";
    static jpackage = "views.generic.inventory";
    static jinterfaces = " ";
    static jclinitstate = [0, "InventoryColumnUtil"];
    logUtil = null;
    basicItemData = null;

    function initFields_InventoryColumnUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
    }

    function jinit_InventoryColumnUtil_0() {
        if (::InventoryColumnUtil.jclinitstate[0] != 3) ::jclinit(::InventoryColumnUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryColumnUtil();
        return this;
    }
    function staticGet_instance() {
        if (::InventoryColumnUtil.jclinitstate[0] != 3) {
            ::jclinit(::InventoryColumnUtil);
            if (!("InventoryColumnUtil.instance" in ::jstatic)) {
                ::jstatic["InventoryColumnUtil.instance"] <- null;
                ::jstatic["InventoryColumnUtil.instance"] <- ::InventoryColumnUtil().jinit_InventoryColumnUtil_0();
            }
        }
        return ::jstatic["InventoryColumnUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::InventoryColumnUtil.jclinitstate[0] != 3) ::jclinit(::InventoryColumnUtil);
        ::jstatic["InventoryColumnUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InventoryColumnUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InventoryColumnUtil.staticGet_instance();
    }
    

    function getColumnWhereLike_3(inventoryEntity, category, column) {
        this.logUtil.putF_3(("Start Category: " + category), this, "getKeywords");
        local keywords = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local vectorOfHashMaps = inventoryEntity.getAllRows_0();
        local size = vectorOfHashMaps.size_0();
        for (local index = 0; (index < size); index++) {
            local hashMap = vectorOfHashMaps.get_1(index);
            local categoryName = hashMap.get_1(this.basicItemData.CATEGORY);
            if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", categoryName) && ::jcall(categoryName, "startsWith_1", category))) {
                keywords.add_1(hashMap.get_1(column));
            }
        }
        return keywords;
    }
}


