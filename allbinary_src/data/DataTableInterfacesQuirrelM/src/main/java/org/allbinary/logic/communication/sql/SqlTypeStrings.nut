// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql

::SqlTypeStrings <- class(::JObject) {
    static jclassname = "SqlTypeStrings";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    static jclinitstate = [0, "SqlTypeStrings"];
    CHAR_COLUMN = null;
    INT_COLUMN = null;
    MAX_SIZE = null;
    SIXTY_SIZE = null;
    NOT_NULL = null;
    ONE_SIZE = null;
    TWO_SIZE = null;
    THREE_SIZE = null;
    SIX_SIZE = null;
    ELEVEN_SIZE = null;
    TWELVE_SIZE = null;
    ONE_KB_CHAR_COLUMN = null;
    MAX_CHAR_COLUMN = null;
    MAX_CHAR_COLUMN_NOT_NULL = null;
    SIXTY_CHAR_COLUMN_NOT_NULL = null;
    ONE_CHAR_COLUMN_NOT_NULL = null;
    SIX_CHAR_COLUMN_NOT_NULL = null;
    TWELVE_CHAR_COLUMN_NOT_NULL = null;
    TWO_INT_NOT_NULL = null;
    THREE_INT_NOT_NULL = null;
    FOUR_INT_NOT_NULL = null;
    MAX_INT_NOT_NULL = null;
    MAX_INT_UNSIGNED = null;
    MAX_INT_UNSIGNED_NOT_NULL = null;
    MAX_BIG_INT_NOT_NULL = null;
    MAX_BIG_INT_UNSIGNED = null;
    MAX_BIG_INT_UNSIGNED_NOT_NULL = null;
    MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = null;
    LONG_BLOB = null;
    BLOB = null;
    BLOB_NOT_NULL = null;

    function initFields_SqlTypeStrings() {
        this.CHAR_COLUMN = "VARCHAR";
        this.INT_COLUMN = "VARCHAR";
        this.MAX_SIZE = "(255)";
        this.SIXTY_SIZE = "(60)";
        this.NOT_NULL = "NOT NULL";
        this.ONE_SIZE = "(1)";
        this.TWO_SIZE = "(2)";
        this.THREE_SIZE = "(3)";
        this.SIX_SIZE = "(6)";
        this.ELEVEN_SIZE = "(11)";
        this.TWELVE_SIZE = "(12)";
        this.ONE_KB_CHAR_COLUMN = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1("(1024)").append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.MAX_CHAR_COLUMN = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.MAX_SIZE).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.MAX_CHAR_COLUMN_NOT_NULL = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.MAX_SIZE).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.NOT_NULL).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.SIXTY_CHAR_COLUMN_NOT_NULL = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.SIXTY_SIZE).append_1(this.NOT_NULL).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.ONE_CHAR_COLUMN_NOT_NULL = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.ONE_SIZE).append_1(this.NOT_NULL).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.SIX_CHAR_COLUMN_NOT_NULL = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.SIX_SIZE).append_1(this.NOT_NULL).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.TWELVE_CHAR_COLUMN_NOT_NULL = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.CHAR_COLUMN).append_1(this.TWELVE_SIZE).append_1(this.NOT_NULL).append_1(::CommonSeps.getInstance_0().COMMA_SEP), "toString_0");
        this.TWO_INT_NOT_NULL = " INT(2) NOT NULL, ";
        this.THREE_INT_NOT_NULL = " INT(3) NOT NULL, ";
        this.FOUR_INT_NOT_NULL = " INT(4) NOT NULL, ";
        this.MAX_INT_NOT_NULL = " INT(11) NOT NULL, ";
        this.MAX_INT_UNSIGNED = " INT(11) UNSIGNED, ";
        this.MAX_INT_UNSIGNED_NOT_NULL = " INT(11) UNSIGNED NOT NULL, ";
        this.MAX_BIG_INT_NOT_NULL = " BIGINT(19) NOT NULL, ";
        this.MAX_BIG_INT_UNSIGNED = " BIGINT(19) UNSIGNED, ";
        this.MAX_BIG_INT_UNSIGNED_NOT_NULL = " BIGINT(19) UNSIGNED NOT NULL, ";
        this.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,";
        this.LONG_BLOB = " LONGBLOB, ";
        this.BLOB = " BLOB, ";
        this.BLOB_NOT_NULL = " BLOB NOT NULL, ";
    }

    function jinit_SqlTypeStrings_0() {
        if (::SqlTypeStrings.jclinitstate[0] != 3) ::jclinit(::SqlTypeStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SqlTypeStrings();
        return this;
    }
    function staticGet_instance() {
        if (::SqlTypeStrings.jclinitstate[0] != 3) {
            ::jclinit(::SqlTypeStrings);
            if (!("SqlTypeStrings.instance" in ::jstatic)) {
                ::jstatic["SqlTypeStrings.instance"] <- null;
                ::jstatic["SqlTypeStrings.instance"] <- ::SqlTypeStrings().jinit_SqlTypeStrings_0();
            }
        }
        return ::jstatic["SqlTypeStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::SqlTypeStrings.jclinitstate[0] != 3) ::jclinit(::SqlTypeStrings);
        ::jstatic["SqlTypeStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SqlTypeStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SqlTypeStrings.staticGet_instance();
    }
}


