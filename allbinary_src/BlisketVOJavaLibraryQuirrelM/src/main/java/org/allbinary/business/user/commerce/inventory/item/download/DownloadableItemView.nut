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
// package org.allbinary.business.user.commerce.inventory.item.download

::DownloadableItemView <- class(::JObject) {
    static jclassname = "DownloadableItemView";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.download";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    downloadableItem = null;

    function initFields_DownloadableItemView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_DownloadableItemView_1(downloadableItem) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadableItemView();
        this.downloadableItem = downloadableItem;
        return this;
    }
    

    function toXmlNode_1(document) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF_3(this.commonStrings.START, this, "toXmlNode");
        }
        local hashMap = this.downloadableItem.toHashMap_0();
        local totalTime = ::jcall(this.downloadableItem.getValidTime_0(), "longValue_0");
        local calendar = ::Calendar.getInstance_0();
        local year = calendar.get_1(::Calendar.staticGet_YEAR());
        local month = calendar.get_1(::Calendar.staticGet_MONTH());
        local day = calendar.get_1(::Calendar.staticGet_DAY_OF_MONTH());
        local hour = calendar.get_1(::Calendar.staticGet_HOUR());
        local minute = calendar.get_1(::Calendar.staticGet_MINUTE());
        local second = calendar.get_1(::Calendar.staticGet_SECOND());
        calendar.setTimeInMillis_1((calendar.getTimeInMillis_0() + totalTime));
        local yearDelta = calendar.get_1(::Calendar.staticGet_YEAR());
        local monthDelta = calendar.get_1(::Calendar.staticGet_MONTH());
        local dayDelta = calendar.get_1(::Calendar.staticGet_DAY_OF_MONTH());
        local hourDelta = calendar.get_1(::Calendar.staticGet_HOUR());
        local minuteDelta = calendar.get_1(::Calendar.staticGet_MINUTE());
        local secondDelta = calendar.get_1(::Calendar.staticGet_SECOND());
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_YEARS(), ::Integer.valueOf_1(::jint(yearDelta - year)));
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_MONTHS(), ::Integer.valueOf_1(::jint(monthDelta - month)));
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_DAYS(), ::Integer.valueOf_1(::jint(dayDelta - day)));
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_HOURS(), ::Integer.valueOf_1(::jint(hourDelta - hour)));
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_MINUTES(), ::Integer.valueOf_1(::jint(minuteDelta - minute)));
        hashMap.put_2(::DownloadItemData.staticGet_VALID_TIME_SECONDS(), ::Integer.valueOf_1(::jint(secondDelta - second)));
        local keySet = hashMap.keySet_0();
        local node = document.createElement_1(::DownloadItemData.staticGet_NAME());
        local stringUtil = ::StringUtil.getInstance_0();
        local nameArray = keySet.toArray_0();
        local size = nameArray.len();
        for (local index = 0; (index < size); index++) {
            local name = nameArray[index];
            local value = hashMap.get_1(name);
            value = stringUtil.getNonNull_1(value);
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, name, value));
        }
        return node;
    }
    

    function toXmlDoc_0() {
        return null;
    }
    

    function view_0() {
        return null;
    }
}


