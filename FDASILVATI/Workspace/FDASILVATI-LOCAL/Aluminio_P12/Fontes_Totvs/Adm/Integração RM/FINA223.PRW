#INCLUDE "PROTHEUS.CH" 
//#INCLUDE "TbiConn.ch"
#INCLUDE "FINA223.CH" 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FINA223  ³ Autor ³ Cesar Augusto Bianchi ³ Data ³ 24/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivos ³     Rotina de Estorno de Operacoes do Caixa-Tesouraria 	  ³±±
±±³          ³*Permite realizar a estorno de uma ou mais operacoes realiza³±±
±±³          ³das atraves da rotina FINA220. Este estorno consiste em can-³±±
±±³          ³lar a baixa de TODOS os titulos quitados atraves de uma ope-³±±
±±³          ³racao registrada na FIC.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINA223()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE/SIGAFIN - Contas a Receber                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FINA223()
Private lContinue := .F.
Private aCmpBrw	:= {}
Private aCols	:= {}
Private cIndTRW := ""
Private cArqTRW := ""
Private cCadastro := OemToAnsi( STR0001 )
Private oMark
Private oWizard
Private cCodSup 	:= Space(25)		//Manter como private devido ao uso nos PES
Private aAutoCab	:= {}
Private aRotina := {;
					{ OemtoAnsi(STR0002), "AXPESQUI"   , 0, 1 },;		// Pesquisar
					{ OemtoAnsi(STR0003), "Fn223Manu" , 0, 2 },; 		// Visualizar
					{ OemtoAnsi(STR0004), "Fn223Manu" , 0, 3, 81} ,;	// Estornar
					{ OemtoAnsi(STR0010), "Fn223TeLeg"  , 0 ,6 	}}		//"Legenda"
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada de botoes de usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock('Fn223But')
	aRotina := ExecBlock('Fn223But', .F., .F.,{aRotina})
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Habilita o controle de lancamentos contabeis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("FIN070",.T.)})
Pergunte("FIN070",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se o ambiente esta preparado com a UPDATE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if TCCanOpen(RetSqlName('FIC'))
	mBrowse( 6, 1,22,75,"FIC" )
else
	Aviso(STR0005,STR0006,{STR0007}) //Não foi possível executar esta rotina pois este ambiente nao possui a update de Caixa-Tesouraria aplicada.
endif


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Manu ºAutor  ³Cesar A. Bianchi    º Data ³  24/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de manutencao da rotina de estorno de operacoes do - º±±
±±º          ³CaixaTesouraria                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223Manu(cAlias, nReg, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for "Estorno", verifica se a transacao ja foi estornada antes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
if FIC->FIC_ATIVO == '2'
	Aviso(STR0012,STR0043,{STR0016})
	Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for "Estorno", verifica se o caixa esta em aberto e se o usuario possui alcada para estornar operacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if empty(Posicione('FIB',1,xFilial('FIB')+FIC->FIC_LOTE,'FIB_USFECH'))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Fn223ValUs(__cUserId)
	
	if lContinue
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o alias temporario TRW³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Fn223TRW()    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a interface grafica do tipo "Wizard"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Fn223Wiz(nOpc)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Elimina os arquivos da area de trabalho temporaria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Fn223Del()	
    endif
elseif !Empty(Posicione('FIB',1,xFilial('FIB')+FIC->FIC_LOTE,'FIB_USFECH'))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe aviso alertando o usuario sobre impossibilidade³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
 	Aviso(STR0012,STR0013+STR0014+STR0015,{STR0016})
endif


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Wiz  ºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a interface grafica do tipo "Wizard" para realizar o  º±±
±±º          ³Estorno de Operacoes do caixa tesouraria e o cancelamento deº±±
±±º          ³baixas dos titulos.										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FN223Wiz(nOpc)
Local cTextoIni := ""
Local oBoxDet
Local oBox2
Local oSayLote
Local oSayTran
Local oSayUser
Local oSayCxa
Local oSayVlr
Local oSayFPgt
Local cCodLote  := FIC->FIC_LOTE
Local cCodTrans := alltrim(str(FIC->FIC_TRANS))
Local cHora		:= FIC->FIC_HRREC
Local cData		:= alltrim(TransForm(FIC->FIC_DTREC,PesqPict("SE1","E1_VENCTO")))
Local cValor    := alltrim(TransForm(FIC->FIC_VLRREC,PesqPict("SE1","E1_VALOR")))
Local cCodCxa   := Fn223Cxa()
Local cCodUser  := Fn223User(FIC->FIC_LOTE)
Local cFormPg	:= Fn223Fpg(FIC->FIC_TPPAG)
Private cMrk	:= iif(Select('TRB')>0,cMarca,getMark())
Private oSayTotTi
Private oSayTotVl


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o objeto oWizard e o painel I ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTextoIni := STR0017
cTextoIni += STR0018
cTextoIni += STR0019
oWizard := APWizard():New(STR0001/*<chTitle>*/, ""/*<chMsg>*/, STR0001/*<cTitle>*/, cTextoIni/*<cText>*/, {||  .T.}/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o painel II ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel(STR0020/*<chTitle>*/, STR0021+STR0019 /*<chMsg>*/,{ || .T.}/*<bBack>*/,{|| Fn223Load(nOpc) }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Box "Detalhes do Lote/Operação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBoxDet:= TGROUP():Create(oWizard:oMPanel[2])
oBoxDet:cName 	   := "oBoxDet"
oBoxDet:cCaption     := STR0022 //Detalhes
oBoxDet:nLeft 	   := 60
oBoxDet:nTop  	   := 30
oBoxDet:nWidth 	   := 440
oBoxDet:nHeight 	   := 200
oBoxDet:lShowHint    := .F.
oBoxDet:lReadOnly    := .F.
oBoxDet:Align        := 0
oBoxDet:lVisibleControl := .T. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Cod. Lote"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayLote:= TSAY():Create(oWizard:oMPanel[2])
oSayLote:cName			:= "oSayLote"
oSayLote:cCaption 		:= STR0023 //Num Lote
oSayLote:nLeft 			:= 80
oSayLote:nTop 			:= 60
oSayLote:nWidth 	   	:= 100
oSayLote:nHeight 		:= 15
oSayLote:lShowHint 		:= .F.
oSayLote:lReadOnly 		:= .F.
oSayLote:Align 			:= 0
oSayLote:lVisibleControl:= .T.
oSayLote:lWordWrap 	  	:= .F.
oSayLote:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Num Trans"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayTran:= TSAY():Create(oWizard:oMPanel[2])
oSayTran:cName			:= "oSayTran"
oSayTran:cCaption 		:= STR0024 //Num Trans
oSayTran:nLeft 			:= 260
oSayTran:nTop 			:= 60
oSayTran:nWidth 	   	:= 100
oSayTran:nHeight 		:= 15
oSayTran:lShowHint 		:= .F.
oSayTran:lReadOnly 		:= .F.
oSayTran:Align 			:= 0
oSayTran:lVisibleControl:= .T.
oSayTran:lWordWrap 	  	:= .F.
oSayTran:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Cod Usuario"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayUser:= TSAY():Create(oWizard:oMPanel[2])
oSayUser:cName			:= "oSayUser"
oSayUser:cCaption 		:= STR0025 //Usuario
oSayUser:nLeft 			:= 80
oSayUser:nTop 			:= 100
oSayUser:nWidth 	   	:= 100
oSayUser:nHeight 		:= 15
oSayUser:lShowHint 		:= .F.
oSayUser:lReadOnly 		:= .F.
oSayUser:Align 			:= 0
oSayUser:lVisibleControl:= .T.
oSayUser:lWordWrap 	  	:= .F.
oSayUser:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Cod Caixa"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayCxa:= TSAY():Create(oWizard:oMPanel[2])
oSayCxa:cName			:= "oSayCxa"
oSayCxa:cCaption 		:= STR0026 //Cod Caixa
oSayCxa:nLeft 			:= 260
oSayCxa:nTop 			:= 100
oSayCxa:nWidth 	   		:= 100
oSayCxa:nHeight 		:= 15
oSayCxa:lShowHint 		:= .F.
oSayCxa:lReadOnly 		:= .F.
oSayCxa:Align 			:= 0
oSayCxa:lVisibleControl:= .T.
oSayCxa:lWordWrap 	  	:= .F.
oSayCxa:lTransparent 	:= .F.
                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Valor Recebido"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayVlr:= TSAY():Create(oWizard:oMPanel[2])
oSayVlr:cName			:= "oSayVlr"
oSayVlr:cCaption 		:= STR0027 //Valor Recebido
oSayVlr:nLeft 			:= 80
oSayVlr:nTop 			:= 140
oSayVlr:nWidth 	 	  	:= 100
oSayVlr:nHeight 		:= 15
oSayVlr:lShowHint 		:= .F.
oSayVlr:lReadOnly 		:= .F.
oSayVlr:Align 			:= 0
oSayVlr:lVisibleControl:= .T.
oSayVlr:lWordWrap 	  	:= .F.
oSayVlr:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Forma Pgto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayFPgt:= TSAY():Create(oWizard:oMPanel[2])
oSayFPgt:cName			:= "oSayFPgt"
oSayFPgt:cCaption 		:= STR0028 //Forma Pagamento
oSayFPgt:nLeft 			:= 260
oSayFPgt:nTop 			:= 140
oSayFPgt:nWidth 	   	:= 100
oSayFPgt:nHeight 		:= 15
oSayFPgt:lShowHint 		:= .F.
oSayFPgt:lReadOnly 		:= .F.
oSayFPgt:Align 			:= 0
oSayFPgt:lVisibleControl:= .T.
oSayFPgt:lWordWrap 	  	:= .F.
oSayFPgt:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Data"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayData:= TSAY():Create(oWizard:oMPanel[2])
oSayData:cName			:= "oSayData"
oSayData:cCaption 		:= STR0029 //Data
oSayData:nLeft 			:= 80
oSayData:nTop 			:= 180
oSayData:nWidth 	 	:= 100
oSayData:nHeight 		:= 15
oSayData:lShowHint 		:= .F.
oSayData:lReadOnly 		:= .F.
oSayData:Align 			:= 0
oSayData:lVisibleControl:= .T.
oSayData:lWordWrap 	  	:= .F.
oSayData:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Say "Forma Pgto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayHora:= TSAY():Create(oWizard:oMPanel[2])
oSayHora:cName			:= "oSayFPgt"
oSayHora:cCaption 		:= STR0030 //Hora
oSayHora:nLeft 			:= 260
oSayHora:nTop 			:= 180
oSayHora:nWidth 	   	:= 100
oSayHora:nHeight 		:= 15
oSayHora:lShowHint 		:= .F.
oSayHora:lReadOnly 		:= .F.
oSayHora:Align 			:= 0
oSayHora:lVisibleControl:= .T.
oSayHora:lWordWrap 	  	:= .F.
oSayHora:lTransparent 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Num Lote"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetLote:= TGET():Create(oWizard:oMPanel[2])
oGetLote:cName 	 		:= "oGetLote"
oGetLote:nLeft 	 		:= 140
oGetLote:nTop 	 		:= 58
oGetLote:nWidth 	 	:= 100
oGetLote:nHeight 	 	:= 20 
oGetLote:lShowHint 		:= .F.
oGetLote:lReadOnly 		:= .F.
oGetLote:Align 	 		:= 0
oGetLote:lVisibleControl:= .T.
oGetLote:lPassword 		:= .F.
oGetLote:lHasButton		:= .F.
oGetLote:cVariable 		:= "cCodLote"
oGetLote:bSetGet 	 	:= {|u| If(PCount()>0,cCodLote:=u,cCodLote)}
oGetLote:Picture   		:= "@!"
oGetLote:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Num Trans³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetTran:= TGET():Create(oWizard:oMPanel[2])
oGetTran:cName 	 		:= "oGetTran"
oGetTran:nLeft 	 		:= 330 
oGetTran:nTop 	 		:= 58
oGetTran:nWidth 	 	:= 100
oGetTran:nHeight 	 	:= 20 
oGetTran:lShowHint 		:= .F.
oGetTran:lReadOnly 		:= .F.
oGetTran:Align 	 		:= 0
oGetTran:lVisibleControl:= .T.
oGetTran:lPassword 		:= .F.
oGetTran:lHasButton		:= .F.
oGetTran:cVariable 		:= "cCodTrans"
oGetTran:bSetGet 	 	:= {|u| If(PCount()>0,cCodTrans:=u,cCodTrans)}
oGetTran:Picture   		:= "@!"
oGetTran:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Usuario" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetUser:= TGET():Create(oWizard:oMPanel[2])
oGetUser:cName 	 		:= "oGetUser"
oGetUser:nLeft 	 		:= 140
oGetUser:nTop 	 		:= 98
oGetUser:nWidth 	 	:= 100
oGetUser:nHeight 	 	:= 20 
oGetUser:lShowHint 		:= .F.
oGetUser:lReadOnly 		:= .F.
oGetUser:Align 	 		:= 0
oGetUser:lVisibleControl:= .T.
oGetUser:lPassword 		:= .F.
oGetUser:lHasButton		:= .F.
oGetUser:cVariable 		:= "cCodUser"
oGetUser:bSetGet 	 	:= {|u| If(PCount()>0,cCodUser:=u,cCodUser)}
oGetUser:Picture   		:= "@!"
oGetUser:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Cod Caixa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetCxa:= TGET():Create(oWizard:oMPanel[2])
oGetCxa:cName 	 		:= "oGetCxa"
oGetCxa:nLeft 	 		:= 330 
oGetCxa:nTop 	 		:= 98
oGetCxa:nWidth 	 		:= 100
oGetCxa:nHeight 	 	:= 20 
oGetCxa:lShowHint 		:= .F.
oGetCxa:lReadOnly 		:= .F.
oGetCxa:Align 	 		:= 0
oGetCxa:lVisibleControl	:= .T.
oGetCxa:lPassword 		:= .F.
oGetCxa:lHasButton		:= .F.
oGetCxa:cVariable 		:= "cCodCxa"
oGetCxa:bSetGet 	 	:= {|u| If(PCount()>0,cCodCxa:=u,cCodCxa)}
oGetCxa:Picture   		:= "@!"
oGetCxa:bWhen     		:= {|| .F. }
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Valor Tot³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetVlr:= TGET():Create(oWizard:oMPanel[2])
oGetVlr:cName 	 		:= "oGetVlr"
oGetVlr:nLeft 	 		:= 140
oGetVlr:nTop 	 		:= 138
oGetVlr:nWidth 	 		:= 100
oGetVlr:nHeight 	 	:= 20 
oGetVlr:lShowHint 		:= .F.
oGetVlr:lReadOnly 		:= .F.
oGetVlr:Align 	 		:= 0
oGetVlr:lVisibleControl:= .T.
oGetVlr:lPassword 		:= .F.
oGetVlr:lHasButton		:= .F.
oGetVlr:cVariable 		:= "cValor"
oGetVlr:bSetGet 	 	:= {|u| If(PCount()>0,cValor:=u,cValor)}
oGetVlr:Picture   		:= '@!'
oGetVlr:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Form Paga³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetFPgt:= TGET():Create(oWizard:oMPanel[2])
oGetFPgt:cName 	 		:= "oGetFPgt"
oGetFPgt:nLeft 	 		:= 330 
oGetFPgt:nTop 	 		:= 138
oGetFPgt:nWidth 	 	:= 100
oGetFPgt:nHeight 	 	:= 20 
oGetFPgt:lShowHint 		:= .F.
oGetFPgt:lReadOnly 		:= .F.
oGetFPgt:Align 	 		:= 0
oGetFPgt:lVisibleControl:= .T.
oGetFPgt:lPassword 		:= .F.
oGetFPgt:lHasButton		:= .F.
oGetFPgt:cVariable 		:= "cFormPg"
oGetFPgt:bSetGet 	 	:= {|u| If(PCount()>0,cFormPg:=u,cFormPg)}
oGetFPgt:Picture   		:= "@!"
oGetFPgt:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Data"    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetData:= TGET():Create(oWizard:oMPanel[2])
oGetData:cName 	 		:= "oGetData"
oGetData:nLeft 	 		:= 140
oGetData:nTop 	 		:= 178
oGetData:nWidth 	 	:= 100
oGetData:nHeight 	 	:= 20 
oGetData:lShowHint 		:= .F.
oGetData:lReadOnly 		:= .F.
oGetData:Align 	 		:= 0
oGetData:lVisibleControl:= .T.
oGetData:lPassword 		:= .F.
oGetData:lHasButton		:= .F.
oGetData:cVariable 		:= "cData"
oGetData:bSetGet 	 	:= {|u| If(PCount()>0,cData:=u,cData)}
oGetData:Picture   		:= "@!"
oGetData:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Get "Form Paga³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetHora:= TGET():Create(oWizard:oMPanel[2])
oGetHora:cName 	 		:= "oGetHora"
oGetHora:nLeft 	 		:= 330 
oGetHora:nTop 	 		:= 178
oGetHora:nWidth 	 	:= 100
oGetHora:nHeight 	 	:= 20 
oGetHora:lShowHint 		:= .F.
oGetHora:lReadOnly 		:= .F.
oGetHora:Align 	 		:= 0
oGetHora:lVisibleControl:= .T.
oGetHora:lPassword 		:= .F.
oGetHora:lHasButton		:= .F.
oGetHora:cVariable 		:= "cHora"
oGetHora:bSetGet 	 	:= {|u| If(PCount()>0,cHora:=u,cHora)}
oGetHora:Picture   		:= "@!"
oGetHora:bWhen     		:= {|| .F. }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o painel III³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel(STR0031/*<chTitle>*/, STR0032+STR0033 /*<chMsg>*/,{ || Fn223Clean()}/*<bBack>*/,{|| Fn223Val(nOpc) }/*<bNext>*/, {|| .T.}/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o painel IV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:NewPanel(STR0036/*<chTitle>*/, STR0037+STR0038 /*<chMsg>*/,{ || .T.}/*<bBack>*/,{|| .T. }/*<bNext>*/, {|| Fn223Proc(nOpc) }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Box "Detalhes do Lote/Operação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBox2:= TGROUP():Create(oWizard:oMPanel[4])
oBox2:cName 	   := "oBoxDet"
oBox2:cCaption     := STR0041 //Detalhes
oBox2:nLeft 	   := 160
oBox2:nTop  	   := 50
oBox2:nWidth 	   := 280
oBox2:nHeight 	   := 100
oBox2:lShowHint    := .F.
oBox2:lReadOnly    := .F.
oBox2:Align        := 0
oBox2:lVisibleControl := .T. 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Total de Títulos a Estornar"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayTotTi:= TSAY():Create(oWizard:oMPanel[4])
oSayTotTi:cName			 := "oSayTotTi"
oSayTotTi:cCaption 		 := STR0039  //Total de títulos a estornar: 
oSayTotTi:nLeft 		 := 180
oSayTotTi:nTop 			 := 80
oSayTotTi:nWidth 	     := 200
oSayTotTi:nHeight 		 := 15
oSayTotTi:lShowHint 	 := .F.
oSayTotTi:lReadOnly 	 := .F.
oSayTotTi:Align 		 := 0
oSayTotTi:lVisibleControl:= .T.
oSayTotTi:lWordWrap 	 := .F.
oSayTotTi:lTransparent 	 := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o say "Valor total estornado"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSayTotVl:= TSAY():Create(oWizard:oMPanel[4])
oSayTotVl:cName			 := "oSayTotVl"
oSayTotVl:cCaption 		 := STR0040  //Valor total a estornar: R$ 
oSayTotVl:nLeft 		 := 180
oSayTotVl:nTop 			 := 110
oSayTotVl:nWidth 	     := 200
oSayTotVl:nHeight 		 := 15
oSayTotVl:lShowHint 	 := .F.
oSayTotVl:lReadOnly 	 := .F.
oSayTotVl:Align 		 := 0
oSayTotVl:lVisibleControl:= .T.
oSayTotVl:lWordWrap 	 := .F.
oSayTotVl:lTransparent 	 := .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe o objeto oWizard apos montar todos seus paineis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca070Leg ºAutor  ³Cesar A. Bianchi    º Data ³  24/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela de legenda da MBrowse da rotina de estorno de operacoesº±±
±±º          ³do caixa tesouraria. 					                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223TeLeg()
Local aLegenda	:= {{"BR_VERMELHO",	STR0008 },;		// "Caixa/Lote fechado" 
					{"BR_AZUL"	,	STR0042 },;		// "Caixa/Lote/Transcao Estornada" 
					{"BR_VERDE", 	STR0009 }}	 	// "Caixa/Lote em aberto"


BrwLegenda(STR0011,STR0010,aLegenda)		   		// "Estorno de Operacoes do Caixa-Tesouraria" , "Legenda"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Leg  ºAtor   ³Cesar A. Bianchi    º Data ³  24/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao do tipo IniBrw, responsavel por alimentar a legenda  º±±
±±º          ³do campo FIC_SITFLG, na mBrowse da rotina FINA223()         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223Leg()
Local cCor := ""
Local aArea   := getArea()
Local lAtivo  := FIC->FIC_ATIVO == '1'
Local lAberto := Posicione('FIB',1,xFilial('FIB')+FIC->FIC_LOTE,"FIB_TPFECH") == ' '

dbSelectArea('FIC')

if !lAberto
	cCor := "BR_VERMELHO"
elseif lAberto .and. lAtivo
	cCor := "BR_VERDE"
elseif lAberto .and. !lAtivo 
	cCor := "BR_AZUL"
endif

RestArea(aArea)
Return cCor

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Cxa  ºAutor  ³Cesar A. Bianchi    º Data ³  24/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao do tipo IniBrw, responsavel por alimentar o Cod Caixaº±±
±±º          ³do campo FIC_CODCXA, na mBrowse da rotina FINA223()         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223Cxa()
Local aArea := getArea()           
Local cRet  := ""
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o codigo de caixa associado ao lote selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT FID.FID_NCAIXA NCAIXA FROM " 
cQuery += retsqlname('FID') + " FID, " + retsqlname('FIB') + " FIB " 
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FIB.FIB_FILIAL = '" + xFilial('FIB') + "'"
cQuery += " 	AND FIB.FIB_LOTE = '" + FIC->FIC_LOTE + "'"
cQuery += " 	AND FIB.FIB_USER = FID.FID_USER "
cQuery += " 	AND FIB.D_E_L_E_T_ = ' ' "
cQuery += " 	AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
cRet := SQL->NCAIXA
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223User ºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o Codigo do Usuario + o Nome do Usuario a partir de º±±
±±º          ³um lote de caixa passado como parametro.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223User(cLote)
Local aArea := getArea()
Local cUser := ""
Local cQuery:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona qual o codigo do usuario a partir do codigo do lote³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT FID.FID_USER COD, FID.FID_NOME NOME FROM " 
cQuery += retsqlname('FID') + " FID, " + retsqlname('FIB') + " FIB " 
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FIB.FIB_FILIAL = '" + xFilial('FIB') + "'"
cQuery += " 	AND FIB.FIB_LOTE = '" + cLote + "'"
cQuery += " 	AND FIB.FIB_USER = FID.FID_USER "
cQuery += " 	AND FIB.D_E_L_E_T_ = ' ' "
cQuery += " 	AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
cUser := alltrim(SQL->COD) + " " + alltrim(SQL->NOME)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

RestArea(aArea)
Return cUser

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN22Fpg   ºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao da forma de pagamento de acordo com o paº±±
±±º          ³rametro                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223Fpg(cTipo)
Local aArea := getArea()
Local cRet := ""

if cTipo == '1'
	cRet := 'Dinheiro'
elseif cTipo == '2' 
	cRet := 'Cheque' 
elseif cTipo == '3' 
	cRet := 'C.Credito'
elseif cTipo == '4'
	cRet := 'C.Debito'
endif

RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223TRW  ºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o arquivo de trabalho temporario "TRW"                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223TRW()
Local aArea := getArea()
Local aCmpTRW := {}
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos do oMark³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCmpBrw := {} 
Aadd( aCmpBrw, {"MARK"       	,,"Sel"   					  ,"@!"						 	})
Aadd( aCmpBrw, {"E1_PREFIXO"   	,,Fn223X3Nom("E1_PREFIXO")   ,PesqPict("SE1","E1_PREFIXO") })
Aadd( aCmpBrw, {"E1_NUM"     	,,Fn223X3Nom("E1_NUM")       ,PesqPict("SE1","E1_NUM") 	})
Aadd( aCmpBrw, {"E1_PARCELA"   	,,Fn223X3Nom("E1_PARCELA")   ,PesqPict("SE1","E1_PARCELA") })
Aadd( aCmpBrw, {"E1_TIPO"     	,,Fn223X3Nom("E1_TIPO")      ,PesqPict("SE1","E1_TIPO") 	})
Aadd( aCmpBrw, {"E1_NOMCLI"    	,,Fn223X3Nom("E1_NOMCLI")    ,PesqPict("SE1","E1_NOMCLI") 	})                                                                           
Aadd( aCmpBrw, {"E1_VALOR"     	,,Fn223X3Nom("E1_VALOR")     ,PesqPict("SE1","E1_VALOR") 	})
Aadd( aCmpBrw, {"E1_VENCTO"    	,,Fn223X3Nom("E1_VENCTO")    ,PesqPict("SE1","E1_VENCTO") 	})
Aadd( aCmpBrw, {"E1_DESCONT"  	,,Fn223X3Nom("E1_DESCONT")   ,PesqPict("SE1","E1_DESCONT") })
Aadd( aCmpBrw, {"E1_JUROS"    	,,Fn223X3Nom("E1_JUROS")     ,PesqPict("SE1","E1_JUROS") 	})
Aadd( aCmpBrw, {"E1_MULTA"   	,,Fn223X3Nom("E1_MULTA")     ,PesqPict("SE1","E1_MULTA") 	})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos do TRW³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aCmpTRW, {"MARK"       	,"C"    ,2      				 	,0    })
Aadd( aCmpTRW, {"E1_PREFIXO"   	,"C"    ,TamSx3("E1_PREFIXO")[1]   ,0    })
Aadd( aCmpTRW, {"E1_NUM"     	,"C"    ,TamSx3("E1_NUM")[1]      	,0    })
Aadd( aCmpTRW, {"E1_PARCELA"   	,"C"    ,TamSx3("E1_PARCELA")[1]   ,0    })
Aadd( aCmpTRW, {"E1_TIPO"     	,"C"    ,TamSx3("E1_TIPO")[1]      	,0    })
Aadd( aCmpTRW, {"E1_NOMCLI"    	,"C"    ,TamSx3("E1_NOMCLI")[1]    ,0    })
Aadd( aCmpTRW, {"E1_VALOR"     	,"N"    ,TamSx3("E1_VALOR")[1]     ,2    })
Aadd( aCmpTRW, {"E1_VENCTO"    	,"D"    ,TamSx3("E1_VENCTO")[1]    ,0    })
Aadd( aCmpTRW, {"E1_DESCONT"  	,"N"    ,TamSx3("E1_DESCONT")[1]   ,2    })
Aadd( aCmpTRW, {"E1_JUROS"    	,"N"    ,TamSx3("E1_JUROS")[1]     ,2    })
Aadd( aCmpTRW, {"E1_MULTA"   	,"N"    ,TamSx3("E1_MULTA")[1]     ,2    })
Aadd( aCmpTRW, {"E1_MOEDA"   	,"N"    ,TamSx3("E1_MOEDA")[1]     ,0    })
Aadd( aCmpTRW, {"E1_TXMOEDA"   	,"N"    ,TamSx3("E1_TXMOEDA")[1]   ,2    })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('TRW')>0,TRW->(dbCloseArea()),Nil)
Iif(File(cArqTRW + GetDBExtension()),FErase(cArqTRW  + GetDBExtension()) ,Nil)
cArqTRW := CriaTrab(aCmpTRW, .T.)		
dbUseArea(.T.,,cArqTRW,"TRW",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o indice 1 do arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(File(cIndTRW + OrdBagExt())    ,FErase(cIndTRW + OrdBagExt()     ) ,Nil)   
cIndTRW := CriaTrab(Nil, .F.)
IndRegua("TRW",cIndTRW,"E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO ",,,'carregando')
dbClearIndex()
dbSetIndex(cIndTRW + OrdBagExt())

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223X3NomºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o nome do campo passado como parametro.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223X3Nom(cCampo)
Local cTitulo := ""
Local aArea   := getArea()

dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(dbSeek(cCampo))
   cTitulo := X3Titulo()
EndIf

RestArea(aArea)
Return cTitulo

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Load ºAutor  ³Cesar A. Bianchi    º Data ³  25/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a alimentacao da TRW e por consequencia o preenchi- º±±
±±º          ³mento da MsSelect de titulos a estornar.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Load(nOpc)
Local aArea := getArea()
Local cQuery := ""

CursorWait()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca os titulos dentro da SE1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NOMCLI, (E1_VALOR-E1_SALDO) SALDO, E1_VENCTO, E1_DESCONT, E1_JUROS, E1_MULTA, E1_MOEDA, E1_TXMOEDA "
cQuery += " FROM " + retsqlname('SE1')
cQuery += " WHERE E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND E1_LTCXA = '" + FIC->FIC_LOTE + "'"
cQuery += " 	AND E1_NOPER = " + alltrim(str(FIC->FIC_TRANS))
//cQuery += " 	AND E1_STATUS = 'B' "
cQuery += " 	AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os registros selecionados no TRW³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SQL->(!Eof())
	RecLock('TRW',.T.)
	//TRW->MARK 	 := cMrk
	TRW->E1_PREFIXO := SQL->E1_PREFIXO 
	TRW->E1_NUM     := SQL->E1_NUM
	TRW->E1_PARCELA := SQL->E1_PARCELA
	TRW->E1_TIPO    := SQL->E1_TIPO
	TRW->E1_NOMCLI  := SQL->E1_NOMCLI
	TRW->E1_VALOR   := Fn220Conv(SQL->SALDO,SQL->E1_MOEDA,SQL->E1_TXMOEDA)     
	TRW->E1_VENCTO  := stod(SQL->E1_VENCTO)
	TRW->E1_DESCONT := SQL->E1_DESCONT
	TRW->E1_JUROS   := SQL->E1_JUROS 
	TRW->E1_MULTA   := SQL->E1_MULTA
	TRW->E1_MOEDA	:= SQL->E1_MOEDA
	TRW->E1_TXMOEDA	:= SQL->E1_TXMOEDA
	TRW->(msUnlock())
	SQL->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com os titulos a serem estornados            ³
//³ OBS: MANTER A CRIACAO DESTE OBJETO APOS O CARREGAMENTO  ³
//³ DA TRW E NAO NO INICIO DO FONTE.						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRW->(dbSetOrder(1))
TRW->(dbGoTop())
oMark := MsSelect():New("TRW","MARK",,aCmpBrw,,iif(nOpc == 3,cMrk,""),{ 7, 3, 130, 280 } ,,,oWizard:oMPanel[3],,) 
oMark:oBrowse:lAdjustColSize := .T.
oMark:oBrowse:lJustific := .T.
oMark:oBrowse:lHitTop := .T.
oMark:oBrowse:Refresh()
CursorArrow()

RestArea(aArea)
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Proc ºAutor  ³Cesar A. Bianchi    º Data ³  26/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que dispara o processamento do estorno de operacoes  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Proc(nOpc)

if nOpc == 3
	Processa( {|| Fn223Run() })	
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Run  ºAutor  ³Cesar A. Bianchi    º Data ³  03/26/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao realiza o estorno dos titulos marcados na MSSelect   º±±
±±º          ³utilizando MsExecAuto da Fina070                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Run()
Local nTamRegua 	:= 0   
Local cQuery		:= ""
Private LF070AUTO	:= .T.		//Variaveis para controle do MsExecAuto - NAO REMOVER
Private nOpcx 		:= 5		//Variaveis para controle do MsExecAuto - NAO REMOVER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta o total de titulos a estornar e define o tamanho da regua³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('TRW')
TRW->(dbSetOrder(1))
TRW->(dbGoTop())
While TRW->(!Eof())
	if !Empty(TRW->MARK)
		nTamRegua ++
	endif
	TRW->(dbSkip())
EndDo
ProcRegua(nTamRegua)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estorna os titulos marcados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRW->(dbGoTop())
While TRW->(!Eof())
 	IncProc('Estornando o título nro: ' + TRW->E1_NUM)
 	dbSelectArea('SE1')
 	SE1->(dbSetOrder(1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o MsExecAuto para cancelamento de baixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if !Empty(TRW->MARK) .and. SE1->(dbSeek(xFilial('SE1')+TRW->E1_PREFIXO+TRW->E1_NUM+TRW->E1_PARCELA+TRW->E1_TIPO))
		
		FA070Can("SE1",SE1->(Recno()),5,{},1)
		
		//Atualiza o valor total baixado da FIC
		RecLock('FIC',.F.)
		FIC->FIC_VLRREC := FIC->FIC_VLRREC - SE1->E1_VALOR + SE1->E1_MULTA - SE1->E1_DESCONT
		FIC->(msUnlock())
			
	endif
	TRW->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui os cheques e os titulos de cheque criados para esta operacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT SEF.EF_PREFIXO PREFIXO, SEF.EF_TITULO NUM, SEF.EF_PARCELA PARCELA, SEF.EF_TIPO TIPO, SEF.R_E_C_N_O_ RECN "
cQuery += " FROM " + RetSqlName('SEF') + " SEF "
cQuery += " WHERE SEF.EF_FILIAL = '" + xFilial('SEF') + "'"
cQuery += " 	AND SEF.EF_LTCXA = '" + FIC->FIC_LOTE + "'"
cQuery += " 	AND SEF.EF_NOPER = " + alltrim(str(FIC->FIC_TRANS))
cQuery += " 	AND SEF.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
dbSelectArea('SEF')
SEF->(dbSetOrder(1))
While SQL->(!Eof())
	//Exclui o titulo (se nao baixado)
	If SE1->(dbSeek(xFilial('SE1')+SQL->PREFIXO+SQL->NUM+SQL->PARCELA+SQL->TIPO))	 .and. alltrim(SE1->E1_STATUS) == 'A'
		RecLock('SE1',.F.)
		SE1->(dbDelete())
		SE1->(msUnLock())
	EndIf
	
	//Exclui o cheque do cadastro de cheques
	SEF->(dbGoTo(SQL->RECN))
	RecLock('SEF',.F.)
	SEF->(dbDelete())
	SEF->(msUnlock())
	
	//Proximo item
	SQL->(dbSkip())
EndDo
SQL->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o Ponto de Entrada Fn223Grv³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("Fn223Grv")
	aAreaPe := getArea()
	ExecBlock("Fn223Grv", .F., .F.,{__cUserID,cCodSup,FIC->FIC_LOTE,FIC->FIC_TRANS})
	RestArea(aAreaPe)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ao final, verifica se todos os titulos do lote foram estornados.³
//³Se sim, marca o lote como CANCELADO                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('SE1')
cQuery += " WHERE E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND E1_LTCXA = '" + FIC->FIC_LOTE + "'"
cQuery += " 	AND E1_NOPER = " + alltrim(str(FIC->FIC_TRANS))
cQuery += " 	AND E1_STATUS = 'B' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
if SQl->TOTAL <= 0
	RecLock('FIC',.F.)
	FIC->FIC_ATIVO := '2'
	FIC->(msUnlock())
endif
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223CleanºAutor  ³Cesar A. Bianchi    º Data ³  26/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa a tabela temporaria TRW.                              º±±
±±º          ³Funcao eh executada sempre que presionado o botao Voltar.   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223Clean()
Local aArea  := getArea()

CursorWait()

//Elimina a area temporaria
Fn223Del()

//Cria a area temporaria novamente
Fn223TRW()

//Mata o objeto oMark
MsFreeObj(oMark:oBrowse,.F.)
oMark := Nil

CursorArrow()

RestArea(aArea)
Return .T.
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Del  ºAutor  ³Cesar A. Bianchi    º Data ³  26/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Remove os arquivos criados pela area de trabalho TRW        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Del()

iif(Select('TRW')>0,TRW->(dbCloseArea()),Nil)
dbSelectArea('FIC')
Iif(File(cArqTRW + GetDBExtension()),FErase(cArqTRW  + GetDBExtension()) ,Nil)
Iif(File(cIndTRW + OrdBagExt())     ,FErase(cIndTRW  + OrdBagExt()     ) ,Nil)   

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Val  ºAutor  ³Cesar A. Bianchi    º Data ³  26/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se ao menos 1 titulo foi marcado para estorno na gridº±±
±±º          ³de titulos a estornar                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Val(nOpc)
Local aArea := getArea()
Local lRet  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ao menos 1 titulo foi marcado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 3
	dbSelectArea('TRW')
	TRW->(dbSetOrder(1))
	TRW->(dbGoTop())
	While TRW->(!Eof())
		if !Empty(TRW->MARK)
			lRet := .T.
			exit	     	
		endif
		TRW->(dbSkip())
	EndDo
	
	if !lRet
		Aviso(STR0034,STR0035,{STR0016}) //Nenhum título foi marcado para estorno...
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Contabiliza os totais marcados para estorno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		Fn223Tot(nOpc)
	endif         
	TRW->(dbGoTop())

elseif nOpc == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for visualização apenas retorna TRUE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	lRet := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta Say apenas VISUALIZACAO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Fn223Tot(nOpc)
endif

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223Tot  ºAutor  ³Cesar A. Bianchi    º Data ³  26/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o total de operacoes, de acordo com o parametro de  º±±
±±º          ³entrada                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Fn223Tot(nOpc)
Local nTit		:= 0
Local nTot		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Contabiliza o total de titulos e o valor total³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRW")
TRW->(dbSetOrder(1))
TRW->(dbGoTop())
While TRW->(!Eof())
	if !Empty(TRW->MARK)
		nTot += TRW->E1_VALOR + TRW->E1_MULTA - TRW->E1_DESCONT
		nTit ++ 
	endif
	TRW->(dbSkip())
EndDo
TRW->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atribui valores aos objetos Say³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 3
	oSayTotTi:cCaption := STR0039 + alltrim(str(nTit))
	oSayTotVl:cCaption := STR0040 + alltrim(TransForm(nTot,PesqPict("SE1","E1_VALOR"))) 
elseif nOpc == 2
	oSayTotTi:cCaption := STR0044 
	oSayTotVl:cCaption := STR0045
endif	
oSayTotTi:Refresh()
oSayTotVl:Refresh()

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223ValUsºAutor  ³Cesar A. Bianchi    º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a interface que valida se o usuario possui alcada paraº±±
±±º          ³efeturar estornos. Em caso negativo, exibe interface, soliciº±±
±±º          ³tando o codigo e senha de supervisor.  					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fn223ValUs(cUser)
Local aArea 	:= getArea()
Local lOk   	:= iif(Posicione('FID',1,xFilial('FID')+cUser,'FID_ESTOR') == '1',.T.,.F.)
Local oBoxDcr
Local oSayDescr
Local oSayCodSup
Local oSaySenSup
Local oGetCodSup
Local oGetSenSup
Local oBtnOk
Local oBtnCan  
Local cSenSup 	:= Space(20)
Private oDlgSen
Default cUser := ""
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se este eh um usuario supervisor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Posicione('FID',1,xFilial('FID')+cUser,'FID_SUPER') == '1'
	lOk := .T.
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao eh supervisor, verifica se pode estornar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lOk  := iif(Posicione('FID',1,xFilial('FID')+cUser,'FID_ESTOR') == '1',.T.,.F.)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso nao possa estornar, exibe tela solicitando senha supervisor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o formulario oDlgSen³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oDlgSen:= MSDIALOG():Create()
	oDlgSen:cName     		:= "oDlgSen"
	oDlgSen:cCaption  		:= STR0046 //"Usuario e senha de supervisor"
	oDlgSen:nLeft     		:= 50
	oDlgSen:nTop      		:= 50
	oDlgSen:nWidth    		:= 400
	oDlgSen:nHeight   		:= 200
	oDlgSen:lShowHint 		:= .F.
	oDlgSen:lCentered 		:= .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Say "Descricao"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSayDescr:= TSAY():Create(oDlgSen)
	oSayDescr:cName				:= "oSayDescr"
	oSayDescr:cCaption 			:= STR0047 + STR0048 //"O Usuario logado nao e .... 
	oSayDescr:nLeft 			:= 10
	oSayDescr:nTop 				:= 10
	oSayDescr:nWidth 	   		:= 380
	oSayDescr:nHeight 			:= 70
	oSayDescr:lShowHint 		:= .F.
	oSayDescr:lReadOnly 		:= .F.
	oSayDescr:Align 			:= 0
	oSayDescr:lVisibleControl	:= .T.
	oSayDescr:lWordWrap 	  	:= .T. 
	oSayDescr:lTransparent 	:= .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Box³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	oBoxDcr:= TGROUP():Create(oDlgSen)
	oBoxDcr:cName 	   		:= "oBoxDcr"
	oBoxDcr:cCaption     	:= ""
	oBoxDcr:nLeft 	   		:= 10
	oBoxDcr:nTop  	   		:= 80
	oBoxDcr:nWidth 	   		:= 300
	oBoxDcr:nHeight 	    := 70
	oBoxDcr:lShowHint    	:= .F.
	oBoxDcr:lReadOnly    	:= .F.
	oBoxDcr:Align        	:= 0
	oBoxDcr:lVisibleControl := .T.   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Say "Cod Operador"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSayCodSup:= TSAY():Create(oDlgSen)
	oSayCodSup:cName			:= "oSayCodSup"
	oSayCodSup:cCaption 		:= STR0051 //Cod. Operador
	oSayCodSup:nLeft 			:= 20
	oSayCodSup:nTop 			:= 95
	oSayCodSup:nWidth 	   		:= 100
	oSayCodSup:nHeight 			:= 15
	oSayCodSup:lShowHint 		:= .F.
	oSayCodSup:lReadOnly 		:= .F.
	oSayCodSup:Align 			:= 0
	oSayCodSup:lVisibleControl	:= .T.
	oSayCodSup:lWordWrap 	  	:= .T. 
	oSayCodSup:lTransparent 	:= .F.
	oSayCodSup:nClrText 		:= CLR_HBLUE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Say "Senha Operador"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSaySenSup:= TSAY():Create(oDlgSen)
	oSaySenSup:cName			:= "oSaySenSup"
	oSaySenSup:cCaption 		:= STR0052 //Senha:
	oSaySenSup:nLeft 			:= 20
	oSaySenSup:nTop 			:= 125
	oSaySenSup:nWidth 	   		:= 100
	oSaySenSup:nHeight 			:= 15
	oSaySenSup:lShowHint 		:= .F.
	oSaySenSup:lReadOnly 		:= .F.
	oSaySenSup:Align 			:= 0
	oSaySenSup:lVisibleControl	:= .T.
	oSaySenSup:lWordWrap 	  	:= .T. 
	oSaySenSup:lTransparent 	:= .F.
	oSaySenSup:nClrText 		:= CLR_HBLUE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Get "Cod. Supervisor"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetCodSup:= TGET():Create(oDlgSen)
	oGetCodSup:cName 	 		:= "oGetCodSup"
	oGetCodSup:nLeft 	 		:= 100
	oGetCodSup:nTop 	 		:= 92
	oGetCodSup:nWidth 	 		:= 80
	oGetCodSup:nHeight 	 		:= 20
	oGetCodSup:lShowHint 		:= .F.
	oGetCodSup:lReadOnly 		:= .F.
	oGetCodSup:Align 	 		:= 0
	oGetCodSup:lVisibleControl 	:= .T.
	oGetCodSup:lPassword 		:= .F.
	oGetCodSup:lHasButton		:= .F.
	oGetCodSup:cVariable 		:= "cCodSup"
	oGetCodSup:cF3       		:= "FID"
	oGetCodSup:bSetGet 	 		:= {|u| If(PCount()>0,cCodSup:=u,cCodSup)}
	oGetCodSup:Picture   		:= "@!"
	oGetCodSup:bWhen     		:= {|| .T. }
	oGetCodSup:bChange			:= {||  }
	oGetCodSup:bValid			:= {|| .T. }	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a Get "Senha Sup"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetSenSup:= TGET():Create(oDlgSen)
	oGetSenSup:cName 	 		:= "oGetCodSup"
	oGetSenSup:nLeft 	 		:= 100
	oGetSenSup:nTop 	 		:= 122
	oGetSenSup:nWidth 	 		:= 80
	oGetSenSup:nHeight 	 		:= 20
	oGetSenSup:lShowHint 		:= .F.
	oGetSenSup:lReadOnly 		:= .F.
	oGetSenSup:Align 	 		:= 0
	oGetSenSup:lVisibleControl 	:= .T.
	oGetSenSup:lPassword 		:= .F.
	oGetSenSup:lHasButton		:= .F.
	oGetSenSup:cVariable 		:= "cSenSup"
	oGetSenSup:bSetGet 	 		:= {|u| If(PCount()>0,cSenSup:=u,cSenSup)}
	//oGetSenSup:Picture   		:= "@!"
	oGetSenSup:bWhen     		:= {|| .T. }
	oGetSenSup:bChange			:= {|| }
	oGetSenSup:bValid			:= {|| .T. }
	oGetSenSup:lPassword        := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Botao Ok³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oBtnOk:= TButton():Create(oDlgSen)
	oBtnOk:cName 		:= "oBtnOk"
	oBtnOk:cCaption 	:= STR0049 //"Ok"
	oBtnOk:nLeft 		:= 320 
	oBtnOk:nTop  		:= 90
	oBtnOk:nWidth    	:= 70
	oBtnOk:nHeight 		:= 25
	oBtnOk:lShowHint 	:= .F.
	oBtnOk:lReadOnly 	:= .F.
	oBtnOk:Align 		:= 0
	oBtnOk:bAction 		:= {|| FN223ValSe(cCodSup,cSenSup)}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Botao Cancel³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oBtnCan:= TButton():Create(oDlgSen)
	oBtnCan:cName 		:= "oBtnCan"
	oBtnCan:cCaption 	:= STR0050 //"Cancelar"
	oBtnCan:nLeft 		:= 320 
	oBtnCan:nTop  		:= 120
	oBtnCan:nWidth    	:= 70
	oBtnCan:nHeight 	:= 25
	oBtnCan:lShowHint 	:= .F.
	oBtnCan:lReadOnly 	:= .F.
	oBtnCan:Align 		:= 0
	oBtnCan:bAction 	:= {|| oDlgSen:End(), lContinue := .F. }		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe a interface para o usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oDlgSen:Activate() 
else
	lContinue := .T.
endif

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN223ValSeºAutor  ³Cesar A. Bianchi    º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o codigo e senha do usuario no arquivo de senhas do  º±±
±±º          ³Microsiga Protheus.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - FINA223                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FN223ValSen(cCodSup,cSenSup)
Local aArea := getArea()
Local lRet := .T.
Default cCodSup := Space(25)
Default cSenSup := Space(20)
           

if !Empty(cCodSup)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se o supervisor existe na FID³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Fn222ValSp(cCodSup)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida se o supervisor nao esta bloqueado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Posicione('FID',1,xFilial('FID')+cCodSup,"FID_BLOQ") == '2'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valida a senha do supervisor³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			PswOrder(1) 					//Ordena a busca por  Nome do usuario/grupo
			If PswSeek(cCodSup,.T.)			//Posiciona no Cod Usuario informado
				if !PswName(cSenSup)		//Retorna True se senha passada como parametro for igual a senha do nome posicionado acima
					lRet := .F.
					Aviso(STR0054,STR0055,{STR0053}) 	//A digitada não corresponde a senha do supervisor selecionado
				endif
			else
				lRet := .F.
				Aviso(STR0056,STR0057,{STR0053}) 		//O Usuario digitado nao consta no cadastro de usuarios do Protheus
			endif
		else
			lRet := .F.
			Aviso(STR0062,STR0063,{STR0053})		    //Usuario bloqueado 	
		endif
	else
		lRet := .F.
		Aviso(STR0058,STR0059,{STR0053})  				//O Cod de Supervisor digitado não é um código de supervisor valido.
	endif
else
	Aviso(STR0060,STR0061,{STR0053}) 					//O Código de usuario nao foi preenchido corretamente.
	lRet := .F.
endif

if lRet .and. Valtype(oDlgSen) == "O"
	lContinue := .T.
	oDlgSen:End() 
endif	

RestArea(aArea)
Return lRet