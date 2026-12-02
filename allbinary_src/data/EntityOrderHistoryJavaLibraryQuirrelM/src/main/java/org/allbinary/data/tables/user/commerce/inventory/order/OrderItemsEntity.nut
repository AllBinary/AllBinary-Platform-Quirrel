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
// package org.allbinary.data.tables.user.commerce.inventory.order

::OrderItemsEntity <- class(::AbSqlBean) {
    static jclassname = "OrderItemsEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.order";
    static jinterfaces = " OrderItemsEntityInterface ";
    logUtil = null;
    basicItemData = null;
    tableName = null;

    function initFields_OrderItemsEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.tableName = "orderitems";
    }
    

    function jinit_OrderItemsEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::HistoryDbInitInfo().jinit_HistoryDbInitInfo_0());
        this.initFields_OrderItemsEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function insert_2(userName, order) {
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        try {
            local basket = order.getBasket_0();
            local items = basket.getIds_0();
            local ZERO_STRING = ::TableDataFactory.getInstance_0().ZERO_STRING;
            local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
            local inventoryEntity = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            local itemsArray = items.toArray_0();
            local itemsSize = itemsArray.len();
            for (local i = 0; (i < itemsSize); i++) {
                local item = itemsArray[i];
                local itemInterface = inventoryEntity.getItem_1(item);
                vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
                vector.add_1(::OrderItemIdGenerator().jinit_OrderItemIdGenerator_0().getNext_0());
                vector.add_1(order.getId_0());
                vector.add_1(::TableDataFactory.getInstance_0().INTEGER_MAX_VALUE_STRING);
                vector.add_1(userName);
                vector.add_1(order.getStoreName_0());
                vector.add_1(itemInterface.getId_0());
                vector.add_1(::jcall(basket.getNumberOf_1(item), "toString_0"));
                vector.add_1(itemInterface.getNewOrUsed_0());
                vector.add_1(itemInterface.getSummary_0());
                vector.add_1(itemInterface.getDistributor_0());
                vector.add_1(itemInterface.getIdUsedByDistributor_0());
                vector.add_1(itemInterface.getProducedBy_0());
                vector.add_1(itemInterface.getProductionDate_0());
                vector.add_1(itemInterface.getStartProductionDate_0());
                vector.add_1(itemInterface.getDescription_0());
                vector.add_1(itemInterface.getKeywords_0());
                vector.add_1(itemInterface.getCategory_0());
                vector.add_1(itemInterface.getType_0());
                vector.add_1(itemInterface.getSmallImage_0());
                vector.add_1(itemInterface.getMediumImage_0());
                vector.add_1(itemInterface.getLargeImage_0());
                vector.add_1(itemInterface.getWeight_0());
                vector.add_1(::jcall(itemInterface.getPrice_0(), "toString_0"));
                vector.add_1(itemInterface.getComment_0());
                vector.add_1(itemInterface.getCustoms_0());
                vector.add_1(itemInterface.getDownloads_0());
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(EMPTY_STRING);
                vector.add_1(ZERO_STRING);
                vector.add_1(ZERO_STRING);
                vector.add_1(ZERO_STRING);
                vector.add_1(ZERO_STRING);
                this.insert_1(vector);
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(("Command Success Added: " + ::jstr(items.size_0())), this, this.INSERT);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(("Command Failed: " + ::jcall(vector, "toString_0")), this, this.INSERT, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function setStatus_3(orderId, groupId, status) {
        try {
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local updateHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            whereHashMap.put_2(::OrderData.staticGet_ID(), orderId);
            whereHashMap.put_2(::ShippingMethodData.staticGet_GROUP(), groupId);
            updateHashMap.put_2(::OrderHistoryData.staticGet_STATUS(), status);
            ::AbSqlBean.updateWhere_2.call(this, whereHashMap, updateHashMap);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "setStatus", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isEverythingShipped_1(orderId) {
        try {
            local itemStatusVector = ::AbSqlBean.getColumnWhere_3.call(this, ::OrderHistoryData.staticGet_STATUS(), ::OrderData.staticGet_ID(), orderId);
            local size = itemStatusVector.size_0();
            for (local index = 0; (index < size); index++) {
                local status = itemStatusVector.get_1(index);
                if ((::jcall(status, "compareTo_1", ::OrderHistoryData.staticGet_SHIPPED()) != 0)) {
                    return false;
                }
            }
            return true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "isEverythingShipped", e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getBasketReview_1(orderId) {
        try {
            local basketReview = ::BasketReview().jinit_BasketReview_0();
            local keyValues = ::StdUtil.getInstance_0().createHashMap_0();
            keyValues.put_2(::OrderData.staticGet_ID(), orderId);
            local items = ::AbSqlBean.getRows_1.call(this, keyValues);
            local entryData = ::EntryData.getInstance_0();
            if (((items != null) && (items.size_0() > 0))) {
                local EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
                local itemsArray = items.toArray_0();
                local itemsSize = itemsArray.len();
                for (local i = 0; (i < itemsSize); i++) {
                    local itemHashMap = itemsArray[i];
                    itemHashMap.put_2(this.basicItemData.INBASKETS, EMPTY_STRING);
                    itemHashMap.put_2(entryData.ENABLE, EMPTY_STRING);
                    itemHashMap.put_2(entryData.TIMECREATED, EMPTY_STRING);
                    itemHashMap.put_2(entryData.LASTMODIFIED, EMPTY_STRING);
                    itemHashMap.put_2(this.basicItemData.GROUPS, EMPTY_STRING);
                    itemHashMap.put_2(this.basicItemData.OPTIONS, EMPTY_STRING);
                    itemHashMap.put_2(this.basicItemData.PERMISSIONS, EMPTY_STRING);
                    itemHashMap.put_2(this.basicItemData.SPECIALS, EMPTY_STRING);
                    local item = ::Item().jinit_Item_1(itemHashMap);
                    basketReview.addItem_1(item);
                }
                return basketReview;
            } else {
                return null;
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getBasketReview", e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("CREATE TABLE ");
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(" (");
        stringBuffer.append_1(entryData.ID);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::OrderData.staticGet_ID());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::ShippingMethodData.staticGet_GROUP());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::UserData.staticGet_USERNAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::StoreFrontData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.ID);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.NUMBER);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.NEWORUSED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.SUMMARY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DISTRIBUTOR);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRODUCEDBY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRODUCTIONDATE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.STARTPRODUCTIONDATE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DESCRIPTION);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.KEYWORDS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.CATEGORY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.TYPE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.SMALLIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.MEDIUMIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.LARGEIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.WEIGHT);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRICE);
        stringBuffer.append_1(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_1(this.basicItemData.COMMENT);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.CUSTOMS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DOWNLOADS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::ShippingMethodData.staticGet_COST());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_TAX());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_NAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_STREET());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_CITY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_STATE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_CODE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingAddressData.staticGet_COUNTRY());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::ShippingMethodData.staticGet_NAME());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(entryData.SPECIAL);
        stringBuffer.append_1(" VARCHAR(255) ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_STATUS());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_CANCELINFO());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_CANCELTYPE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_SHIPPEDDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_ORDERDATE());
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::OrderHistoryData.staticGet_TRANSDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1(::OrderHistoryData.staticGet_CANCELDATE());
        stringBuffer.append_1(" BIGINT(19) UNSIGNED ,");
        stringBuffer.append_1("PRIMARY KEY(");
        stringBuffer.append_1(entryData.ID);
        stringBuffer.append_1(") )");
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
}


