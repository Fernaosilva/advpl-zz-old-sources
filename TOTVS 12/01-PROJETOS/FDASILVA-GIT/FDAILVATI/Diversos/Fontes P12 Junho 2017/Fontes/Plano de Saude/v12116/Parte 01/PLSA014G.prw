#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include "topconn.ch"
#Include "APWIZARD.CH"    
#Include "FWBROWSE.CH"
#Include "PLSA014G.CH"



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRJGENT
Exibir dialog para reajuste de preços das tabelas B22 e B23

@author  Renan Martins
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Function PLSRJGENT
Local cCodTab	:= B22->B22_CODTAB
Local cCodInt	:= B22->B22_CODINT
Local cDesOri := B22->B22_DESCRI
Local cTabDes := ProxSqnT(cCodInt)
Local cDesDes := B22->B22_DESCRI
Local dDataAt := B22->B22_DATFIM
Local dDataIn := B22->B22_DATINI

Local oDlg
Local nOpca   := 0
Local dDatFim := STOD("")
Local oGetDat

	
Local nUsPco := 0
Local nTipoUsPco
Local lChkUsPco := .F.
Local oGetUsPco
Local oChkUsPco

Local nVrPco := 0
Local nTipoVrPco
Local lChkVrPco := .F.
Local oGetVrPco
Local oChkVrPco

Local nUsRco := 0
Local nTipoUsRco
Local lChkUsRco := .F.
Local oGetUsRco

Local nVrRco := 0
Local nTipoVrRco
Local lChkVrRco := .F.
Local oGetVrRco

Local nUsPpp := 0
Local nTipoUsPpp
Local lChkUsPpp := .F.
Local oGetUsPpp

Local nVrPpp := 0
Local nTipoVrPpp
Local lChkVrPpp := .F.
Local oGetVrPpp 

Local nUsRpp := 0
Local nTipoUsRpp
Local lChkUsRpp := .F. 
Local oGetUsRpp

Local nVrRpp := 0
Local nTipoVrRpp
Local lChkVrRpp := .F.   
Local oGetVrRpp

Local nBanDap := 0
Local nTipoBanDap
Local lChkBanDap := .F.  
Local oGetBanDap

Local nBanDar := 0
Local nTipoBanDar
Local lChkBanDar := .F.
Local oGetBanDar

Local nUCO := 0
Local nTipoUCO
Local lChkUCO := .F.
Local oGetUCO

Local lChkAplica := .F.
Local oGroup    

Local lRet := .F.

Local oSize := FwDefSize():New( .F. )

Private cCodProDE	:= Space(18)
Private cCodProAT	:= Space(18)
Private oProAT	:= Nil
Private oProDE	:= Nil


If !Empty(dDataAt)
	MsgStop(STR0004)//"Copia abortada! Data Vigencia Final já informada."
	Return
EndIf

DEFINE MSDIALOG oDlg TITLE STR0001 FROM 008.2,010.3 TO 042.4,135.3 OF GetWndDefault()
  	oGroup1 := tGroup():New(35,4,90,485,STR0002,oDlg,,,.T.)//"Dados do Cadastro."
  	oGroup2 := tGroup():New(105,4,240,485,STR0003,oDlg,,,.T.)//"Preencha caso Necessário Reajuste."
      
   	@ 56,10 Say STR0007 PIXEL  //Procedimento de 
	@ 55,55 MsGet oPRODE VAR cCodProDE Size 65,08 PIXEL F3 "B23REA" Picture "@ 999999999999999999" //Valid(BloquTabPro(cCodProDE, oTabDE, oTabAT, oProAT))
	
	@ 56,140 Say STR0008 PIXEL  //Procedimento Até
	@ 56,190 MsGet oProAT VAR cCodProAT  Size 65,08 PIXEL F3 "B23REA" Picture "@ 999999999999999999"	                                                                                                                                            

	@ 76,010 Say STR0014 PIXEL  //Final da Vigência
	@ 75,55 MsGet dDatFim  Size 65,08 PIXEL  Picture "@D"	
	
	@ 115,010 Say TitX3("B23_USPCO") 	PIXEL	
	@ 115,050 CHECKBOX oChkUsPco VAR lChkUspCo PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkUspCo,;
    oGetUsPco:Disable(LmpUsPco(@nUsPco)),	oGetUsPco:Enable() ), oGetUsPco:Refresh() ) 
    oGetUsPco := TGet():New( 115,060, {|u| If( PCount() == 0, nUsPco , nUsPco  := u ) }, oDlg, 50,08 , X3Picture("B23_USPCO"),,,,,.F.,,.T.,,.F.,;
    ,.F.,.F.,,.F.,.F.,,"B23_USPCO","B23_USPCO",,,.T.,,,) 
     Eval(oChkUsPco:bChange)
	@ 115,111 Say "%" 	PIXEL	
	@ 130,050 RADIO oTipoUsPco VAR nTipoUsPco 3D SIZE 40,08 PROMPT STR0009, STR0010	PIXEL When lChkUsPco //US CO PAGTO  //"Acrescimo","Desconto"
	
	@ 115,130 Say TitX3("B23_VRPCO") 	PIXEL	
	@ 115,170 CHECKBOX oChkVrPco VAR lChkVrPco PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkVrPco, oGetVrPco:Disable(LmpVrPco(@nVrPco)),;
	oGetVrPco:Enable() ), oGetVrPco:Refresh() )//On Change ( IIf( lChkVrPco, oGetVrPco:Disable(), oGetVrPco:Enable() ))
	oGetVrPco := TGet():New( 115,180, {|u| If( PCount() == 0, nVrPco , nVrPco  := u ) }, oDlg, 50,08 , X3Picture("B23_VRPCO"),,,,,.F.,,.T.,,.F.,;
    /*{|u| If( lChkVrPco == .F., .F. , .T. ) }*/,.F.,.F.,,.F.,.F.,,"B23_VRPCO","B23_VRPCO",,,.T.,,,) 
    Eval(oChkVrPco:bChange)
	@ 115,231 Say "%" 	PIXEL	
	@ 130,170 RADIO oTipoVrPco VAR nTipoVrPco 3D SIZE 40,08 PROMPT	STR0009, STR0010 PIXEL When lChkVrPco //VL CO PAGTO             //"Acrescimo","Desconto"
       
	@ 115,250 Say TitX3("B23_USPPP") 	PIXEL	
	@ 115,290 CHECKBOX oChkUsPpp VAR lChkUsPpp PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkUsPpp,;
    oGetUsPpp: Disable(LmpUsPpp(@nUsPpp)),oGetUsPpp:Enable() ), oGetUsPpp:Refresh() )
	oGetUsPpp := TGet():New( 115,300, {|u| If( PCount() == 0, nUsPpp , nUsPpp  := u ) }, oDlg, 50,08 , X3Picture("B23_USPPP"),,,,,.F.,,.T.,,.F.,;
    ,.F.,.F.,,.F.,.F.,,"B23_USPPP","B23_USPPP",,,.T.,,,)	
    Eval(oChkUsPpp:bChange)
	@ 115,351 Say "%" 	PIXEL	
	@ 130,290 RADIO oTipoUsPpp VAR nTipoUsPpp 3D SIZE 40,08 PROMPT	STR0009, STR0010 PIXEL When lChkUsPpp//US PP PAGTO //"Acrescimo","Desconto"

	@ 115,370 Say TitX3("B23_VRPPP") 	PIXEL	
	@ 115,410 CHECKBOX oChkVrPpp VAR lChkVrPpp PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkVrPpp,;
    oGetVrPpp:Disable(LmpVrPpp(@nVrPpp)),oGetVrPpp:Enable() ), oGetVrPpp:Refresh() )
	oGetVrPpp := TGet():New( 115,420, {|u| If( PCount() == 0, nVrPpp , nVrPpp  := u ) }, oDlg, 50,08 , X3Picture("B23_VRPPP"),,,,,.F.,,.T.,,.F.,;
    ,.F.,.F.,,.F.,.F.,,"B23_VRPPP","B23_VRPPP",,,.T.,,,)	
    Eval(oChkVrPpp:bChange)
	@ 115,471 Say "%" 	PIXEL	
	@ 130,410 RADIO oTipoVrPpp VAR nTipoVrpPp 3D SIZE 40,08 PROMPT	STR0009, STR0010 PIXEL When lChkVrPpp   //VL PP PAGTO           //"Acrescimo","Desconto"
    
	
	@ 155,010 Say TitX3("B23_BANDAP") 	PIXEL	
	@ 155,050 CHECKBOX oChkBanDap VAR lChkBanDap PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkBanDap,;
    oGetBanDap:Disable(LmpBanDap(@nBanDap)),oGetBanDap:Enable() ), oGetBanDap:Refresh() )
	oGetBanDap := TGet():New( 155,060, {|u| If( PCount() == 0, nBanDap , nBanDap  := u ) }, oDlg, 50,08 , X3Picture("B23_BANDAP"),,,,,.F.,,.T.,,.F.,;
    ,.F.,.F.,,.F.,.F.,,"B23_BANDAP","B23_BANDAP",,,.T.,,,)		
    Eval(oChkBanDap:bChange)
	@ 155,111 Say "%" 	PIXEL	
	@ 170,050 RADIO oBanDap VAR nTipoBanDap 3D SIZE 40,08 PROMPT	STR0009, STR0010 PIXEL When lChkBanDap //BANDA PAGTO             //"Acrescimo","Desconto"
       
       
	@ 155,130 Say UPPER(TitX3("B23_UCO")) 	PIXEL	
	@ 155,170 CHECKBOX oChkUCO VAR lChkUCO PROMPT OemtoAnsi("") PIXEL SIZE 08,08 On Change ( IIf( !lChkUCO,;
	oGetUCO:Disable(LmpUCO(@nUCO)),oGetUCO:Enable() ), oGetUCO:Refresh() )
	oGetUCO := TGet():New( 155,180, {|u| If( PCount() == 0, nUCO , nUCO  := u ) }, oDlg, 50,08 , X3Picture("B23_UCO"),,,,,.F.,,.T.,,.F.,;
	,.F.,.F.,,.F.,.F.,,"B23_UCO","B23_UCO",,,.T.,,,)		
	Eval(oChkUCO:bChange)
	@ 155,231 Say "%" 	PIXEL	
	@ 170,170 RADIO oUCO VAR nTipoUCO 3D SIZE 40,08 PROMPT	STR0009, STR0010 PIXEL When lChkUCO //BANDA PAGTO             //"Acrescimo","Desconto"
  
	@ 155,250 CHECKBOX oChkAplica VAR lChkAplica PROMPT OemtoAnsi(STR0013) PIXEL SIZE 110,08 //"Aplicar Reajuste no Cabeçalho?"

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(lRet := VrfDtF(dDatFim),oDlg:End(),nOpca:=0)},{||nOpca:=0,oDlg:End()}) Center
									// EnchoiceBar(oDlg,{||nOpca:=1,If(lRet := !Empty(dDatFim),oDlg:End(),nOpca:=0)},{||nOpca:=0,oDlg:End()}) Center
		
If nOpca == 1 // faz a inserção da nova tabela
	IF ( PLSVERING(cCodProDE, cCodProAT) )
			ReajTbGen(cCodInt,cCodTab,cTabDes,cDesDes,dDatFim,;
			lChkUsPco,nUsPco,nTipoUsPco,lChkVrPco,nVrPco,nTipoVrPco,;
			lChkUsRco,nUsRco,nTipoUsRco,lChkVrRco,nVrRco,nTipoVrRco,;
			lChkUsPpp,nUsPpp,nTipoUsPpp,lChkVrPpp,nVrPpp,nTipoVrPpp,;
			lChkUsRpp,nUsRpp,nTipoUsRpp,lChkVrRpp,nVrRpp,nTipoVrRpp,;
			lChkBanDap,nBanDap,nTipoBanDap,lChkBanDar,nBanDar,nTipoBanDar,lChkAplica,;
			lChkUCO,nUCO,nTipoUCO,cCodProDE,cCodProAT, dDataIn)
	ENDIF
Endif

Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TitX3
Pegar título do campo conforme SX3 da tabela selecionada

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function TitX3(cCampo)

Local cTit := ""
Local aArea := sGetArea()

sGetArea(aArea,"SX3")

SX3->(DbSetOrder(2))
SX3->(MsSeek(cCampo))
cTit := X3Titulo()

sRestArea(aArea)

Return(cTit)



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpUsPco
Limpar  USPCO

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpUsPco(nUsPco)

nUsPco := 0  

Return nUsPco       



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpVrPco
Limpar  VRPCO

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpVrPco(nVrPco)

nVrPco := 0

Return nVrPco



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpUsRco
Limpar  USRCO

@author  
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function LmpUsRco(nUsRco)

nUsRco := 0

Return nUsRco



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpVrRco
Limpar  VRRCO

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpVrRco(nVrRco)

nVrRco := 0

Return nVrRco



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpUsPpp
Limpar USPPP

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpUsPpp(nUsPpp)

nUsPpp := 0

Return nUsPpp


  
//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpVrPpp
Limpar VRPPP

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpVrPpp(nVrPpp)

nVrPpp := 0

Return nVrPpp


 
//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpUsRpp
Limpar USRPPP

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpUsRpp(nUsRpp)

nUsRpp := 0

Return nUsRpp



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpVrRpp
Limpar VRPPP

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpVrRpp(nVrRpp)

nVrRpp := 0

Return nVrRpp



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpBanDap
Limpar Banda Pagamento

@author  
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function LmpBanDap(nBanDap)

nBanDap := 0

Return nBanDap



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpBanDar
Limpar Banda Recebimento

@author  
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function LmpBanDar(nBanDar)

nBanDar := 0

Return nBanDar   



//---------------------------------------------------------------------------------
/*/{Protheus.doc} LmpBanDar
Limpar Banda Recebimento

@author  
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function LmpUCO(nUCO)

nUCO := 0

Return nUCO   

//---------------------------------------------------------------------------------
/*/{Protheus.doc} BloquTabPro
Ativa ou inativa os campos de tabela ou proedimentos conforme seleção e valor

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function BloquTabPro(cValor, oCmpBloq1, oCmpBloq2, oPar) 

IF (!Empty(cValor))
	oCmpBloq1:Disable()
	oCmpBloq2:Disable()
	oPar:Enable()
ELSE
	oCmpBloq1:Enable()
	oPar:Disable()
ENDIF	
Return	



//---------------------------------------------------------------------------------
/*/{Protheus.doc} ReajTbGen
Função para reajustar os itens.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function ReajTbGen(cCodInt, cCodTab, cTabDes, cDesTab, dDatFim,;
	lChkUsPco,nUsPco,nTipoUsPco,lChkVrPco,nVrPco,nTipoVrPco,;
	lChkUsRco,nUsRco,nTipoUsRco,lChkVrRco,nVrRco,nTipoVrRco,;
	lChkUsPpp,nUsPpp,nTipoUsPpp,lChkVrPpp,nVrPpp,nTipoVrPpp,;
	lChkUsRpp,nUsRpp,nTipoUsRpp,lChkVrRpp,nVrRpp,nTipoVrRpp,;
	lChkBanDap,nBanDap,nTipoBanDap,lChkBanDar,nBanDar,nTipooBanDar,lChkAplica,;
	lChkUCO,nUCO,nTipoUCO,cCodProDE,cCodProAT, B22VIGINI)

Local nColB23   	:= Len(B23->(DbStruct()))
Local aDaDB23 	:= {}
Local nColB22   	:= Len(B22->(DbStruct()))
Local aDaDB22 	:= {}
Local nI			:= 0 
Local nJ			:= 0 	
Local nCont 		:= 0
Local lAtuaT		:= .F.

DbSelectArea("B22")
B22->(dbSetOrder(1))

If MsSeek(xFilial("B22")+cCodInt+cCodTab)

	While B22->(!Eof()) .AND. B22->(xFilial("B22")+cCodInt+cCodTab == B22->(B22_FILIAL+B22_CODINT+B22_CODTAB))
		nCont++
		aadd(aDaDB22,Array(nColB22))
		For nI := 1 to nColB22
			aDaDB22[nCont,nI] := FieldGet(nI)
		Next
		
		If !Empty(dDatFim)
			RecLock("B22",.F.)
			If B22->B22_DATINI < dDatFim
				B22->B22_DATFIM := dDatFim
			Else
				B22->B22_DATFIM := B22->B22_DATINI
			Endif
			MsUnLock()
		EndIf
		
		DbSkip()
	End
	
	If !Empty(dDatFim)
		dDatIni := dDatFim + 1
	Else
		dDatIni := dDatFim
	EndIf
	
	For nI := 1 to Len(aDaDB22)
		RecLock("B22",.T.)
		For nJ := 1 To nColB22
			B22->(FieldPut(nJ,aDaDB22[nI,nJ]))
		Next
		B22->B22_CODTAB := cTabDes
		B22->B22_DESCRI := cDesTab
		B22->B22_DATFIM := StoD('')
		B22->B22_DATINI := dDatIni
		
		If lChkAplica
			If (lChkUsPpp).AND.(nUsPpp>0).AND.(B22->B22_VPPP>0)
				If nTipoUsPpp==1
					B22->B22_VPPP := B22->B22_VPPP+(nUsPpp*B22->B22_VPPP/100)
				ElseIf nTipoUsPpp==2
					B22->B22_VPPP := B22->B22_VPPP-(nUsPpp*B22->B22_VPPP/100)
				Endif
			EndIf
			If (lChkUsRpp).AND.(nUsRpp>0).AND.(B22->B22_VRPP>0)
				If nTipoUsRpp==1
					B22->B22_VRPP := B22->B22_VRPP+(nUsRpp*B22->B22_VRPP/100)
				ElseIf nTipoUsRpp==2
					B22->B22_VRPP := B22->B22_VRPP-(nUsRpp*B22->B22_VRPP/100)
				Endif
			EndIf
			If (lChkUsPco).AND.(nUsPco>0).AND.(B22->B22_VPCO>0)
				If nTipoUsPco == 1
					B22->B22_VPCO := B22->B22_VPCO+(nUsPco*B22->B22_VPCO/100)
				ElseIf nTipoUsPco==2
					B22->B22_VPCO := B22->B22_VPCO-(nUsPco*B22->B22_VPCO/100)
				Endif
			EndIf
			If (lChkUsRco).AND.(nUsRco>0).AND.(B22->B22_VRCO>0)
				If nTipoUsRco==1
					B22->B22_VRCO := B22->B22_VRCO+(nUsRco*B22->B22_VRCO/100)
				ElseIf nTipoUsRco==2
					B22->B22_VRCO := B22->B22_VRCO-(nUsRco*B22->B22_VRCO/100)
				Endif
			EndIf
			If (lChkBanDap).AND.(nBanDap>0).AND.(B22->B22_BANDAP>0)
				If nTipoBanDap==1
					B22->B22_BANDAP := B22->B22_BANDAP+(nBanDap*B22->B22_BANDAP/100)
				ElseIf nTipoBanDap==2
					B22->B22_BANDAP := B22->B22_BANDAP-(nBanDap*B22->B22_BANDAP/100)
				Endif
			EndIf
			If (lChkBanDar).AND.(nBanDar>0).AND.(B22->B22_BANDAR>0)
				If nTipoBanDar==1
					B22->B22_BANDAR := B22->B22_BANDAR+(nBanDar*B22->B22_BANDAR/100)
				ElseIf nTipoBanDar==2
					B22->B22_BANDAR := B22->B22_BANDAR-(nBanDar*B22->B22_BANDAR/100)
				Endif
			EndIf
			If (lChkUCO).AND.(nUCO>0).AND.(B22->B22_UCO>0)
				If nTipoUCO==1
					B22->B22_UCO := B22->B22_UCO+(nUCO*B22->B22_UCO/100)
				ElseIf nTipoUCO==2
					B22->B22_UCO := B22->B22_UCO-(nUCO*B22->B22_UCO/100)
				Endif
			EndIf			

		EndIf
		
		DbUnlock()
	Next
EndIf


//Atualização dos Procedimentos da B23
nCont := 0
DbSelectArea("B23")               
B23->(dbSetOrder(1))

If MsSeek(xFilial("B23")+cCodInt+cCodTab)
	While B23->(!Eof()) .AND. B23->(xFilial("B23")+cCodInt+cCodTab == B23->(B23_FILIAL+B23_CODINT+B23_CODTAB))
		if empty(B23->B23_VIGFIM)
			nCont++
			aadd(aDaDB23,Array(nColB23))
			For nI := 1 to nColB23
				aDaDB23[nCont,nI] := FieldGet(nI)
			Next
			
			If !Empty(dDatFim)
				
				RecLock("B23",.F.)
				If B23->B23_VIGINI < dDatFim
					B23->B23_VIGFIM := dDatFim
				Else
					B23->B23_VIGFIM := B23->B23_VIGINI
				EndIf
				MsUnLock()
			EndIf
		endIf
		DbSkip()
	End
	
	For nI := 1 to Len(aDaDB23)
		
		B23->( RecLock("B23",.T.) )
		For nJ := 1 To nColB23
			B23->(FieldPut(nJ,aDaDB23[nI,nJ]))
		Next
		B23->B23_CODTAB := cTabDes
		B23->B23_VIGINI := dDatIni
		B23->B23_VIGFIM := StoD('')
		cCodAnt := aDaDB23[nI,3]
		
		IF PLSVERING (cCodProDE, cCodProAT, aDaDB23[nI,4], aDaDB23[nI,5], aDaDB23[nI,3])
		
			If (lChkUsPco).AND.(nUsPco>0).AND.(B23->B23_USPCO>0)
				If nTipoUsPco==1
					B23->B23_USPCO := B23->B23_USPCO+(nUsPco*B23->B23_USPCO/100)
				ElseIf nTipoUsPco==2
					B23->B23_USPCO := B23->B23_USPCO-(nUsPco*B23->B23_USPCO/100)
				EndIf
			EndIf
			If (lChkVrPco).AND.(nVrPco>0).AND.(B23->B23_VRPCO>0)
				If nTipoVrPco==1
					B23->B23_VRPCO := B23->B23_VRPCO+(nVrPco*B23->B23_VRPCO/100)
				ElseIf nTipoVrPco==2
					B23->B23_VRPCO := B23->B23_VRPCO-(nVrPco*B23->B23_VRPCO/100)
				EndIf
			EndIf
			If (lChkUsRco).AND.(nUsRco>0).AND.(B23->B23_USRCO>0)
				If nTipoUsRco==1
					B23->B23_USRCO := B23->B23_USRCO+(nUsRco*B23->B23_USRCO/100)
				ElseIf nTipoUsRco==2
					B23->B23_USRCO := B23->B23_USRCO-(nUsRco*B23->B23_USRCO/100)
				EndIf
			EndIf
			If (lChkVrRco).AND.(nVrRco>0).AND.(B23->B23_VRRCO>0)
				If nTipoVrRco==1
					B23->B23_VRRCO := B23->B23_VRRCO+(nVrRco*B23->B23_VRRCO/100)
				ElseIf nTipoVrRco==2
					B23->B23_VRRCO := B23->B23_VRRCO-(nVrRco*B23->B23_VRRCO/100)
				EndIf
			EndIf
			If (lChkUsPpp).AND.(nUsPpp>0).AND.(B23->B23_USPPP>0)
				If nTipoUsPpp==1
					B23->B23_USPPP := B23->B23_USPPP+(nUsPpp*B23->B23_USPPP/100)
				ElseIf nTipoUsPpp==2
					B23->B23_USPPP := B23->B23_USPPP-(nUsPpp*B23->B23_USPPP/100)
				EndIf
			EndIf
			If (lChkVrPpp).AND.(nVrPpp>0).AND.(B23->B23_VRPPP>0)
				If nTipoVrPpp==1
					B23->B23_VRPPP := B23->B23_VRPPP+(nVrPpp*B23->B23_VRPPP/100)
				ElseIf nTipoVrPpp==2
					B23->B23_VRPPP := B23->B23_VRPPP-(nVrPpp*B23->B23_VRPPP/100)
				EndIf
			EndIf
			If (lChkUsRpp).AND.(nUsRpp>0).AND.(B23->B23_USRPP>0)
				If nTipoUsRpp==1
					B23->B23_USRPP := B23->B23_USRPP+(nUsRpp*B23->B23_USRPP/100)
				ElseIf nTipoUsRpp==2
					B23->B23_USRPP := B23->B23_USRPP-(nUsRpp*B23->B23_USRPP/100)
				EndIf
			EndIf
			If (lChkVrRpp).AND.(nVrRpp>0).AND.(B23->B23_VRRPP>0)
				If nTipoVrRpp==1
					B23->B23_VRRPP := B23->B23_VRRPP+(nVrRpp*B23->B23_VRRPP/100)
				ElseIf nTipoVrRpp==2
					B23->B23_VRRPP := B23->B23_VRRPP-(nVrRpp*B23->B23_VRRPP/100)
				EndIf
			EndIf
			If (lChkBanDap).AND.(nBanDap>0).AND.(B23->B23_BANDAP>0)
				If nTipoBanDap==1
					B23->B23_BANDAP := B23->B23_BANDAP+(nBanDap*B23->B23_BANDAP/100)
				ElseIf nTipoBanDap==2
					B23->B23_BANDAP := B23->B23_BANDAP-(nBanDap*B23->B23_BANDAP/100)
				EndIf
			EndIf
			If (lChkBanDar).AND.(nBanDar>0).AND.(B23->B23_BANDAR>0)
				If nTipoBanDar==1
					B23->B23_BANDAR := B23->B23_BANDAR+(nBanDar*B23->B23_BANDAR/100)
				ElseIf nTipoBanDar==2
					B23->B23_BANDAR := B23->B23_BANDAR-(nBanDar*B23->B23_BANDAR/100)
				EndIf
			EndIf
			If (lChkUCO).AND.(nUCO>0).AND.(B23->B23_UCO>0)
				If nTipoUCO==1
					B23->B23_UCO := B23->B23_UCO+(nUCO*B23->B23_UCO/100)
				ElseIf nTipoUCO==2
					B23->B23_UCO := B23->B23_UCO-(nUCO*B23->B23_UCO/100)
				Endif
			EndIf	
		ENDIF
				
		B23->( DbUnlock() )
	Next
EndIf

//Atualizar tabelas de referência que utilizam a antiga para a nova criada.
lAtuaT := MsgYesNo(STR0020 + AllTrim(cTabDes) + STR0021 + Alltrim(cCodAnt) + STR0022) 
IIF (lAtuaT, PLSATNTPR(cCodAnt, cTabDes), "")

//Gravar na B4S os dados necessários da atualização da tabela Genérica.
PLSGRHIRJ (cCodInt, cCodTab, cTabDes, cDesTab, dDatFim, nUsPco, nVrPco, nUsRco, nVrRco,	nUsPpp, nVrPpp,;
           nUsRpp, nVrRpp, nBanDap, nBanDar, nUCO, B22VIGINI, dDatFim)

Return	



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLSVERING
Função para verificar se o usário informou os códigos dos procedimentos e para montagem de query na atualização.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Function PLSVERING (cCodDe, cCodAt, cCodPad, cCodPro, cCodTab) 
Local cCodTb 		:= IIF (Empty(cCodTab), B22->B22_CODTAB, cCodTab)    
Local cSql 		:= ""
Local cValores 	:= ""
Local lRet			:= .F.
Local cWhere		:= ""
Default cCodPad	:= ""
Default cCodPro	:= ""

IF Empty(cCodDe) .AND. Empty(cCodAt)
	alert(STR0015)  //Informe o procedimento inicial e final!
	Return lRet
ELSEIF Empty(cCodDe)
	alert(STR0016)  //Procedimento inicial não informado! Informe ao menos esta informação!
	Return lRet
ENDIF

cSql := " SELECT COUNT (B23_CODPRO) QTD "
cSql += " FROM " + RetSQLName("B23")
cSql += " WHERE B23_CODTAB = '" + cCodTb + "' "

cSql += " AND B23_CODPAD >= '" + LEFT(cCodDe,2) + "' "
cSql += " AND B23_CODPRO >= '" + RIGHT(cCodDe,16) + "' "

If ( !Empty(cCodAt) )
	cSql += " AND B23_CODPAD <= '" + LEFT(cCodAt,2) + "' "
	cSql += " AND B23_CODPRO <= '" + RIGHT(cCodAt,16) + "' "  
ENDIF

If (!Empty(cCodPad) .AND. !Empty(cCodPro))
	cSql += " AND B23_CODPAD = '" + cCodPad + "' "
	cSql += " AND B23_CODPRO = '" + cCodPro + "' "
ENDIF

cSql += " AND D_E_L_E_T_ = '' "

cQuery	:= ChangeQuery(cSql)
TcQuery cQuery New Alias "TResultP"

IF (Empty(cCodPad) .AND. Empty(cCodPro))
	//Aqui é para exibir o alerta de quantos procedimentos estão no intervalo desejado pelo usuário na hora de atualizar a tabela
	lRet := MsgYesNo(STR0018 + AllTrim(STR(TResultP->QTD)) + STR0019 )//"Deseja mesmo atualizar os " # " procedimentos encontrados de acordo com os dados informados na tabela?"
ELSE
	//se cCodPad e cCodPro estão preenchidos, é na hora da atualização de valores, para verificar se o procedimento está no intervalo e deve ser atualizado.	
	IF (TResultP->QTD > 0)
		lRet := .T.
	ELSE
		lRet := .F.
	ENDIF
ENDIF
TResultP->(DBCLOSEAREA())		
Return lRet



//---------------------------------------------------------------------------------
/*/{Protheus.doc} ProxSqnT
Pega a próxima sequência de código de tabela para atualização.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function ProxSqnT(cCodInt)

Local cNum
Local nReg := B22->(RECNO())
Local nTam := Len(B22->B22_CODTAB)

B22->(DbSetOrder(1))
B22->(MsSeek(xFilial("B22")+cCodInt+Replicate("Z",nTam),.T.))

B22->(DbSkip(-1))

If B22->(B22_FILIAL+B22_CODINT) == xFilial("B22")+cCodInt
	cNum := Soma1(B22->B22_CODTAB)
Else
	cNum := StrZero(1,nTam)
Endif

B22->(dbgoto(nReg)) //Se não, fica posicinado no registro recém aberto
Return(cNum)



//---------------------------------------------------------------------------------
/*/{Protheus.doc} VrfDtF
Verifica se a data final de vigência está preenchida.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function VrfDtF(dData)
Local lRet := .F.

IF Empty(dData)
	msgalert(STR0017) //Informe a Data Final de Vigência para prosseguir!
Else
	lRet := .T.
ENDIF

Return lRet



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLSATNTPR
Atualiza tabelas de referência com o novo código gerado após atualização.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function PLSATNTPR (cCodAnt, cTabDes)
local aLocais := {{"B12","B12_TABPRE"},{"B13","B13_TABPRE"},{"B24","B24_TABPRE"},{"B29","B29_TABPRE"},;
					{"B30","B30_TABPRE"},{"B30","B30_TABREC"},{"B57","B57_TABPRE"},{"B85","B85_TABPRE"},;
					{"BBI","BBI_TABPRE"},{"BBI","BBI_TABREC"},{"BC5","BC5_TABPRE"},{"BC5","BC5_TABREC"},;
					{"BMB","BMB_TABPRE"},{"BS0","BS0_TABPRE"},{"BS0","BS0_TABREC"},{"BS9","BS9_TABPRE"}}
Local cSql	:= ""
Local nI := 1

For nI := 1 TO Len(aLocais)
	cSql += " UPDATE " + RetSqlName(aLocais[nI,1])
	cSql += " SET " + (aLocais[nI,2]) + " = '" + cTabDes + "' "
	cSql += " WHERE " + (aLocais[nI,2]) + " = '" + cCodAnt + "' "
	cSql := MsParse( cSql,alltrim( TcGetDB() ) )
	TCSqlExec(cSql)
	cSql := ""
Next

msgalert(STR0023)//"Tabelas referenciadas estão com novo código de tabela criada!"

Return 



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLSGRHIRJ
Realiza a inclusão do registro de atualização na B4S e grava no campo observação os detalhes dos valores inseridos,
para referência futura.
OBS: Não existe cancelamento para o Reajuste Genérico

@author  Renan Martins
@version P12
@since   08/2016
/*/
//--------------------------------------------------------------------------------- 
Static Function PLSGRHIRJ (cCodInt, cCodTab, cTabDes, cDesTab, dDatFim, nUsPco, nVrPco, nUsRco, nVrRco,	nUsPpp,; 
					nVrPpp, nUsRpp, nVrRpp, nBanDap, nBanDar, nUCO, dDatIni, dDatFim)
Local cTexto := ""
Local cText1 := ""

cTexto := " Histórico da Aplicação do reajuste nas tabelas Genéricas B22 e B23. "
cTexto += CRLF
cTexto += " Reajuste da Tabela " + cCodTab + ", que passou a ter o código " + cTabDes + " após reajuste."

cText1 := "" + CRLF
cText1 += "Tabela Reajustada: " + cCodTab + ". Vigência Inicial: " + DtoC(dDatIni) + " - Vigência Final: " + DtoC(dDatFim)
cText1 += CRLF
cText1 += "Valores dos Reajustes Aplicados: " + CRLF
cText1 += "US CO Pagto: " + STR(nUsPco) + CRLF
cText1 += "VL CO Pagto: " + STR(nVrPco) + CRLF
cText1 += "US PP Pagto: " + STR(nUsPpp) + CRLF
cText1 += "VL PP Pagto: " + STR(nVrPpp) + CRLF
cText1 += "BANDA Pagto: " + STR(nBanDap) + CRLF
cText1 += "UCO:         " + STR(nUCO) + CRLF   


B4S->( RecLock("B4S",.T.) )
	B4S->B4S_FILIAL := xFilial("B4S")
	B4S->B4S_CODOPE := cCodInt
	B4S->B4S_CODIGO := GETSXENUM("B4S","B4S_CODIGO")
	B4S->B4S_CODRDA := '000000'
	B4S->B4S_ANOREA := Alltrim(STR(Year(dDatFim)))
	B4S->B4S_MESREA := PadL( Alltrim(STR(Month(dDatFim))),2, "0" )
	B4S->B4S_VIGINI := dDatIni
	B4S->B4S_VIGFIM := dDatFim
	B4S->B4S_PERCEN := 0
	B4S->B4S_US 	  := 0
	B4S->B4S_BANDA  := nBanDap
	B4S->B4S_REAUCO := ''
	B4S->B4S_UCO    := nUco
	B4S->B4S_CODUSR := Retcodusr()
	B4S->B4S_OBSERV := cTexto + CRLF + cText1 
B4S->( Msunlock())

Return