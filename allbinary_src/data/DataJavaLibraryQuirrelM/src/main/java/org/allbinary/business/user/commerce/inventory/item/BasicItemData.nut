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
// package org.allbinary.business.user.commerce.inventory.item

::BasicItemData <- class(::JObject) {
    static jclassname = "BasicItemData";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicItemData"];
    ITEM = null;
    TOTAL = null;
    ID = null;
    NUMBER = null;
    INBASKETS = null;
    WEIGHT = null;
    NEWORUSED = null;
    SUMMARY = null;
    DISTRIBUTOR = null;
    IDUSEDBYDISTRIBUTOR = null;
    PRODUCEDBY = null;
    PRODUCTIONDATE = null;
    STARTPRODUCTIONDATE = null;
    DESCRIPTION = null;
    KEYWORDS = null;
    CATEGORY = null;
    TYPE = null;
    IMAGE = null;
    SMALLIMAGE = null;
    MEDIUMIMAGE = null;
    LARGEIMAGE = null;
    PRICE = null;
    COMMENT = null;
    CUSTOMS = null;
    DOWNLOADS = null;
    GROUPS = null;
    OPTIONS = null;
    PERMISSIONS = null;
    SPECIALS = null;

    function initFields_BasicItemData() {
        this.ITEM = "BASICITEM";
        this.TOTAL = "BASICITEM_TOTAL";
        this.ID = "BASICITEM_ID";
        this.NUMBER = "BASICITEM_NUMBER";
        this.INBASKETS = "BASICITEM_IN_BASKETS";
        this.WEIGHT = "BASICITEM_WEIGHT";
        this.NEWORUSED = "BASICITEM_NEW_OR_USED";
        this.SUMMARY = "BASICITEM_SUMMARY";
        this.DISTRIBUTOR = "BASICITEM_DISTRIBUTOR";
        this.IDUSEDBYDISTRIBUTOR = "BASICITEM_IDUSEDBYDISTRIBUTOR";
        this.PRODUCEDBY = "BASICITEM_PRODUCEDBY";
        this.PRODUCTIONDATE = "BASICITEM_PRODUCTIONDATE";
        this.STARTPRODUCTIONDATE = "BASICITEM_STARTPRODUCTIONDATE";
        this.DESCRIPTION = "BASICITEM_DESCRIPTION";
        this.KEYWORDS = "BASICITEM_KEYWORDS";
        this.CATEGORY = "BASICITEM_CATEGORY";
        this.TYPE = "BASICITEM_TYPE";
        this.IMAGE = "BASICITEM_IMG";
        this.SMALLIMAGE = "BASICITEM_SMALL_IMG";
        this.MEDIUMIMAGE = "BASICITEM_MEDIUM_IMG";
        this.LARGEIMAGE = "BASICITEM_LARGE_IMG";
        this.PRICE = "BASICITEM_PRICE";
        this.COMMENT = "BASICITEM_COMMENT";
        this.CUSTOMS = "BASICITEM_CUSTOMS";
        this.DOWNLOADS = "BASICITEM_DOWNLOADS";
        this.GROUPS = "BASICITEM_GROUPS";
        this.OPTIONS = "BASICITEM_OPTIONS";
        this.PERMISSIONS = "BASICITEM_PERMISSIONS";
        this.SPECIALS = "BASICITEM_SPECIALS";
    }

    function jinit_BasicItemData_0() {
        if (::BasicItemData.jclinitstate[0] != 3) ::jclinit(::BasicItemData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicItemData();
        return this;
    }
    function staticGet_instance() {
        if (::BasicItemData.jclinitstate[0] != 3) {
            ::jclinit(::BasicItemData);
            if (!("BasicItemData.instance" in ::jstatic)) {
                ::jstatic["BasicItemData.instance"] <- null;
                ::jstatic["BasicItemData.instance"] <- ::BasicItemData().jinit_BasicItemData_0();
            }
        }
        return ::jstatic["BasicItemData.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicItemData.jclinitstate[0] != 3) ::jclinit(::BasicItemData);
        ::jstatic["BasicItemData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicItemData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicItemData.staticGet_instance();
    }
}


