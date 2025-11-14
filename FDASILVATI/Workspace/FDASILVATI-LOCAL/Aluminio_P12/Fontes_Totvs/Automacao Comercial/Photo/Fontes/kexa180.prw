#INCLUDE "Fivewin.ch"
#INCLUDE "siga.ch"
#INCLUDE "kexa180.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA180  บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Cadastro de KITS                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Descricao                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Ronaldo  ณ 08/11/00 - Foi alterado o desconto do cabecalho para cada  บฑฑ
ฑฑบ          ณ componente do Kit.													  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA180()

Local aFixe       :=  { { OemToAnsi(STR001),"PB5_CODKIT  " },;	  // Codigo do KIT
 								{ OemToAnsi(STR002),"PB5_DESCRI  " },;	  // Descricao
								{ OemToAnsi(STR003),"PB5_CODPRO  " },;    // Componente 
								{ OemToAnsi(STR004),"PB5_QUANT   " },;    // Quantidade
								{ OemToAnsi(STR023),"PB5_FIXVAR  " }}      // Fixo ou Variavel
								
Private cCadastro := OemToAnsi(STR006)   // Cadastro de KITS
Private aRotina   := { { OemToAnsi(STR007),"AxPesqui"  , 0 , 1},;	 // _Pesquisa
								{ OemToAnsi(STR008),"KEXA181" , 0 , 2},;	 // _Visualiza
								{ OemToAnsi(STR009),"KEXA181" , 0 , 3},;  // _Inclui
								{ OemToAnsi(STR010),"KEXA181" , 0 , 4},;  // _Altera      
								{ OemToAnsi(STR011),"KEXA181" , 0 , 5} }  // _Exclui        
Private nOpcx
Private aCols	     := {}
Private aColsClone  := {}
Private aHeader 	  := {}
Private lAlt        := .F.

mBrowse( 6, 1,22,75,"PB5",aFixe)

Return(.t.)         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA181  บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE CADASTRA KITS                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA181(cAlias,nReg,nOpcx)

Local   nLIn      	:= 0
LocaL   nUsado    	:= 0
Local   aArea     	:= GetArea()
Private cDescri	   := Criavar("PB5_DESCRI")
Private cCodComp		:= Criavar("PB5_CODPRO")
Private nQuant			:= Criavar("PB5_QUANT")
Private cFixVar     	:= Criavar("PB5_FIXVAR")
Private cCodKit	  	:= Criavar("PB5_CODKIT")
Private nDescon     	:= Criavar("PB5_DESCON")
Private nPosComp		:= 0
Private nPosQuant		:= 0
Private nPosFixVar  	:= 0
Private nPosDescon   := 0
Private nOpca     	:= 0
Private nOpcMenu		:= nOpcx
Private oGet,oDlg

aCols		:=	{}
aHeader 	:=	{}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  Acols            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SX3")
Dbseek("PB5")
Do While !EOF() .and. X3_ARQUIVO == "PB5"
	IF X3Uso(x3_usado) .And. TRIM(X3_CAMPO)$"PB5_CODPRO/PB5_QUANT/PB5_DESCON/PB5_FIXVAR"
		nUsado := nUsado + 1
		AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		X3_USADO, X3_TIPO, X3_ARQUIVO })
	EndIf
	SX3->(DBSkip())
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosComp   :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB5_CODPRO"})
nPosQuant  :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB5_QUANT"})
nPosDescon :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB5_DESCON"})
nPosFixVar :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PB5_FIXVAR"}) 

If nOpcMenu == 3
	AADD(aCols,Array(Len(aHeader)+1))
	nLin := Len(aCols)
	aCols[nLin,nPosComp]        := space(15)
	aCols[nLin,nPosQuant]	     := 1
	aCols[nLin,nPosFixVar]      := "V"
	aCols[nLin,nPosDescon]      := 0
	aCols[nLin,Len(aHeader)+1] := .F.
Else                            
	cCodKit   := PB5->PB5_CODKIT
 	Busca180(nOpcMenu)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ           M o n t a    a    T e l a                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR006) From 8.1,10.3 To 27.1,90.3 OF oMainWnd // Cadastro de KITS

@ 1.4,01 	Say 	OemToAnsi(STR001) Size 50,8 // Codigo do KIT
@ 1.4,07  	MsGet cCodKit Valid(Busca180(nOpcMenu)) SIZE 70,8 When IIf(nOpcMenu == 3,.T.,.F.) F3 "SB1"
@ 1.4,17 	Say  	OemToAnsi(STR002)	Size 45,8    // Descricao
@ 1.4,22 	MsGet cDescri  		  	SIZE 90,8 When .F.

oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin180","ValidTud","",.t.)
oGet:oBrowse:bLostFocus :={ || ValidTud(nOpcx) }  // Caso perca o foco efetua a validacao total
oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol:={ || oGet:LinhaOk()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||nOpca:=3,oDlg:End()})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama rotina de gravacao do Acols                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1
	Grava180(nOpcMenu)
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava180 บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava180(nOpcMenu)

Local lRet     := .T.
Local nT
//Local cDescri 	:=	cDescri
Local cCodComp	:=	cCodComp
Local nQuant	:=	nQuant
Local aArea   	:= GetArea()
                                   
If nOpcMenu == 2  // Opcao de Visualizacao
	Return(lRet)
EndIf

If Len(aCols)==0
	MsgAlert( OemToAnsi(STR012),OemToAnsi(STR013) )
	 			  //"Nao foi informado nenhum Componente neste KIT!","Atencao!"
	Return(.F.)
EndIf

For nT = 1 to len(aCols)
	DbSelectArea("PB5")
	dbSetOrder(1)
	If nOpcMenu <> 3   //Sen nao for inclusao checa alteracoes
		If Dbseek(xFilial("PB5")+cCodKit+aCols[nT][nPosComp])  //Procura iten
			RecLock("PB5",.F.)
			If nOpcMenu == 5    // Opcao de Exclusao
				PB5->(dbDelete())
			Else 
				If aCols[nT][Len(aHeader)+1] .And. lAlt	 //.And. Len(aCols) <= Len(aColsClone)	// Opcao Alteracao usuario excluiu item
					PB5->(dbDelete())
				ElseIf !aCols[nT][Len(aHeader)+1]
					Field->PB5_QUANT		:= aCols[nT][nPosQuant]	// Opcao Alteracao de Quantidade
					Field->PB5_FIXVAR 	:= aCols[nT][nPosFixVar]
					Field->PB5_DESCON 	:= aCols[nT][nPosDescon]
				EndIf
			EndIf
			MsUnlock()
		Else  //Se nao encontrou grava o novo item incluido
			If nOpcMenu != 5 .And. !aCols[nT][Len(aHeader)+1]	// Opcao Alteracao usuario incluiu item
				If nt <= Len(aColsClone)
					RecLock("PB5",.F.)
				Else
					RecLock("PB5",.T.)
				EndIf
				Field->PB5_FILIAL 	:=xFilial("PB5")
				Field->PB5_CODKIT		:=cCodKit
				Field->PB5_DESCRI		:=cDescri
				Field->PB5_DESCON   	:=aCols[nT][nPosDescon]
				Field->PB5_CODPRO		:=	aCols[nT][nPosComp]
				Field->PB5_QUANT		:=	aCols[nT][nPosQuant]
				Field->PB5_FIXVAR   	:=aCols[nT][nPosFixVar]
				MsUnlock()
			EndIf                                                                       
			
		EndIf
	Else      //Se for inclusao grava direto
		If !aCols[nT][Len(aHeader)+1]	// Opcao Inclusao
			RecLock("PB5",.T.)
			Field->PB5_FILIAL		:= xFilial("PB5")
			Field->PB5_CODKIT		:=	cCodKit
			Field->PB5_DESCRI		:=	cDescri
			Field->PB5_DESCON		:=aCols[nT][nPosDescon]
			Field->PB5_CODPRO		:=aCols[nT][nPosComp]
			Field->PB5_QUANT		:=aCols[nT][nPosQuant]
			Field->PB5_FIXVAR 	:=aCols[nT][nPosFixVar]
			MsUnlock()
		EndIf
	EndIf
Next nT

aCols		 := {}
   
RestArea(aArea)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Busca180 บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o Acols                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Busca180(nOper)

Local lRet  := .T.
Local nY		:=	0                                           

If nOpca == 3
	Return(lRet)
Endif

DbSelectArea("SB1")
dbSetOrder(1)
dbGotop()

If nOper == 3 .And. !dbSeek(xFilial("SB1")+cCodKit)
	aCols := { }
   lRet  := .F.
   Help(" ",1,"REGNOIS")
	Return(lRet)
Endif

DbSelectArea("PB5")
dbSetOrder(1)
PB5->(DbGotop())

If nOper == 3 .And. dbseek(xFilial("PB5")+cCodKit)
	aCols := { }
   lRet  := .F.
   Help(" ",1,"JAGRAVADO")
	Return(lRet)
Endif

If Dbseek(xFilial("PB5")+cCodKit) 
   lAlt := .T.
	M->PB5_CODKIT	:= PB5->PB5_CODKIT
	cDescri		   := PB5->PB5_DESCRI
	
	While !EOF() .And. xFilial("PB5") + PB5->PB5_CODKIT == xFilial("PB5") + cCodKit
		AADD(aCols,Array(Len(aHeader)+1))
		nLin 	:= Len(aCols)
		aCols[nLin,nPosComp]	      	:= PB5->PB5_CODPRO
		aCols[nLin,nPosQuant]		  	:= PB5->PB5_QUANT
		aCols[nLin,nPosDescon]		  	:= PB5->PB5_DESCON
		aCols[nLin,nPosFixVar]  		:= PB5->PB5_FIXVAR
		aCols[nLin,Len(aHeader)+1] 	:= .F.
		PB5->(DbSkip())
	End

Else

	If Len(aCols) = 0
	   lAlt 		 := .F.
	   aCols     := {} 
		AADD(aCols,Array(Len(aHeader)+1))
		nLin 		 := Len(aCols)
		aCols[nLin,nPosComp]    		:= Space(15)
		aCols[nLin,nPosQuant]	   	:= 0
		aCols[nLin,nPosDescon]	   	:= 0		
		aCols[nLin,nPosFixVar]     	:= "V"
		aCols[nLin,Len(aHeader)+1]	:= .F.
 	EndIf	

	If !Empty(cCodKit)
		aArea 	:= GetArea()
		DbSelectArea("SB1")
		dbSetOrder(1)
		If dbSeek(xFilial("SB1")+cCodKit)
			cDescri	:=	SB1->B1_DESC
		EndIf
		Restarea(aArea)
	EndIf
Endif
	
aColsClone 	:= aClone(aCols)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVaLin180  บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a Tela de Inclusao de Guias de Envelopes Enviados   บฑฑ
ฑฑบ          ณ a Terceiros                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ                         ATUALIZACOES SOFRIDAS                         บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ  Analista   ณ Data   ณ BOPS ณ          Motivo da Alteracao            บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบDanilo Calil ณ11.05.06ณ097848ณExcluida a validacao no cadastro de KIT, บฑฑ
ฑฑบ             ณ        ณ      ณonde nao permitia repetir o mesmo compo- บฑฑ
ฑฑบ             ณ        |      |nente para o mesmo KIT.                  บฑฑ
ฑฑศอออออออออออออฯออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VaLin180()

Local lVerif := .T.          				// Retorno da funcao
Local aArea  := GetArea()					// GetArea
Local nPos   := 0							// Posicao do Array

IF LEN(aCols) == 0
   MsgAlert(STR012, STR013)
   lVerif  := .F.
   Return(lVerif)
ENDIF

If !aCols[n][Len(aHeader)+1]
   If Empty(aCols[n][nPosComp])
  	   MsgAlert( OemToAnsi(STR016),OemToAnsi(STR013) )
  	   			  // 'O campo "Componente" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!","Atencao!"
		lVerif := .F.
	EndIf        
	
	IF aCols[n][nPosQuant] == 0
	   aCols[n][nPosQuant] := 1
	EndIf 
	  
	IF Empty(aCols[n][nPosFixVar] )
	   aCols[n][nPosFixVar] := "V"
	EndIf   
	  
	If aCols[n][nPosDescon] >= 100
	   MsgAlert(OemToAnsi(STR026),OemToAnsi(STR013))
	   			//"O desconto nao pode ser maior ou igual a 100.00%","Atencao!"		
	   lVerif := .F.
	EndIf
	
	If n <= Len(aColsClone) .And. aCols[n][nPosComp] != aColsClone[n][nPosComp] .And. !INCLUI .And. lVerif
   		MsgAlert( OemToAnsi(STR022),OemToAnsi(STR013) )
 	   					// "Nao e permitido alteracao do Codigo do Componente!"+CHR(13)+"Exclua o codigo e inclua o novo codigo!"
		aCols[n][nPosComp] := aColsClone[n][nPosComp] 	   					
		lVerif := .F.
	EndIf
	
	If Alltrim(M->aCols[n][nPosComp]) == Alltrim(cCodkit)
		MsgAlert( OemtoAnsi(STR027),OemToAnsi(STR013) )  
					//"O Codigo do KIT nao pode ser incluido como componente!"
		lVerif := .F.
	Endif
	
EndIf            
        
RestArea(aArea)

Return(lVerif)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidTud  บ Autor ณ Daniel G.Jr.       บ Data ณ  04/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao final do cadastro de KITS                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ValidTud()                              

Return (.T.)