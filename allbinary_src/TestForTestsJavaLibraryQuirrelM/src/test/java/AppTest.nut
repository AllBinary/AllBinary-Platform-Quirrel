// Generated Code Do Not Modify

::AppTest <- class(::JObject) {
    static jclassname = "AppTest";
    static jpackage = "";
    static jinterfaces = " ";

    function initFields_AppTest() {
    }

    function jinit_AppTest_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AppTest();
        return this;
    }
    

    function testAddition_0() {
        ::Assertions.assertEquals_2(2, ::jint(1 + 1));
    }
    

    function testStringEquality_0() {
        local expected = "Hello World!";
        local actual = "Hello World!";
        ::Assertions.assertEquals_2(expected, actual);
    }
    

    function testBooleanAssertions_0() {
        ::Assertions.assertTrue_1(true);
        ::Assertions.assertFalse_1(false);
    }
}


