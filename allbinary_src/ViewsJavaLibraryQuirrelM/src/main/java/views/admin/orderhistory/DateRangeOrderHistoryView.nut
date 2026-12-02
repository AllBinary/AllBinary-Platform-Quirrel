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
// package views.admin.orderhistory

::DateRangeOrderHistoryView <- class(::HttpStoreComponentView) {
    static jclassname = "DateRangeOrderHistoryView";
    static jpackage = "views.admin.orderhistory";
    static jinterfaces = " ValidationComponentInterface DomNodeInterface ";
    logUtil = null;
    VIEWALLORDERS = null;
    VIEWORDERSINLASTHOUR = null;
    VIEWORDERSINLASTDAY = null;
    VIEWORDERSINLASTWEEK = null;
    VIEWORDERSINLAST30DAYS = null;
    request = null;
    shipped = null;
    partiallyShipped = null;
    processing = null;
    preprocessing = null;
    cancelled = null;
    dateType = null;
    toDate = null;
    fromDate = null;
    fromYear = null;
    fromMonth = null;
    fromDay = null;
    fromHour = null;
    toYear = null;
    toMonth = null;
    toDay = null;
    toHour = null;
    command = null;
    ON = null;
    MAXLEN = 0;

    function initFields_DateRangeOrderHistoryView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.VIEWALLORDERS = "View All";
        this.VIEWORDERSINLASTHOUR = "Last Hour";
        this.VIEWORDERSINLASTDAY = "Last Day";
        this.VIEWORDERSINLASTWEEK = "Last Week";
        this.VIEWORDERSINLAST30DAYS = "30 Days";
        ;
        this.shipped = null;
        this.partiallyShipped = null;
        this.processing = null;
        this.preprocessing = null;
        this.cancelled = null;
        this.dateType = null;
        this.toDate = null;
        this.fromDate = null;
        this.fromYear = null;
        this.fromMonth = null;
        this.fromDay = null;
        this.fromHour = null;
        this.toYear = null;
        this.toMonth = null;
        this.toDay = null;
        this.toHour = null;
        this.command = null;
        this.ON = "on";
        this.MAXLEN = 15;
    }
    

    function jinit_DateRangeOrderHistoryView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_DateRangeOrderHistoryView();
        this.request = this.getPageContext_0().getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.dateType = this.request.getParameter_1(::OrderHistoryData.staticGet_DATETYPE());
        this.preprocessing = this.request.getParameter_1(::OrderHistoryData.staticGet_PREPROCESSINGNAME());
        this.shipped = this.request.getParameter_1(::OrderHistoryData.staticGet_SHIPPEDNAME());
        this.partiallyShipped = this.request.getParameter_1(::OrderHistoryData.staticGet_PARTIALLYSHIPPEDNAME());
        this.processing = this.request.getParameter_1(::OrderHistoryData.staticGet_PROCESSINGNAME());
        this.cancelled = this.request.getParameter_1(::OrderHistoryData.staticGet_CANCELLEDNAME());
        this.fromYear = this.request.getParameter_1(::OrderHistoryData.staticGet_FROMYEAR());
        this.fromMonth = this.request.getParameter_1(::OrderHistoryData.staticGet_FROMMONTH());
        this.fromDay = this.request.getParameter_1(::OrderHistoryData.staticGet_FROMDAY());
        this.fromHour = this.request.getParameter_1(::OrderHistoryData.staticGet_FROMHOUR());
        this.toYear = this.request.getParameter_1(::OrderHistoryData.staticGet_TOYEAR());
        this.toMonth = this.request.getParameter_1(::OrderHistoryData.staticGet_TOMONTH());
        this.toDay = this.request.getParameter_1(::OrderHistoryData.staticGet_TODAY());
        this.toHour = this.request.getParameter_1(::OrderHistoryData.staticGet_TOHOUR());
        this.command = this.request.getParameter_1(::GLOBALS2.staticGet_ADMINCOMMAND());
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toXmlNode_1(document) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Attempt to View orders in (fromDate=");
                stringBuffer.append_1(this.fromDate);
                stringBuffer.append_1(",toDate=");
                stringBuffer.append_1(this.toDate);
                stringBuffer.append_1(") and status");
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "view");
            }
            local node = document.createElement_1(::OrderData.staticGet_ORDERS());
            if (((this.preprocessing != null) && (::jcall(this.preprocessing, "compareTo_1", this.ON) == 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Adding Preprocessing Orders", this, "toXmlNode");
                }
                local orderHistoryVector = ::OrderHistoryEntityFactory.getInstance_0().getOrders_3(::OrderHistoryData.staticGet_PREPROCESSING(), this.fromDate, this.toDate);
                local size = orderHistoryVector.size_0();
                for (local index = 0; (index < size); index++) {
                    local orderHistory = orderHistoryVector.get_1(index);
                    node.appendChild_1(orderHistory.toXmlNode_1(document));
                }
            }
            if (((this.shipped != null) && (::jcall(this.shipped, "compareTo_1", this.ON) == 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Adding Shipped Orders", this, "toXmlNode");
                }
                local orderHistoryVector = ::OrderHistoryEntityFactory.getInstance_0().getOrders_3(::OrderHistoryData.staticGet_SHIPPED(), this.fromDate, this.toDate);
                local size = orderHistoryVector.size_0();
                for (local index = 0; (index < size); index++) {
                    local orderHistory = orderHistoryVector.get_1(index);
                    node.appendChild_1(orderHistory.toXmlNode_1(document));
                }
            }
            if (((this.partiallyShipped != null) && (::jcall(this.partiallyShipped, "compareTo_1", this.ON) == 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Adding Partially Shipped Orders", this, "toDomNode");
                }
                local orderHistoryVector = ::OrderHistoryEntityFactory.getInstance_0().getOrders_3(::OrderHistoryData.staticGet_PARTIALLYSHIPPED(), this.fromDate, this.toDate);
                local size = orderHistoryVector.size_0();
                for (local index = 0; (index < size); index++) {
                    local orderHistory = orderHistoryVector.get_1(index);
                    node.appendChild_1(orderHistory.toXmlNode_1(document));
                }
            }
            if (((this.processing != null) && (::jcall(this.processing, "compareTo_1", this.ON) == 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Adding Processing Orders", this, "toXmlNode");
                }
                local orderHistoryVector = ::OrderHistoryEntityFactory.getInstance_0().getOrders_3(::OrderHistoryData.staticGet_PROCESSING(), this.fromDate, this.toDate);
                local size = orderHistoryVector.size_0();
                for (local index = 0; (index < size); index++) {
                    local orderHistory = orderHistoryVector.get_1(index);
                    node.appendChild_1(orderHistory.toXmlNode_1(document));
                }
            }
            if (((this.cancelled != null) && (::jcall(this.cancelled, "compareTo_1", this.ON) == 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Adding Cancelled Orders", this, "view");
                }
                local orderHistoryVector = ::OrderHistoryEntityFactory.getInstance_0().getOrders_3(::OrderHistoryData.staticGet_CANCELLED(), this.fromDate, this.toDate);
                local size = orderHistoryVector.size_0();
                for (local index = 0; (index < size); index++) {
                    local orderHistory = orderHistoryVector.get_1(index);
                    node.appendChild_1(orderHistory.toXmlNode_1(document));
                }
            }
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PREPROCESSINGNAME(), ::OrderHistoryData.staticGet_PREPROCESSING()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PROCESSINGNAME(), ::OrderHistoryData.staticGet_PROCESSING()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_CANCELLEDNAME(), ::OrderHistoryData.staticGet_CANCELLED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_PARTIALLYSHIPPEDNAME(), ::OrderHistoryData.staticGet_PARTIALLYSHIPPED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::OrderHistoryData.staticGet_SHIPPEDNAME(), ::OrderHistoryData.staticGet_SHIPPED()));
            node.appendChild_1(::ModDomHelper.createNameValueNodes_3(document, ::GLOBALS2.staticGet_VIEWNAME(), ::GLOBALS2.staticGet_VIEW()));
            return node;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isValid_0() {
        try {
            local isValid = true;
            if (((this.dateType == null) || (((::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPELONG()) != 0) && (::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPECAESAR()) != 0))))) {
                isValid = false;
            }
            if ((this.dateType != null)) {
                if ((::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPELONG()) == 0)) {
                    local calendar = ::Calendar.getInstance_0();
                    local currentTime = calendar.getTimeInMillis_0();
                    local rangeDate = ::StringUtil.getInstance_0().EMPTY_STRING;
                    if ((::jcall(this.command, "compareTo_1", this.VIEWORDERSINLASTHOUR) == 0)) {
                        local oneHour = ((60 * 60) * 1000);
                        rangeDate = ::jcall(oneHour, "toString_0");
                    } else if ((::jcall(this.command, "compareTo_1", this.VIEWORDERSINLASTDAY) == 0)) {
                        local oneDay = (((24 * 60) * 60) * 1000);
                        rangeDate = ::jcall(oneDay, "toString_0");
                    } else if ((::jcall(this.command, "compareTo_1", this.VIEWORDERSINLASTWEEK) == 0)) {
                        local oneWeek = ((((7 * 24) * 60) * 60) * 1000);
                        rangeDate = ::jcall(oneWeek, "toString_0");
                    } else if ((::jcall(this.command, "compareTo_1", this.VIEWORDERSINLAST30DAYS) == 0)) {
                        local thirtyDays = ((((30 * 24) * 60) * 60) * 1000);
                        rangeDate = ::jcall(thirtyDays, "toString_0");
                    } else if ((::jcall(this.command, "compareTo_1", this.VIEWALLORDERS) == 0)) {
                        rangeDate = ::jcall(currentTime, "toString_0");
                    }
                    local rangeDateLong = ::jcall(rangeDate, "longValue_0");
                    this.fromDate = ::jcall((currentTime - rangeDateLong), "toString_0");
                    local time = ::jnewstring(::jcall(currentTime, "toString_0"));
                    this.toDate = time;
                } else if ((::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPECAESAR()) == 0)) {
                    local calendar = ::Calendar.getInstance_0();
                    ::TimeUtil.getInstance_0().setCalendar_5(calendar, this.fromYear, this.fromMonth, this.fromDay, this.fromHour);
                    this.fromDate = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
                    ::TimeUtil.getInstance_0().setCalendar_5(calendar, this.toYear, this.toMonth, this.toDay, this.toHour);
                    this.toDate = ::jcall(calendar.getTimeInMillis_0(), "toString_0");
                }
                if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.toDate) || (::jcall(this.toDate, "length_0") > this.MAXLEN))) {
                    isValid = false;
                }
                if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.fromDate) || (::jcall(this.fromDate, "length_0") > this.MAXLEN))) {
                    isValid = false;
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Attempt to View orders in (fromDate=");
                stringBuffer.append_1(this.fromDate);
                stringBuffer.append_1(",toDate=");
                stringBuffer.append_1(this.toDate);
                stringBuffer.append_1(")");
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            }
            return isValid;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.put_4("Exception in validation", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        try {
            local result = ::StringMaker().jinit_StringMaker_0();
            if (((this.dateType == null) || (((::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPELONG()) != 0) && (::jcall(this.dateType, "compareTo_1", ::OrderHistoryData.staticGet_TYPECAESAR()) != 0))))) {
                result.append_1("DATETYPE not recognized");
            }
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.toDate) || (::jcall(this.toDate, "length_0") > this.MAXLEN))) {
                result.append_1("Invalid To Date");
            }
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", this.fromDate) || (::jcall(this.fromDate, "length_0") > this.MAXLEN))) {
                result.append_1("Invalid From Date");
            }
            return ::jcall(result, "toString_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
            } else {
                throw jcaught3;
            }
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::HttpStoreComponentView.getTransformInfoInterface_0.call(this);
    }
}


