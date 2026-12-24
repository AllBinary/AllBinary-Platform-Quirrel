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
// package org.allbinary.business.user.commerce.money.payment.gateway

::PaymentGatewayData <- class(::JObject) {
    static jclassname = "PaymentGatewayData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaymentGatewayData"];
    key = null;

    function initFields_PaymentGatewayData() {
        ;
    }
    function staticGet_CRYPTNUM() {
        if (!("PaymentGatewayData.CRYPTNUM" in ::jstatic)) ::jstatic["PaymentGatewayData.CRYPTNUM"] <- 5;
        return ::jstatic["PaymentGatewayData.CRYPTNUM"];
    }
    function staticSet_CRYPTNUM(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.CRYPTNUM"] <- value;
        return value;
    };
    function staticGet_ID() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.ID" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.ID"] <- null;
                ::jstatic["PaymentGatewayData.ID"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PAYMENTGATEWAY_ID");
            }
        }
        return ::jstatic["PaymentGatewayData.ID"];
    }
    function staticSet_ID(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.ID"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.NAME" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.NAME"] <- null;
                ::jstatic["PaymentGatewayData.NAME"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PAYMENTGATEWAY_NAME");
            }
        }
        return ::jstatic["PaymentGatewayData.NAME"];
    }
    function staticSet_NAME(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.NAME"] <- value;
        return value;
    };
    function staticGet_VALUE() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.VALUE" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.VALUE"] <- null;
                ::jstatic["PaymentGatewayData.VALUE"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PAYMENTGATEWAY_VALUE");
            }
        }
        return ::jstatic["PaymentGatewayData.VALUE"];
    }
    function staticSet_VALUE(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.VALUE"] <- value;
        return value;
    };
    function staticGet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"] <- null;
                ::jstatic["PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE");
            }
        }
        return ::jstatic["PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"];
    }
    function staticSet_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE"] <- value;
        return value;
    };
    function staticGet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"] <- null;
                ::jstatic["PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE");
            }
        }
        return ::jstatic["PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"];
    }
    function staticSet_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE"] <- value;
        return value;
    };
    function staticGet_MODE() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.MODE" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.MODE"] <- null;
                ::jstatic["PaymentGatewayData.MODE"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("MODE");
            }
        }
        return ::jstatic["PaymentGatewayData.MODE"];
    }
    function staticSet_MODE(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.MODE"] <- value;
        return value;
    };
    function staticGet_SERVERPROTOCOL() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SERVERPROTOCOL" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SERVERPROTOCOL"] <- null;
                ::jstatic["PaymentGatewayData.SERVERPROTOCOL"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SERVERPROTOCOL");
            }
        }
        return ::jstatic["PaymentGatewayData.SERVERPROTOCOL"];
    }
    function staticSet_SERVERPROTOCOL(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SERVERPROTOCOL"] <- value;
        return value;
    };
    function staticGet_SERVER() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SERVER" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SERVER"] <- null;
                ::jstatic["PaymentGatewayData.SERVER"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SERVER");
            }
        }
        return ::jstatic["PaymentGatewayData.SERVER"];
    }
    function staticSet_SERVER(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SERVER"] <- value;
        return value;
    };
    function staticGet_SERVERPORT() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SERVERPORT" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SERVERPORT"] <- null;
                ::jstatic["PaymentGatewayData.SERVERPORT"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SERVERPORT");
            }
        }
        return ::jstatic["PaymentGatewayData.SERVERPORT"];
    }
    function staticSet_SERVERPORT(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SERVERPORT"] <- value;
        return value;
    };
    function staticGet_SERVERPATH() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SERVERPATH" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SERVERPATH"] <- null;
                ::jstatic["PaymentGatewayData.SERVERPATH"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SERVERPATH");
            }
        }
        return ::jstatic["PaymentGatewayData.SERVERPATH"];
    }
    function staticSet_SERVERPATH(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SERVERPATH"] <- value;
        return value;
    };
    function staticGet_TESTPROTOCOL() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.TESTPROTOCOL" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.TESTPROTOCOL"] <- null;
                ::jstatic["PaymentGatewayData.TESTPROTOCOL"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("TESTSERVERPROTOCOL");
            }
        }
        return ::jstatic["PaymentGatewayData.TESTPROTOCOL"];
    }
    function staticSet_TESTPROTOCOL(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.TESTPROTOCOL"] <- value;
        return value;
    };
    function staticGet_TESTSERVER() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.TESTSERVER" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.TESTSERVER"] <- null;
                ::jstatic["PaymentGatewayData.TESTSERVER"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("TESTSERVER");
            }
        }
        return ::jstatic["PaymentGatewayData.TESTSERVER"];
    }
    function staticSet_TESTSERVER(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.TESTSERVER"] <- value;
        return value;
    };
    function staticGet_TESTPORT() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.TESTPORT" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.TESTPORT"] <- null;
                ::jstatic["PaymentGatewayData.TESTPORT"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("TESTPORT");
            }
        }
        return ::jstatic["PaymentGatewayData.TESTPORT"];
    }
    function staticSet_TESTPORT(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.TESTPORT"] <- value;
        return value;
    };
    function staticGet_TESTPATH() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.TESTPATH" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.TESTPATH"] <- null;
                ::jstatic["PaymentGatewayData.TESTPATH"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("TESTSERVERPATH");
            }
        }
        return ::jstatic["PaymentGatewayData.TESTPATH"];
    }
    function staticSet_TESTPATH(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.TESTPATH"] <- value;
        return value;
    };
    function staticGet_TIMEOUT() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.TIMEOUT" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.TIMEOUT"] <- null;
                ::jstatic["PaymentGatewayData.TIMEOUT"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("TIMEOUT");
            }
        }
        return ::jstatic["PaymentGatewayData.TIMEOUT"];
    }
    function staticSet_TIMEOUT(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.TIMEOUT"] <- value;
        return value;
    };
    function staticGet_PROXYPROTOCOL() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYPROTOCOL" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYPROTOCOL"] <- null;
                ::jstatic["PaymentGatewayData.PROXYPROTOCOL"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYPROTOCOL");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYPROTOCOL"];
    }
    function staticSet_PROXYPROTOCOL(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYPROTOCOL"] <- value;
        return value;
    };
    function staticGet_PROXYSERVER() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYSERVER" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYSERVER"] <- null;
                ::jstatic["PaymentGatewayData.PROXYSERVER"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYSERVER");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYSERVER"];
    }
    function staticSet_PROXYSERVER(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYSERVER"] <- value;
        return value;
    };
    function staticGet_PROXYPATH() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYPATH" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYPATH"] <- null;
                ::jstatic["PaymentGatewayData.PROXYPATH"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYPATH");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYPATH"];
    }
    function staticSet_PROXYPATH(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYPATH"] <- value;
        return value;
    };
    function staticGet_PROXYUSERNAME() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYUSERNAME" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYUSERNAME"] <- null;
                ::jstatic["PaymentGatewayData.PROXYUSERNAME"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYUSERNAME");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYUSERNAME"];
    }
    function staticSet_PROXYUSERNAME(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYUSERNAME"] <- value;
        return value;
    };
    function staticGet_PROXYPASSWORD() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYPASSWORD" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYPASSWORD"] <- null;
                ::jstatic["PaymentGatewayData.PROXYPASSWORD"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYPASSWORD");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYPASSWORD"];
    }
    function staticSet_PROXYPASSWORD(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYPASSWORD"] <- value;
        return value;
    };
    function staticGet_PROXYPORT() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYPORT" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYPORT"] <- null;
                ::jstatic["PaymentGatewayData.PROXYPORT"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYPORT");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYPORT"];
    }
    function staticSet_PROXYPORT(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYPORT"] <- value;
        return value;
    };
    function staticGet_PROXYTIMEOUT() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.PROXYTIMEOUT" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.PROXYTIMEOUT"] <- null;
                ::jstatic["PaymentGatewayData.PROXYTIMEOUT"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("PROXYTIMEOUT");
            }
        }
        return ::jstatic["PaymentGatewayData.PROXYTIMEOUT"];
    }
    function staticSet_PROXYTIMEOUT(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.PROXYTIMEOUT"] <- value;
        return value;
    };
    function staticGet_SPECIAL1() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL1" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL1"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL1"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL1");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL1"];
    }
    function staticSet_SPECIAL1(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL1"] <- value;
        return value;
    };
    function staticGet_SPECIAL2() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL2" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL2"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL2"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL2");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL2"];
    }
    function staticSet_SPECIAL2(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL2"] <- value;
        return value;
    };
    function staticGet_SPECIAL3() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL3" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL3"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL3"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL3");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL3"];
    }
    function staticSet_SPECIAL3(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL3"] <- value;
        return value;
    };
    function staticGet_SPECIAL4() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL4" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL4"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL4"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL4");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL4"];
    }
    function staticSet_SPECIAL4(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL4"] <- value;
        return value;
    };
    function staticGet_SPECIAL5() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL5" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL5"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL5"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL5");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL5"];
    }
    function staticSet_SPECIAL5(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL5"] <- value;
        return value;
    };
    function staticGet_SPECIAL6() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL6" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL6"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL6"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL6");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL6"];
    }
    function staticSet_SPECIAL6(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL6"] <- value;
        return value;
    };
    function staticGet_SPECIAL7() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL7" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL7"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL7"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL7");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL7"];
    }
    function staticSet_SPECIAL7(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL7"] <- value;
        return value;
    };
    function staticGet_SPECIAL8() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL8" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL8"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL8"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL8");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL8"];
    }
    function staticSet_SPECIAL8(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL8"] <- value;
        return value;
    };
    function staticGet_SPECIAL9() {
        if (::PaymentGatewayData.jclinitstate[0] != 3) {
            ::jclinit(::PaymentGatewayData);
            if (!("PaymentGatewayData.SPECIAL9" in ::jstatic)) {
                ::jstatic["PaymentGatewayData.SPECIAL9"] <- null;
                ::jstatic["PaymentGatewayData.SPECIAL9"] <- ::PaymentGatewayData().jinit_PaymentGatewayData_1("SPECIAL9");
            }
        }
        return ::jstatic["PaymentGatewayData.SPECIAL9"];
    }
    function staticSet_SPECIAL9(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::jstatic["PaymentGatewayData.SPECIAL9"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaymentGatewayData, ["CRYPTNUM", "ID", "NAME", "VALUE", "PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE", "PAYMENTPROCESSORINTERFACEFACTORYINTERFACE", "MODE", "SERVERPROTOCOL", "SERVER", "SERVERPORT", "SERVERPATH", "TESTPROTOCOL", "TESTSERVER", "TESTPORT", "TESTPATH", "TIMEOUT", "PROXYPROTOCOL", "PROXYSERVER", "PROXYPATH", "PROXYUSERNAME", "PROXYPASSWORD", "PROXYPORT", "PROXYTIMEOUT", "SPECIAL1", "SPECIAL2", "SPECIAL3", "SPECIAL4", "SPECIAL5", "SPECIAL6", "SPECIAL7", "SPECIAL8", "SPECIAL9"]);
    }
    

    function jinit_PaymentGatewayData_1(value) {
        if (::PaymentGatewayData.jclinitstate[0] != 3) ::jclinit(::PaymentGatewayData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PaymentGatewayData();
        this.key = value;
        return this;
    }
    

    function toString_0() {
        return this.key;
    }
}


