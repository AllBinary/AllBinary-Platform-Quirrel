// Generated Code Do Not Modify
// package org.allbinary.animation

::PGUtil <- class(::JObject) {
    static jclassname = "PGUtil";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "PGUtil"];

    function initFields_PGUtil() {
    }

    function jinit_PGUtil_0() {
        if (::PGUtil.jclinitstate[0] != 3) ::jclinit(::PGUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PGUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PGUtil.jclinitstate[0] != 3) {
            ::jclinit(::PGUtil);
            if (!("PGUtil.instance" in ::jstatic)) {
                ::jstatic["PGUtil.instance"] <- null;
                ::jstatic["PGUtil.instance"] <- ::PGUtil().jinit_PGUtil_0();
            }
        }
        return ::jstatic["PGUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PGUtil.jclinitstate[0] != 3) ::jclinit(::PGUtil);
        ::jstatic["PGUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PGUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PGUtil.staticGet_instance();
    }
    

    function flattenCubicBezier_12(x0, y0, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints) {
        local fixedPoint = ::FixedPoint.getInstance_0();
        local steps = 10;
        for (local i = 1; (i <= steps); i += (i != 2147483647 ? 1 : -4294967295)) {
            local t = fixedPoint.div_2(fixedPoint.toFixed_1((i).tofloat()), fixedPoint.toFixed_1(steps));
            local mt = ::jint(fixedPoint.ONE - t);
            local mt3 = fixedPoint.mul_2(fixedPoint.mul_2(mt, mt), mt);
            local mt2t3 = ::jint(3 * fixedPoint.mul_2(fixedPoint.mul_2(mt, mt), t));
            local mtt23 = ::jint(3 * fixedPoint.mul_2(fixedPoint.mul_2(mt, t), t));
            local t3 = fixedPoint.mul_2(fixedPoint.mul_2(t, t), t);
            local x = ::jint(::jint(::jint(fixedPoint.mul_2(mt3, x0) + fixedPoint.mul_2(mt2t3, x1)) + fixedPoint.mul_2(mtt23, x2)) + fixedPoint.mul_2(t3, x3));
            local y = ::jint(::jint(::jint(fixedPoint.mul_2(mt3, y0) + fixedPoint.mul_2(mt2t3, y1)) + fixedPoint.mul_2(mtt23, y2)) + fixedPoint.mul_2(t3, y3));
            if ((count[0] < maxPoints)) {
                outX[count[0]] = x;
                outY[count[0]] = y;
                count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
            }
        }
    }
}


