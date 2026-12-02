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
// package org.allbinary.graphics.j2me.workarea.tools

::ToolJPanel <- class(::JPanel) {
    static jclassname = "ToolJPanel";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";
    arcJButton = null;
    charJButton = null;
    colorJList = null;
    colorJPanel = null;
    dottedArcJButton = null;
    dottedFillArcJButton = null;
    dottedFillRectJButton = null;
    dottedFillRountRectJButton = null;
    dottedLineJButton = null;
    dottedRectButton = null;
    fillArcJButton = null;
    fillRectJButton = null;
    fillRoundRectJButton = null;
    imageJButton = null;
    lineJButton = null;
    rectJButton = null;
    roundRectJButton = null;
    stringJButton = null;

    function initFields_ToolJPanel() {
        this.arcJButton = null;
        this.charJButton = null;
        this.colorJList = null;
        this.colorJPanel = null;
        this.dottedArcJButton = null;
        this.dottedFillArcJButton = null;
        this.dottedFillRectJButton = null;
        this.dottedFillRountRectJButton = null;
        this.dottedLineJButton = null;
        this.dottedRectButton = null;
        this.fillArcJButton = null;
        this.fillRectJButton = null;
        this.fillRoundRectJButton = null;
        this.imageJButton = null;
        this.lineJButton = null;
        this.rectJButton = null;
        this.roundRectJButton = null;
        this.stringJButton = null;
    }
    

    function jinit_ToolJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ToolJPanel();
        this.initComponents_0();
        return this;
    }
    

    function initComponents_0() {
        this.lineJButton = ::JButton().jinit_JButton_0();
        this.rectJButton = ::JButton().jinit_JButton_0();
        this.arcJButton = ::JButton().jinit_JButton_0();
        this.stringJButton = ::JButton().jinit_JButton_0();
        this.charJButton = ::JButton().jinit_JButton_0();
        this.roundRectJButton = ::JButton().jinit_JButton_0();
        this.imageJButton = ::JButton().jinit_JButton_0();
        this.fillArcJButton = ::JButton().jinit_JButton_0();
        this.fillRectJButton = ::JButton().jinit_JButton_0();
        this.fillRoundRectJButton = ::JButton().jinit_JButton_0();
        this.dottedLineJButton = ::JButton().jinit_JButton_0();
        this.dottedRectButton = ::JButton().jinit_JButton_0();
        this.dottedArcJButton = ::JButton().jinit_JButton_0();
        this.dottedFillRectJButton = ::JButton().jinit_JButton_0();
        this.dottedFillArcJButton = ::JButton().jinit_JButton_0();
        this.dottedFillRountRectJButton = ::JButton().jinit_JButton_0();
        this.colorJPanel = ::JPanel().jinit_JPanel_0();
        this.colorJList = ::JList().jinit_JList_0();
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(17, 1));
        this.lineJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.lineJButton.setText_1(::LinesGraphicItem.getStaticName_0());
        this.lineJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mouseClicked_1(evt) {
                this.lineJButtonMouseClicked_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.lineJButton);
        this.rectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.rectJButton.setText_1("Rect");
        this.rectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mouseClicked_1(evt) {
                this.rectJButtonMouseClicked_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.rectJButton);
        this.arcJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.arcJButton.setText_1("Arc");
        this.arcJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.arcJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.arcJButton);
        this.stringJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.stringJButton.setText_1("String");
        this.stringJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.stringJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.stringJButton);
        this.charJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.charJButton.setText_1("Char");
        this.charJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.charJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.charJButton);
        this.roundRectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.roundRectJButton.setText_1("Round Rect");
        this.roundRectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.roundRectJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.roundRectJButton);
        this.imageJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.imageJButton.setText_1("Image");
        this.imageJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.imageJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.imageJButton);
        this.fillArcJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.fillArcJButton.setText_1("Fill Arc");
        this.fillArcJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.fillArcJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.fillArcJButton);
        this.fillRectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.fillRectJButton.setText_1("Fill Rect");
        this.fillRectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.fillRectJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.fillRectJButton);
        this.fillRoundRectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.fillRoundRectJButton.setText_1("Fill Rnd Rect");
        this.fillRoundRectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.fillRoundRectJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.fillRoundRectJButton);
        this.dottedLineJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedLineJButton.setText_1("Dot Line");
        this.dottedLineJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedLineJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedLineJButton);
        this.dottedRectButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedRectButton.setText_1("Dot Rect");
        this.dottedRectButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedRectButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedRectButton);
        this.dottedArcJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedArcJButton.setText_1("Dot Arc");
        this.dottedArcJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedArcJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedArcJButton);
        this.dottedFillRectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedFillRectJButton.setText_1("Dot Fill Rect");
        this.dottedFillRectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedFillRectJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedFillRectJButton);
        this.dottedFillArcJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedFillArcJButton.setText_1("Dot Fill Arc");
        this.dottedFillArcJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedFillArcJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedFillArcJButton);
        this.dottedFillRountRectJButton.setFont_1(::Font().jinit_Font_3("Dialog", 0, 10));
        this.dottedFillRountRectJButton.setText_1("Dot Fill Rnd Rect");
        this.dottedFillRountRectJButton.addMouseListener_1((class(::MouseAdapter) {
            

            function mousePressed_1(evt) {
                this.dottedFillRountRectJButtonMousePressed_1(evt);
            }
        })().jinit_MouseAdapter_0());
        this.add_1(this.dottedFillRountRectJButton);
        this.colorJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.colorJPanel.add_1(this.colorJList);
        this.add_1(this.colorJPanel);
    }
    

    function dottedFillRountRectJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedFillRountRectJButton.getText_0());
    }
    

    function dottedFillArcJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedFillArcJButton.getText_0());
    }
    

    function dottedFillRectJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedFillRectJButton.getText_0());
    }
    

    function dottedArcJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedArcJButton.getText_0());
    }
    

    function dottedRectButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedRectButton.getText_0());
    }
    

    function dottedLineJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.dottedLineJButton.getText_0());
    }
    

    function fillRoundRectJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.fillRoundRectJButton.getText_0());
    }
    

    function fillRectJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.fillRectJButton.getText_0());
    }
    

    function fillArcJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.fillArcJButton.getText_0());
    }
    

    function imageJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.imageJButton.getText_0());
    }
    

    function roundRectJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.roundRectJButton.getText_0());
    }
    

    function charJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.charJButton.getText_0());
    }
    

    function stringJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.stringJButton.getText_0());
    }
    

    function arcJButtonMousePressed_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.arcJButton.getText_0());
    }
    

    function rectJButtonMouseClicked_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.rectJButton.getText_0());
    }
    

    function lineJButtonMouseClicked_1(evt) {
        ::ToolFactory.getInstance_0().setSelectedTool_1(this.lineJButton.getText_0());
    }
}


