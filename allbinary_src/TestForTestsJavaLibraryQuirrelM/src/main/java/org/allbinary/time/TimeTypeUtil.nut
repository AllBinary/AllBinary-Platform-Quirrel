// Generated Code Do Not Modify
// package org.allbinary.time

::TimeTypeUtil <- class(::JObject) {
    static jclassname = "TimeTypeUtil";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    NIGHT = null;
    DAY = null;

    function initFields_TimeTypeUtil() {
        this.NIGHT = "Night";
        this.DAY = "Day";
    }

    function jinit_TimeTypeUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeTypeUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("TimeTypeUtil.instance" in ::jstatic)) {
            ::jstatic["TimeTypeUtil.instance"] <- null;
            ::jstatic["TimeTypeUtil.instance"] <- ::TimeTypeUtil().jinit_TimeTypeUtil_0();
        }
        return ::jstatic["TimeTypeUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["TimeTypeUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::TimeTypeUtil.staticGet_instance();
    }
    

    function isNight_0() {
        local hoursOfDay = this.getHourOfDay_0();
        return ((hoursOfDay < 6) || (hoursOfDay > 18));
    }
    

    function getHourOfDay_0() {
        local calendar = ::Calendar.getInstance_0();
        return calendar.get_1(::Calendar.staticGet_HOUR_OF_DAY());
    }
    

    function getNightOrDay_0() {
        return (this.isNight_0() ? this.NIGHT : this.DAY);
    }
    

    function getHourOfDay_1(timeInMillis) {
        local calendar = ::Calendar.getInstance_0();
        calendar.setTimeInMillis_1(timeInMillis);
        return calendar.get_1(::Calendar.staticGet_HOUR_OF_DAY());
    }
    

    function isNight_1(timeInMillis) {
        local hoursOfDay = this.getHourOfDay_1(timeInMillis);
        return ((hoursOfDay < 6) || (hoursOfDay > 18));
    }
    

    function getNightOrDay_1(timeInMillis) {
        return (this.isNight_1(timeInMillis) ? this.NIGHT : this.DAY);
    }
}


