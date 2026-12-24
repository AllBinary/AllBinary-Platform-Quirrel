// Generated Code Do Not Modify
// package org.allbinary.animation

::PolygonRasterizer <- class(::JObject) {
    static jclassname = "PolygonRasterizer";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "PolygonRasterizer"];

    function initFields_PolygonRasterizer() {
    }

    function jinit_PolygonRasterizer_0() {
        if (::PolygonRasterizer.jclinitstate[0] != 3) ::jclinit(::PolygonRasterizer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PolygonRasterizer();
        return this;
    }
    function staticGet_instance() {
        if (::PolygonRasterizer.jclinitstate[0] != 3) {
            ::jclinit(::PolygonRasterizer);
            if (!("PolygonRasterizer.instance" in ::jstatic)) {
                ::jstatic["PolygonRasterizer.instance"] <- null;
                ::jstatic["PolygonRasterizer.instance"] <- ::PolygonRasterizer().jinit_PolygonRasterizer_0();
            }
        }
        return ::jstatic["PolygonRasterizer.instance"];
    }
    function staticSet_instance(value) {
        if (::PolygonRasterizer.jclinitstate[0] != 3) ::jclinit(::PolygonRasterizer);
        ::jstatic["PolygonRasterizer.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PolygonRasterizer, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PolygonRasterizer.staticGet_instance();
    }
    

    function getPixelBuffer_6(svgPath, pathX, pathY, pixelBuffer, width, height) {
        local pointCount = ::PathParser.parsePath_4(svgPath, pathX, pathY, pathX.len());
        for (local i = 0; (i < pixelBuffer.len()); i++) {
            pixelBuffer[i] = ::jint(0xFFFFFFFF);
        }
        ::PolygonRasterizer.getInstance_0().fillPolygon_7(pathX, pathY, pointCount, pixelBuffer, width, height, ::jint(0xFFFF00FF));
        return pixelBuffer;
    }
    

    function fillPolygon_7(polyX, polyY, numPoints, buffer, width, height, colorRGB) {
        if ((numPoints < 3)) {
            return;
        }
        local fixedPoint = ::FixedPoint.getInstance_0();
        local x = ::jnewarray(numPoints, 0);
        local y = ::jnewarray(numPoints, 0);
        local minY = height;
        local maxY = 0;
        for (local i = 0; (i < numPoints); i++) {
            x[i] = fixedPoint.toInt_1(polyX[i]);
            y[i] = fixedPoint.toInt_1(polyY[i]);
            if ((y[i] < minY)) {
                minY = y[i];
            }
            if ((y[i] > maxY)) {
                maxY = y[i];
            }
        }
        if ((minY < 0)) {
            minY = 0;
        }
        if ((maxY >= height)) {
            maxY = ::jint(height - 1);
        }
        local scanlineX = ::jnewarray(numPoints, 0);
        for (local scanY = minY; (scanY <= maxY); scanY += (scanY != 2147483647 ? 1 : -4294967295)) {
            local intersectCount = 0;
            for (local i = 0; (i < numPoints); i++) {
                local next = ((::jint(i + 1)) % numPoints);
                local x1 = x[i];
                local y1 = y[i];
                local x2 = x[next];
                local y2 = y[next];
                if (((((y1 < scanY) && (y2 >= scanY))) || (((y2 < scanY) && (y1 >= scanY))))) {
                    if ((y2 != y1)) {
                        local interX = ::jint(x1 + ::jint(::jint((::jint(scanY - y1)) * (::jint(x2 - x1))) / (::jint(y2 - y1))));
                        scanlineX[intersectCount++] = interX;
                    }
                }
            }
            for (local i = 0; (i < ::jint(intersectCount - 1)); i++) {
                for (local j = ::jint(i + 1); (j < intersectCount); j++) {
                    if ((scanlineX[i] > scanlineX[j])) {
                        local temp = scanlineX[i];
                        scanlineX[i] = scanlineX[j];
                        scanlineX[j] = temp;
                    }
                }
            }
            for (local i = 0; (i < intersectCount); i += (i <= 2147483645 ? 2 : 2 - 4294967296)) {
                if ((::jint(i + 1) >= intersectCount)) {
                    break;
                }
                local startX = scanlineX[i];
                local endX = scanlineX[::jint(i + 1)];
                if ((startX < 0)) {
                    startX = 0;
                }
                if ((endX >= width)) {
                    endX = ::jint(width - 1);
                }
                local rowOffset = ::jint(scanY * width);
                for (local pixelX = startX; (pixelX <= endX); pixelX += (pixelX != 2147483647 ? 1 : -4294967295)) {
                    buffer[::jint(rowOffset + pixelX)] = colorRGB;
                }
            }
        }
    }
    

    function main_1(args) {
        local width = 100;
        local height = 100;
        local pathX = ::jnewarray(200, 0);
        local pathY = ::jnewarray(200, 0);
        local pixelBuffer = ::jnewarray(::jint(width * height), 0);
        local svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z";
        ::PolygonRasterizer.getInstance_0().getPixelBuffer_6(svgPath, pathX, pathY, pixelBuffer, width, height);
    }
}


