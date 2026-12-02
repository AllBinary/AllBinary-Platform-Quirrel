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
// package org.allbinary.business.user.quoterequest

::QuoteRequest <- class(::JObject) {
    static jclassname = "QuoteRequest";
    static jpackage = "org.allbinary.business.user.quoterequest";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    id = null;
    userName = null;
    projectInfo = null;
    userComments = null;
    budget = null;
    timeFrame = null;
    comments = null;

    function initFields_QuoteRequest() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.userName = null;
        this.projectInfo = null;
        this.userComments = null;
        this.budget = null;
        this.timeFrame = null;
        this.comments = null;
    }
    

    function jinit_QuoteRequest_2(userName, request) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteRequest();
        local quoteRequestData = ::QuoteRequestData.getInstance_0();
        this.id = ::QuoteRequestIdGenerator().jinit_QuoteRequestIdGenerator_0().getNext_0();
        this.setUserName_1(userName);
        this.setProjectInfo_1(request.getParameter_1(quoteRequestData.PROJECT_INFO));
        this.setUserComments_1(request.getParameter_1(quoteRequestData.CUSTOMER_COMMENTS));
        this.setBudget_1(request.getParameter_1(quoteRequestData.BUDGET));
        this.setTimeFrame_1(request.getParameter_1(quoteRequestData.TIMEFRAME));
        this.setComments_1(request.getParameter_1(quoteRequestData.COMMENTS));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
            this.logUtil.putF_3(("Created with: " + ::jstr(this.toHashMap_0())), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function jinit_QuoteRequest_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteRequest();
        local quoteRequestData = ::QuoteRequestData.getInstance_0();
        this.id = hashMap.get_1(quoteRequestData.ID);
        this.setUserName_1(hashMap.get_1(::UserData.staticGet_USERNAME()));
        this.setProjectInfo_1(hashMap.get_1(quoteRequestData.PROJECT_INFO));
        this.setUserComments_1(hashMap.get_1(quoteRequestData.CUSTOMER_COMMENTS));
        this.setBudget_1(hashMap.get_1(quoteRequestData.BUDGET));
        this.setTimeFrame_1(hashMap.get_1(quoteRequestData.TIMEFRAME));
        this.setComments_1(hashMap.get_1(quoteRequestData.COMMENTS));
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
            this.logUtil.putF_3(("Created with: " + ::jstr(this.toHashMap_0())), this, this.commonStrings.CONSTRUCTOR);
        }
        return this;
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if ((((this.userName == null) || (::jcall(this.userName, "length_0") < 4)) || (::jcall(this.userName, "length_0") > 250))) {
                valid = false;
            }
            if ((((this.projectInfo == null) || (::jcall(this.projectInfo, "length_0") < 0)) || (::jcall(this.projectInfo, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                valid = false;
            }
            if ((((this.userComments == null) || (::jcall(this.userComments, "length_0") < 0)) || (::jcall(this.userComments, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                valid = false;
            }
            if ((((this.budget == null) || (::jcall(this.budget, "length_0") < 0)) || (::jcall(this.budget, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                valid = false;
            }
            if ((((this.timeFrame == null) || (::jcall(this.timeFrame, "length_0") < 0)) || (::jcall(this.timeFrame, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                valid = false;
            }
            if ((((this.comments == null) || (::jcall(this.comments, "length_0") < 0)) || (::jcall(this.comments, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                valid = false;
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((((this.userName == null) || (::jcall(this.userName, "length_0") < 4)) || (::jcall(this.userName, "length_0") > 250))) {
                stringBuffer.append_1("Please enter a User Name with more than 4 characters.<br>");
            }
            if ((((this.projectInfo == null) || (::jcall(this.projectInfo, "length_0") < 0)) || (::jcall(this.projectInfo, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Please enter Project Info with less than " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " characters.<br>"));
            }
            if ((((this.userComments == null) || (::jcall(this.userComments, "length_0") < 0)) || (::jcall(this.userComments, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Please enter User Comments with less than " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " characters.<br>"));
            }
            if ((((this.budget == null) || (::jcall(this.budget, "length_0") < 0)) || (::jcall(this.budget, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Please enter Budget with less than " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " characters.<br>"));
            }
            if ((((this.timeFrame == null) || (::jcall(this.timeFrame, "length_0") < 0)) || (::jcall(this.timeFrame, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Please enter time frame with less than " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " characters.<br>"));
            }
            if ((((this.comments == null) || (::jcall(this.comments, "length_0") < 0)) || (::jcall(this.comments, "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Please enter comments with less than " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " characters.<br>"));
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toVector_0() {
        local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
        values.add_1(this.id);
        values.add_1(this.userName);
        values.add_1(this.projectInfo);
        values.add_1(this.userComments);
        values.add_1(this.budget);
        values.add_1(this.timeFrame);
        values.add_1(this.comments);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.add_1(time);
        values.add_1(time);
        return values;
    }
    

    function toHashMap_0() {
        local quoteRequestData = ::QuoteRequestData.getInstance_0();
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        values.put_2(::UserData.staticGet_USERNAME(), this.userName);
        values.put_2(quoteRequestData.PROJECT_INFO, this.projectInfo);
        values.put_2(quoteRequestData.CUSTOMER_COMMENTS, this.userComments);
        values.put_2(quoteRequestData.BUDGET, this.budget);
        values.put_2(quoteRequestData.TIMEFRAME, this.timeFrame);
        values.put_2(quoteRequestData.COMMENTS, this.comments);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return values;
    }
    

    function setUserName_1(value) {
        this.userName = value;
    }
    

    function setProjectInfo_1(value) {
        this.projectInfo = value;
    }
    

    function setUserComments_1(value) {
        this.userComments = value;
    }
    

    function setBudget_1(value) {
        this.budget = value;
    }
    

    function setTimeFrame_1(value) {
        this.timeFrame = value;
    }
    

    function setComments_1(value) {
        this.comments = value;
        local stringUtil = ::StringUtil.getInstance_0();
        if ((this.comments == null)) {
            this.comments = stringUtil.EMPTY_STRING;
        }
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function getProjectInfo_0() {
        return this.projectInfo;
    }
    

    function getUserComments_0() {
        return this.userComments;
    }
    

    function getBudget_0() {
        return this.budget;
    }
    

    function getTimeFrame_0() {
        return this.timeFrame;
    }
    

    function getComments_0() {
        return this.comments;
    }
}


