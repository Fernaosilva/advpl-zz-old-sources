#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "AP5MAIL.CH"  
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Classe Componente.

@author Alexander Santos
@since 14/02/2012
@version P11
/*/
//-------------------------------------------------------------------
CLASS WCComponent
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿟ipo de componente C - Combo, F - Field e B - Button
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cTp	 		AS STRING       
DATA cType	 		AS STRING       
DATA cName 			AS STRING
DATA cTitle	 		AS STRING
DATA cSize	 		AS STRING
DATA cHelpBtn		AS STRING HIDDEN	//Help Btn Img 	
DATA cImg			AS STRING HIDDEN 	//Caminho, nome e extensao da img Ex.:"/chk.gif"
DATA lOb			AS BOOLEAN HIDDEN	//Obrigatorio
DATA lDi			AS BOOLEAN HIDDEN	//Disabled
DATA lRO			AS BOOLEAN HIDDEN	//ReadOnly
DATA cJSKeyPre		AS STRING HIDDEN	//(Combo e Field)
DATA cJSKeyDown		AS STRING HIDDEN	//(Combo e Field)
DATA cJSBlur		AS STRING HIDDEN	//(Combo e Field)
DATA cJSFocOut		AS STRING HIDDEN	//(Combo e Field)
DATA cJSFocus		AS STRING HIDDEN	//(Combo e Field)
DATA cJSChange		AS STRING HIDDEN	//(Combo e Field)   
DATA cToolTip		AS STRING HIDDEN	//(Combo e Field)
DATA lNewLine		AS BOOLEAN HIDDEN	//Se este componente sera criado em uma linha nova
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿌linhamento no top ou bottom
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA lTop			AS STRING HIDDEN
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do Browse Grid
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cWidthBrw		AS STRING HIDDEN 	//Largura do Conteiner DIV do browse
DATA cHeightBrw		AS STRING HIDDEN 	//Altura do Conteiner DIV do browse
DATA cSpaceBrw		AS STRING HIDDEN 	//Espace referente ao obj acima posicionado
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do FieldSet
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cTitLegen		AS STRING HIDDEN 	//Titulo da legenda fieldset
DATA cWidth			AS STRING HIDDEN 	//Largura do fieldset
DATA cPx			AS STRING HIDDEN 	//Padding do fieldset
DATA cPxLeft		AS STRING HIDDEN	//Padding-Left do FieldSet
DATA cFormatF		AS STRING HIDDEN	//Field em formulario
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do Combo
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA xSession	 	AS STRING HIDDEN    //HttpSession com dados do combo
DATA lDig			AS BOOLEAN HIDDEN	//Digitacao com pesquisa no combo box

DATA lBoxTxtInf	AS BOOLEAN HIDDEN	//Imprime box ao redor do texto informa豫o

DATA cJsFBtn		AS STRING HIDDEN 	//Inclui um botao ao lado do combo
DATA cJsFBtL		AS STRING HIDDEN 	//Inclui um botao ao lado do combo
DATA cJsHelp		AS STRING HIDDEN 	//Inclui um botao ao lado do combo
DATA cHelp			AS STRING HIDDEN 	//Inclui um help para o combo
DATA lNoIte			AS BOOLEAN HIDDEN	//Se exibe a opcao selecione um item quando disabled
DATA cDefault		AS STRING HIDDEN	//Valor default para o combo
DATA lName			AS STRING HIDDEN	//Se a propriedade para montar o combo pela session sera cName ou cDescription
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do Campo
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cMLength		AS STRING HIDDEN
DATA cValue			AS STRING HIDDEN
DATA cJsFF3			AS STRING HIDDEN	//Inclui um F3 ao lado do campo
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do Botao
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cJsFunc		AS STRING HIDDEN
DATA cAlign			AS STRING HIDDEN
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do TextInfo
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cCss			AS STRING HIDDEN
DATA cText			AS STRING HIDDEN
DATA cWidthTI		AS STRING HIDDEN 	//Largura do Texto informativo

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do TextArea
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA cColsArea	AS STRING HIDDEN
DATA cRowsArea	AS STRING HIDDEN
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿛ropriedade do Array da Combo
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
DATA aArrCombo	AS ARRAY HIDDEN

DATA lTagTDIE			AS STRING HIDDEN	//Se a propriedade para montar o combo pela session sera cName ou cDescription
DATA cImgWidth	AS STRING HIDDEN
DATA cImgHeight	AS STRING HIDDEN

DATA lOpenGrp	AS BOOLEAN HIDDEN //Informa se o componente deve abrir um grupo
DATA lCloseGrp	AS BOOLEAN HIDDEN //Informa se o componente deve fechar um grupo

METHOD New() Constructor

METHOD setType()
METHOD getType()

METHOD setJSKeyPre()
METHOD getJSKeyPre()

METHOD setJSKeyDown()
METHOD getJSKeyDown()

METHOD setJSBlur()
METHOD getJSBlur()

METHOD setJSFocOut()
METHOD getJSFocOut()


METHOD setJSHelp()
METHOD getJSHelp()

METHOD setJSFocus()
METHOD getJSFocus()
                
METHOD setJsFBtL()
METHOD getJsFBtL()

METHOD setJSChange()
METHOD getJSChange()

METHOD setSession()
METHOD getSession()

METHOD setDig()
METHOD getDig()

METHOD setNoIte()
METHOD getNoIte()

METHOD setJsFBtn()
METHOD getJsFBtn()

METHOD setHelp()
METHOD getHelp()

METHOD setMLength()
METHOD getMLength()

METHOD setValue()
METHOD getValue()

METHOD setDefCB()
METHOD getDefCB()

METHOD setJsFF3()
METHOD getJsFF3()

METHOD setJsFunc()
METHOD getJsFunc()

METHOD setNewLine()
METHOD getNewLine()

METHOD setObrigat()
METHOD getObrigat()

METHOD setDisable()
METHOD getDisable()

METHOD setReadOnly()
METHOD getReadOnly()

METHOD getToolTip()
METHOD setToolTip()

METHOD setHelpBtn()
METHOD getHelpBtn()

METHOD setImgBtn()
METHOD getImgBtn()

METHOD setBrWidth()
METHOD getBrWidth()

METHOD setBrHeight()
METHOD getBrHeight()

METHOD getIsFieldSet()
METHOD setIsFieldSet()

METHOD getBoxTxtInf()
METHOD setNoBoxInf()

METHOD setTop()
METHOD getTop()

METHOD getTitLegend()
METHOD getFSWidth()
METHOD getFSPx()
METHOD getFSPxLeft()

METHOD getFormatF()

METHOD setCss()
METHOD getCss()

METHOD setText()
METHOD getText()   

METHOD setWidthTI()
METHOD getWidthTI()

METHOD setAlign()
METHOD getAlign()

METHOD setPosicao()
METHOD getPosicao()
METHOD setIsName()
METHOD getIsName()
METHOD setColsArea()
METHOD getColsArea()

METHOD setRowsArea()
METHOD getRowsArea()

METHOD setArrCombo()
METHOD getArrCombo()

METHOD getTagTDIE()
METHOD setNoTagTDIE()

METHOD setImgWidth()
METHOD getImgWidth()

METHOD setImgHeight()
METHOD getImgHeight()

METHOD setOpenGrp()
METHOD getOpenGrp()

METHOD setCloseGrp()
METHOD getCloseGrp()

ENDCLASS
//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor da Class

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD New(cTp,cName,cTitle,cSize,cMLength,lOb,lDi,lRO) CLASS WCComponent
DEFAULT cTitle	:= "&nbsp;"
DEFAULT cSize	:= ""
DEFAULT cMLength:= "0"
DEFAULT lOb		:= .F.
DEFAULT lDi		:= .F.
DEFAULT lRO		:= .F.  

::cTp			:= cTp
::cName 		:= cName
::cTitle	 	:= cTitle               
::cSize	 		:= cSize
::cMLength		:= cMLength
::lOb			:= lOb
::lDi			:= lDi
::lRO			:= lRO
::cType			:= "text"
::cImg 			:= "/chk.gif"
::cHelpBtn 		:= "Pesquisa"
::cJSKeyPre		:= ""
::cJSKeyDown	:= ""
::cJSBlur		:= ""
::cJSFocOut		:= ""
::cJSFocus		:= ""
::cJSChange		:= ""
::lNewLine		:= .f.
::cTitLegen		:= ""
::lDig			:= .F.
::lNoIte		:= .F.
::xSession	 	:= ""
::cJsFBtn		:= ""
::cJsFBtL		:= ""
::cHelp			:= ""
::cValue		:= ""
::cJsFF3		:= ""
::cJsFunc		:= ""
::cAlign		:= ""
::cWidth		:= ""
::cWidthBrw		:= ""
::cHeightBrw	:= ""
::cPx			:= ""
::cPxLeft		:= ""
::lTop			:= .f.
::cFormatF		:= 'H'
::cCss			:= ""
::cText			:= ""
::cWidthTI		:= ""
::cJsHelp		:= ""
::cToolTip		:= ""
::cSpaceBrw		:= ""
::lBoxTxtInf		:= .T.
::aArrCombo		:= {}
::lTagTDIE			:= .T.
::cImgWidth		:= ""
::cImgHeight		:= ""
::lOpenGrp			:= .F.
::lCloseGrp		:= .F.
//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
//쿑im do Methodo
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴
Return Self       
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta o type do componente input

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setType(cType) CLASS WCComponent
::cType := cType
Return   
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o type do componente input

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getType() CLASS WCComponent
Return(::cType)   
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a funcao OnKeyPress (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJSKeyPre(cJSKeyPre) CLASS WCComponent
::cJSKeyPre := cJSKeyPre
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a funcao OnKeyPress (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJSKeyPre() CLASS WCComponent
Return(::cJSKeyPre)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a funcao OnKeyDown (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJSKeyDown(cJSKeyDown) CLASS WCComponent
::cJSKeyDown := cJSKeyDown
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a funcao OnKeyDown (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJSKeyDown() CLASS WCComponent
Return(::cJSKeyDown)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a funcao OnBlur (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJSBlur(cJSBlur) CLASS WCComponent
::cJSBlur := cJSBlur
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a funcao OnBlur (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJSBlur() CLASS WCComponent
Return(::cJSBlur)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a funcao OnFocus (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJSFocOut(cJSFocOut) CLASS WCComponent
::cJSFocOut := cJSFocOut
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a funcao OnFocus (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJSFocOut() CLASS WCComponent
Return(::cJSFocOut)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a funcao OnChange (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJSChange(cJSChange) CLASS WCComponent
::cJSChange := cJSChange
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a funcao OnChange (ComboBox ou Field)

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJSChange() CLASS WCComponent
Return(::cJSChange)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a HttpSession para carga do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setSession(xSession) CLASS WCComponent
::xSession := xSession
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a HttpSession para carga do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getSession() CLASS WCComponent
Return(::xSession)

/*/{Protheus.doc} WCComponent
Seta a HttpSession para carga do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setToolTip(cTool) CLASS WCComponent
::cToolTip := cTool
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a HttpSession para carga do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getToolTip() CLASS WCComponent
Return(::cToolTip)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta O combobox tsera o recurso de digitacao

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setDig() CLASS WCComponent
::lDig := .T.
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
retorna se o combobox tera o recurso de digitacao

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getDig() CLASS WCComponent
Return(::lDig)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta se a opcao "selecione um item" sera mostrada quando disable = tru

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setNoIte() CLASS WCComponent
::lNoIte := .T.
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
retorna se a opcao "selecione um item" sera mostrada quando disable = tru

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getNoIte() CLASS WCComponent
Return(::lNoIte)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJsFBtn(cJsFBtn) CLASS WCComponent
::cJsFBtn := cJsFBtn
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJsFBtn() CLASS WCComponent
Return(::cJsFBtn)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJsFBtL(cJsFBtL) CLASS WCComponent
::cJsFBtL := cJsFBtL
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJsFBtL() CLASS WCComponent
Return(::cJsFBtL)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJsHelp(cJsFHelp) CLASS WCComponent
::cJsHelp := cJsFHelp
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna inclui botao ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJsHelp() CLASS WCComponent
Return(::cJsHelp)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Inclui botao de help ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setHelp(cHelp) CLASS WCComponent
::cHelp := cHelp
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna se inclui botao de help ao lado do combobox

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getHelp() CLASS WCComponent
Return(::cHelp)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
MaxLength do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setMLength(cMLength) CLASS WCComponent
::cMLength := cMLength
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna MaxLength do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getMLength() CLASS WCComponent
Return(::cMLength)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Valor default do combo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setDefCB(cDefault) CLASS WCComponent
::cDefault := cDefault
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
retorna default do combo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getDefCB() CLASS WCComponent
Return(::cDefault)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Valor padrao do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setValue(cValue) CLASS WCComponent
::cValue := cValue
Return     
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
retorna Valor padrao do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getValue() CLASS WCComponent
Return(::cValue)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Botao de F3 ao lado do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJsFF3(cJsFF3) CLASS WCComponent
::cJsFF3 := cJsFF3
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna botao de F3 ao lado do campo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJsFF3() CLASS WCComponent
Return(::cJsFF3)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Funcao a ser executado pelo botao de navegacao

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setJsFunc(cJsFunc) CLASS WCComponent
::cJsFunc := cJsFunc
Return          
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna Funcao a ser executado pelo botao

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getJsFunc() CLASS WCComponent
Return(::cJsFunc)   
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta se este componente e os proximos serao criados em uma linha nova

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setNewLine() CLASS WCComponent
::lNewLine := .T.
Return          
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna se esta componenete deve ser criado em uma nova linha

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getNewLine() CLASS WCComponent
Return(::lNewLine)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta componente como obrigatorio

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setObrigat() CLASS WCComponent
::lOb := .T.
Return  
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna componente como obrigatorio

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getObrigat() CLASS WCComponent
Return(::lOb)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta componente como Disabled

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setDisable(lDi) CLASS WCComponent
Default lDi := .T.
::lDi := lDi
Return          
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna componente como Disabled

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getDisable() CLASS WCComponent
Return(::lDi)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta componente como ReadOnly

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setReadOnly() CLASS WCComponent
::lRO := .T.
Return            
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna componente como ReadOnly

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getReadOnly() CLASS WCComponent
Return(::lRO)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta help do button de img

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setHelpBtn(cHelpBtn) CLASS WCComponent
::cHelpBtn := cHelpBtn
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna help do button de img

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getHelpBtn() CLASS WCComponent
Return(::cHelpBtn)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta nome da img do button de img

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setImgBtn(cImg) CLASS WCComponent
::cImg := cImg
Return                 
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna nome da img do button de img

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getImgBtn() CLASS WCComponent
Return(::cImg) 
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta lagura do Browse Grid

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setBrWidth(cWidthBrw) CLASS WCComponent
::cWidthBrw := cWidthBrw
Return                 
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna lagura do BrowseGrid

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getBrWidth() CLASS WCComponent
Return(::cWidthBrw)       
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta altura do Browse Grid

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setBrHeight(cHeightBrw) CLASS WCComponent
::cHeightBrw := cHeightBrw
Return                 
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna Altura do BrowseGrid

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getBrHeight() CLASS WCComponent
Return(::cHeightBrw)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta se e alinhamento bottom ou top

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setTop() CLASS WCComponent
::lTop := .t.
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna se e alinhamento bottom ou top

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getTop() CLASS WCComponent
Return(::lTop)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o nome do groupo do componente

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
METHOD getIsFieldSet() CLASS WCComponent
Return( !Empty(::cTitLegen) )
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta o nome do groupo do componente

@author Everton Mateus Fernandes
@since 07/11/2013
@version P11
/*/
METHOD setIsFieldSet(cTitLegen) CLASS WCComponent
::cTitLegen := cTitLegen
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o nome do groupo do componente

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getTitLegend() CLASS WCComponent
Return ::cTitLegen
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna lagura do fieldset

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getFSWidth() CLASS WCComponent
Return(::cWidth)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna padding do fieldset

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getFSPx() CLASS WCComponent
Return(::cPx)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna Padding-Left do fieldSet

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getFSPxLeft() CLASS WCComponent
Return(::cPxLeft)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna cFormatF do fieldSet

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getFormatF() CLASS WCComponent
Return(::cFormatF)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta o css d div de texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setCss(cCss) CLASS WCComponent
::cCss := cCss
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o css da div de texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getCss() CLASS WCComponent
Return(::cCss)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta o texto da div de texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setText(cText) CLASS WCComponent
::cText := cText
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o Texto div de texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getText() CLASS WCComponent
Return(::cText)    
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta largura da div do texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setWidthTI(cWidthTI) CLASS WCComponent
::cWidthTI := cWidthTI
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna largura da div de texto informativo

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getWidthTI() CLASS WCComponent
Return(::cWidthTI)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta se o botao vai posiconal no bottom

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setAlign(cAlign) CLASS WCComponent
::cAlign := cAlign
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna se o posicionamento do botao sera no bottom

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getAlign() CLASS WCComponent
Return(::cAlign)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta o espacamento referente ao obj acima posicionado

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setPosicao(cSpaceBrw) CLASS WCComponent
::cSpaceBrw := cSpaceBrw
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna o espacamento para posicionamento do browse

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getPosicao() CLASS WCComponent
Return(::cSpaceBrw)
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta se pega na session para montar o combo sera pela coluna cName

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD setIsName() CLASS WCComponent
::lName := .t.
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna se pega na session para montar o combo pelo cName ou cDescription

@author Alexander Santos
@since 16/02/2011
@version P11
/*/
//-------------------------------------------------------------------
METHOD getIsName() CLASS WCComponent
Return(::lName)


//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a quantidade de colunas do TextArea

@author Rogerio Tabosa
@since 18/03/2013
@version P11
/*/
//-------------------------------------------------------------------
METHOD setColsArea(cColsArea) CLASS WCComponent
::cColsArea := cColsArea
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a quantidade de colunas do TextArea

@author Rogerio Tabosa
@since 18/03/2013
@version P11
/*/
//-------------------------------------------------------------------
METHOD getColsArea() CLASS WCComponent
Return(::cColsArea)


//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Seta a quantidade de linhas do TextArea

@author Rogerio Tabosa
@since 18/03/2013
@version P11
/*/
//-------------------------------------------------------------------
METHOD setRowsArea(cRowsArea) CLASS WCComponent
::cRowsArea := cRowsArea
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a quantidade de linhas do TextArea

@author Rogerio Tabosa
@since 18/03/2013
@version P11
/*/
//-------------------------------------------------------------------
METHOD getRowsArea() CLASS WCComponent
Return(::cRowsArea)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
retorna se o TextInf tera o box na pagina

@author Rogerio Tabosa
@since 26/03/2013
@version P118
/*/
//-------------------------------------------------------------------
METHOD getBoxTxtInf() CLASS WCComponent
Return(::lBoxTxtInf)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
atribui que o textinf nao tera o box ao redor

@author Rogerio Tabosa
@since 26/03/2013
@version P118
/*/
//-------------------------------------------------------------------
METHOD setNoBoxInf() CLASS WCComponent
::lBoxTxtInf := .F.
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Atribui o array de uma Combo (quando nao utilizado Session)

@author Rogerio Tabosa
@since 18/01/2014
@version P11
/*/
//-------------------------------------------------------------------
METHOD setArrCombo(aArray) CLASS WCComponent
::aArrCombo := aArray
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Retorna a quantidade de linhas do TextArea

@author Rogerio Tabosa
@since 18/03/2013
@version P11
/*/
//-------------------------------------------------------------------
METHOD getArrCombo() CLASS WCComponent
Return(::aArrCombo)


//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Desabilita a TAG de compatibilidade com versoes anteriores do IE
/*/
//-------------------------------------------------------------------
METHOD getTagTDIE() CLASS WCComponent
Return(::lTagTDIE)

//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
atribui que o textinf nao tera o box ao redor

@author Rogerio Tabosa
@since 26/03/2013
@version P118
/*/
//-------------------------------------------------------------------
METHOD setNoTagTDIE() CLASS WCComponent
::lTagTDIE := .F.
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} WCComponent
Define o tamanho da imagem a ser inserida

@author Rogerio Tabosa
@since 26/03/2013
@version P118
/*/
//-------------------------------------------------------------------
METHOD setImgWidth(cWidth) CLASS WCComponent
::cImgWidth := cWidth
Return

METHOD getImgWidth() CLASS WCComponent
Return(::cImgWidth)

METHOD setImgHeight(cHeight) CLASS WCComponent
::cImgHeight := cHeight
Return

METHOD getImgHeight() CLASS WCComponent
Return(::cImgHeight)
//------------------ FIM IMAGEM -------------------------------------


METHOD setOpenGrp(lOpenGrp) CLASS WCComponent
DEFAULT lOpenGrp := .F.
::lOpenGrp := lOpenGrp
Return

METHOD getOpenGrp() CLASS WCComponent
Return(::lOpenGrp)

METHOD setCloseGrp(lCloseGrp) CLASS WCComponent
DEFAULT lCloseGrp := .F.
::lCloseGrp := lCloseGrp
Return

METHOD getCloseGrp() CLASS WCComponent
Return(::lCloseGrp)

//-------------------------------------------------------------------
METHOD setJSFocus(cJSFocus) CLASS WCComponent
::cJSFocus := cJSFocus
Return     
//-------------------------------------------------------------------

//-------------------------------------------------------------------
METHOD getJSFocus() CLASS WCComponent
Return(::cJSFocus)
//-------------------------------------------------------------------


//------------------ FIM Open group -------------------------------------

/*/
複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複
굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇
굇旼컴컴컴컴컫컴컴컴컴컴컴컫컴컴컴컫컴컴컴컴컴컴컴컴컴컴쩡컴컴컫컴컴컴컴컴엽굇
굇쿑uncao    �__WCComponent� Autor � Totvs			    � Data � 30/03/10 낢굇
굇쳐컴컴컴컴컵컴컴컴컴컴컴컨컴컴컴컨컴컴컴컴컴컴컴컴컴컴좔컴컴컨컴컴컴컴컴눙굇
굇쿏escricao � Somente para compilar a class							  낢굇
굇읕컴컴컴컴컨컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴袂굇
굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇
賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽
/*/
Function __WCComponent
Return
