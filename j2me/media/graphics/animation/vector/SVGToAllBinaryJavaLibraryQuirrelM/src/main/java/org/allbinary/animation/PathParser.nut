// Generated Code Do Not Modify
// package org.allbinary.animation

::PathParser <- class(::JObject) {
    static jclassname = "PathParser";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";

    function initFields_PathParser() {
    }

    function jinit_PathParser_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathParser();
        return this;
    }
    

    function tokenize_1(d) {
        local tokens = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local sb = ::StringBuffer().jinit_StringBuffer_0();
        for (local i = 0; (i < ::jcall(d, "length_0")); i++) {
            local c = ::jcall(d, "charAt_1", i);
            if ((((((c == ' ') || (c == ',')) || (c == '\t')) || (c == '\n')) || (c == '\r'))) {
                if ((::jcall(sb, "length_0") > 0)) {
                    tokens.add_1(::jcall(sb, "toString_0"));
                    sb.setLength_1(0);
                }
            } else if (((((((((((c == 'M') || (c == 'm')) || (c == 'L')) || (c == 'l')) || (c == 'V')) || (c == 'v')) || (c == 'C')) || (c == 'c')) || (c == 'Z')) || (c == 'z'))) {
                if ((::jcall(sb, "length_0") > 0)) {
                    tokens.add_1(::jcall(sb, "toString_0"));
                    sb.setLength_1(0);
                }
                tokens.add_1(::String.valueOf_1((c).tochar()));
            } else {
                sb.append_1(::jcharstr((c).tochar()));
            }
        }
        if ((::jcall(sb, "length_0") > 0)) {
            tokens.add_1(::jcall(sb, "toString_0"));
        }
        local res = ::jnewarray(tokens.size_0(), null);
        tokens.toArrayType_1(res);
        return res;
    }
    

    function parsePath_4(d, outX, outY, maxPoints) {
        local tokens = ::PathParser.tokenize_1(d);
        local count = [0];
        local fixedPoint = ::FixedPoint.getInstance_0();
        local curX = 0;
        local curY = 0;
        local startX = 0;
        local startY = 0;
        local idx = 0;
        while ((idx < tokens.len())) {
            local tok = tokens[idx++];
            local cmd = ::jcall(tok, "charAt_1", 0);
            if (((cmd == 'M') || (cmd == 'm'))) {
                local x = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local y = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                if ((cmd == 'm')) {
                    x = ::jint(x + curX);
                    y = ::jint(y + curY);
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
            } else if (((cmd == 'L') || (cmd == 'l'))) {
                local x = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local y = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                if ((cmd == 'l')) {
                    x = ::jint(x + curX);
                    y = ::jint(y + curY);
                }
                curX = x;
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
            } else if (((cmd == 'V') || (cmd == 'v'))) {
                local y = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                if ((cmd == 'v')) {
                    y = ::jint(y + curY);
                }
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
            } else if (((cmd == 'C') || (cmd == 'c'))) {
                local x1 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local y1 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local x2 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local y2 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local x3 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                local y3 = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                if ((cmd == 'c')) {
                    x1 = ::jint(x1 + curX);
                    y1 = ::jint(y1 + curY);
                    x2 = ::jint(x2 + curX);
                    y2 = ::jint(y2 + curY);
                    x3 = ::jint(x3 + curX);
                    y3 = ::jint(y3 + curY);
                }
                ::PGUtil.getInstance_0().flattenCubicBezier_12(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints);
                curX = x3;
                curY = y3;
            } else if (((cmd == 'Z') || (cmd == 'z'))) {
                curX = startX;
                curY = startY;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
            }
            while (((idx < tokens.len()) && !::PathParser.isCommand_1(tokens[idx]))) {
                if (((((cmd == 'M') || (cmd == 'm')) || (cmd == 'L')) || (cmd == 'l'))) {
                    local x = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                    local y = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                    if (((cmd == 'm') || (cmd == 'l'))) {
                        x = ::jint(x + curX);
                        y = ::jint(y + curY);
                    }
                    curX = x;
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
                } else if (((cmd == 'V') || (cmd == 'v'))) {
                    local y = fixedPoint.toFixed_1(::Double.parseDouble_1(tokens[idx++]));
                    if ((cmd == 'v')) {
                        y = ::jint(y + curY);
                    }
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0] += (count[0] != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        return count[0];
    }
    

    function isCommand_1(tok) {
        local c = ::jcall(tok, "charAt_1", 0);
        return (::jcall("MmLlVvCcZz", "indexOf_1", c) >= 0);
    }
}


