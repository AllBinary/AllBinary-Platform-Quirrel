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

::BasicItem <- class(::JObject) {
    static jclassname = "BasicItem";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ItemInterface ";
    logUtil = null;
    commonStrings = null;
    basicItemData = null;
    itemId = null;
    number = null;
    inBaskets = null;
    weight = null;
    enabled = null;
    newOrUsed = null;
    summary = null;
    distributor = null;
    idUsedByDistributor = null;
    producedBy = null;
    productionDate = null;
    startProductionDate = null;
    description = null;
    keywords = null;
    category = null;
    type_ = null;
    smallImage = null;
    mediumImage = null;
    largeImage = null;
    price = null;
    comment = null;
    customs = null;
    downloads = null;
    groups = null;
    options = null;
    permissions = null;
    specials = null;
    downloadable = false;
    timeEntered = null;
    lastModified = null;

    function initFields_BasicItem() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.downloads = null;
        ;
        ;
        ;
        ;
        this.downloadable = false;
        ;
        ;
    }
    

    function jinit_BasicItem_1(itemHashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicItem();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "Constructor(HashMap)");
        }
        this.itemId = itemHashMap.get_1(this.basicItemData.ID);
        this.number = itemHashMap.get_1(this.basicItemData.NUMBER);
        this.inBaskets = itemHashMap.get_1(this.basicItemData.INBASKETS);
        this.weight = itemHashMap.get_1(this.basicItemData.WEIGHT);
        this.enabled = itemHashMap.get_1(::EntryData.getInstance_0().ENABLE);
        this.newOrUsed = itemHashMap.get_1(this.basicItemData.NEWORUSED);
        this.summary = itemHashMap.get_1(this.basicItemData.SUMMARY);
        this.distributor = itemHashMap.get_1(this.basicItemData.DISTRIBUTOR);
        this.idUsedByDistributor = itemHashMap.get_1(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        this.producedBy = itemHashMap.get_1(this.basicItemData.PRODUCEDBY);
        this.productionDate = itemHashMap.get_1(this.basicItemData.PRODUCTIONDATE);
        this.startProductionDate = itemHashMap.get_1(this.basicItemData.STARTPRODUCTIONDATE);
        this.description = itemHashMap.get_1(this.basicItemData.DESCRIPTION);
        this.keywords = itemHashMap.get_1(this.basicItemData.KEYWORDS);
        this.category = itemHashMap.get_1(this.basicItemData.CATEGORY);
        this.type_ = itemHashMap.get_1(this.basicItemData.TYPE);
        this.smallImage = itemHashMap.get_1(this.basicItemData.SMALLIMAGE);
        this.mediumImage = itemHashMap.get_1(this.basicItemData.MEDIUMIMAGE);
        this.largeImage = itemHashMap.get_1(this.basicItemData.LARGEIMAGE);
        this.timeEntered = itemHashMap.get_1(::EntryData.getInstance_0().TIMECREATED);
        this.lastModified = itemHashMap.get_1(::EntryData.getInstance_0().LASTMODIFIED);
        this.price = ::Money().jinit_Money_1(itemHashMap.get_1(this.basicItemData.PRICE));
        this.comment = itemHashMap.get_1(this.basicItemData.COMMENT);
        this.customs = itemHashMap.get_1(this.basicItemData.CUSTOMS);
        this.setDownloads_1(itemHashMap.get_1(this.basicItemData.DOWNLOADS));
        this.groups = itemHashMap.get_1(this.basicItemData.GROUPS);
        this.options = itemHashMap.get_1(this.basicItemData.OPTIONS);
        this.permissions = itemHashMap.get_1(this.basicItemData.PERMISSIONS);
        this.specials = itemHashMap.get_1(this.basicItemData.SPECIALS);
        return this;
    }
    

    function jinit_BasicItem_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicItem();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        local EMPTY = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.itemId = ::ProductIdGenerator().jinit_ProductIdGenerator_0().getNext_0();
        this.number = ::CommonPhoneStrings.getInstance_0().ZERO;
        this.inBaskets = EMPTY;
        this.weight = EMPTY;
        this.enabled = EMPTY;
        this.newOrUsed = EMPTY;
        this.summary = EMPTY;
        this.distributor = EMPTY;
        this.idUsedByDistributor = EMPTY;
        this.producedBy = EMPTY;
        this.productionDate = EMPTY;
        this.startProductionDate = EMPTY;
        this.description = EMPTY;
        this.keywords = EMPTY;
        this.category = EMPTY;
        this.type_ = EMPTY;
        this.smallImage = EMPTY;
        this.mediumImage = EMPTY;
        this.largeImage = EMPTY;
        this.timeEntered = EMPTY;
        this.lastModified = EMPTY;
        this.price = ::Money().jinit_Money_0();
        this.comment = EMPTY;
        this.customs = EMPTY;
        this.setDownloads_1(EMPTY);
        this.groups = EMPTY;
        this.options = EMPTY;
        this.permissions = EMPTY;
        this.specials = EMPTY;
        return this;
    }
    

    function setId_1(itemId) {
        this.itemId = itemId;
    }
    

    function setNumber_1(number) {
        this.number = number;
    }
    

    function setInBaskets_1(value) {
        this.inBaskets = value;
    }
    

    function setWeight_1(value) {
        this.weight = value;
    }
    

    function setNewOrUsed_1(value) {
        this.newOrUsed = value;
    }
    

    function setSummary_1(value) {
        this.summary = value;
    }
    

    function setDistributor_1(value) {
        this.distributor = value;
    }
    

    function setIdUsedByDistributor_1(value) {
        this.idUsedByDistributor = value;
    }
    

    function setProducedBy_1(value) {
        this.producedBy = value;
    }
    

    function setProductionDate_1(value) {
        this.productionDate = value;
    }
    

    function setStartProductionDate_1(value) {
        this.startProductionDate = value;
    }
    

    function setDescription_1(value) {
        this.description = value;
    }
    

    function setKeywords_1(value) {
        this.keywords = value;
    }
    

    function setCategory_1(value) {
        this.category = value;
    }
    

    function setType_1(value) {
        this.type_ = value;
    }
    

    function setSmallImage_1(value) {
        this.smallImage = value;
    }
    

    function setMediumImage_1(value) {
        this.mediumImage = value;
    }
    

    function setLargeImage_1(value) {
        this.largeImage = value;
    }
    

    function setTimeEntered_1(value) {
        this.timeEntered = value;
    }
    

    function setLastModified_1(value) {
        this.lastModified = value;
    }
    

    function setPrice_1(value) {
        this.price = value;
    }
    

    function setComment_1(value) {
        this.comment = value;
    }
    

    function setCustoms_1(value) {
        this.customs = value;
    }
    

    function setDownloads_1(value) {
        this.downloads = value;
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.downloads)) {
            local downloadInteger = ::Integer.valueOf_1(this.downloads);
            if ((::jcall(downloadInteger, "intValue_0") != 0)) {
                this.setDownloadable_1(true);
            }
        }
    }
    

    function setGroups_1(value) {
        this.groups = value;
    }
    

    function setOptions_1(value) {
        this.options = value;
    }
    

    function setPermissions_1(value) {
        this.permissions = value;
    }
    

    function setSpecials_1(value) {
        this.specials = value;
    }
    

    function setEnabled_1(value) {
        this.enabled = value;
    }
    

    function getId_0() {
        return this.itemId;
    }
    

    function getNumber_0() {
        return this.number;
    }
    

    function getInBaskets_0() {
        return this.inBaskets;
    }
    

    function getWeight_0() {
        return this.weight;
    }
    

    function getNewOrUsed_0() {
        return this.newOrUsed;
    }
    

    function getSummary_0() {
        return this.summary;
    }
    

    function getDistributor_0() {
        return this.distributor;
    }
    

    function getIdUsedByDistributor_0() {
        return this.idUsedByDistributor;
    }
    

    function getProducedBy_0() {
        return this.producedBy;
    }
    

    function getProductionDate_0() {
        return this.productionDate;
    }
    

    function getStartProductionDate_0() {
        return this.startProductionDate;
    }
    

    function getDescription_0() {
        return this.description;
    }
    

    function getKeywords_0() {
        return this.keywords;
    }
    

    function getCategory_0() {
        return this.category;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function getSmallImage_0() {
        return this.smallImage;
    }
    

    function getMediumImage_0() {
        return this.mediumImage;
    }
    

    function getLargeImage_0() {
        return this.largeImage;
    }
    

    function getTimeEntered_0() {
        return this.timeEntered;
    }
    

    function getLastModified_0() {
        return this.lastModified;
    }
    

    function getPrice_0() {
        return this.price;
    }
    

    function getComment_0() {
        return this.comment;
    }
    

    function getCustoms_0() {
        return this.customs;
    }
    

    function getDownloads_0() {
        return this.downloads;
    }
    

    function getGroups_0() {
        return this.groups;
    }
    

    function getOptions_0() {
        return this.options;
    }
    

    function getPermissions_0() {
        return this.permissions;
    }
    

    function getSpecials_0() {
        return this.specials;
    }
    

    function setDownloadable_1(downloadable) {
        this.downloadable = downloadable;
    }
    

    function isDownloadable_0() {
        return this.downloadable;
    }
    

    function getEnabled_0() {
        return this.enabled;
    }
    

    function getTotal_0() {
        local itemTotal = ::Money().jinit_Money_1(this.price);
        itemTotal.multiply_1(::jcall(this.number, "intValue_0"));
        return itemTotal;
    }
    

    function toHashMap_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "toHashMap");
        }
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(this.basicItemData.ID, this.itemId);
        hashMap.put_2(this.basicItemData.NUMBER, this.number);
        hashMap.put_2(this.basicItemData.INBASKETS, this.inBaskets);
        hashMap.put_2(this.basicItemData.WEIGHT, this.weight);
        hashMap.put_2(::EntryData.getInstance_0().ENABLE, this.enabled);
        hashMap.put_2(this.basicItemData.NEWORUSED, this.newOrUsed);
        hashMap.put_2(this.basicItemData.SUMMARY, this.summary);
        hashMap.put_2(this.basicItemData.DISTRIBUTOR, this.distributor);
        hashMap.put_2(this.basicItemData.IDUSEDBYDISTRIBUTOR, this.idUsedByDistributor);
        hashMap.put_2(this.basicItemData.PRODUCEDBY, this.producedBy);
        hashMap.put_2(this.basicItemData.PRODUCTIONDATE, this.productionDate);
        hashMap.put_2(this.basicItemData.STARTPRODUCTIONDATE, this.startProductionDate);
        hashMap.put_2(this.basicItemData.DESCRIPTION, this.description);
        hashMap.put_2(this.basicItemData.KEYWORDS, this.keywords);
        hashMap.put_2(this.basicItemData.CATEGORY, this.category);
        hashMap.put_2(this.basicItemData.TYPE, this.type_);
        hashMap.put_2(this.basicItemData.SMALLIMAGE, this.smallImage);
        hashMap.put_2(this.basicItemData.MEDIUMIMAGE, this.mediumImage);
        hashMap.put_2(this.basicItemData.LARGEIMAGE, this.largeImage);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
        hashMap.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        hashMap.put_2(this.basicItemData.PRICE, ::jcall(this.price, "toString_0"));
        hashMap.put_2(this.basicItemData.COMMENT, this.comment);
        hashMap.put_2(this.basicItemData.CUSTOMS, this.customs);
        hashMap.put_2(this.basicItemData.DOWNLOADS, this.getDownloads_0());
        hashMap.put_2(this.basicItemData.GROUPS, this.groups);
        hashMap.put_2(this.basicItemData.OPTIONS, this.options);
        hashMap.put_2(this.basicItemData.PERMISSIONS, this.permissions);
        hashMap.put_2(this.basicItemData.SPECIALS, this.specials);
        return hashMap;
    }
    

    function toVector_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "toVector");
        }
        local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
        values.add_1(this.itemId);
        values.add_1(this.number);
        values.add_1(this.inBaskets);
        values.add_1(this.weight);
        values.add_1(this.enabled);
        values.add_1(this.newOrUsed);
        values.add_1(this.summary);
        values.add_1(this.distributor);
        values.add_1(this.idUsedByDistributor);
        values.add_1(this.producedBy);
        values.add_1(this.productionDate);
        values.add_1(this.startProductionDate);
        values.add_1(this.description);
        values.add_1(this.keywords);
        values.add_1(this.category);
        values.add_1(this.type_);
        values.add_1(this.getSmallImage_0());
        values.add_1(this.getMediumImage_0());
        values.add_1(this.getLargeImage_0());
        local calendar = ::Calendar.getInstance_0();
        local time = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
        values.add_1(time);
        values.add_1(time);
        values.add_1(::jcall(this.price, "toString_0"));
        values.add_1(this.comment);
        values.add_1(this.customs);
        values.add_1(this.getDownloads_0());
        values.add_1(this.groups);
        values.add_1(this.options);
        values.add_1(this.permissions);
        values.add_1(this.specials);
        return values;
    }
    

    function getKey_0() {
        return this.getId_0();
    }
}


