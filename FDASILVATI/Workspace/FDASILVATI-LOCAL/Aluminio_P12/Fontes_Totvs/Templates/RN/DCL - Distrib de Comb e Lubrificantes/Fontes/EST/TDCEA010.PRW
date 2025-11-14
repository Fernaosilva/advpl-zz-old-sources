#Include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCEA010  ³ Autor ³ Materiais             ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do Cadastro de Bombeio                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TDCEA010()

Local   cPoLocal	:= ""
Local   cPoQtd		:= ""
Local _aAreaSX3		:= SX3->(GetArea())

Private nOpca := 0

CHKTEMPLATE("DCLEST")

Private lRateio		:= SuperGetMV("MV_XPSBOMB",.F., .F.)
Private nTotCampos	:= 1
Private cCadastro 	:= "Manutencao no Cadastro de Recebimento Antecipado"
Private aRotina   	:= {{ "Pesquisar"   ,"AxPesqui",0,1},;
						{ "Visualizar"  ,"T_DCEA10_VISUAL()",0,2},;
						{ "Incluir"     ,"T_DCEA10_INCLUI()",0,3},;
						{ "Alterar"     ,"T_DCEA10_ALTERA()",0,4},;
						{ "Excluir"     ,"T_DCEA10_DELETA()",0,5},;
						{ "Estornar"	,"T_DCEA10_ESTORNA()",0,6},;
						{ "Legenda"		,"T_DCEA10_Legenda()",0,8}}

Private aCor		:= {{"LBZ->LBZ_VO20GF==0 .AND. LBZ->LBZ_DATA  > DDATABASE","BR_VERDE"},;
						{"LBZ->LBZ_VO20GF==0 .AND. LBZ->LBZ_DATA <= DDATABASE","BR_AMARELO"},;
						{"LBZ->LBZ_VO20GF<>0 "                                ,"BR_VERMELHO"}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustes de Dicionario            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()
AjustaSX6()
AjusteSX7()
AjusteSXB()

SX3->(dbSetOrder(2))

cPoLocal	:= "LBZ_LOCA01"
cPoQTd 		:= "LBZ_QTLO01"

While SX3->(dbSeek(cPoLocal)) .And. SX3->(dbSeek(cPoQtd))
	nTotCampos	:= nTotCampos + 1
	cPoLocal	:= "LBZ_LOCA" + STRZERO(nTotCampos,2)
	cPoQTd  	:= "LBZ_QTLO" + STRZERO(nTotCampos,2)
EndDo

SX3->(RestArea(_aAreaSX3))
nTotCampos := nTotCampos-1

dbselectarea("LBZ")
mBrowse(,,,,"LBZ",,,,,,aCor,,)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_VISUAL ³ Autor ³ Materiais         ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao da Digitacao de Bombeio                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_VISUAL()

Local aButtons		:= {}

AAdd(aButtons,{'Distribuir Qtd.',{|| T_CEA010_M2() },'Distribuir Qtd.'}) //"Opcionais Default"
nOpca := AxVisual("LBZ",LBZ->(RECNO()),2,,,,,aButtons )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_Legenda³ Autor ³ Materiais         ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legendas da Digitacao de Bombeio                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_Legenda()

Local _aLegenda		:= {}

aAdd(_aLegenda,{ 'BR_VERDE'   ,"Programado" })
aAdd(_aLegenda,{ 'BR_AMARELO' ,"Pendente" })
aAdd(_aLegenda,{ 'BR_VERMELHO',"Encerrado" })
BrwLegenda(cCadastro,'Legenda',_aLegenda)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_INCLUI³ Autor ³ Materiais          ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao da Digitacao de Bombeio                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_INCLUI()

Local aButtons		:= {}
Local I1			:= 0

AAdd(aButtons,{'Distribuir Qtd.',{|| T_CEA010_M2() },'Distribuir Qtd.'})

IF DDATABASE <= GETMV("MV_ULMES")
	MsgBox("Fechamento de estoque ja Promovido para esta Data","Atencao","Info")
ELSE
	SF5->(dbOrderNickName("DCLSF5_01"))
	IF SF5->(msSeek(xFilial("SF5")+"PR"+"D"))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclusao da Digitacao de Bombeio     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
			nOpca := AxInclui("LBZ",LBZ->(RECNO()),3,,,,"T_DCEA10TudOk()",,,aButtons)
			If nOpca == 1
				T_DCEA10_Prov()
			EndIf
		End Transaction
	Else
		MsgBox("Tipo de Movimento Provisorio (PR) Não Cadastrado.","Atencão","Info")
	EndIF
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_ALTERA³ Autor ³ Materiais          ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao da Digitacao de Bombeio                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_ALTERA()

Local aButtons		:= {}
Local I1			:= 0

AAdd(aButtons,{'Distribuir Qtd.',{|| T_CEA010_M2() },'Distribuir Qtd.'})

If LBZ->LBZ_DATA <= GETMV("MV_ULMES")
	MsgBox("Fechamento de estoque ja Promovido para esta Data","Atencao","Info")
Else
	If LBZ->LBZ_VO20GF <> 0
		MsgBox("Rec.Antecipado ja Encerrado nao Pode ser Alterado","Atencao","Info")
	Else
		SF5->(dbOrderNickName("DCLSF5_01"))
		If SF5->(msSeek(xFilial("SF5")+"PR"+"D"))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alteracao da Digitacao de Bombeio    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Begin Transaction
				nOpca := AxAltera("LBZ",LBZ->(RECNO()),4,,,,,"T_DCEA10TudOk()",,,aButtons )
				If nOpca == 1
					T_DCEA10_Prov()
				EndIf
			End Transaction
		Else
			MsgBox("Tipo de Movimento Provisorio (PR) Não Cadastrado.","Atenção","Info")
		EndIf
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DCEA10_Prov ³ Autor ³ Materiais          ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos Movimentos Provisorios                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_Prov()

Local I1			:= 0
Local nDifer		:= 0
Local nMediaPond	:= 0
Local nQTLOC		:= 0
Local cTMD			:= ""
Local cTMR			:= ""
Local cTMT			:= ""

Private lMsErroAuto	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona o TM para a geracao do PR  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SF5->(msSeek(xFilial("SF5")+"PR"+"D"))
	cTMD := SF5->F5_CODIGO
	cTMT := SF5->F5_X_TMT
	SF5->(dbSetOrder(1))
EndIf

If LBZ->LBZ_VO20GF <> 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera os Movimentos Provisorios de Entrada - PR   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For I1 := 1 To nTotCampos
		cLocal := "LBZ->LBZ_LOCA"+STRZERO(I1,2)
		nQTLOC := "LBZ->LBZ_QTLO"+STRZERO(I1,2)
		If &(nQTLOC)<> 0 .AND. ! EMPTY(&(cLocal))
			MsgBox("O Recebimento Antecipado gerará os Movimentos Internos Provisórios de Estoque.","Atenção","Info")
			
			aVetor:= {	{"D3_TM"		,cTMD										,NIL},;
						{"D3_COD"		,LBZ->LBZ_COD								,NIL},;
						{"D3_QUANT"		,&(nQTLOC)									,NIL},;
						{"D3_LOCAL"		,&(cLocal)									,NIL},;
						{"D3_DOC"  		,LBZ->LBZ_CODIGO							,NIL},;
						{"D3_EMISSAO"	,LBZ->LBZ_DATA								,NIL},;
						{"D3_X_TQ"		,LBZ->LBZ_TANQUE							,NIL},;
						{"D3_X_NF"		,LBZ->LBZ_CODIGO+&(cLocal)					,NIL},;
						{"D3_X_CLI"		,LBZ->LBZ_FORNEC							,NIL},;
						{"D3_X_LOJA"	,LBZ->LBZ_LOJA								,NIL},;
						{"D3_X_TMT"		,cTMT										,NIL},;
						{"D3_OBS"		,LBZ->LBZ_OBS								,NIL}}
			
			MSExecAuto({|x,y| MATA240(x,y)},aVetor,3) //Inclusao
			
			If lMsErroAuto
				DisarmTransaction()
				MostraErro()
				Return()
			Else
				Reclock("SD3",.F.)
				SD3->D3_T_TEMPT	:= LBZ->LBZ_TEMPTF
				SD3->D3_T_TEMPA	:= LBZ->LBZ_TEMPF
				SD3->D3_T_DENSA	:= LBZ->LBZ_DENSF
				SD3->D3_T_FATCO	:= Iif(LBZ->LBZ_FATCOF == 0,1,LBZ->LBZ_FATCOF)
				MSUnlock()
			EndIf
		EndIf
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe diferenca no Volume 20G para gerar Perda/Ganho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDifer := (LBZ->LBZ_VO20GF - LBZ->LBZ_VO20GI) - LBZ->LBZ_QTDSOL
	
	If nDifer <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os TM's para geracao da Perda e Ganho - BO ou DE  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF5->(dbOrderNickName("DCLSF5_01"))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancela transacao se nao encontrar os TM's para Perda e Ganho  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF5->(msSeek(xFilial("SF5")+LBZ->LBZ_TIPO+"R"))
			cTMR := SF5->F5_CODIGO
		Else
			MsgBox("Tipo de Movimento Provisório ("+ Alltrim(LBZ->LBZ_TIPO) +") Não Cadastrado.","Atenção","Info")
			DisarmTransaction()
			Return()
		EndIf
		If SF5->(msSeek(xFilial("SF5")+LBZ->LBZ_TIPO+"D"))
			cTMD := SF5->F5_CODIGO
		Else
			MsgBox("Tipo de Movimento Provisório ("+ Alltrim(LBZ->LBZ_TIPO) +") Não Cadastrado.","Atenção","Info")
			DisarmTransaction()
			Return()
		EndIf
		SF5->(dbSetOrder(1))
		lMsErroAuto := .F.
		dbSelectArea("SD3")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera os Movimentos de Perda/Ganho com Rateio - BO ou DE   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRateio
			For I1 := 1 To nTotCampos
				cLocal := "LBZ->LBZ_LOCA"+STRZERO(I1,2)
				nQTLOC := "LBZ->LBZ_QTLO"+STRZERO(I1,2)
				If &(nQTLOC)<> 0 .AND. ! Empty(&(cLocal))
					
					nPercen := &(nQTLOC) / LBZ->LBZ_QTDSOL
					nMediaPond := ABS(nDifer * nPercen)
					
					aVetor := {	{"D3_TM"		,Iif(nDifer > 0,cTMD,cTMR)					,NIL},;
								{"D3_COD"		,LBZ->LBZ_COD								,NIL},;
								{"D3_QUANT"		,nMediaPond									,Nil},;
								{"D3_LOCAL"		,&(cLocal)									,Nil},;
								{"D3_X_CLI"		,LBZ->LBZ_FORNEC							,NIL},;
								{"D3_X_LOJA"	,LBZ->LBZ_LOJA								,NIL},;
								{"D3_X_NF"		,LBZ->LBZ_CODIGO+"99"						,NIL},;
								{"D3_X_TQ"		,LBZ->LBZ_TANQUE							,NIL},;
								{"D3_X_TMT"		,LBZ->LBZ_TIPO								,NIL},;
								{"D3_DOC"		,LBZ->LBZ_CODIGO							,NIL},;
								{"D3_OBS"		,LBZ->LBZ_OBS								,NIL},;
								{"D3_EMISSAO"	,LBZ->LBZ_DATA								,NIL}}
					
					MSExecAuto({|x,y| MATA240(x,y)},aVetor,3) //Inclusao
					
					IF lMsErroAuto
						DisarmTransaction()
						MostraErro()
						Return()
					Else
						Reclock("SD3",.F.)
						SD3->D3_T_FATCO	:= Iif(LBZ->LBZ_FATCOF == 0,1,LBZ->LBZ_FATCOF)
						MSUnlock()
					Endif
				Endif
			Next
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera os Movimentos de Perda/Ganho sem Rateio - BO ou DE   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else
			aVetor := {	{"D3_TM"		,IIF(nDifer > 0,cTMD,cTMR)					,NIL},;
						{"D3_COD"		,LBZ->LBZ_COD								,NIL},;
						{"D3_QUANT"		,Iif(nDifer < 0,(nDifer * -1),nDifer)		,NIL},;
						{"D3_LOCAL"		,GETMV("MV_X_LBASE")						,NIL},;
						{"D3_X_CLI"		,LBZ->LBZ_FORNEC							,NIL},;
						{"D3_X_LOJA"	,LBZ->LBZ_LOJA								,NIL},;
						{"D3_X_NF"		,LBZ->LBZ_CODIGO+"99"						,NIL},;
						{"D3_X_TQ"		,LBZ->LBZ_TANQUE							,NIL},;
						{"D3_DOC"		,LBZ->LBZ_CODIGO							,NIL},;
						{"D3_X_TMT" 	,LBZ->LBZ_TIPO								,NIL},;
						{"D3_OBS"		,LBZ->LBZ_OBS								,NIL},;
						{"D3_EMISSAO"	,LBZ->LBZ_DATA								,NIL}}
			
			MSExecAuto({|x,y| MATA240(x,y)},aVetor,3) //Inclusao
		EndIf
		
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
			Return()
		Else
			Reclock("SD3",.F.)
			SD3->D3_T_FATCO	:= Iif(LBZ->LBZ_FATCOF == 0,1,LBZ->LBZ_FATCOF)
			MSUnlock()
		EndIf
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_DELETA³ Autor ³ Materiais          ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao dos Movimentos Provisorios                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_DELETA()

Local nI			:= 0
Local nTamNF		:= TamSX3('D3_X_NF')[1]
Local _cLocais		:= ""

Begin Transaction
	If LBZ->LBZ_DATA <= GETMV("MV_ULMES")
		MsgBox("Fechamento de estoque ja Promovido para esta Data","Atencao","Info")
	Else
		If LBZ->LBZ_VO20GF <> 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida se os Movimentos Provisorios podem ser Estornados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lEstorno := .F.
			For nI := 1 TO nTotCampos
				cLocal := "LBZ->LBZ_LOCA"+STRZERO(nI,2)
				nQTLOC := "LBZ->LBZ_QTLO"+STRZERO(nI,2)
				SD3->(dbOrderNickName("DCLSD3_01"))
				If &(nQTLOC)<> 0 .AND. ! EMPTY(&(cLocal))
					If ! SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+&(cLocal),nTamNF)+"PR"+" "))
						_cLocais += &(cLocal)+'/'
						lEstorno := .T.
					EndIf
				EndIf
			Next nI
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia o processo de Estorno dos Movimentos Provisorios ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lEstorno
				nOpca := AxDeleta("LBZ",LBZ->(RECNO()),5)
				If nOpca == 2
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorna os Movimentos Provisorios de Entrada - PR   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FOR nI := 1 TO nTotCampos
						cLocal:="LBZ->LBZ_LOCA"+STRZERO(nI,2)
						nQTLOC:="LBZ->LBZ_QTLO"+STRZERO(nI,2)
						If &(nQTLOC)<> 0 .AND. !Empty(&(cLocal))
							SD3->(dbOrderNickName("DCLSD3_01"))
							If SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+&(cLocal),nTamNF)+"PR"+" "))
								lMsErroAuto := .F.
								
								aVetor := {	{"D3_NUMSEQ"	,SD3->D3_NUMSEQ		,NIL},;
											{"D3_CHAVE"		,SD3->D3_CHAVE		,NIL},;
											{"D3_COD"		,SD3->D3_COD		,NIL},;
											{"INDEX"		,4					,NIL}}
											
								MSExecAuto({|x,y| MATA240(x,y)},aVetor,5) // Estorno
								If lMsErroAuto
									MostraErro()
									DisarmTransaction()
									Return()
								EndIf
						    EndIf
						EndIf
					Next nI
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorna os Movimentos de Perda/Ganho sem Rateio - BO ou DE   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SD3->(dbOrderNickName("DCLSD3_01"))
					While SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+"99",nTamNF)+LBZ->LBZ_TIPO+" "))
						lMsErroAuto := .F.
						
						aVetor := {	{"D3_NUMSEQ"	,SD3->D3_NUMSEQ		,NIL},;
									{"D3_CHAVE"		,SD3->D3_CHAVE		,NIL},;
									{"D3_COD"		,SD3->D3_COD		,NIL},;
									{"INDEX"		,4					,NIL}}
									
						MSExecAuto({|x,y| MATA240(x,y)},aVetor,5) // Estorno
						If lMsErroAuto
							MostraErro()
							DisarmTransaction()
							Return()
						EndIf						
						SD3->(DBSKIP())
					EndDo
				EndIf
			Else
				MsgBox("Nota fiscal já informada para os locais: "+_cLocais+;
				". O registro só poderá ser excluído se não houver nenhuma nota fiscal associada.","Atenção","Info")
			EndIf
		Else
			AxDeleta("LBZ",LBZ->(RECNO()),5)
		EndIf
	EndIf
End Transaction

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DCEA10_ESTORNA³ Autor ³ Materiais         ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorna os Mov. Provisorios da Digitacao de Bombeio        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10_ESTORNA()

Local nI			:= 0
Local nTamNF		:= TamSX3('D3_X_NF')[1]
Local cLocal		:= " " 
Local _cLocais		:= "" 
Local lEstorno		:= .F.
Local aAreaLBZ		:= LBZ->(GetArea())

Begin Transaction
	If LBZ->LBZ_DATA <= GETMV("MV_ULMES")
		MsgBox("O Fechamento de Estoque já foi realizado para esta Data.","Atenção","Info")
	Else
		If LBZ->LBZ_VO20GF <> 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida se os Movimentos Provisorios podem ser Estornados ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 To nTotCampos
				cLocal:="LBZ->LBZ_LOCA"+STRZERO(nI,2)
				nQTLOC:="LBZ->LBZ_QTLO"+STRZERO(nI,2)
				SD3->(dbOrderNickName("DCLSD3_01"))
				If &(nQTLOC)<> 0 .And. ! EMPTY(&(cLocal))
					If ! SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+&(cLocal),nTamNF)+"PR"+" "))
						lEstorno := .T.
						_cLocais += &(cLocal)+'/'
						Exit
					EndIf
				EndIf
			Next nI
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia o processo de Estorno dos Movimentos Provisorios ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lEstorno
				If MsgYesNo("Deseja estornar a apuração do Recebimento Antecipado?")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorna os Movimentos Provisorios de Entrada - PR   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nI := 1 To nTotCampos
						cLocal := "LBZ->LBZ_LOCA"+STRZERO(nI,2)
						nQTLOC := "LBZ->LBZ_QTLO"+STRZERO(nI,2)
						If &(nQTLOC)<> 0 .And. ! EMPTY(&(cLocal))
							SD3->(dbOrderNickName("DCLSD3_01"))
							If SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+&(cLocal),nTamNF)+"PR"+" "))
								lMsErroAuto := .F.
								
								aVetor := {	{"D3_NUMSEQ"	,SD3->D3_NUMSEQ		,NIL},;
											{"D3_CHAVE"		,SD3->D3_CHAVE		,NIL},;
											{"D3_COD"		,SD3->D3_COD		,NIL},;
							           	 	{"INDEX"		,4					,NIL}}
							           	 	
								MSExecAuto({|x,y| MATA240(x,y)},aVetor,5) // Estorno
								If lMsErroAuto
									MostraErro()
									DisarmTransaction()
									Return()
								EndIf	
							EndIf
						EndIf
					Next nI
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorna os Movimentos de Perda/Ganho sem Rateio - BO ou DE   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					While SD3->(msSeek(xFilial("SD3")+PadR(LBZ->LBZ_CODIGO+"99",nTamNF)+LBZ->LBZ_TIPO+" "))
						lMsErroAuto := .F.
						
						aVetor := {	{"D3_NUMSEQ"	,SD3->D3_NUMSEQ		,NIL},;
									{"D3_CHAVE"		,SD3->D3_CHAVE		,NIL},;
									{"D3_COD"		,SD3->D3_COD		,NIL},;
						          	{"INDEX"		,4					,NIL}}
						          	
						MSExecAuto({|x,y| MATA240(x,y)},aVetor,5) // Estorno
						If lMsErroAuto
							MostraErro()
							DisarmTransaction()
							Return()
						EndIf
						SD3->(DbSkip())
					EndDo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ajusta Volume Final 20G   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("LBZ")
					Reclock("LBZ",.F.)
					LBZ->LBZ_VO20GF := 0
					MsUnlock()
				EndIf
			Else
				MsgBox("Nota Fiscal já informada para os locais: "+_cLocais+". O registro não pode ser estornado.","Atenção","Info")
			EndIf
		Else
			MsgBox("Só é permitido estorno de Recebimentos Antecipados já encerrados.","Atenção","Info")
		EndIf
	EndIf
End Transaction

RestArea(aAreaLBZ)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DCEA10TUDOk  ³ Autor ³ Materiais         ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se os campos obrigatorios estao preenchidos       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function DCEA10TUDOk()

Local lDuplico		:= .F.
Local lRet			:= .T.
Local nTotal		:= 0
Local aLocais		:= {}
Local aArea			:= GetArea()
Local I				:= 0

For I := 1 TO nTotCampos
	cLocal := "M->LBZ_LOCA"+STRZERO(I,2)
	nQTLOC := "M->LBZ_QTLO"+STRZERO(I,2)
	IF !EMPTY(&(cLocal))
		nTotal	:= nTotal+&(nQTLOC)
		npos	:= ascan(aLocais,&(cLocal))
		IF NPOS == 0
			AADD(aLocais,&(cLocal))
		ELSE
			lDuplico := .T.
		ENDIF
	ENDIF
Next

IF M->LBZ_QTDSOL <> nTotal
	MsgBox("A Soma das quantidade dos Locais está Diferente da Qtd. Solicitada","Atenção","Info")
	lRet := .F.
ENDIF

IF lDuplico .AND. lRet
	MsgBox("Não podem existir dois Locais Iguais.","Atenção","Info")
	lRet := .F.
ENDIF

IF lRet
	For I := 1 TO nTotCampos
		cLocal:="M->LBZ_LOCA"+STRZERO(I,2)
		nQTLOC:="M->LBZ_QTLO"+STRZERO(I,2)
		
		IF ! EMPTY(&(cLocal))
			LB6->(dbSetOrder(1))
			If !LB6->(dbSeek(xFilial('LB6')+&(cLocal)))
				MsgAlert("Cessionaria não localizada.","Aviso")
				_lRet := .F.
			Else
				lRet:= T_TDCEA10VMAX (M->LBZ_COD,LB6->LB6_COD,LB6->LB6_LOJA,&(cLocal),"3",&(nQTLOC))
				IF !lRet
					nOpca := 0
					Return(lRet)
				Endif
			Endif
		ENDIF
	Next
Endif

RestArea(aArea)

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustaSX3  ³ Autor ³ Materiais           ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acerta campos do DCL-EST                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

dbSelectArea("SX3")
dbsetOrder(2)
If dbSeek("LBZ_TEMPTF") .And. "@E 99" $ SX3->X3_PICTVAR
	Reclock("SX3",.F.)
	Replace X3_PICTVAR With " "
	MsUnlock()
EndIf   

If dbSeek("D1_T_DPROV") .And. X3_VLDUSER <> 'T_M103VlBom(M->D1_T_DPROV)'
	Reclock("SX3",.F.)
	Replace X3_VLDUSER With 'T_M103VlBom(M->D1_T_DPROV)'
	MsUnlock()
EndIf
RestArea(aAreaSX3)
RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCEA10VMAX ³ Autor ³Luiz Enrique			³ Data ³JULHO/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida quantidade de Volume Recebido.						  ³±±
±±³			 ³Nao Permite Volume de Entrada + Volume em estoque ser maior ³±±
±±³			 ³que o declarado no Campo: A5_XVOLMAX - Tabela SA5.		  ³±±
±±³			 ³Chamado Por: P.E.: MT100LOK, P.E.: MT240TOK ou TDCEA010.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis/Lubrificantes - Estoque              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
TEMPLATE FUNCTION TDCEA10VMAX(cProduto,Cfornec,cLoja,cLocal,cOrig,nQuant)

Local cmsg := ''
Local lret := .t.

SA5->(dbSetOrder(1)) //A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
If !SA5->(dbSeek(xFilial("SA5")+Cfornec+cLoja+cProduto)) .Or. Empty(SA5->A5_XVOLMAX)
	Return .t.
Endif

SB2->(dbSetOrder(1))


If !SB2->(DBSEEK(XFILIAL()+cProduto+cLocal))
	MsgBox(" Inconsistencia no Saldo do Produto ","Atencao","Info")
	Return .f.
Endif

If SB2->B2_QATU + nQuant > SA5->A5_XVOLMAX
	cmsg := "Volume informado para armazen : (" +cLocal+')  '+Alltrim(Transform(nQuant,"@E 999,999,999")) + chr(13)+chr(10)
	cmsg += "Acrescentado ao Volume existente: " + Alltrim(Transform(SB2->B2_QATU,"@E 999,999,999")) + chr(13)+chr(10)
	cmsg += "É maior que o Volume Máximo Permitido: " + Alltrim(Transform(SA5->A5_XVOLMAX,"@E 999,999,999"))
	MsgBox(cmsg,"Atencao","Info")
	Return .f.
Endif

Return lret

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCEA10MARG ³ Autor ³Luiz Enrique			³ Data ³JULHO/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica a Margem aceitavel a Menor ou a Maior entre as Qtds³±±
±±³Descri‡…o ³Fiscal e Apuradas. Em (%).								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis/Lubrificantes - Estoque              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
TEMPLATE FUNCTION TDCEA10MARG()

Local nTamNF		:= TamSX3('D3_X_NF')[1]
Local nPerc			:= 0
Local cmsg			:= ''
Local cSeek			:= ''
Local cProdu		:= GDFieldGet("D1_COD")
Local cLocal		:= GDFieldGet("D1_LOCAL")
Local cXVia			:= GDFieldGet("D1_X_VIA")
Local nQtd			:= GDFieldGet("D1_QUANT")
Local nQtd1			:= GDFieldGet("D1_X_QTD1")
Local cDprov		:= GDFieldGet("D1_T_DPROV")

//CNFISCAL+CSERIE+CA100FOR+CLOJA
SA5->(dbSetOrder(1)) //A5_FILIAL+A5_FORNECE+A5_LOJA+A5_PRODUTO
If !SA5->(dbSeek(xFilial("SA5")+CA100FOR+CLOJA+cProdu)) .Or. Empty(SA5->A5_TOLEDIF)
	Return .t.
Endif

cSeek:= Padr(cDprov + cLocal,nTamNF)+"PR"+" "

If cXVia == "02" // TIPO BOMBEIO
	SD3->(dbOrderNickName("DCLSD3_01"))
	If SD3->(msSeek(xFilial("SD3")+cSeek))
		nPerc:= XPercent (SD3->D3_QUANT,nQtd )
	Else
		ApMsgAlert("Movimento nao localizado: " + Alltrim(cSeek),"Aviso")
		Return .f.
	Endif
Else	//TIPO DESCARGA
	nPerc:= XPercent (nQtd1,nQtd)
Endif

If nPerc < SA5->A5_TOLEDIF
	Return .t.
Endif

cmsg := "Inconsistencia de Dados." + chr(13)+chr(10)
cmsg += "A Margem aceitavel de " + Transform(SA5->A5_TOLEDIF,"@E 9999.99") + "% " + chr(13)+chr(10)
cmsg += "Entre a diferença da Quantidade Fiscal e a Apurada, foi ultrapassada."+ chr(13)+chr(10)
cmsg += "A diferença esta em " + Transform(nPerc,"@E 9999.99") + "%."

ApMsgAlert(cmsg,"Aviso")

Return .f.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCEA10LIM  ³ Autor ³ Antonio Cordeiro      Data ³OUT/2013  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Limpa valores digitados nos armazens e aloca somente no 1º.s³±±
±±³Descri‡…o ³campo a partir da quantidade digitada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis/Lubrificantes - Estoque              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
TEMPLATE FUNCTION TDCEA10LIM()

Local cLoca		:= ""
Local cCong		:= ""
Local cQtLo		:= 0
Local cLocal01	:= GETMV("MV_X_LBASE")
Local nCont		:= 0

FOR nCont:=1 TO nTotCampos
	cLoca:="M->LBZ_LOCA"+STRZERO(nCont,2)
	cCong:="M->LBZ_CONG"+STRZERO(nCont,2)
	cQTLO:="M->LBZ_QTLO"+STRZERO(nCont,2)
	IF nCont==1
		cLoca01:=&(cLoca)
	ELSE
		&(cQTLO) := 0
		&(cLoca) := "  "
		&(cCong) := "                               "
	ENDIF
Next

Return(cLocal01)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³XPercent  ³ Autor ³Luiz Enrique			³ Data ³JULHO/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calculo da Porcentagem.									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function XPercent (nQ1,nQ2)

Local nPercent:= 0

nPercent := If (nQ1 >= nq2,nQ1/nQ2,nQ2/nQ1)
nPercent := (nPercent - 1) *100

Return nPercent

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjustaSX6  ³ Autor ³ Materiais           ³ Data ³12/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acerta so parametros MV_DCLEST*                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX6()

Local aArea    := GetArea()
Local aAreaSX6 := SX6->(GetArea())
Local cTexto1  := "Se .T. mostra aviso de estoque negativo com opção"
Local cTexto2  := "para aceitar ou rejeitar a operacao, se .F. emite"

SX6->(dbSetOrder(1))

// Ajusta MV_DCLEST1
If SX6->(MsSeek(xFilial("SX6")+"MV_DCLEST1")) .And. !(SubStr(cTexto1,1,13) $ SX6->X6_DESCRIC)
	RecLock("SX6",.F.)
	SX6->X6_DESCRIC := cTexto1
	SX6->X6_DESC1   := cTexto2
	SX6->X6_DESC2   := "aviso e não permite a operacao. Para Doc. Entrada"
	SX6->(MsUnLock())
EndIf
// Ajusta MV_DCLEST2
If SX6->(MsSeek(xFilial("SX6")+"MV_DCLEST2")) .And. !(SubStr(cTexto1,1,13) $ SX6->X6_DESCRIC)
	RecLock("SX6",.F.)
	SX6->X6_DESCRIC := cTexto1
	SX6->X6_DESC1   := cTexto2
	SX6->X6_DESC2   := "aviso e não permite a operacao. Para Nota de Saida"
	SX6->(MsUnLock())
EndIf
// Ajusta MV_DCLEST3
If SX6->(MsSeek(xFilial("SX6")+"MV_DCLEST3")) .And. !(SubStr(cTexto1,1,13) $ SX6->X6_DESCRIC)
	RecLock("SX6",.F.)
	SX6->X6_DESCRIC := cTexto1
	SX6->X6_DESC1   := cTexto2
	SX6->X6_DESC2   := "aviso e não permite a operacao. Para Mov. Interno"
	SX6->(MsUnLock())
EndIf

RestArea(aAreaSX6)
RestArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjusteSXB  ³ Autor ³ Materiais           ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acerto de Consulta Padrao DCL-EST                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjusteSXB()

Local aArea		:= GetArea()
Local cContem	:= "SD3->D3_ESTORNO<>'S' .AND. ! EMPTY(SD3->D3_X_NF) .AND. SD3->D3_X_TMT == 'PR'"

dbSelectArea("SXB")
SXB->(dbSetOrder(1))

If SXB->(MsSeek(PadR("LB3",Len(SXB->XB_ALIAS))+"6"))
	If Alltrim(SXB->XB_CONTEM) <> cContem
		RecLock("SXB",.F.)
		SXB->XB_CONTEM		:= cContem
		SXB->(MsUnLock())
	EndIf
Else
	RecLock("SXB",.T.)
	SXB->XB_ALIAS		:= "LB3"
	SXB->XB_TIPO		:= "6"
	SXB->XB_SEQ			:= "01"
	SXB->XB_COLUNA		:= "" 
	SXB->XB_DESCRI		:= ""
	SXB->XB_DESCSPA		:= ""
	SXB->XB_DESCENG		:= ""
	SXB->XB_CONTEM		:= cContem
	SXB->XB_WCONTEM		:= ""
	SXB->(MsUnLock())
EndIf

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AjusteSX7  ³ Autor ³ Materiais           ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acerto de gatilho do DCL-EST                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjusteSX7()

Local aArea		:= GetArea()

dbSelectArea("SX7")
SX7->(dbSetOrder(1))

If SX7->(MsSeek(PadR("D3_TM",Len(SX7->X7_CAMPO))+PadR("002",Len(SX7->X7_SEQUENC))))
	If !("T_TDC10TM(M->D3_TM)" $ SX7->X7_REGRA)
		RecLock("SX7",.F.)
		SX7->X7_REGRA		:= "T_TDC10TM(M->D3_TM)"
		SX7->X7_SEEK		:= "N"
		SX7->X7_ALIAS		:= ""
		SX7->X7_ORDEM		:= 0
		SX7->X7_CHAVE		:= ""
		SX7->X7_CONDIC		:= "FindFunction('T_TDC10TM')"
		SX7->(MsUnLock())
	EndIf
Else
	RecLock("SX7",.T.)
	SX7->X7_CAMPO		:= "D3_TM"
	SX7->X7_SEQUENC		:= "002"
	SX7->X7_REGRA		:= "T_TDC10TM(M->D3_TM)"
	SX7->X7_CDOMIN		:= "D3_X_TMT"
	SX7->X7_TIPO		:= "P"
	SX7->X7_SEEK		:= "N"
	SX7->X7_ALIAS		:= ""
	SX7->X7_ORDEM		:= 0
	SX7->X7_CHAVE		:= ""
	SX7->X7_CONDIC		:= "FindFunction('T_TDC10TM')"
	SX7->X7_PROPRI		:= "T"
	SX7->(MsUnLock())
EndIf

RestArea(aArea)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TDC10TM    ³ Autor ³ Materiais           ³ Data ³18/10/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gatilho utilizado no D3_TM para gravacao do D3_X_TM        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function TDC10TM(cTM)

Local cTMT		:= ""
Local aArea		:= GetArea()
Local aAreaSF5	:= SF5->(GetArea())

dbSelectArea("SF5")
SF5->(dbSetOrder(1))

If SF5->(MsSeek(xFilial("SF5")+cTM))
	cTMT := SF5->F5_X_TMT
EndIf

RestArea(aAreaSF5)
RestArea(aArea)

Return cTMT