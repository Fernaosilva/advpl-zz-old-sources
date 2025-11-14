#INCLUDE "Fivewin.ch"
#INCLUDE "siga.ch"                                                                                    
#INCLUDE "kexa030.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA030A บ Autor ณ Ronaldo Ricardo    บ Data ณ  07/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para Controle de envelopes terceirizados e sua devida บฑฑ
ฑฑบ          ณ Precificacao - substitui o antigo KEXA030 na versao 7.10   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ 															  บฑฑ
ฑฑบ          ณ  														  บฑฑ
ฑฑบ          ณ  														  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA030A()

Local aFixe       := { { OemToAnsi(STR001),"PA3_DATA    " },;	  // Data
								{ OemToAnsi(STR002),"PA3_GUIA    " },;	  // Guia
								{ OemToAnsi(STR003),"PA3_RESPON  " },;	  // Responsavel
								{ OemToAnsi(STR073),"PA3_PRESTA  " },;    // Destinatario
								{ OemToAnsi(STR053),"PA3_LOJA    " },;    // Loja
								{ OemToAnsi(STR005),"PA3_TRANSP  " } }    // Transporte

Local aCores		:=	{{'(PA3_TIPO=="M" .AND. PA3_FLAGBX#"S") .Or. (PA3_TIPO==" " .AND. PA3_FLAGBX#"S")', 'ENABLE'},;
							 {'PA3_FLAGBX=="S"' 							  , 'DISABLE'},;
							 {'PA3_TIPO$"R|D" .AND. PA3_FLAGEX<>"S"' , 'BR_AMARELO'},;
							 {'PA3_TIPO$"R|D" .AND. PA3_FLAGEX=="S"' , 'BR_AZUL'}}
								
Private cCadastro := OemToAnsi(STR006)   // Controle de Envelopes Enviados a Terceiros

Private aRotina   := { { OemToAnsi(STR007),"AxPesqui"   , 0 , 1},;	// Pesquisa
								{ OemToAnsi(STR072),"KEXA031A" , 0 , 2},;	// Visualizar
								{ OemToAnsi(STR008),"KEXA031A" , 0 , 3},;	// Registra
								{ OemToAnsi(STR009),"KEXA031A" , 0 , 4},;  	// Baixa
								{ OemToAnsi(STR010),"KEXA031A" , 0 , 5},;  	// Cancela Guia
								{ OemToAnsi(STR011),"KEXA031A" , 0 , 6},; 	// Cancela Baixa
								{ OemToAnsi(STR060),"KEXR170"  , 0 , 7},;  	// Impressao
								{ OemToAnsi(STR067),"KEXA461"  , 0 , 8},;  	// Exportacao
								{ OemToAnsi(STR068),"KEXA471"  , 0 , 3},;	// Importacao
								{ OemToAnsi(STR089),"KX030ALEG", 0 ,10}}  	// Legenda
								
Private lCanBx								
Private nOpcx
Private aCols	   := {}
Private aColsClone:= {}
Private aHeader 	:= {}
Private lAlt 	   := .F.
Private cGuia

mBrowse( 6, 1,22,75,"PA3",aFixe,,,,,aCores)

Return(.t.)         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA031A บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE REGISTRA AS BAIXAS NA GUIA DE ENVELOPES TERCEI- บฑฑ
ฑฑบ          ณ RIZADOS                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA031A(cAlias,nReg,nOpcx)

Local   nLIn      := 0
LocAL   nUsado    := 0
Local   aArea     := GetArea()
Local	  nMax, nTamaCols
Local   nOpca     := 0
Local   lGrava 	:= .F.
Local   I

Private dDtainc   := dDatabase
Private cRespon   := Criavar("PA3_RESPON")
Private cPrestaFor:= Criavar("PA3_PRESTA")		
Private cPrestaCli:= Criavar("PA3_PRESTA")
Private cLoja     := Criavar("PA3_LOJA")		
Private cNomePres := Space(30)
Private cTransp   := Criavar("PA3_TRANSP")
Private cNomeTran := Space(30)
Private nPosEnvelo:= 0,		nPosDtreto:= 0,	nPosDtbaix:= 0
Private nPosRespbx:= 0,		nPosCodCli:= 0,	nPosNomCli:= 0
Private nPosLojCli:= 0 
Private nOpcMenu  :=	nOpcx        
Private oGet,oDlg
Private lBusca := .T.
Private nBx		   := 0
Private _nExp := 0

Private _nOpc := nOpcx
Private _cTipo:= CriaVar("PA3_TIPO")
Private _cAuto:= CriaVar("PA3_AUTOEX")
Private _aTipo:= {STR080,STR081,STR082}	//"Manual" ### "Remessa" ### "Devolucao"
Private _aAuto:= {STR083,STR084}	//"Nao" ### "Sim"
Private _oPresta1,_oPresta2, _oLoja, _oNomePres

If _nOpc == 6
	lCanBx := .T.
Else
	lCanBx := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefinicao das Teclas de Atalho do Sistemaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _nOpc == 4 .Or. _nOpc == 6
	Set Key VK_F7  to TeclaPF7()
	Set Key VK_F8  to TeclaPF8()
EndIf

If _nOpc == 3
	cGuia    := GetSx8Num("PA3","PA3_GUIA")     
EndIf

aCols	:=	{}
aHeader	:=	{}	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  Acols            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
DbSetOrder(1)
Dbseek("PA4")
If _nOpc == 3 .Or. _nOpc == 5		
	Do While !EOF() .and. X3_ARQUIVO == "PA4"
		IF (X3Uso(x3_usado) .And. INCLUI .And.;
			Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_LOJA|PA4_NOMCLI").Or.;
			(!INCLUI .And. (Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_NOMCLI|PA4_LOJA|PA4_DTBAIX|PA4_RESPBX"))
			nUsado := nUsado + 1
			If Trim(X3_CAMPO)$"PA4_DTRETO"            //"PA4_ENVELO/PA4_CODCLI/PA4_LOJA"
				AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
				X3_TAMANHO, X3_DECIMAL, "KX030AServ()",;
				X3_USADO, X3_TIPO, X3_ARQUIVO })
			Else
				AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
				X3_TAMANHO, X3_DECIMAL, X3_VALID,;
				X3_USADO, X3_TIPO, X3_ARQUIVO })
			EndIf
		EndIf
		SX3->(DBSkip())
	EndDo
Else
	Do While !EOF() .and. X3_ARQUIVO == "PA4"
		IF (X3Uso(x3_usado) .And. Trim(X3_CAMPO)$"PA4_ENVELO|PA4_DTRETO|PA4_CODCLI|PA4_NOMCLI|PA4_LOJA|PA4_DTBAIX|PA4_RESPBX")
			nUsado := nUsado + 1
			AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE,;
			X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO })
		EndIf
		SX3->(DBSkip())
	EndDo
	
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _nOpc == 3
	nPosEnvelo :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
	nPosDtreto :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
	nPosCodCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
	nPosLojCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
	nPosNomCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})
Else
	nPosEnvelo :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
	nPosDtbaix :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTBAIX"})
	nPosDtreto :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
	nPosRespbx :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_RESPBX"})
	nPosCodCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
	nPosLojCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
	nPosNomCli :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})
EndIf

If INCLUI
	If _nOpc == 3
		AADD(aCols,Array(Len(aHeader)+1))
		nLin := Len(aCols)
	   aCols[nLin,nPosEnvelo]      	:= space(10)
		aCols[nLin,nPosCodCli]			:= Space(6)
		aCols[nLin,nPosLojCli]			:= Space(2)
		aCols[nLin,Len(aHeader)+1] 	:= .F.
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca dados da Transportadora conforme parametro MV_TRANGIA ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		TransGuia()	
	Else
		AADD(aCols,Array(Len(aHeader)+1))
		nLin := Len(aCols)
		aCols[nLin,nPosEnvelo]      := space(10)
		aCols[nLin,nPosDtbaix]      := dDataBase 
		aCols[nLin,Len(aHeader)+1] := .F.
	EndIf
Else                            
	cGuia	 := PA3->PA3_GUIA
 	lBusca := Busca()
EndIf    

If !lBusca
	If _nOpc == 4		//Sai caso todos os envelopes da guia ja foram baixados 
	   MsgAlert(OemToAnsi(STR054)+cGuia+OemToAnsi(STR055),OemToAnsi(STR034))
	   		   //"Todos os envelopes da guia "   " ja foram baixados!","Atencao!"
	   Return
	ElseIf _nOpc == 6		//Sai caso nao existam envelopes baixados na guia
	   MsgAlert(OemToAnsi(STR056)+cGuia,OemToAnsi(STR034))
	   		   //"Nao existem envelopes baixados na guia ","Atencao!"
	   Return	
	EndIf   
EndIf

If _nOpc <> 3
	nMax := nTamaCols := Len(aColsClone)
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ           M o n t a    a    T e l a                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR006) From 8.1,10.3 To 28.1,90.3 OF oMainWnd
												   // Controle de Envelopes Enviados a Terceiros
@ 1.4,0.5 	Say 	OemToAnsi(STR002) Size 50,8 // Guia
@ 1.4,2.3 	MsGet cGuia   SIZE 30,8 When .F.

@ 1.4,6.5  Say OemToAnsi(STR074) Size 50,8		//"Tipo"
@ 1.4,8.5 MsComboBox _cTipo Items _aTipo Size 40,8 On CHANGE MudaTipo(_cTipo) When IIF(_nOpc==3,.T.,.F.) 
@ 1.4,14 Say OemToAnsi(STR075) Size 50,8		//"Auto"
@ 1.4,16 MsComboBox _cAuto Items _aAuto Size 25,8 When IIF(_nOpc==3,.T.,.F.)

@ 1.4,19.5 	Say  	OemToAnsi(STR001)	Size 45,8    // Data
@ 1.4,21.5 	MsGet dDtainc VALID(NaoVazio())	SIZE 50,8 When .F.

@ 1.4,28.5 	Say 	OemToAnsi(STR003) Size 50,8    // Responsavel
@ 1.4,33.2	MsGet cRespon WHEN .F. 	SIZE 50,8

@ 2.4,0.5 	Say 	OemToAnsi(STR073) Size 50,8    //"Destinatario"
@ 2.4,4.4 	MsGet _oPresta2 VAR cPrestaCli  SIZE 30,8 Valid( NaoVazio() .and. GetLoja()) F3 "CLI" When IIF(_nOpc==3,.T.,.F.)
@ 2.4,4.4 	MsGet _oPresta1 VAR cPrestaFor  SIZE 30,8 Valid( NaoVazio()) F3 "FOR" When IIF(_nOpc==3,.T.,.F.)
@ 2.4,7.9  MsGet _oLoja VAR cLoja  Valid(KEXE30A(_cTipo) .and. NaoVazio()) SIZE 20,8 When IIF(_nOpc==3,.T.,.F.)   //Loja
@ 2.4,9.2 	MsGet _oNomePres VAR cNomePres 		  	Size 90,8 When .F.
MudaTipo(_cTipo)

@ 2.4,21 	Say 	OemToAnsi(STR005)	Size 50,8    // Transporte                             
@ 2.4,24.4 MsGet cTransp  Valid( NaoVazio() .and. KEXE30B())  SIZE 30,8 F3 "SA4" When IIF(_nOpc==3,.T.,.F.)
@ 2.4,28.2 MsGet cNomeTran 		  	Size 90,8 When .F.

If _nOpc == 4 .Or. _nOpc == 6
	@ 11,01	 	Say	OemToAnsi(STR051)	Size 50,8	 // [F7] - Teclar F7 para Precificacao
	@ 11,14    Say  OemToAnsi(STR076)  Size 50,8   //"[F8] - Teclar F8 para Estorno"
	If _nOpc == 4
		@ 11,25    Say  OemToAnsi(STR057)   Size 50,8   //"[DEL] - Desconsidera Item para Baixa"
	Else
		@ 11,25     Say  OemToAnsi(STR058) Size 50,8   //"[DEL] - NAO Cancela a Baixa do Item"	
	EndIf	
EndIf

If _nOpc == 3 .Or. _nOpc == 2 .Or. _nOpc == 5
	oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin30A()","TudoOKVal()","",.t.,,)
Else
	oGet:=MsGetDados():New(43,5,137,315,nOpcx,"VaLin30B()",,"",.t.,,)
EndIf
oGet:oBrowse:bDelete :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.F.)}
oGet:oBrowse:bEditCol:={ || oGet:LinhaOk()}
If _nOpc <> 3
	oGet:nMax:=nTamaCols
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(oGet:TudoOk(),oDlg:End(),nOpca:=0)},{||nopca:=0,IF(nOpcx == 4,GravaE(),),oDlg:End()})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama rotina de gravacao do Acols                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpca == 1 .And. _nOpc <> 2

	//Efetua gravacao da inclusao e do cancelamento da guia
	If _nOpc == 3 .Or. _nOpc == 5
		lgrava := .F.
		For I:= 1 To Len(Acols) // Verifica registros deletados
			If !(aCols[I][Len(aHeader)+1]) .and. !Empty(aCols[I][nPosEnvelo])
				lgrava:= .T.
			Endif
		Next
		
		If lgrava
			Grava30A(nOpcx)
			nOpca:=0
		EndIf
	EndIf

	//Efetua gravacao da baixa da guia ou do cancelamento da baixa da guia   
	If _nOpc == 4 .Or. _nOpc == 6
		Grava30B(nOpcx)	
	EndIf
Else
	If _nOpc == 6
		GravaN()
	EndIf
	
EndIf

If nOpca == 0 .And. _nOpc == 3
   If __lSX8  
      RollbackSX8()
   EndIf   		
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Busca    บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o Acols                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Busca()

Local nY:=0

nBx := 0

dbSelectArea("PA3")
dbSetOrder(1)	// FILIAL+GUIA 
DbGotop()

IF Dbseek(xFilial("PA3")+cGuia)
	aCols := {}
	dbSelectArea("PA4")
	dbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	dbSeek(xFilial("PA4")+PA3->PA3_GUIA,.T.)
	Do While xFilial("PA4")+PA4->PA4_GUIA == xFilial("PA3")+cGuia .And. !EOF()
	   If (Empty(PA4->PA4_DTBAIX) .And. _nOpc == 4) .Or. (!Empty(PA4->PA4_DTBAIX) .And. _nOpc == 6)  .Or. ;
	   	(_nOpc == 2) .Or. (_nOpc == 5)
		   AADD(aCols,Array(Len(aHeader)+1))
		   nLin := Len(aCols)
		   aCols[nLin,nPosEnvelo]      	:= PA4->PA4_ENVELO
		   aCols[nLin,nPosDtreto]		  	:= PA4->PA4_DTRETO
		   aCols[nLin,nPosCodCli]		  	:= PA4->PA4_CODCLI
  		   aCols[nLin,nPosLojCli]		  	:= PA4->PA4_LOJA  
		   aCols[nLin,nPosNomCli]		  	:= PA4->PA4_NOMCLI
		   If _nOpc == 6 .Or. _nOpc == 2
			   aCols[nLin,nPosDtbaix]			:=	 PA4->PA4_DTBAIX
			   aCols[nLin,nPosRespbx]			:= PA4->PA4_RESPBX
		   ElseIf _nOpc == 4
			   aCols[nLin,nPosDtbaix]			:=	 dDataBase
			   aCols[nLin,nPosRespbx]			:= Substr(CUSUARIO,7,13)
			ElseIf _nOpc == 5
			   aCols[nLin,nPosDtbaix]			:=	 PA4->PA4_DTBAIX
			   aCols[nLin,nPosRespbx]			:= PA4->PA4_RESPBX							
				nBx := nBx + If(!Empty(PA4->PA4_DTBAIX),1,0)
				_nExp := _nExp + IIF(PA3->PA3_FLAGEX=="S",1,0)
			EndIf  
		   aCols[nLin,Len(aHeader)+1]   := .F.
	   EndIf	
		PA4->(DbSkip())
	Enddo
	
	//Caso todos os envelopes estejam baixados ou nao tenham baixas retorna falso            
	If Len(aCols) = 0 .And. (_nOpc == 6 .Or. _nOpc == 4)
	   Return(.F.)
	EndIf   
	
	cRespon   := PA3->PA3_RESPON
	cPrestaFor:= PA3->PA3_PRESTA
	cPrestaCli:= PA3->PA3_PRESTA	
	cLoja     := PA3->PA3_LOJA
	cTransp   := PA3->PA3_TRANSP
	If PA3->PA3_TIPO == "D"
		_cTipo 	 := STR082		//"Devolucao"
	ElseIf PA3->PA3_TIPO == "R"
		_cTipo	 := STR081		//"Remessa"
	Else	
		_cTipo	 := STR080		//"Manual"
	EndIf
	If PA3->PA3_AUTOEX == "S"
		_cAuto 	 := STR084		//"Sim"
	Else
		_cAuto	 := STR083		//"Nao"
	EndIf
			
	aArea     := GetArea()

	If PA3->PA3_TIPO == "D"
		dbSelectArea("SA1")           
		dbSetOrder(1)
		If dbSeek(xFilial("SA1")+cPrestaCli+cLoja)
			cNomePres := SA1->A1_NOME
		EndIf	
	Else	
		dbSelectArea("SA2")           
		dbSetOrder(1)
		If dbSeek(xFilial("SA2")+cPrestaFor+cLoja)
			cNomePres := SA2->A2_NOME
		EndIf
	EndIf

	dbSelectArea("SA4")           
	dbSetOrder(1)
	If dbSeek(xFilial("SA4")+cTransp)
		cNomeTran := SA4->A4_NOME
	EndIf
	
	RestArea(aArea)
	
	M->PA4_ENVELO := aCols[1][nPosEnvelo]
Else  
  If Empty( AllTrim(aCols[1][nPosEnvelo]) )  
     lAlt     := .F.
  EndIf
   aCols := {} 
	AADD(aCols,Array(Len(aHeader)+1))
	nLin  := Len(aCols)
	aCols[nLin,nPosEnvelo]      := space(10)
	aCols[nLin,Len(aHeader)+1] := .F.
Endif

aColsClone := aClone(aCols)

Return(.t.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXE30A   บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE VERIFICA SE EXISTE FORNECEDOR, E RETORNA SEU    บฑฑ
ฑฑบ          ณ NOME                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function KEXE30A(_cTp)
     
Local aArea := {}
                            
aArea := GetArea()

If Upper(SubStr(_cTp,1,1)) == "D"
	dbSelectArea("SA1")
	dbSetOrder(1)
	If dbSeek(xFilial("SA1")+cPrestaCli+cLoja)
		cNomePres := SA1->A1_NOME
		RestArea(aArea)
		Return (.T.)
	Else
		MsgAlert( OemToAnsi(STR077),OemToAnsi(STR034) )	//"Cliente nao cadastrado!"
		RestArea(aArea)
		Return (.F.)
	EndIf	
Else
	dbSelectArea("SA2")
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+cPrestaFor+cLoja)
		cNomePres := SA2->A2_NOME
		RestArea(aArea)
		Return (.T.)
	Else
		MsgAlert( OemToAnsi(STR078),OemToAnsi(STR034) )	//"Fornecedor nao cadastrado!"
		RestArea(aArea)
		Return (.F.)
	EndIf
EndIf


Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXE30B   บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE VERIFICA SE EXISTE TRANSPORTADORA, E RETORNA    บฑฑ
ฑฑบ          ณ SEU NOME  	                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function KEXE30B()
     
Local aArea := {}
                            
aArea := GetArea()

dbSelectArea("SA4")           
dbSetOrder(1)
If dbSeek(xFilial("SA4")+cTransp)
	cNomeTran := SA4->A4_NOME
	RestArea(aArea)
   Return (.T.)
Else
   MsgAlert( OemToAnsi(STR036),OemToAnsi(STR034) )
              // "Transportador nao cadastrado!","Atencao!"
   RestArea(aArea)
   Return (.F.)
EndIf         

Return(.T.)
/*/                                                                          
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณTeclaF7   | Autor ณ Ronaldo               | Data ณ 28/07/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chama a tela de precificacao qdo teclar [F7]				  	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ KODAK	   												  				  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  
Static Function TeclaPF7

Local cEnvelo  ,cCodCli, cLojCli
Local aBacCols := Aclone(aCols)
Local	aBacHea  := Aclone(aHeader)  //Guarda aCols e aHeader da Guia
Local aAreaPF7 :={}
Local CopiaN   := n

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo 	:= aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosCodCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosLojCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})

cEnvelo  	:= aCols[n][nPosEnvelo]  //Guarda numero do envelope que esta posicionado na Guia
cCodCli		:= aCols[n][nPosCodCli]  //Guarda o codigo do cliente do envelope que esta posicionado na Guia
cLojCli		:= aCols[n][nPosLojCli]  //Guarda a loja do cliente do envelope que esta posicionado na Guia

aCols   := {} //Zera aCols
aHeader := {} //Zera aHeader

Set Key VK_F7  to 
Set Key VK_F8  to 

oGet:oBrowse:LDisablePaint:= .T.   //Desabilita pintura da tela do Windows

If !aBacCols[n][Len(aBacHea)+1]
	aAreaPF7 := GetArea()
	Kexa020("P",cEnvelo,cCodCli,cLojCli)  //Tipo , Numero do Envelope, Codigo Cliente, Loja Cliente   
	RestArea(aAreaPF7)        
EndIf	

Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()

oGet:oBrowse:LDisablePaint:= .F.  //Habilita pintura da tela do Windows
aCols   := Aclone(aBacCols)        //Retorna aCols da Guia
aHeader := Aclone(aBacHea)         //Retorna aHeader da Guia
n:=CopiaN

Return                  
/*/                                                                          
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณTeclaF8   | Autor ณ Ronaldo               | Data ณ 28/07/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chama a tela de estorno qdo teclar [F7]			    	  	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ KODAK	   												  				  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  
Static Function TeclaPF8

Local aBacCols := Aclone(aCols), aBacHea := Aclone(aHeader)  //Guarda aCols e aHeader da Guia
Local cEnvelo  ,cCodCli, cLojCli
Local aAreaPF8 := {}
Local CopiaN   := n

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posicionamento de campos no aHeader                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosEnvelo  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosCodCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosLojCli  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})

cEnvelo     := aCols[n][nPosEnvelo]  //Guarda numero do envelope que esta posicionado na Guia
cCodCli		:= aCols[n][nPosCodCli]  //Guarda o codigo do cliente do envelope que esta posicionado na Guia
cLojCli		:= aCols[n][nPosLojCli]  //Guarda a loja do cliente do envelope que esta posicionado na Guia

aCols   := {} //Zera aCols
aHeader := {} //Zera aHeader  

Set Key VK_F7  to 
Set Key VK_F8  to         

oGet:oBrowse:LDisablePaint:= .T.   //Desabilita pintura da tela do Windows

If !aBacCols[n][Len(aBacHea)+1]
   aAreaPF8 := GetArea()
   Kexa020("C",cEnvelo,cCodCli,cLojCli)  //Tipo , Numero do Envelope , Codigo Cliente, Loja Cliente     
   RestArea(aAreaPF8)
Endif
   
Set Key VK_F7  to TeclaPF7()
Set Key VK_F8  to TeclaPF8()        

oGet:oBrowse:LDisablePaint:= .F.  //Habilita pintura da tela do Windows

aCols   := Aclone(aBacCols)    //Retorna aCols da Guia
aHeader := Aclone(aBacHea)     //Retorna aHeader da Guia
n:=CopiaN

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PesqEnv  บ Autor ณ  Kelly  Christine  บ Data ณ 11/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Quando houver mais de um Envelope com o mesmo numero, abri-บฑฑ
ฑฑบ          ณ ra uma tela para escolha do Envelope  a  ser  incluido  na บฑฑ
ฑฑบ          ณ Guia.                              						        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PesqEnv(cNumEnv)

Local oDlg, nOAT, cCadastro
Local nPosEnv, nPosDat, nPosCod, nPosNom, nPosLoj
Local nOpca22 	:= 0
Local bBlock   := 0
Local oQual 	:= Nil
Local aCampos 	:= {}
Local lRet		:= .F.
Local cVar 	   := ReadVar()
Private cEnvelope := cNumEnv  // Numero do Envelope Ativo na Tela

nPosEnv :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_ENVELO"})
nPosDat :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_DTRETO"})
nPosCod :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_CODCLI"})
nPosLoj :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_LOJA"})
nPosNom :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA4_NOMCLI"})

dbSelectArea("PA1")
dbGoTop()
dbSeek(xFilial("PA1")+cEnvelope)
While !Eof() .and. 	xFilial("PA1") == PA1->PA1_FILIAL .AND.;
							PA1->PA1_ENVELO == cEnvelope
	If PA1->PA1_FLGSTA $ "R/P"		//PA1->PA1_FLGSTA == 'R'
		AADD(aCampos,{PA1_ENVELO,PA1_CODCLI,PA1_LOJA,PA1_NOMCLI, PA1_TELCLI, PA1_DTAINC})
	Endif
	dbSkip()
End

cCadastro:= OemToAnsi(STR065)	// "Envelopes Encontrados"

DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 To 18,60 OF oMainWnd
@ .25,.9 LISTBOX oQual VAR cVar Fields HEADER OemToAnsi(STR061),OemToAnsi(STR062),OemToAnsi(STR053),OemToAnsi(STR063),OemToAnsi(STR064),OemToAnsi(STR001) SIZE 190,62 ON DBLCLICK (nOpca22 := 1,oDlg:End())  // "Envelope" / "Cod. Cliente" / "Nome" / "Telefone" / "Data"
oQual:SetArray(aCampos)
oQual:bLine := { || {aCampos[oQual:nAT][1],aCampos[oQual:nAT][2],aCampos[oQual:nAT][3],aCampos[oQual:nAT][4],aCampos[oQual:nAT][5],aCampos[oQual:nAT][6]}}

DEFINE SBUTTON FROM 5   ,200 TYPE 1 ACTION (nOpca22 := 1,oDlg:End()) 	ENABLE OF oDlg
DEFINE SBUTTON FROM 17.5,200 TYPE 2 ACTION oDlg:End() 						ENABLE OF oDlg
bBlock := { || nOat := oQual:nAT , .t. }
ACTIVATE MSDIALOG oDlg VALID Eval(bBlock)

If nOpca22 == 1
	lRet := .T.
Endif

If lRet	
	Acols[n][nPosEnv] := aCampos[nOAT][1] // Cod. Envelope
	Acols[n][nPosDat] := ddataBase         // Data Sistema
	aCols[n][nPosCod] := aCampos[nOAT][2] // Cod. Cliente
	aCols[n][nPosLoj] := aCampos[nOAT][3] // Cod. Cliente
	aCols[n][nPosNom] := aCampos[nOAT][4] // Nome Cliente
Else
	Acols[n][nPosEnv] := " "
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FlagBx   บ Autor ณ  Kelly  Christine  บ Data ณ 11/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Quando todos os envelopes da Guia estivem baixados, grava  บฑฑ
ฑฑบ          ณ o Flag de baixa no campo PA3->FLAGBX						     บฑฑ
ฑฑบ          ณ Paramentros: 1 - Baixa                 					     บฑฑ
ฑฑบ          ณ              2 - Cancelamento de Baixa						     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FlagBx(cParam1,cParam2,cParam3)

Local cCodFilial 	:= cParam1
Local cNumeroGuia	:= cParam2                  
Local cCondicao   := cParam3
Local lBaixaTotal := .T.
Local aArea 		:= GetArea()

DbSelectArea("PA4")
DbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
DbSeek(xFilial("PA4")+cNumeroGuia)
While !Eof() .and. (xFilial("PA4") == cCodFilial .AND. PA4->PA4_GUIA == cNumeroGuia)
	If Empty(PA4->PA4_DTBAIX) // Houve Baixa Parcial
		lBaixaTotal := .F.
		Exit
	Endif
	dbSkip()
End

If	lBaixaTotal
	dbSelectArea("PA3") 
	DbSetOrder(1) 	// FILIAL+GUIA
	If DbSeek(xFilial("PA3")+cNumeroGuia)
		RecLock("PA3",.F.)
		PA3->PA3_FLAGBX  	:= "S" // Houve Baixa Total
		MsUnlock()
	Endif
ElseIf cCondicao == 2 // Houve Cancelamento de Baixa
	dbSelectArea("PA3") 
	DbSetOrder(1) 	// FILIAL+GUIA
	If DbSeek(xFilial("PA3")+cNumeroGuia)
		RecLock("PA3",.F.)
		PA3->PA3_FLAGBX  	:= " " // Houve Cancelamento Baixa Parcial
		MsUnlock()
	Endif
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTransGuia บ Autor ณ Ronaldo Ricardo    บ Data ณ 21/09/2000  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega a variavel que contem a transportadora (cTransp)   บฑฑ
ฑฑบ          ณ com o conteudo do parametro MV_TRANGIA						     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function TransGuia()

Local aArea := GetArea()

cTransp   := GetMV("MV_TRANGIA")  + Space(6-Len(GetMV("MV_TRANGIA")))

DbSelectArea("SA4")
DbSetOrder(1)
If DbSeek(xFilial("SA4") + cTransp)
	cNomeTran := SA4->A4_NOME
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVaLin30A  บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a Tela de Inclusao de Guias de Envelopes Enviados   บฑฑ
ฑฑบ          ณ a Terceiros                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VaLin30A()

Local lVerif  	:= .T.          
Local aArea   	:= GetArea()
Local nPos    	:= 0   
Local nQtdEnv 	:= 0
Local bKeyF3 	:= SetKey( VK_F3 )
Local I, lvalida := .F.
Local lEnvelOk :=.F.
Local	nRegAtu 	:= 0


If Upper(SubStr(_cTipo,1,1)) == "D" .And. Empty(cPrestaCli) .Or. Empty(cTransp)
	MsgAlert(OemToAnsi(STR079),OemToAnsi(STR034) )
					// "Codigo do Destinatario ou da Transportadora nao foi informado, verifique!","Atencao!"
	Return (.F.)
ElseIf Upper(SubStr(_cTipo,1,1)) <> "D" .And. Empty(cPrestaFor) .Or. Empty(cTransp)
	MsgAlert(OemToAnsi(STR079),OemToAnsi(STR034) )
					// "Codigo do Destinatario ou da Transportadora nao foi informado, verifique!","Atencao!"
	Return (.F.)
EndIf
	
lValida := .F.
For I:= 1 To Len(Acols)
	If !aCols[I][Len(aHeader)+1]
		lValida:= .T.
	Endif
Next

If INCLUI .AND. lValida // nOpcx == 2
	
	If Empty(aCols[n][nPosEnvelo]) .And. !aCols[n][Len(aHeader)+1] // Se o Codigo do Envelope estiver vazio
		MsgAlert(OemToAnsi(STR038),OemToAnsi(STR034)) // 'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!","Atencao!"
		lVerif := .F.
	Else
		aCols[n][nPosDtReto]:= IIF(Empty(aCols[n][nPosDtReto]),dDataBase,aCols[n][nPosDtReto])
	Endif
	
	If !aCols[n][Len(aHeader)+1] // Se nao for deletado
		For nPos := 1 to Len(aCols)
			If nPos != n
				If !aCols[nPos][Len(aHeader)+1]
					// Codigo do Envelope e Codigo do Cliente NAO podem ser iguais
					If aCols[nPos][nPosEnvelo] == aCols[n][nPosEnvelo] .AND. aCols[nPos][nPosCodCli] == aCols[n][nPosCodCli]
						MsgAlert(OemToAnsi(STR037),OemToAnsi(STR034))	// "Este envelope ja foi informado !","Atencao!"
						// aCols[n][nPosEnvelo]    	:= SPACE(10)
						aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
						lVerif := .F.
						Exit
					EndIf
				EndIf
			EndIf
		Next nPos
		

		If !Empty(aCols[n][nPosEnvelo]) // Se o Codigo do Envelope nao estiver vazio
			IF Empty(aCols[n][nPosCodCli]) // Se o Codigo do Cliente estiver vazio
				
				// Verifica se Existe mais de um Envelope com o Mesmo Numero
				dbSelectArea("PA1")
				dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
				If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo])
					nQtdEnv := 0
					nRegAtu := Recno() // Registro Atual. Somente e utilizado qdo somente 										
					DbSelectArea("PA1")
					While !Eof() .and. xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == aCols[n][nPosEnvelo]
						If	PA1->PA1_FLGSTA == "R" .Or. PA1->PA1_FLGSTA == "P"
							nRegAtu := Recno() // Registro Atual. Somente e utilizado qdo somente 
							nQtdEnv++          // existe um envelope valido para inclusao.
						Endif
						dbSkip()
					End
					If nQtdEnv > 1 // Caso existam mais de um Envelope com o mesmo numero
						dbSkip(-1)
						SetKey( VK_F3, Nil )
						PesqEnv(aCols[n][nPosEnvelo]) // Mostra envelopes com mesmo codigo
						SetKey( VK_F3, bKeyF3 )
					Else
						// dbSkip(-1)
                  dbGoTo(nRegAtu)
						If PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P"
							MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
							// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
							aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
							aCols[n][nPosLojCli]    	:= PA1->PA1_LOJA
							aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
							aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
							lVerif := .F.
						Else
							aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
							aCols[n][nPosLojCli]    	:= PA1->PA1_LOJA
							aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
						Endif
					Endif
				Else
					MsgAlert(OemToAnsi(STR041),OemToAnsi(STR034)) 	//	"Este envelope nao foi encontrado!"+CHR(13)+"Verifique se o nr.digitado esta correto!","Atencao!"
					lVerif := .F.
				EndIf
				dbSelectArea("PA4")
			Else
				dbSelectArea("PA1")
				dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
				If !Dbseek(xFilial("PA1")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosLojCli])
					If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo])
						nQtdEnv := 0
						nRegAtu := Recno()											
						DbSelectArea("PA1")
						While !Eof() .and. xFilial("PA1") == PA1->PA1_FILIAL .AND. PA1->PA1_ENVELO == aCols[n][nPosEnvelo]
							If	PA1->PA1_FLGSTA == "R" .Or. PA1->PA1_FLGSTA == "P"
								nRegAtu := Recno()
								nQtdEnv++
							Endif
							dbSkip()
						End
						If nQtdEnv > 1 // Caso existam mais de um Envelope com o mesmo numero
							dbSkip(-1)
							SetKey( VK_F3, Nil )
							PesqEnv(aCols[n][nPosEnvelo]) // Mostra envelopes com mesmo codigo
							SetKey( VK_F3, bKeyF3 )
						Else
							// dbSkip(-1)
							dbGoTo(nRegAtu)
							If PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P"
								MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
								// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
								aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
								aCols[n][nPosLojCli]    	:= PA1->PA1_LOJA
								aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
								aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
								lVerif := .F.
							Else
								aCols[n][nPosCodCli]    	:= PA1->PA1_CODCLI
								aCols[n][nPosLojCli]    	:= PA1->PA1_LOJA
								aCols[n][nPosNomCli]   	:= PA1->PA1_NOMCLI
							Endif
						Endif
					Else
						MsgAlert(OemToAnsi(STR041),OemToAnsi(STR034)) 	//	"Este envelope nao foi encontrado!"+CHR(13)+"Verifique se o nr.digitado esta correto!","Atencao!"
						lVerif := .F.
					EndIf
				EndIf
				If dbSeek(xFilial("PA1")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosLojCli])
					If lVerif
						lVerif := KX030AServ()
					EndIf
				Endif
				DbSelectArea("PA4")
			EndIf
			If Empty(aCols[n][nPosDtReto])		// M->PA4_DTRETO)
				MsgAlert(OemToAnsi(STR042),OemToAnsi(STR034)) // 'O campo "Data Provavel de Retorno" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!","Atencao!"
				lVerif := .F.
			EndIf
			If !Empty(aCols[n][nPosDtReto])
				If aCols[n][nPosDtReto] < DDATABASE		// M->PA4_DTRETO
					MsgAlert(OemToAnsi(STR043),OemToAnsi(STR034))	// "Data Provavel de Retorno e menor que a data base do sistema!","Atencao!"
					lVerif := .F.
				Endif
			EndIf
		EndIf
	EndIf
EndIf

oGet:oBrowse:Refresh(.F.)
RestArea(aArea)

Return(lVerif)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVaLin30B  บ Autor ณ Daniel G.Jr.       บ Data ณ  19/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida a Tela de Inclusao de Guias de Envelopes Enviados   บฑฑ
ฑฑบ          ณ a Terceiros                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VaLin30B()

Local lVerif := .T.          
Local aArea  := GetArea()
Local nPos   := 0

If Len(aCols) > Len(aColsClone) .And. n>Len(aColsClone)
	MsgAlert( OemToAnsi(STR045),OemToAnsi(STR034) )
					// "Esta opcao nao permite incluir envelopes da Guia de Envio!","Atencao!"
	aCols[n][Len(aHeader)+1] := .T.
	Return(.T.)
EndIf

If Empty(aCols[n][nPosEnvelo]).And.lVerif
   MsgAlert( OemToAnsi(STR046),OemToAnsi(STR034) )
   				// 'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha os campos!","Atencao!"
	lVerif := .F.       
Endif

If !Empty(aCols[n][nPosDtReto]).And.aCols[n][3]<DDATABASE.And.lVerif .And. !lCanBx			// M->PA4_DTBAIX                                         
  	MsgAlert( OemToAnsi(STR047),OemToAnsi(STR034)	)
  					// "Data de Baixa e menor que a data base do sistema!"+CHR(13)+"Verifique e preencha os campos!","Atencao!"
	lVerif := .F.                                                
EndIf

If Empty(aCols[n][nPosDtReto]) .And. !aCols[n][Len(aHeader)+1] 
   MsgAlert( OemToAnsi(STR059),OemToAnsi(STR034))
   		//"Nao e permitido data da baixa em branco"+CHR13+"Para cancelar pressione [DEL]","Atencao!"
   lVerif := .F.		
   aCols[n][nPosDtReto] := aColsClone[n][nPosDtReto]
EndIf

If Empty(aCols[n][nPosCodCli]).And.lVerif
	aCols[n][nPosRespBx]	:=		M->PA4_RESPBX 	:= 	Space(Len(PA4->PA4_RESPBX))
Else
	aCols[n][nPosRespBx]	:=		M->PA4_RESPBX 	:= 	Substr(CUSUARIO,7,13)
EndIf
        
RestArea(aArea)

Return(lVerif)         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKX030AServบAutor  ณMarcos Farineli     บ Data ณ  18/10/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a existencia ou nao de servicos no envelope          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KEXA030 - Especifico KODAK EXPRESS                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KX030AServ()

Local lEnvelOK := .F.

If GetMV("MV_SERVCLA")=="S" // Parametro que define obrigatoriedade de digitacao de itens no envelope
	If !Empty(aCols[n][nPosEnvelo]) .and. !Empty(aCols[n][nPosCodCli]) .and. !Empty(aCols[n][nPosLojCli])
		DbSelectArea("PA2")
		DbSetOrder(1)
		DbSeek(xFilial("PA2")+aCols[n][nPosEnvelo]+aCols[n][nPosCodCli]+aCols[n][nPosLojCli])
		While !Eof() .and. (PA2->PA2_ENVELO == aCols[n][nPosEnvelo] .and. PA2->PA2_CLIENT == aCols[n][nPosCodCli] .and. PA2->PA2_LOJA == aCols[n][nPosLojCli])
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+PA2->PA2_PRODUT)
			If SB1->B1_PROD $ ("SCR")			//SB1->B1_PROD # "P"
				lEnvelOk := .T.
			EndIf
			DbSelectArea("PA2")
			DbSkip()
		End
		If !lEnvelOk
			MsgAlert( OemToAnsi(STR066)+CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
			// "Este Envelope nao contem servicos!" + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
			aCols[n][Len(aHeader)+1] 		:= .T. // Deleta o Registro
		EndIf
	Else
		lEnvelOK := .T.
	Endif
Else
	lEnvelOk := .T.	
EndIf

Return(lEnvelOK)


/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณlj010ValOkณ Autor ณ Pilar S. Albaladejo   ณ Data ณ		     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณVerifica se total dos pagamentos esta correto 			     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function TudoOKVal()

Local nErro      :=  0 
Local lRet		  := .T.
Local nDif		  := 0
Local nx 		  := 0
Local ny 		  := 0
Local nMaxArray  := 0

If Inclui

	DbSelectArea("SA4")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA4")+cTransp)
		MsgInfo(OemToAnsi(STR036),OemToAnsi(STR034))		//"Transportador nao cadastrado!" ### "Atencao!"
		Return(.F.)
	EndIf

	If Upper(SubStr(_cTipo,1,1)) == "M"	.And. _cAuto == STR084	//"Sim"
		MsgInfo(OemToAnsi(STR094),OemToAnsi(STR034))		
		//"Nao e permitido gravar uma guia Manual com a opcao Automatica ativada." ### "Atencao!"
		Return(.F.)	
	EndIf
	
	If Upper(SubStr(_cTipo,1,1)) == "D"
		DbSelectArea("SA1")
		DbSetOrder(1)	
		If !DbSeek(xFilial("SA1")+cPrestaCli+cLoja)
			MsgInfo(OemToAnsi(STR078),OemToAnsi(STR034))	//"Cliente nao cadastrado!" ### "Atencao!"
			Return(.F.)
		EndIf
	Else
		DbSelectArea("SA2")
		DbSetOrder(1)		
		If !DbSeek(xFilial("SA2")+cPrestaFor+cLoja)
			MsgInfo(OemToAnsi(STR078),OEMTOANSI(STR034))	//"Fornecedor nao cadastrado!" ### "Atencao!"
			Return(.F.)			
		EndIf		

		If Upper(SubStr(_cTipo,1,1)) == "R"		
			If Empty(SA2->A2_CLIGUI+SA2->A2_LOJGUI)
				MsgInfo(OemToAnsi(STR085)+CHR(13)+OemToAnsi(STR086),OemToAnsi(STR034))
							//"Para executar a opcao de Remessa e necessario cadastrar o seu codigo"
							//"de cliente no Destinatario no cadastro de Fornecedores." ###  "Atencao!"
				Return(.F.)						
			EndIf
		EndIf
		
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ verifica se o ultimo elemento do array esta em branco		  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nMaxArray := Len(aCols)
	
	If Empty(aCOLS[nMaxArray][1])
		nMaxArray--
	End
	
	If nMaxArray == 0
		lRet := .T.
	EndIf

	nMaxArray := Len(aCols)
	
	For ny := 1 to nMaxArray
		If !aCols[nY][LEN(aHeader)+1]

			If Empty(aCols[nY][nPosEnvelo]+aCols[nY][nPosCodCli]+aCols[nY][nPosLojCli])
				MsgAlert( OemToAnsi(STR038),OemToAnsi(STR034) )			
				//'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!"
				Return(.F.)				
			EndIf
					
			dbSelectArea("PA1")
			dbSetOrder(1)	// FILIAL+ENVELO+CODCLI+LOJA
   		If dbSeek(xFilial("PA1")+aCols[nY][nPosEnvelo]+aCols[nY][nPosCodCli]+aCols[nY][nPosLojCli])
				If (PA1->PA1_FLGSTA <> "R" .and. PA1->PA1_FLGSTA <> "U" .and. PA1->PA1_FLGSTA <> "P")
					aCols[ny][Len(aHeader)+1]:= .T. // Deleta o Registro
					lRet := .F.
				Endif
			ElseIf !aCols[nY][LEN(aHeader)+1]
				MsgAlert( OemToAnsi(STR038),OemToAnsi(STR034) )			
				//'O campo "Envelope" nao foi informado!'+CHR(13)+"Verifique e preencha o campo!"
				Return(.F.)	
			Endif
		EndIf
	Next nY
	
	if !lRet
		MsgAlert( OemToAnsi(STR039)+PA1->PA1_FLGSTA +CHR(13)+OemToAnsi(STR040),OemToAnsi(STR034) )
		// "Este Envelope esta com a condicao = " + "Nesta condicao o envelope nao pode ser selecionado!","Atencao!"
	Endif
EndIf


Return lRet
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณGravaE    ณ Autor ณ Ronaldo					  ณ Data ณ 06.03.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณPara gravar somente um status "E" ao sair da baixa da guia  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function GravaE()

Local _nI

For _nI := 1 to Len(aCols)

	If !aCols[_nI][LEN(aHeader)+1]
	
		DbSelectArea("PA5")
		DbSetOrder(1)
		If DbSeek(xFilial("PA5")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli])

			While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .And. ;
					PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli] //.And. !BOF()
      
				DbSelectArea("PA5")
				DbSkip()
						
			End
			
      EndIf
      
      DbSkip(-1)
      
   	If PA5->PA5_STATUS # "E"
   		DbSelectArea("PA1")
   		DbSetOrder(1)
   		If DbSeek(xFilial("PA1")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli])
   			RecLock("PA1",.F.)
   			PA1->PA1_FLGSTA := "E"
   			MsUnlock()
   		EndIf
			GravaPA5(dDataBase,aCols[_nI][nPosEnvelo],"E",cRespon,aCols[_nI][nPosCodCli],aCols[_nI][nPosLojCli],xFilial("PA5"),Time())			
   	EndIf
   
	Endif

Next _nI

Return
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณGravaN    ณ Autor ณ Ronaldo					  ณ Data ณ 06.03.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณPara gravar somente um status "N" ao sair da baixa da guia  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function GravaN()

Local _nI

For _nI := 1 to Len(aCols)
	
	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(xFilial("PA5")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli])
		
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .And. ;
			PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli] //.And. !BOF()
			
			DbSelectArea("PA5")
			DbSkip()      
			
		End
		
	EndIf
	
	DbSkip(-1)
	
	If PA5->PA5_STATUS # "N"
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+aCols[_nI][nPosEnvelo]+aCols[_nI][nPosCodCli]+aCols[_nI][nPosLojCli])
			/*BEGINDOC
			//ฺฤBOPS 75236 e 75237ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAlterado por Daniel Possebon em 27/10/04         ณ
			//ณpara nao alterar o flag para N quando o envelope ณ
			//ณja tiver sido faturado.                          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ENDDOC*/
			If PA1->PA1_FLGSTA $ "E|P|R"
				RecLock("PA1",.F.)
				PA1->PA1_FLGSTA := "N"
				MsUnlock()
				GravaPA5(dDataBase,aCols[_nI][nPosEnvelo],"N",cRespon,aCols[_nI][nPosCodCli],aCols[_nI][nPosLojCli],xFilial("PA5"),Time())
			EndIF
		EndIf
		// GravaPA5(dDataBase,aCols[_nI][nPosEnvelo],"N",cRespon,aCols[_nI][nPosCodCli],aCols[_nI][nPosLojCli],xFilial("PA5"),Time())
	EndIf	
Next _nI

Return
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณMudaTipo  ณ Autor ณ Ronaldo					  ณ Data ณ 07.07.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณMuda qual F3 sera utilizado quando o tipo for Devolucao.    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function MudaTipo(_cTp)

If Upper(SubStr(_cTp,1,1)) == "D"
	_oPresta2:Show()
	_oPresta1:Hide()
Else
	_oPresta2:Hide()
	_oPresta1:Show()
EndIf

If _nOpc == 3
	cPrestaFor := Space(6)
	cPrestaCli := Space(6)
	cLoja 	  := Space(2)
	cNomePres  := Space(30)
EndIf

_oPresta1:Refresh()
_oPresta2:Refresh()
_oLoja:Refresh()
_oNomePres:Refresh()

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava30A บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava30A(nOpcx)

Local aArea   := GetArea()
Local cCond             
Local nPos    := 0
Local _cCliFor:= Space(6)
Local _cLojFor:= Space(2)
Local nT

If Len(aCols)==0
	MsgAlert( OemToAnsi(STR033),OemToAnsi(STR034) )
	 			  //"Nao foi informado nenhum Envelope nesta Guia!"+CHR(13)+"Esta Guia nao sera gravada!","Atencao!"
	Return(.F.)
EndIf

If !INCLUI .And. nBx>0
	MsgAlert( OemToAnsi(STR052),OemToAnsi(STR034) )
			//"Esta Guia ja possui Envelopes Baixados!"+CHR(13)+"Esta Guia nao sera Cancelada!","Atencao!"
	Return(.F.)
EndIf

If !INCLUI .And. _nExp > 0
	If !MsgYesNo(Iif(Upper(SubStr(_cTipo,1,1)) == "M","",OemToAnsi(STR087))+CHR(13)+OemtoAnsi(STR088),OemToAnsi(STR034))	
		//"Esta guia ja possui envelopes exportados." ### "Confirma cancelamento da guia ?" ### "Atencao!"
		Return(.F.)
	EndIf
EndIf

For nT = 1 to len(aCols)
	cCond := ""
	dbSelectArea("PA4")
	dbSetOrder(1)	// FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	If Dbseek(xFilial("PA4")+cGuia+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
		RecLock("PA4",.F.)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se linha foi deletada ou Opcao == Cancela Guia         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpcx == 5
			PA4->(dbDelete())
			cCond := UltStatus(aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
			nPos ++
		EndIf
		If nOpcx == 3 .And. lAlt .And. aCols[nT][Len(aHeader)+1]
           PA4->(DbDelete())
	        cCond := UltStatus(aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
           nPos ++					 
		EndIf
		MsUnlock()
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se opcao == Registra                                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpcx == 3 .And. !aCols[nT][Len(aHeader)+1]
			RecLock("PA4",.T.)
			Field->PA4_FILIAL   := xFilial("PA4")
			Field->PA4_GUIA     := cGuia  
			Field->PA4_ENVELO   := aCols[nT][nPosEnvelo]
			Field->PA4_DTRETO   := aCols[nT][nPosDtReto]
			Field->PA4_CODCLI   := aCols[nT][nPosCodCli]
			Field->PA4_LOJA     := aCols[nT][nPosLojCli]
			Field->PA4_NOMCLI   := aCols[nT][nPosNomCli]
			MsUnLock()
			cCond	:=	"E"
		EndIf
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Regrava condicao do envelope                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCond)

		//Verifica o codigo de origem do cliente no fornecedor para a exportacao/importacao automatica
		_cCliFor:= Space(6)	
		_cLojFor:= SPace(2)
		If Upper(SubStr(_cTipo,1,1)) == "R"
			DbSelectArea("SA2")
			DbSetOrder(1)
			If DbSeek(xFilial("SA2")+cPrestaFor+cLoja)		
				_cCliFor := SA2->A2_CLIGUI
				_cLojFor := SA2->A2_LOJGUI
			EndIf
		EndIf	
		
		dbSelectArea("PA1")
		dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
		If dbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])		
		   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		   //ณGravar status = "V"(Reenvio a Terceiros) para contemplar a      ณ
		   //ณsituacao em que reutiliza um envelope e reenvia a terceiro para ณ
		   //ณprecificacao - BOPS 85.402                                      ณ
		   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		   If PA1->PA1_FLGSTA == "U"       //Status = Reutilizado
		      cCond  := "V"                //Status = Reenvio a terceiros(apos reutilizacao do envelope)
		   Endif
           RecLock("PA1",.F.)
     	   PA1->PA1_FLGSTA := cCond
     	   If nOpcx == 3
	     	  PA1->PA1_TIPGUI := Upper(SubStr(_cTipo,1,1)) 
              PA1->PA1_CLIGUI := _cCliFor
              PA1->PA1_LOJGUI := _cLojFor
	       Else
	          PA1->PA1_TIPGUI := Space(1)
	     	  PA1->PA1_CLIGUI := Space(6)
	     	  PA1->PA1_LOJGUI := Space(2)
	       EndIf
		   MsUnlock()
		EndIf
		GravaPA5(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosLojCli],xFilial("PA5"),Time())
	EndIf

Next NT

dbSelectArea("PA3")
dbSetOrder(1)	// FILIAL+GUIA
If dbSeek(xFilial("PA3")+cGuia)
	RecLock("PA3",.F.)
	If nOpcx == 3
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Grava registro na tabela PA3 se opcao == Registra	  |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   If nPos == Len(aCols)
	   	PA3->(dbDelete())
	   Else
	      Field->PA3_FILIAL  	:= xFilial("PA3")
			Field->PA3_DATA	  	:=	dDtainc
			Field->PA3_RESPON	  	:=	cRespon
			If Upper(SubStr(_cTipo,1,1)) == "D"
				Field->PA3_PRESTA	  	:=	cPrestaCli
			Else
				Field->PA3_PRESTA	  	:=	cPrestaFor			
			Endif	
			Field->PA3_LOJA    	:=	cLoja
			Field->PA3_TRANSP	   :=	cTransp
			Field->PA3_TIPO		:= Upper(SubStr(_cTipo,1,1)) 
			Field->PA3_AUTOEX		:= Upper(SubStr(_cAuto,1,1))
			Field->PA3_FLAGEX		:= IIF(Upper(SubStr(_cTipo,1,1))=="M","S","")
		EndIf
	ElseIf nOpcx == 5
		PA3->(dbDelete())
	EndIf		
	MsUnlock()
Else
	If nOpcx == 3
		RecLock("PA3",.T.)
		Field->PA3_FILIAL   	:= xFilial("PA3")
		Field->PA3_GUIA		:= cGuia
		Field->PA3_DATA		:= dDtainc
		Field->PA3_RESPON	   := cRespon
			If Upper(SubStr(_cTipo,1,1)) == "D"
				Field->PA3_PRESTA	  	:=	cPrestaCli
			Else
				Field->PA3_PRESTA	  	:=	cPrestaFor			
			Endif	
		Field->PA3_LOJA     	:= cLoja
		Field->PA3_TRANSP	   := cTransp
		Field->PA3_TIPO		:= Upper(SubStr(_cTipo,1,1)) 
		Field->PA3_AUTOEX		:= Upper(SubStr(_cAuto,1,1))		
		Field->PA3_FLAGEX		:= IIF(Upper(SubStr(_cTipo,1,1))=="M","S","")		
		MsUnlock()
	   ConfirmSX8("PA3","PA3_GUIA")
	EndIf
EndIf

//cGuia     := GetSx8Num("PA3","PA3_GUIA")		//Retirado porque aumentava a numeracao da guia
cRespon   := Criavar("PA3_RESPON")
cPrestaCli:= Criavar("PA3_PRESTA")
cPrestaFor:= Criavar("PA3_PRESTA")

Cloja     := Criavar("PA3_LOJA")  
cNomePres := Space(30)
cTransp   := Criavar("PA3_TRANSP")
cNomeTran := Space(30)
aCols	    := {}
   
RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Grava30B บ Autor ณ Daniel G.Jr.       บ Data ณ  22/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava  o aCols e reinicia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Grava30B(nOpcx)

Local aArea   := GetArea()
Local cCond             
Local nPos    := 0
Local nT

For nT = 1 to len(aCols)

	If nOpcx == 6
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli]) .And. ;
			!aCols[nT][Len(aHeader)+1] .And. PA1->PA1_FLGSTA $ "F/O/A/U/D/T/C"
	
			//#DEFINE STR069 "O envelope "+aCols[nT][nPosEnvelo]+" do cliente "
			//#DEFINE STR070 " esta com a situacao "
			//#DEFINE STR071 " e nao pode ter sua baixa da guia cancelada!"
		
	   	MsgAlert(OemToAnsi(STR069+aCols[nT][nPosCodCli]+"/"+aCols[nT][nPosLojCli]+;
	   				STR070+Status(PA1->PA1_FLGSTA)+CHR(13)+STR071),OemToAnsi(STR034))	
	   	Return(.F.)			
		EndIf
	Endif
	
	cCond := ""
	dbSelectArea("PA4")
	dbSetOrder(1) // FILIAL+GUIA+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	If Dbseek(xFilial("PA4")+cGuia+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli]) .And. !aCols[nT][Len(aHeader)+1]
		RecLock("PA4",.F.)
		If nOpcx == 4
			PA4->PA4_DTBAIX	:=		aCols[nT][nPosDtbaix]
			PA4->PA4_RESPBX	:=		aCols[nT][nPosRespbx]
			cCond  := "N"		
		Else
			PA4->PA4_DTBAIX	:=		CtoD("")
			PA4->PA4_RESPBX	:=		""
			cCond  := "E"
		EndIf
		MsUnlock()
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Regrava condicao do envelope                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cCond)
		dbSelectArea("PA1")
		dbSetOrder(1) // FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
		If dbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
			RecLock("PA1",.F.)
			If nOpcx == 4
				PA1->PA1_FLGSTA := cCond
			Else
				PA1->PA1_FLGSTA := Iif(Empty(PA1->PA1_CLIORG),cCond,"P") // Grava flag como P qdo. envelope foi importado de terceiro			
			Endif
			MsUnlock()
		EndIf
		If nOpcx == 4
			GravaPA5(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosLojCli],xFilial("PA5"),Time())		
		Else
			GravaPA5(dDataBase,aCols[nT][nPosEnvelo],Iif(Empty(PA1->PA1_CLIORG),cCond,"P"),cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosLojCli],xFilial("PA5"),Time())				
		EndIf
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ Daniel Possebon ฤฤฤฤฤฤฟ
		//ณBOPS 75036                                                  ณ
		//ณCondicao criada para voltar o status anterior (E) quando    ณ
		//ณo envelope foi precificado e marcado no aCols como deletado.ณ
		//ภฤ 28/10/2004 ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
			//Pega o ultimo status do envelope no historico (PA5)
			DbSelectArea("PA5")
			If DbSeek(xFilial("PA5")+aCols[nT][nPosEnvelo]+aCols[nT][nPosCodCli]+aCols[nT][nPosLojCli])
				While PA5->PA5_FILIAL == xFilial("PA5") .And. PA5->PA5_ENVELO == aCols[nT][nPosEnvelo] .And.;
					  PA5->PA5_CLIENT == aCols[nT][nPosCodCli] .And. PA5->PA5_LOJA == aCols[nT][nPosLojCli]
					DbSkip()
				EndDo
				DbSkip(-1)
				If PA5->PA5_STATUS == "P"
					DbSkip(-1)
				EndIF
				cCond := PA5->PA5_STATUS
			EndIF
			DbSelectArea("PA1")
			RecLock("PA1",.F.)
			PA1->PA1_FLGSTA := cCond
			MsUnlock()
		EndIf
		GravaPA5(dDataBase,aCols[nT][nPosEnvelo],cCond,cRespon,aCols[nT][nPosCodCli],aCols[nT][nPosLojCli],xFilial("PA5"),Time())		
	EndIf
Next NT

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza o Flag de Baixa                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcx == 4
	FlagBx(xFilial(),cGuia,1)
Else
	FlagBx(xFilial(),cGuia,2)
EndIf

cGuia	    := Criavar("PA3_GUIA")
cRespon   := Criavar("PA3_RESPON")
cPrestaCli:= Criavar("PA3_PRESTA")
cPrestaFor:= Criavar("PA3_PRESTA")
Cloja     := Criavar("PA3_LOJA")
cNomePres := Space(30)
cTransp   := Criavar("PA3_TRANSP")
cNomeTran := Space(30)
aCols	    := {}
   
RestArea(aArea)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ KX030ALEG  | Autor ณ Eduardo J. Zanardo  ณ Data ณ23/05/2001ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Exibe uma legenda contendo as descricoes das cores dos     ณฑฑ
ฑฑณ          ณ status dos orcamentos.                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ KX121LEG()                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KX030ALEG()

Local aLegenda := { {"BR_VERDE"   ,OemToAnsi(STR090)},;		//"Guia manual"
                     {"BR_VERMELHO",OemToAnsi(STR091)},;		//"Guia baixada"
                     {"BR_AMARELO" ,OemToAnsi(STR092)},;		//"Guia para exportar"
                     {"BR_AZUL"    ,OemToAnsi(STR093)}}			//"Guia exportada"

BrwLegenda(OemToAnsi(STR006),OemToAnsi(STR089),aLegenda)	//"Controle de Envelopes Enviados a Terceiros" ### "Legenda"

Return .T.


Function GetLoja()

cLoja := SA1->A1_LOJA

Return(.t.)


