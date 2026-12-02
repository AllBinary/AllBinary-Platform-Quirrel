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
// package org.allbinary.graphics.j2me.workarea.color

::ColorChooser <- class(::JPanel) {
    static jclassname = "ColorChooser";
    static jpackage = "org.allbinary.graphics.j2me.workarea.color";
    static jinterfaces = " ";
    jColorChooser1 = null;

    function initFields_ColorChooser() {
        this.jColorChooser1 = null;
    }
    

    function jinit_ColorChooser_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ColorChooser();
        this.initComponents_0();
        return this;
    }
    

    function initComponents_0() {
        this.jColorChooser1 = ::JColorChooser().jinit_JColorChooser_0();
        this.setLayout_1(::BorderLayout().jinit_BorderLayout_0());
        this.add_2(this.jColorChooser1, ::BorderLayout.staticGet_CENTER());
    }
}


