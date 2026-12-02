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
// package org.allbinary.globals

::GLOBALS2 <- class(::JObject) {
    static jclassname = "GLOBALS2";
    static jpackage = "org.allbinary.globals";
    static jinterfaces = " ";

    function initFields_GLOBALS2() {
    }

    function jinit_GLOBALS2_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GLOBALS2();
        return this;
    }
    function staticGet_GETCURRENTLOCATION() {
        if (!("GLOBALS2.GETCURRENTLOCATION" in ::jstatic)) {
            ::jstatic["GLOBALS2.GETCURRENTLOCATION"] <- null;
            ::jstatic["GLOBALS2.GETCURRENTLOCATION"] <- "Get Current Location";
        }
        return ::jstatic["GLOBALS2.GETCURRENTLOCATION"];
    }
    function staticSet_GETCURRENTLOCATION(value) {
        ::jstatic["GLOBALS2.GETCURRENTLOCATION"] <- value;
        return value;
    };
    function staticGet_GETCURRENTHOMELOCATION() {
        if (!("GLOBALS2.GETCURRENTHOMELOCATION" in ::jstatic)) {
            ::jstatic["GLOBALS2.GETCURRENTHOMELOCATION"] <- null;
            ::jstatic["GLOBALS2.GETCURRENTHOMELOCATION"] <- "Get Current Home Location";
        }
        return ::jstatic["GLOBALS2.GETCURRENTHOMELOCATION"];
    }
    function staticSet_GETCURRENTHOMELOCATION(value) {
        ::jstatic["GLOBALS2.GETCURRENTHOMELOCATION"] <- value;
        return value;
    };
    function staticGet_GENERATEALLSTORES() {
        if (!("GLOBALS2.GENERATEALLSTORES" in ::jstatic)) {
            ::jstatic["GLOBALS2.GENERATEALLSTORES"] <- null;
            ::jstatic["GLOBALS2.GENERATEALLSTORES"] <- "Generate All Stores";
        }
        return ::jstatic["GLOBALS2.GENERATEALLSTORES"];
    }
    function staticSet_GENERATEALLSTORES(value) {
        ::jstatic["GLOBALS2.GENERATEALLSTORES"] <- value;
        return value;
    };
    function staticGet_LICENSEAGREEMENT() {
        if (!("GLOBALS2.LICENSEAGREEMENT" in ::jstatic)) {
            ::jstatic["GLOBALS2.LICENSEAGREEMENT"] <- null;
            ::jstatic["GLOBALS2.LICENSEAGREEMENT"] <- "License Agreement";
        }
        return ::jstatic["GLOBALS2.LICENSEAGREEMENT"];
    }
    function staticSet_LICENSEAGREEMENT(value) {
        ::jstatic["GLOBALS2.LICENSEAGREEMENT"] <- value;
        return value;
    };
    function staticGet_CREATEDATABASES() {
        if (!("GLOBALS2.CREATEDATABASES" in ::jstatic)) {
            ::jstatic["GLOBALS2.CREATEDATABASES"] <- null;
            ::jstatic["GLOBALS2.CREATEDATABASES"] <- "Create Databases";
        }
        return ::jstatic["GLOBALS2.CREATEDATABASES"];
    }
    function staticSet_CREATEDATABASES(value) {
        ::jstatic["GLOBALS2.CREATEDATABASES"] <- value;
        return value;
    };
    function staticGet_VIEWNAME() {
        if (!("GLOBALS2.VIEWNAME" in ::jstatic)) {
            ::jstatic["GLOBALS2.VIEWNAME"] <- null;
            ::jstatic["GLOBALS2.VIEWNAME"] <- "VIEW_NAME";
        }
        return ::jstatic["GLOBALS2.VIEWNAME"];
    }
    function staticSet_VIEWNAME(value) {
        ::jstatic["GLOBALS2.VIEWNAME"] <- value;
        return value;
    };
    function staticGet_SETSHIPPINGTYPE() {
        if (!("GLOBALS2.SETSHIPPINGTYPE" in ::jstatic)) {
            ::jstatic["GLOBALS2.SETSHIPPINGTYPE"] <- null;
            ::jstatic["GLOBALS2.SETSHIPPINGTYPE"] <- "Set Shipping Type";
        }
        return ::jstatic["GLOBALS2.SETSHIPPINGTYPE"];
    }
    function staticSet_SETSHIPPINGTYPE(value) {
        ::jstatic["GLOBALS2.SETSHIPPINGTYPE"] <- value;
        return value;
    };
    function staticGet_VIEWSUMMARY() {
        if (!("GLOBALS2.VIEWSUMMARY" in ::jstatic)) {
            ::jstatic["GLOBALS2.VIEWSUMMARY"] <- null;
            ::jstatic["GLOBALS2.VIEWSUMMARY"] <- "View Summary";
        }
        return ::jstatic["GLOBALS2.VIEWSUMMARY"];
    }
    function staticSet_VIEWSUMMARY(value) {
        ::jstatic["GLOBALS2.VIEWSUMMARY"] <- value;
        return value;
    };
    function staticGet_SET() {
        if (!("GLOBALS2.SET" in ::jstatic)) {
            ::jstatic["GLOBALS2.SET"] <- null;
            ::jstatic["GLOBALS2.SET"] <- "Set";
        }
        return ::jstatic["GLOBALS2.SET"];
    }
    function staticSet_SET(value) {
        ::jstatic["GLOBALS2.SET"] <- value;
        return value;
    };
    function staticGet_SELECT() {
        if (!("GLOBALS2.SELECT" in ::jstatic)) {
            ::jstatic["GLOBALS2.SELECT"] <- null;
            ::jstatic["GLOBALS2.SELECT"] <- "Select";
        }
        return ::jstatic["GLOBALS2.SELECT"];
    }
    function staticSet_SELECT(value) {
        ::jstatic["GLOBALS2.SELECT"] <- value;
        return value;
    };
    function staticGet_SELECTNEW() {
        if (!("GLOBALS2.SELECTNEW" in ::jstatic)) {
            ::jstatic["GLOBALS2.SELECTNEW"] <- null;
            ::jstatic["GLOBALS2.SELECTNEW"] <- "Select New";
        }
        return ::jstatic["GLOBALS2.SELECTNEW"];
    }
    function staticSet_SELECTNEW(value) {
        ::jstatic["GLOBALS2.SELECTNEW"] <- value;
        return value;
    };
    function staticGet_SELECTEXISTING() {
        if (!("GLOBALS2.SELECTEXISTING" in ::jstatic)) {
            ::jstatic["GLOBALS2.SELECTEXISTING"] <- null;
            ::jstatic["GLOBALS2.SELECTEXISTING"] <- "Select Existing";
        }
        return ::jstatic["GLOBALS2.SELECTEXISTING"];
    }
    function staticSet_SELECTEXISTING(value) {
        ::jstatic["GLOBALS2.SELECTEXISTING"] <- value;
        return value;
    };
    function staticGet_PROCESS() {
        if (!("GLOBALS2.PROCESS" in ::jstatic)) {
            ::jstatic["GLOBALS2.PROCESS"] <- null;
            ::jstatic["GLOBALS2.PROCESS"] <- "Process";
        }
        return ::jstatic["GLOBALS2.PROCESS"];
    }
    function staticSet_PROCESS(value) {
        ::jstatic["GLOBALS2.PROCESS"] <- value;
        return value;
    };
    function staticGet_LOGINSUCCESS() {
        if (!("GLOBALS2.LOGINSUCCESS" in ::jstatic)) {
            ::jstatic["GLOBALS2.LOGINSUCCESS"] <- null;
            ::jstatic["GLOBALS2.LOGINSUCCESS"] <- "Login Successful";
        }
        return ::jstatic["GLOBALS2.LOGINSUCCESS"];
    }
    function staticSet_LOGINSUCCESS(value) {
        ::jstatic["GLOBALS2.LOGINSUCCESS"] <- value;
        return value;
    };
    function staticGet_LOGINFAILED() {
        if (!("GLOBALS2.LOGINFAILED" in ::jstatic)) {
            ::jstatic["GLOBALS2.LOGINFAILED"] <- null;
            ::jstatic["GLOBALS2.LOGINFAILED"] <- "Login Failed";
        }
        return ::jstatic["GLOBALS2.LOGINFAILED"];
    }
    function staticSet_LOGINFAILED(value) {
        ::jstatic["GLOBALS2.LOGINFAILED"] <- value;
        return value;
    };
    function staticGet_NONE() {
        if (!("GLOBALS2.NONE" in ::jstatic)) {
            ::jstatic["GLOBALS2.NONE"] <- null;
            ::jstatic["GLOBALS2.NONE"] <- "None";
        }
        return ::jstatic["GLOBALS2.NONE"];
    }
    function staticSet_NONE(value) {
        ::jstatic["GLOBALS2.NONE"] <- value;
        return value;
    };
    function staticGet_TOP() {
        if (!("GLOBALS2.TOP" in ::jstatic)) {
            ::jstatic["GLOBALS2.TOP"] <- null;
            ::jstatic["GLOBALS2.TOP"] <- "Top";
        }
        return ::jstatic["GLOBALS2.TOP"];
    }
    function staticSet_TOP(value) {
        ::jstatic["GLOBALS2.TOP"] <- value;
        return value;
    };
    function staticGet_LEFT() {
        if (!("GLOBALS2.LEFT" in ::jstatic)) {
            ::jstatic["GLOBALS2.LEFT"] <- null;
            ::jstatic["GLOBALS2.LEFT"] <- "Left";
        }
        return ::jstatic["GLOBALS2.LEFT"];
    }
    function staticSet_LEFT(value) {
        ::jstatic["GLOBALS2.LEFT"] <- value;
        return value;
    };
    function staticGet_RIGHT() {
        if (!("GLOBALS2.RIGHT" in ::jstatic)) {
            ::jstatic["GLOBALS2.RIGHT"] <- null;
            ::jstatic["GLOBALS2.RIGHT"] <- "Right";
        }
        return ::jstatic["GLOBALS2.RIGHT"];
    }
    function staticSet_RIGHT(value) {
        ::jstatic["GLOBALS2.RIGHT"] <- value;
        return value;
    };
    function staticGet_BACK() {
        if (!("GLOBALS2.BACK" in ::jstatic)) {
            ::jstatic["GLOBALS2.BACK"] <- null;
            ::jstatic["GLOBALS2.BACK"] <- "Back";
        }
        return ::jstatic["GLOBALS2.BACK"];
    }
    function staticSet_BACK(value) {
        ::jstatic["GLOBALS2.BACK"] <- value;
        return value;
    };
    function staticGet_BOTTOM() {
        if (!("GLOBALS2.BOTTOM" in ::jstatic)) {
            ::jstatic["GLOBALS2.BOTTOM"] <- null;
            ::jstatic["GLOBALS2.BOTTOM"] <- "Bottom";
        }
        return ::jstatic["GLOBALS2.BOTTOM"];
    }
    function staticSet_BOTTOM(value) {
        ::jstatic["GLOBALS2.BOTTOM"] <- value;
        return value;
    };
    function staticGet_FRONT() {
        if (!("GLOBALS2.FRONT" in ::jstatic)) {
            ::jstatic["GLOBALS2.FRONT"] <- null;
            ::jstatic["GLOBALS2.FRONT"] <- "Front";
        }
        return ::jstatic["GLOBALS2.FRONT"];
    }
    function staticSet_FRONT(value) {
        ::jstatic["GLOBALS2.FRONT"] <- value;
        return value;
    };
    function staticGet_AUTHORIZE() {
        if (!("GLOBALS2.AUTHORIZE" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZE"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZE"] <- "Authorize";
        }
        return ::jstatic["GLOBALS2.AUTHORIZE"];
    }
    function staticSet_AUTHORIZE(value) {
        ::jstatic["GLOBALS2.AUTHORIZE"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEANDEVALBODY() {
        if (!("GLOBALS2.AUTHORIZEANDEVALBODY" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODY"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODY"] <- "Authorize AND EVAL BODY";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODY"];
    }
    function staticSet_AUTHORIZEANDEVALBODY(value) {
        ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODY"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEANDEVALBODYONERROR() {
        if (!("GLOBALS2.AUTHORIZEANDEVALBODYONERROR" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODYONERROR"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODYONERROR"] <- "Authorize AND EVAL BODY On Error";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODYONERROR"];
    }
    function staticSet_AUTHORIZEANDEVALBODYONERROR(value) {
        ::jstatic["GLOBALS2.AUTHORIZEANDEVALBODYONERROR"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEORDEREVALBODYONERROR() {
        if (!("GLOBALS2.AUTHORIZEORDEREVALBODYONERROR" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEORDEREVALBODYONERROR"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEORDEREVALBODYONERROR"] <- "Authorize Order Eval On Error";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEORDEREVALBODYONERROR"];
    }
    function staticSet_AUTHORIZEORDEREVALBODYONERROR(value) {
        ::jstatic["GLOBALS2.AUTHORIZEORDEREVALBODYONERROR"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEFORMEVALBODYONERROR() {
        if (!("GLOBALS2.AUTHORIZEFORMEVALBODYONERROR" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEFORMEVALBODYONERROR"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEFORMEVALBODYONERROR"] <- "Authorize Form Eval On Error";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEFORMEVALBODYONERROR"];
    }
    function staticSet_AUTHORIZEFORMEVALBODYONERROR(value) {
        ::jstatic["GLOBALS2.AUTHORIZEFORMEVALBODYONERROR"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEORDERANDSKIPBODY() {
        if (!("GLOBALS2.AUTHORIZEORDERANDSKIPBODY" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEORDERANDSKIPBODY"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEORDERANDSKIPBODY"] <- "Authorize Order Skip";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEORDERANDSKIPBODY"];
    }
    function staticSet_AUTHORIZEORDERANDSKIPBODY(value) {
        ::jstatic["GLOBALS2.AUTHORIZEORDERANDSKIPBODY"] <- value;
        return value;
    };
    function staticGet_AUTHORIZEORDERANDEVALBODY() {
        if (!("GLOBALS2.AUTHORIZEORDERANDEVALBODY" in ::jstatic)) {
            ::jstatic["GLOBALS2.AUTHORIZEORDERANDEVALBODY"] <- null;
            ::jstatic["GLOBALS2.AUTHORIZEORDERANDEVALBODY"] <- "Authorize Order Eval";
        }
        return ::jstatic["GLOBALS2.AUTHORIZEORDERANDEVALBODY"];
    }
    function staticSet_AUTHORIZEORDERANDEVALBODY(value) {
        ::jstatic["GLOBALS2.AUTHORIZEORDERANDEVALBODY"] <- value;
        return value;
    };
    function staticGet_EDITPRICING() {
        if (!("GLOBALS2.EDITPRICING" in ::jstatic)) {
            ::jstatic["GLOBALS2.EDITPRICING"] <- null;
            ::jstatic["GLOBALS2.EDITPRICING"] <- "Edit Pricing";
        }
        return ::jstatic["GLOBALS2.EDITPRICING"];
    }
    function staticSet_EDITPRICING(value) {
        ::jstatic["GLOBALS2.EDITPRICING"] <- value;
        return value;
    };
    function staticGet_UPDATEPRICING() {
        if (!("GLOBALS2.UPDATEPRICING" in ::jstatic)) {
            ::jstatic["GLOBALS2.UPDATEPRICING"] <- null;
            ::jstatic["GLOBALS2.UPDATEPRICING"] <- "Update Pricing";
        }
        return ::jstatic["GLOBALS2.UPDATEPRICING"];
    }
    function staticSet_UPDATEPRICING(value) {
        ::jstatic["GLOBALS2.UPDATEPRICING"] <- value;
        return value;
    };
    function staticGet_SETPAYMENTMETHOD() {
        if (!("GLOBALS2.SETPAYMENTMETHOD" in ::jstatic)) {
            ::jstatic["GLOBALS2.SETPAYMENTMETHOD"] <- null;
            ::jstatic["GLOBALS2.SETPAYMENTMETHOD"] <- "Set Payment Method";
        }
        return ::jstatic["GLOBALS2.SETPAYMENTMETHOD"];
    }
    function staticSet_SETPAYMENTMETHOD(value) {
        ::jstatic["GLOBALS2.SETPAYMENTMETHOD"] <- value;
        return value;
    };
    function staticGet_BACKUP() {
        if (!("GLOBALS2.BACKUP" in ::jstatic)) {
            ::jstatic["GLOBALS2.BACKUP"] <- null;
            ::jstatic["GLOBALS2.BACKUP"] <- "Backup";
        }
        return ::jstatic["GLOBALS2.BACKUP"];
    }
    function staticSet_BACKUP(value) {
        ::jstatic["GLOBALS2.BACKUP"] <- value;
        return value;
    };
    function staticGet_RESTORE() {
        if (!("GLOBALS2.RESTORE" in ::jstatic)) {
            ::jstatic["GLOBALS2.RESTORE"] <- null;
            ::jstatic["GLOBALS2.RESTORE"] <- "Restore";
        }
        return ::jstatic["GLOBALS2.RESTORE"];
    }
    function staticSet_RESTORE(value) {
        ::jstatic["GLOBALS2.RESTORE"] <- value;
        return value;
    };
    function staticGet_SUMMARY() {
        if (!("GLOBALS2.SUMMARY" in ::jstatic)) {
            ::jstatic["GLOBALS2.SUMMARY"] <- null;
            ::jstatic["GLOBALS2.SUMMARY"] <- "Summary";
        }
        return ::jstatic["GLOBALS2.SUMMARY"];
    }
    function staticSet_SUMMARY(value) {
        ::jstatic["GLOBALS2.SUMMARY"] <- value;
        return value;
    };
    function staticGet_DESCRIPTION() {
        if (!("GLOBALS2.DESCRIPTION" in ::jstatic)) {
            ::jstatic["GLOBALS2.DESCRIPTION"] <- null;
            ::jstatic["GLOBALS2.DESCRIPTION"] <- "Description";
        }
        return ::jstatic["GLOBALS2.DESCRIPTION"];
    }
    function staticSet_DESCRIPTION(value) {
        ::jstatic["GLOBALS2.DESCRIPTION"] <- value;
        return value;
    };
    function staticGet_IMG() {
        if (!("GLOBALS2.IMG" in ::jstatic)) {
            ::jstatic["GLOBALS2.IMG"] <- null;
            ::jstatic["GLOBALS2.IMG"] <- "img";
        }
        return ::jstatic["GLOBALS2.IMG"];
    }
    function staticSet_IMG(value) {
        ::jstatic["GLOBALS2.IMG"] <- value;
        return value;
    };
    function staticGet_HREF() {
        if (!("GLOBALS2.HREF" in ::jstatic)) {
            ::jstatic["GLOBALS2.HREF"] <- null;
            ::jstatic["GLOBALS2.HREF"] <- "href";
        }
        return ::jstatic["GLOBALS2.HREF"];
    }
    function staticSet_HREF(value) {
        ::jstatic["GLOBALS2.HREF"] <- value;
        return value;
    };
    function staticGet_KEYWORD() {
        if (!("GLOBALS2.KEYWORD" in ::jstatic)) {
            ::jstatic["GLOBALS2.KEYWORD"] <- null;
            ::jstatic["GLOBALS2.KEYWORD"] <- "keyword";
        }
        return ::jstatic["GLOBALS2.KEYWORD"];
    }
    function staticSet_KEYWORD(value) {
        ::jstatic["GLOBALS2.KEYWORD"] <- value;
        return value;
    };
    function staticGet_TYPE() {
        if (!("GLOBALS2.TYPE" in ::jstatic)) {
            ::jstatic["GLOBALS2.TYPE"] <- null;
            ::jstatic["GLOBALS2.TYPE"] <- "TYPE";
        }
        return ::jstatic["GLOBALS2.TYPE"];
    }
    function staticSet_TYPE(value) {
        ::jstatic["GLOBALS2.TYPE"] <- value;
        return value;
    };
    function staticGet_DATA() {
        if (!("GLOBALS2.DATA" in ::jstatic)) {
            ::jstatic["GLOBALS2.DATA"] <- null;
            ::jstatic["GLOBALS2.DATA"] <- "DATA";
        }
        return ::jstatic["GLOBALS2.DATA"];
    }
    function staticSet_DATA(value) {
        ::jstatic["GLOBALS2.DATA"] <- value;
        return value;
    };
    function staticGet_NUM() {
        if (!("GLOBALS2.NUM" in ::jstatic)) {
            ::jstatic["GLOBALS2.NUM"] <- null;
            ::jstatic["GLOBALS2.NUM"] <- "NUM";
        }
        return ::jstatic["GLOBALS2.NUM"];
    }
    function staticSet_NUM(value) {
        ::jstatic["GLOBALS2.NUM"] <- value;
        return value;
    };
    function staticGet_PRICE() {
        if (!("GLOBALS2.PRICE" in ::jstatic)) {
            ::jstatic["GLOBALS2.PRICE"] <- null;
            ::jstatic["GLOBALS2.PRICE"] <- "PRICE";
        }
        return ::jstatic["GLOBALS2.PRICE"];
    }
    function staticSet_PRICE(value) {
        ::jstatic["GLOBALS2.PRICE"] <- value;
        return value;
    };
    function staticGet_REGISTER() {
        if (!("GLOBALS2.REGISTER" in ::jstatic)) {
            ::jstatic["GLOBALS2.REGISTER"] <- null;
            ::jstatic["GLOBALS2.REGISTER"] <- "Register";
        }
        return ::jstatic["GLOBALS2.REGISTER"];
    }
    function staticSet_REGISTER(value) {
        ::jstatic["GLOBALS2.REGISTER"] <- value;
        return value;
    };
    function staticGet_CHECKOUT() {
        if (!("GLOBALS2.CHECKOUT" in ::jstatic)) {
            ::jstatic["GLOBALS2.CHECKOUT"] <- null;
            ::jstatic["GLOBALS2.CHECKOUT"] <- "Checkout";
        }
        return ::jstatic["GLOBALS2.CHECKOUT"];
    }
    function staticSet_CHECKOUT(value) {
        ::jstatic["GLOBALS2.CHECKOUT"] <- value;
        return value;
    };
    function staticGet_ADMINCOMMAND() {
        if (!("GLOBALS2.ADMINCOMMAND" in ::jstatic)) {
            ::jstatic["GLOBALS2.ADMINCOMMAND"] <- null;
            ::jstatic["GLOBALS2.ADMINCOMMAND"] <- "AdminCommand";
        }
        return ::jstatic["GLOBALS2.ADMINCOMMAND"];
    }
    function staticSet_ADMINCOMMAND(value) {
        ::jstatic["GLOBALS2.ADMINCOMMAND"] <- value;
        return value;
    };
    function staticGet_PROCESSBODYIFNOTAUTHENTICATED() {
        if (!("GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED" in ::jstatic)) {
            ::jstatic["GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED"] <- null;
            ::jstatic["GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED"] <- "Not Authenticated";
        }
        return ::jstatic["GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED"];
    }
    function staticSet_PROCESSBODYIFNOTAUTHENTICATED(value) {
        ::jstatic["GLOBALS2.PROCESSBODYIFNOTAUTHENTICATED"] <- value;
        return value;
    };
    function staticGet_PROCESSBODYIFAUTHENTICATED() {
        if (!("GLOBALS2.PROCESSBODYIFAUTHENTICATED" in ::jstatic)) {
            ::jstatic["GLOBALS2.PROCESSBODYIFAUTHENTICATED"] <- null;
            ::jstatic["GLOBALS2.PROCESSBODYIFAUTHENTICATED"] <- "Authenticated";
        }
        return ::jstatic["GLOBALS2.PROCESSBODYIFAUTHENTICATED"];
    }
    function staticSet_PROCESSBODYIFAUTHENTICATED(value) {
        ::jstatic["GLOBALS2.PROCESSBODYIFAUTHENTICATED"] <- value;
        return value;
    };
    function staticGet_PROCESSTRANSACTION() {
        if (!("GLOBALS2.PROCESSTRANSACTION" in ::jstatic)) {
            ::jstatic["GLOBALS2.PROCESSTRANSACTION"] <- null;
            ::jstatic["GLOBALS2.PROCESSTRANSACTION"] <- "Process Transaction";
        }
        return ::jstatic["GLOBALS2.PROCESSTRANSACTION"];
    }
    function staticSet_PROCESSTRANSACTION(value) {
        ::jstatic["GLOBALS2.PROCESSTRANSACTION"] <- value;
        return value;
    };
    function staticGet_NEWPASSWORD() {
        if (!("GLOBALS2.NEWPASSWORD" in ::jstatic)) {
            ::jstatic["GLOBALS2.NEWPASSWORD"] <- null;
            ::jstatic["GLOBALS2.NEWPASSWORD"] <- "New Password";
        }
        return ::jstatic["GLOBALS2.NEWPASSWORD"];
    }
    function staticSet_NEWPASSWORD(value) {
        ::jstatic["GLOBALS2.NEWPASSWORD"] <- value;
        return value;
    };
    function staticGet_CHANGEPASSWORD() {
        if (!("GLOBALS2.CHANGEPASSWORD" in ::jstatic)) {
            ::jstatic["GLOBALS2.CHANGEPASSWORD"] <- null;
            ::jstatic["GLOBALS2.CHANGEPASSWORD"] <- "Change Password";
        }
        return ::jstatic["GLOBALS2.CHANGEPASSWORD"];
    }
    function staticSet_CHANGEPASSWORD(value) {
        ::jstatic["GLOBALS2.CHANGEPASSWORD"] <- value;
        return value;
    };
    function staticGet_JDBCDRIVER() {
        if (!("GLOBALS2.JDBCDRIVER" in ::jstatic)) {
            ::jstatic["GLOBALS2.JDBCDRIVER"] <- null;
            ::jstatic["GLOBALS2.JDBCDRIVER"] <- "Jdbc Driver";
        }
        return ::jstatic["GLOBALS2.JDBCDRIVER"];
    }
    function staticSet_JDBCDRIVER(value) {
        ::jstatic["GLOBALS2.JDBCDRIVER"] <- value;
        return value;
    };
    function staticGet_WEBAPPPATH() {
        if (!("GLOBALS2.WEBAPPPATH" in ::jstatic)) {
            ::jstatic["GLOBALS2.WEBAPPPATH"] <- null;
            ::jstatic["GLOBALS2.WEBAPPPATH"] <- "Webapp Path";
        }
        return ::jstatic["GLOBALS2.WEBAPPPATH"];
    }
    function staticSet_WEBAPPPATH(value) {
        ::jstatic["GLOBALS2.WEBAPPPATH"] <- value;
        return value;
    };
    function staticGet_AMOUNTVALUE() {
        if (!("GLOBALS2.AMOUNTVALUE" in ::jstatic)) {
            ::jstatic["GLOBALS2.AMOUNTVALUE"] <- null;
            ::jstatic["GLOBALS2.AMOUNTVALUE"] <- "Amount Value";
        }
        return ::jstatic["GLOBALS2.AMOUNTVALUE"];
    }
    function staticSet_AMOUNTVALUE(value) {
        ::jstatic["GLOBALS2.AMOUNTVALUE"] <- value;
        return value;
    };
    function staticGet_GETORDERIDFROMSESSION() {
        if (!("GLOBALS2.GETORDERIDFROMSESSION" in ::jstatic)) {
            ::jstatic["GLOBALS2.GETORDERIDFROMSESSION"] <- null;
            ::jstatic["GLOBALS2.GETORDERIDFROMSESSION"] <- "Get Order Id From Session";
        }
        return ::jstatic["GLOBALS2.GETORDERIDFROMSESSION"];
    }
    function staticSet_GETORDERIDFROMSESSION(value) {
        ::jstatic["GLOBALS2.GETORDERIDFROMSESSION"] <- value;
        return value;
    };
    function staticGet_SETUPPAYMENTMETHODS() {
        if (!("GLOBALS2.SETUPPAYMENTMETHODS" in ::jstatic)) {
            ::jstatic["GLOBALS2.SETUPPAYMENTMETHODS"] <- null;
            ::jstatic["GLOBALS2.SETUPPAYMENTMETHODS"] <- "Setup Payment Methods";
        }
        return ::jstatic["GLOBALS2.SETUPPAYMENTMETHODS"];
    }
    function staticSet_SETUPPAYMENTMETHODS(value) {
        ::jstatic["GLOBALS2.SETUPPAYMENTMETHODS"] <- value;
        return value;
    };
    function staticGet_CANCELSTOREFRONT() {
        if (!("GLOBALS2.CANCELSTOREFRONT" in ::jstatic)) {
            ::jstatic["GLOBALS2.CANCELSTOREFRONT"] <- null;
            ::jstatic["GLOBALS2.CANCELSTOREFRONT"] <- "Cancel Store Front";
        }
        return ::jstatic["GLOBALS2.CANCELSTOREFRONT"];
    }
    function staticSet_CANCELSTOREFRONT(value) {
        ::jstatic["GLOBALS2.CANCELSTOREFRONT"] <- value;
        return value;
    };
    function staticGet_ADJUST() {
        if (!("GLOBALS2.ADJUST" in ::jstatic)) {
            ::jstatic["GLOBALS2.ADJUST"] <- null;
            ::jstatic["GLOBALS2.ADJUST"] <- "Adjust";
        }
        return ::jstatic["GLOBALS2.ADJUST"];
    }
    function staticSet_ADJUST(value) {
        ::jstatic["GLOBALS2.ADJUST"] <- value;
        return value;
    };
    function staticGet_ISASUBSET() {
        if (!("GLOBALS2.ISASUBSET" in ::jstatic)) {
            ::jstatic["GLOBALS2.ISASUBSET"] <- null;
            ::jstatic["GLOBALS2.ISASUBSET"] <- "Is a Subset";
        }
        return ::jstatic["GLOBALS2.ISASUBSET"];
    }
    function staticSet_ISASUBSET(value) {
        ::jstatic["GLOBALS2.ISASUBSET"] <- value;
        return value;
    };
    function staticGet_NOTASUBSET() {
        if (!("GLOBALS2.NOTASUBSET" in ::jstatic)) {
            ::jstatic["GLOBALS2.NOTASUBSET"] <- null;
            ::jstatic["GLOBALS2.NOTASUBSET"] <- "Not a Subset";
        }
        return ::jstatic["GLOBALS2.NOTASUBSET"];
    }
    function staticSet_NOTASUBSET(value) {
        ::jstatic["GLOBALS2.NOTASUBSET"] <- value;
        return value;
    };
    function staticGet_GENERATE() {
        if (!("GLOBALS2.GENERATE" in ::jstatic)) {
            ::jstatic["GLOBALS2.GENERATE"] <- null;
            ::jstatic["GLOBALS2.GENERATE"] <- "Generate";
        }
        return ::jstatic["GLOBALS2.GENERATE"];
    }
    function staticSet_GENERATE(value) {
        ::jstatic["GLOBALS2.GENERATE"] <- value;
        return value;
    };
    function staticGet_VIEW() {
        if (!("GLOBALS2.VIEW" in ::jstatic)) {
            ::jstatic["GLOBALS2.VIEW"] <- null;
            ::jstatic["GLOBALS2.VIEW"] <- "View";
        }
        return ::jstatic["GLOBALS2.VIEW"];
    }
    function staticSet_VIEW(value) {
        ::jstatic["GLOBALS2.VIEW"] <- value;
        return value;
    };
    function staticGet_EDIT() {
        if (!("GLOBALS2.EDIT" in ::jstatic)) {
            ::jstatic["GLOBALS2.EDIT"] <- null;
            ::jstatic["GLOBALS2.EDIT"] <- "Edit";
        }
        return ::jstatic["GLOBALS2.EDIT"];
    }
    function staticSet_EDIT(value) {
        ::jstatic["GLOBALS2.EDIT"] <- value;
        return value;
    };
    function staticGet_NEW() {
        if (!("GLOBALS2.NEW" in ::jstatic)) {
            ::jstatic["GLOBALS2.NEW"] <- null;
            ::jstatic["GLOBALS2.NEW"] <- "New";
        }
        return ::jstatic["GLOBALS2.NEW"];
    }
    function staticSet_NEW(value) {
        ::jstatic["GLOBALS2.NEW"] <- value;
        return value;
    };
    function staticGet_SEARCH() {
        if (!("GLOBALS2.SEARCH" in ::jstatic)) {
            ::jstatic["GLOBALS2.SEARCH"] <- null;
            ::jstatic["GLOBALS2.SEARCH"] <- "Search";
        }
        return ::jstatic["GLOBALS2.SEARCH"];
    }
    function staticSet_SEARCH(value) {
        ::jstatic["GLOBALS2.SEARCH"] <- value;
        return value;
    };
}


