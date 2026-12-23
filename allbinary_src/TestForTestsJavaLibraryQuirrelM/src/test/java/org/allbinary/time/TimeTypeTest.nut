// Generated Code Do Not Modify
// package org.allbinary.time

::TimeTypeTest <- class(::JObject) {
    static jclassname = "TimeTypeTest";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";

    function initFields_TimeTypeTest() {
    }

    function jinit_TimeTypeTest_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeTypeTest();
        return this;
    }
    

    function millisForHourLocal_1(hour) {
        local cal = ::Calendar.getInstance_0();
        cal.set_2(::Calendar.staticGet_HOUR_OF_DAY(), hour);
        cal.set_2(::Calendar.staticGet_MINUTE(), 0);
        cal.set_2(::Calendar.staticGet_SECOND(), 0);
        cal.set_2(::Calendar.staticGet_MILLISECOND(), 0);
        return cal.getTimeInMillis_0();
    }
    

    function isNight_returnsTrue_for_hours_less_than_6_0() {
        foreach (h in ::jforeach([0, 1, 2, 3, 4, 5])) {
            local util = ::TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(h);
            ::Assertions.assertTrue_2(util.isNight_0(), ("Expected night for hour=" + ::jstr(h)));
        }
    }
    

    function isNight_returnsTrue_for_hours_greater_than_18_0() {
        foreach (h in ::jforeach([19, 20, 21, 22, 23])) {
            local util = ::TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(h);
            ::Assertions.assertTrue_2(util.isNight_0(), ("Expected night for hour=" + ::jstr(h)));
        }
    }
    

    function isNight_returnsFalse_for_boundary_hours_6_and_18_0() {
        foreach (h in ::jforeach([6, 18])) {
            local util = ::TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(h);
            ::Assertions.assertFalse_2(util.isNight_0(), ("Expected day for boundary hour=" + ::jstr(h)));
        }
    }
    

    function getNightOrDay_returns_expected_label_0() {
        local nightUtil = ::TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(0);
        ::Assertions.assertEquals_2(nightUtil.NIGHT, nightUtil.getNightOrDay_0());
        local dayUtil = ::TimeTypeTest_TestableTimeTypeUtil().jinit_TimeTypeTest_TestableTimeTypeUtil_1(12);
        ::Assertions.assertEquals_2(dayUtil.DAY, dayUtil.getNightOrDay_0());
    }
    

    function getHourOfDay_long_converts_epoch_to_local_hour_0() {
        local util = ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        foreach (h in ::jforeach([0, 6, 12, 18, 23])) {
            local millis = ::TimeTypeTest.millisForHourLocal_1(h);
            ::Assertions.assertEquals_3(h, util.getHourOfDay_1(millis), ("Hour mismatch for h=" + ::jstr(h)));
        }
    }
    

    function isNight_long_expected_ranges_0() {
        local util = ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        foreach (h in ::jforeach([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23])) {
            local millis = ::TimeTypeTest.millisForHourLocal_1(h);
            ::Assertions.assertTrue_2(util.isNight_1(millis), ("Expected night for hour=" + ::jstr(h)));
        }
        foreach (h in ::jforeach([6, 7, 12, 18])) {
            local millis = ::TimeTypeTest.millisForHourLocal_1(h);
            ::Assertions.assertFalse_2(util.isNight_1(millis), ("Expected day for hour=" + ::jstr(h)));
        }
    }
    

    function getNightOrDay_long_consistency_0() {
        local util = ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        local nightMillis = ::TimeTypeTest.millisForHourLocal_1(0);
        local dayMillis = ::TimeTypeTest.millisForHourLocal_1(12);
        ::Assertions.assertEquals_2(util.NIGHT, util.getNightOrDay_1(nightMillis));
        ::Assertions.assertEquals_2(util.DAY, util.getNightOrDay_1(dayMillis));
    }
    

    function boundaries_day_for_long_based_api_0() {
        local util = ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        foreach (h in ::jforeach([6, 18])) {
            local millis = ::TimeTypeTest.millisForHourLocal_1(h);
            ::Assertions.assertFalse_1(util.isNight_1(millis));
            ::Assertions.assertEquals_2(util.DAY, util.getNightOrDay_1(millis));
        }
    }
    

    function constants_accessible_and_stable_0() {
        local util = ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        ::Assertions.assertEquals_2("Night", util.NIGHT);
        ::Assertions.assertEquals_2("Day", util.DAY);
    }
    

    function getInstance_returns_same_singleton_0() {
        local a = ::TimeTypeUtil.getInstance_0();
        local b = ::TimeTypeUtil.getInstance_0();
        ::Assertions.assertSame_2(a, b);
    }
}

::TimeTypeTest_TestableTimeTypeUtil <- class(::TimeTypeUtil) {
    static jclassname = "TimeTypeTest_TestableTimeTypeUtil";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    hour = 0;

    function initFields_TimeTypeTest_TestableTimeTypeUtil() {
            ;
    }
        

        function jinit_TimeTypeTest_TestableTimeTypeUtil_1(hour) {
            ::TimeTypeUtil.jinit_TimeTypeUtil_0.call(this);
            this.initFields_TimeTypeTest_TestableTimeTypeUtil();
            this.hour = hour;
            return this;
        }
        

        function getHourOfDay_0() {
            return this.hour;
        }
}


