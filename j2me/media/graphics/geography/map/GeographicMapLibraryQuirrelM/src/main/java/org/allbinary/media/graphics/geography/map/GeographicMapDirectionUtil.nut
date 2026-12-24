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
// package org.allbinary.media.graphics.geography.map

::GeographicMapDirectionUtil <- class(::JObject) {
    static jclassname = "GeographicMapDirectionUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapDirectionUtil"];
    MESSAGE = null;
    ERROR = null;
    EQUAL = null;

    function initFields_GeographicMapDirectionUtil() {
        this.MESSAGE = "Cell Position should have been cached!!!";
        this.ERROR = "Error: ";
        this.EQUAL = " == ";
    }
    function staticGet_instance() {
        if (::GeographicMapDirectionUtil.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapDirectionUtil);
            if (!("GeographicMapDirectionUtil.instance" in ::jstatic)) {
                ::jstatic["GeographicMapDirectionUtil.instance"] <- null;
                ::jstatic["GeographicMapDirectionUtil.instance"] <- ::GeographicMapDirectionUtil().jinit_GeographicMapDirectionUtil_0();
            }
        }
        return ::jstatic["GeographicMapDirectionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GeographicMapDirectionUtil.jclinitstate[0] != 3) ::jclinit(::GeographicMapDirectionUtil);
        ::jstatic["GeographicMapDirectionUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapDirectionUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeographicMapDirectionUtil.staticGet_instance();
    }
    

    function jinit_GeographicMapDirectionUtil_0() {
        if (::GeographicMapDirectionUtil.jclinitstate[0] != 3) ::jclinit(::GeographicMapDirectionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapDirectionUtil();
        return this;
    }
    

    function getDirectionFromCellPositionToAdjacentCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        local fromColumn = fromGeographicMapCellPosition.getColumn_0();
        local fromRow = fromGeographicMapCellPosition.getRow_0();
        local goColumn = toGeographicMapCellPosition.getColumn_0();
        local goRow = toGeographicMapCellPosition.getRow_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((::jint(fromColumn - 1) == goColumn)) {
            return directionFactory.LEFT;
        } else if ((::jint(fromColumn + 1) == goColumn)) {
            return directionFactory.RIGHT;
        } else if ((::jint(fromRow - 1) == goRow)) {
            return directionFactory.UP;
        } else if ((::jint(fromRow + 1) == goRow)) {
            return directionFactory.DOWN;
        } else if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if (((fromRow == goRow) && (fromColumn == goColumn))) {
            throw ::Exception().jinit_Exception_1(this.MESSAGE);
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    function getEightDirectionFromCellPositionToAdjacentCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        local fromColumn = fromGeographicMapCellPosition.getColumn_0();
        local fromRow = fromGeographicMapCellPosition.getRow_0();
        local goColumn = toGeographicMapCellPosition.getColumn_0();
        local goRow = toGeographicMapCellPosition.getRow_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((fromRow == goRow)) {
            if ((::jint(fromColumn - 1) == goColumn)) {
                return directionFactory.LEFT;
            } else if ((::jint(fromColumn + 1) == goColumn)) {
                return directionFactory.RIGHT;
            }
        } else if ((::jint(fromRow - 1) == goRow)) {
            if ((fromColumn == goColumn)) {
                return directionFactory.UP;
            }
            if ((::jint(fromColumn - 1) == goColumn)) {
                return directionFactory.UP_LEFT;
            } else if ((::jint(fromColumn + 1) == goColumn)) {
                return directionFactory.UP_RIGHT;
            }
        } else if ((::jint(fromRow + 1) == goRow)) {
            if ((fromColumn == goColumn)) {
                return directionFactory.DOWN;
            }
            if ((::jint(fromColumn - 1) == goColumn)) {
                return directionFactory.DOWN_LEFT;
            } else if ((::jint(fromColumn + 1) == goColumn)) {
                return directionFactory.DOWN_RIGHT;
            }
        } else if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if (((fromRow == goRow) && (fromColumn == goColumn))) {
            throw ::Exception().jinit_Exception_1(this.MESSAGE);
        }
        return directionFactory.NOT_BORDERED_WITH;
    }
    

    function getDirectionFromCellPositionToCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        local fromColumn = fromGeographicMapCellPosition.getColumn_0();
        local fromRow = fromGeographicMapCellPosition.getRow_0();
        local goColumn = toGeographicMapCellPosition.getColumn_0();
        local goRow = toGeographicMapCellPosition.getRow_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((fromColumn > goColumn)) {
            return directionFactory.LEFT;
        } else if ((fromColumn < goColumn)) {
            return directionFactory.RIGHT;
        } else if ((fromRow > goRow)) {
            return directionFactory.UP;
        } else if ((fromRow < goRow)) {
            return directionFactory.DOWN;
        }
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local string = ::jcall(stringMaker.append_1(::CellPosition.toStringCellPosition_1(fromGeographicMapCellPosition)).append_1(" == ").append_1(::CellPosition.toStringCellPosition_1(toGeographicMapCellPosition)), "toString_0");
        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
        throw ::Exception().jinit_Exception_1(::jcall(stringMaker.append_1("Error: ").append_1(string), "toString_0"));
    }
    

    function getEightDirectionFromCellPositionToCellPosition_2(fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        local fromColumn = fromGeographicMapCellPosition.getColumn_0();
        local fromRow = fromGeographicMapCellPosition.getRow_0();
        local goColumn = toGeographicMapCellPosition.getColumn_0();
        local goRow = toGeographicMapCellPosition.getRow_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((fromGeographicMapCellPosition == toGeographicMapCellPosition)) {
            return directionFactory.NO_DIRECTION;
        } else if ((fromRow == goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.LEFT;
            } else if ((fromColumn < goColumn)) {
                return directionFactory.RIGHT;
            }
        } else if ((fromRow > goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.UP_LEFT;
            } else if ((fromColumn < goColumn)) {
                return directionFactory.UP_RIGHT;
            } else if ((fromColumn == goColumn)) {
                return directionFactory.UP;
            }
        } else if ((fromRow < goRow)) {
            if ((fromColumn > goColumn)) {
                return directionFactory.DOWN_LEFT;
            } else if ((fromColumn < goColumn)) {
                return directionFactory.DOWN_RIGHT;
            } else if ((fromColumn == goColumn)) {
                return directionFactory.DOWN;
            }
        }
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.ERROR);
        stringBuffer.append_1(::CellPosition.toStringCellPosition_1(fromGeographicMapCellPosition));
        stringBuffer.append_1(this.EQUAL);
        stringBuffer.append_1(::CellPosition.toStringCellPosition_1(toGeographicMapCellPosition));
        throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
    }
}


