// Generated Code Do Not Modify
// package org.allbinary.graphics.form

::PaintableForm <- class(::ABCustomForm) {
    static jclassname = "PaintableForm";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    static jclinitstate = [0, "PaintableForm"];
    canvasStrings = null;
    rectangle = null;
    x = 0;
    y = 0;
    formType = null;

    function initFields_PaintableForm() {
        this.canvasStrings = ::CanvasStrings.getInstance_0();
        this.rectangle = ::RectangleFactory.staticGet_SINGLETON();
        ;
        ;
        this.formType = ::FormTypeFactory.getInstance_0().NULL_FORM_TYPE;
    }
    function staticGet_NULL_PAINTABLE_FORM() {
        if (::PaintableForm.jclinitstate[0] != 3) {
            ::jclinit(::PaintableForm);
            if (!("PaintableForm.NULL_PAINTABLE_FORM" in ::jstatic)) {
                ::jstatic["PaintableForm.NULL_PAINTABLE_FORM"] <- null;
                ::jstatic["PaintableForm.NULL_PAINTABLE_FORM"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["PaintableForm.NULL_PAINTABLE_FORM"];
    }
    function staticSet_NULL_PAINTABLE_FORM(value) {
        if (::PaintableForm.jclinitstate[0] != 3) ::jclinit(::PaintableForm);
        ::jstatic["PaintableForm.NULL_PAINTABLE_FORM"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PaintableForm, ["NULL_PAINTABLE_FORM"]);
    }
    

    function getNullPaintableForm_0() {
        if (::PaintableForm.jclinitstate[0] != 3) ::jclinit(::PaintableForm);
        if ((::PaintableForm.staticGet_NULL_PAINTABLE_FORM() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::PaintableForm.staticSet_NULL_PAINTABLE_FORM(::PaintableForm().jinit_PaintableForm_4(::StringUtil.getInstance_0().EMPTY_STRING, ::jnewarray(0, null), ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE));
        }
        return ::PaintableForm.staticGet_NULL_PAINTABLE_FORM();
    }
    

    function jinit_PaintableForm_4(title, items, backgroundBasicColor, foregroundBasicColor) {
        if (::PaintableForm.jclinitstate[0] != 3) ::jclinit(::PaintableForm);
        ::ABCustomForm.jinit_ABCustomForm_4.call(this, title, items, backgroundBasicColor, foregroundBasicColor);
        this.initFields_PaintableForm();
        this.setSelectedIndex_1(0);
        return this;
    }
    

    function init_2(rectangle, formType) {
        this.rectangle = rectangle;
        local point = this.rectangle.getPoint_0();
        this.x = point.getX_0();
        this.y = point.getY_0();
        this.formType = formType;
    }
    

    function getWidth_0() {
        return this.rectangle.getWidth_0();
    }
}


