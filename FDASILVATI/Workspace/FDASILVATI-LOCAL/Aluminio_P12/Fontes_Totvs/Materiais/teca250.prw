#INCLUDE "TECA250.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FOLDER.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"
#INCLUDE "TBICONN.CH"

#DEFINE MAXGETDAD 999

Static cStatContr := ''

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TECA250  ³ Autor ³ Alex Egydio           ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Contrato de Prestacao de Servicos                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TECA250()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Field Service                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cleber M.  ³04/10/07³133328³Criacao do P.E. AT250ROT para permitir a  ³±±
±±³            ³        ³      ³inclusao de itens no aRotina.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


Function TECA250( cRotina, xAutoCab, xAutoItTEC, xAutoItWMS, xAutoItTMS, nOpcAuto )

Local cAt250Brw		:= ""		// Filtro fornecido pelo ponto de entrada
Local bFiltraBrw	:= {||}		// Bloco de código para execução do filtro
Local aIndexAAM		:= {}		// Indice do AB1
Local cFiltraAAM	:= ""		// Filtro utilizado no bloco de código executado para ativar o filtro

Private aRotina     := MenuDef()	//Array com as rotinas do programa 
Private cCadastro	:= STR0001		//"Contrato de Prestacao de Servicos"
Private aAutoCab	:= {}			// Cabeçalho da rotina automático
Private aAutoItTEC	:= {}			// Itens da rotina automática TEC
Private aAutoItWMS	:= {}			// Itens da rotina automática WMS
Private aAutoItTMS	:= {}			// Itens da rotina automática TMS


//--Ajusta novos Help's:
PutHelp(	"PAT250VIG",;
			{"Já existe contrato vigente no período "," informado para o cliente."},;
			{"There is already an existing contract"," for the period reported to the client."},;
			{"Ya existe un contrato en vigor para el"," período de referencia para el cliente."},;
			.F. )

PutHelp(	"SAT250VIG",;
			{"Verifique a vigência informada e os ","contratos existentes para o cliente."},;
			{"Check the validity of existing contracts"," and reported to the client."},;
			{"Comprobar la validez de los contratos ", "existentes y ser comunicada al cliente"},;
			.F. )

//--Filtra o mBrowse
If (ExistBlock("AT250Brw"))
	cAt250Brw := ExecBlock("AT250BRW",.F.,.F.)
	If ( ValType(cAt250Brw) == "C" ) .And. !Empty(cAt250Brw)
		cFiltraAAM := cAt250Brw
	EndIf
	bFiltraBrw := {|| FilBrowse("AAM",@aIndexAAM,@cFiltraAAM) }
	Eval(bFiltraBrw)
EndIf



If	xAutoCab <> Nil .AND. (  xAutoItTEC <> NIL .Or. xAutoItWMS <> NIL .Or. xAutoItTMS <> NIL ) 
	Private lAt250Auto := .T.

	aAutoCab   := xAutoCab
	aAutoItTEC := xAutoItTEC
	aAutoItWMS := xAutoItWMS
	aAutoItTMS := xAutoItTMS

	MBrowseAuto(nOpcAuto,Aclone(aAutoCab),"AAM")
Else
	//--Endereca a funcao de BROWSE 
	mBrowse( 6, 1,22,75,"AAM")
EndIf

//--Devolve os indices padroes do SIGA

RetIndex("AAM")
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³MenuDef   ³ Autor ³ Conrado Q. Gomes      ³ Data ³ 08.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina := {}		// Definicoes das rotinas do programa
Local aRotAdic:= {}		// Itens a serem adicionados no aRotina via P.E.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    6 - Alteracao sem inclusao de registro                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tirar algumas opcoes do aRotina para o Modulo de Transporte (TMS)     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo <> 43
	aRotina	:= {{ STR0002	,"AxPesqui"    ,0	,1	,0	,.F.	}	,;	//"Pesquisar"
					{ STR0003	,"At250Manut"	,0	,2	,0	,.T.	}	,;	//"Visualizar"
					{ STR0004	,"At250Manut"	,0	,3	,0	,.T.	}	,;	//"Incluir"
					{ STR0005	,"At250Manut"	,0	,4	,0	,.T.	}	,;	//"Alterar"
					{ STR0006	,"At250Manut"	,0	,5	,0	,.T.	}	,;	//"Excluir"
					{ STR0007	,"At250ProcR"	,0	,6	,0	,.T.	}	,;	//"Reajuste"
					{ STR0073	,"At250Manut"	,0	,7	,0	,.T.	}  ,; //"Copiar"
					{ STR0008	,"At250GPVen"	,0	,7	,0	,.T.	}	,;	//"Gera P.V"
					{ STR0051	,"At250Reset"	,0	,7	,0	,.T.	}	,; //"Restaura datas"
					{ STR0009	,"MsDocument"	,0	,4	,0	,.T.	}}    //"Conhecimento"
Else
	aRotina	:= {{ STR0002	,"AxPesqui"    ,0	,1	,0	,.F.	}	,;	//"Pesquisar"
					{ STR0003	,"At250Manut"	,0	,2	,0	,.T.	}	,;	//"Visualizar"
					{ STR0004	,"At250Manut"	,0	,3	,0	,.T.	}	,;	//"Incluir"
					{ STR0005	,"At250Manut"	,0	,4	,0	,.T.	}	,;	//"Alterar"
					{ STR0006	,"At250Manut"	,0	,5	,0	,.T.	}	,;	//"Excluir"
					{ STR0009	,"MsDocument"	,0	,4	,0	,.T.	}	,; //"Conhecimento"
					{ STR0073	,"At250Manut"	,0	,7	,0	,.T.	}}  	//"Copiar"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona rotinas de usuario ao aRotina               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "AT250ROT" )
	aRotAdic := ExecBlock( "AT250ROT", .F., .F. )
	If ValType( aRotAdic ) == "A"
		AEval( aRotAdic, { |x| AAdd( aRotina, x ) } )
	EndIf
EndIf
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250Manut³ Autor ³ Alex Egydio           ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao do Contrato de Prestacao de Servico             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Manut(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Henry F     ³09/11/05³88616 ³Ajute do controle do inicializador padrao ³±±
±±³            ³        ³      ³alterando a variavel inclui               ³±±
±±³Conrado Q.  ³08/01/07³115744³Retirado chamada ao ajuste do dicionário. ³±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±³Cleber M.   ³03/04/07³122772³Troca do nome do bitmap (Protheus 10).    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Manut( cAlias, nReg, nOpc )

Static lAt250Can  := ExistBlock("AT250CAN")

Local aAreaAnt    := GetArea()
Local aPages      := {}
Local aTitles     := {}
Local aPosGetD    := {}
Local aButtons    := {}
Local aUsButtons  := {}
Local aAreaAAM    := {}

Local nControl    := 0
Local nOpca       := 0
Local nStackSX8   := GetSX8Len()
Local cCampo      := ""
Local bSavKeyF4   := SetKey(VK_F4,Nil)
Local bSavKeyF5   := SetKey(VK_F5,Nil)
Local bSavKeyF6   := SetKey(VK_F6,Nil)
Local bSavKeyF7   := SetKey(VK_F7,Nil)
Local bSavKeyF8   := SetKey(VK_F8,Nil)
Local cServic     := ""
Local nCntFor     := 0
Local lReajuste   := FindFunction("ALIASINDIC") .AND. AliasInDic("DWP") .AND. AliasInDic("DWQ") .AND. ;
							AliasInDic("DWR") .AND. AliasInDic("DWS")

Local nOpcx       := 0

//--Rotina de Copia
Local lCopia      := (nOpc ==7)	
Local cNumCtr     := ""
Local cMay        := ""
Local nOpcOld     := nOpc

Local oSize

Private lExistDUX := .F.
Private lAltVldSX3:= .F.
Private aHeader   := {}
Private aCols     := {}
Private aSvFolder := {}
Private o1Get, o2Get, o3Get, oEnchoice

Private aTela[0][0]
Private aGets[0]

Private oDlgEsp
Private oFolder
Private aAgrup :=  {}
Private aPerc :=  {} 
Private aHeaderDT9 := {}

If aRotina == Nil
	aRotina := MenuDef()
EndIf
 
nOpcx  := aRotina[ nOpc,4 ]

If nModulo == 43 .AND. IntTMS()

	//--Na alteracao, verifica o Status
	//--do contrato:
	If nOpc == 4 .And. AAM->AAM_STATUS == StrZero(3, Len(AAM->AAM_STATUS))
		If Aviso( STR0036, STR0074, {STR0063, STR0062} ) == 1 //--"Atencao!"###"Atualmente o contrato esta 'ENCERRADO'. Prosseguir com a alteracao do contrato?"###"Nao"###"Sim"
			Return
		EndIf
	EndIf

	//-- Ajusta dicionario de dados
	bSavKeyF4 := SetKey( VK_F4 , { || AT250Cfg(nOpc) } )
	bSavKeyF5 := SetKey( VK_F5 , { || AT250Perfil(nOpc) } )
	bSavKeyF6 := SetKey( VK_F6 , { || AT250Ajust(nOpc) } )
	If lReajuste
		bSavKeyF7 := SetKey( VK_F7 , { || TMSHisTabF() } )
		bSavKeyF8 := SetKey( VK_F8 , { || TMSHisCli() } )
	EndIf
	Aadd(aButtons, {'FERRAM',		{||AT250Cfg(nOpc)}		,STR0040 + ' - <F4>', STR0058 })  //"Configuracao de Componentes"
	Aadd(aButtons, {'BMPUSER',		{||AT250Perfil(nOpc)}	,STR0045 + ' - <F5>', STR0059 })  //"Perfil do Cliente"	
	Aadd(aButtons, {'sduprop',		{||AT250Ajust(nOpc)}	,STR0065 + ' - <F6>', STR0066 })  //"Ajustes do Cliente" ### "Ajuste"
	If lReajuste
		Aadd(aButtons, {'RELATORIO' ,	{||TMSHisTabF()} 	,STR0067 + ' - <F7>', STR0068 })  //"Hist. Reajuste Tab. Frete", "His.Reaj.Tab"
		Aadd(aButtons, {'DEVOLNF' ,	{||TMSHisCli() } 		,STR0070 + ' - <F8>', STR0071 })  //"Hist. Reajuste Cliente", "His.Reaj.Cli"
	EndIf
EndIf

If nOpc == 2 .OR. nOpc == 4
	aAdd( aButtons, { "MsDocument",	{ || MsDocument( "AAM", AAM->( RecNo() ), 4 ) }, STR0009, STR0009 } ) //"Conhecimento"
EndIf

If nOpc == 2
	aAdd( aButtons, { "bmpord1",	{ || TecTracker( AAM->AAM_PROPOS ) }, STR0076, STR0076 } ) //"Tracker"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui botoes do usuario                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "AT250BUT" )
	If ValType( aUsButtons := ExecBlock( "AT250BUT", .F., .F., {nOpc} ) ) == "A"
		AEval( aUsButtons, { |x| AAdd( aButtons, x ) } )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura variaveis da Enchoice                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("AAM")
While ( !Eof() .AND. SX3->X3_ARQUIVO == "AAM" )

	cCampo := SX3->X3_CAMPO
	If	( SX3->X3_CONTEXT == "V"  .OR. Inclui )
		M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
	Else
		M->&(cCampo) := AAM->(FieldGet(FieldPos(SX3->X3_CAMPO)))
	EndIf

	DbSelectArea("SX3")
	DbSkip()
EndDo

If !Inclui .AND. IntTMS()
	DbSelectArea("DT9")
	DbSetOrder(1)
	If DbSeek(xFilial("DT9")+M->AAM_CONTRT)
		aHeaderDT9 := At250Header('DT9','')
		While DT9->( ! Eof() .AND. DT9->DT9_FILIAL + DT9->DT9_NCONTR == xFilial("DT9") + M->AAM_CONTRT )
			aCols		:= {}
			cServic	:= DT9->DT9_SERVIC
			While DT9->( ! Eof() .AND. DT9->DT9_FILIAL + DT9->DT9_NCONTR + DT9->DT9_SERVIC == xFilial("DT9") + M->AAM_CONTRT + cServic )
				AAdd(aCols,Array(Len(aHeaderDT9)+1))
				For nCntFor := 1 To Len(aHeaderDT9)
					If IsHeadRec(aHeaderDT9[nCntFor,2])
						aCols[Len(aCols),nCntFor] := DT9->(RecNo())
					Elseif IsHeadAlias(aHeaderDT9[nCntFor,2])
						aCols[Len(aCols),nCntFor] := "DT9"
					Elseif	aHeaderDT9[nCntFor,10] <> "V"
						aCols[Len(aCols),nCntFor]:=DT9->(FieldGet(FieldPos(aHeaderDT9[nCntFor,2])))
					Else
						aCols[Len(aCols),nCntFor]:=CriaVar(aHeaderDT9[nCntFor,2])
					EndIf
				Next nCntFor
				aCols[Len(aCols),Len(aHeaderDT9)+1]:=.F.
				DT9->(DbSkip())
			EndDo
			AAdd(aAgrup, { cServic, AClone(aCols) })
		EndDo
	EndIf

	//--Guarda o conteudo dos campos
	//--para consistir a alteracao dos 
	//--dados
	cStatContr := M->AAM_STATUS

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aSvFolder[ n, 1 ] = aHeader                                               ³
//³ aSvFolder[ n, 2 ] = aCols                                                 ³
//³ aSvFolder[ n, 3 ] = Nr da linha da GetDados da pasta atual, variavel n    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa aSvFolder e Carrega variaveis para pasta Parceria               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSvFolder,{{},{},1})
At250IniVar("AAN", xFilial("AAN")+M->AAM_CONTRT, "AAN_FILIAL+AAN_CONTRT",1,1,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa aSvFolder e Carrega variaveis para pasta WMS                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSvFolder,{{},{},1})
At250IniVar("AAO", xFilial("AAO")+M->AAM_CONTRT, "AAO_FILIAL+AAO_CONTRT",1,2,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura variaveis do Objeto Folder                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aTitles,STR0010) //"&Parceria"
Aadd(aTitles,STR0011) //"&WMS"

If IntTMS()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa aSvFolder e Carrega variaveis para pasta TMS                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSvFolder,{{},{},1})
	At250IniVar("DUX",  xFilial("DUX")+M->AAM_CONTRT, "DUX_FILIAL+DUX_NCONTR",1,3,nOpc)
	If Len(aSvFolder[3,1]) > 0 // Se montou aHeader
		Aadd(aTitles,STR0033)  //"&TMS"
		lExistDUX := .T.
	EndIf
EndIf
nControl++

Aadd(aPages,"HEADER")
Aadd(aPages,"HEADER")

nControl++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oSize := FwDefSize():New( .T. ) // Com enchoicebar

oSize:lLateral     := .F.  // Calculo vertical 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Enchoice                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSize:AddObject( "ENCHOICE", 100, 60, .T., .T. ) // Adiciona enchoice

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria folder                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSize:AddObject( "FOLDER",100, 100, .T., .T. ) // Adiciona Folder                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dispara o calculo                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSize:Process() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta variavel e setada para controle do inicializador padrao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCopia
	INCLUI := .T.
Endif

//-- Copia de Agendamento
If nOpc == 7
	nOpc := 3 // Forcando uma Inclusao
	// Ajusta SXE e SXF caso estejam corrompidos.
	aAreaAAM:= AAM->(GetArea())
	cNumCtr := M->AAM_CONTRT
	cMay    := AllTrim(xFilial('AAM'))+cNumCtr
	FreeUsedCode()
	AAM->(DbSetOrder(1))
	While AAM->(MsSeek(xFilial('AAM')+cNumCtr)) .Or. !MayIUseCode(cMay)
		ConfirmSx8()
		cNumCtr := CriaVar("AAM_CONTRT")
		FreeUsedCode()
		cMay := AllTrim(xFilial('AAM'))+cNumCtr
	EndDo
	M->AAM_CONTRT := cNumCtr
	RestArea(aAreaAAM)
EndIf


If Type("lAt250Auto")=="U" .OR. !lAt250Auto

	DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] PIXEL

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a Enchoice                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oEnChoice:=MsMGet():New( cAlias, nReg, nOpc,,,,,;
			 {oSize:GetDimension("ENCHOICE","LININI"),;
			 oSize:GetDimension("ENCHOICE","COLINI"),;
			 oSize:GetDimension("ENCHOICE","LINEND"),;
			 oSize:GetDimension("ENCHOICE","COLEND")};
			, , 3, , , , , ,.T. )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Objeto Folder                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:=TFolder():New( oSize:GetDimension("FOLDER","LININI"),oSize:GetDimension("FOLDER","COLINI"),aTitles,aPages,oDlgEsp,,,,.T.,.T.,oSize:GetDimension("FOLDER","XSIZE"),oSize:GetDimension("FOLDER","YSIZE"))

		aPosGetD := { 3, 3, oSize:GetDimension("FOLDER","YSIZE") - 16, oSize:GetDimension("FOLDER","XSIZE") - 4 } 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:bSetOption:={|nAtu| At250Muda(nAtu,oFolder:nOption)}

		For nCntFor := 1 To Len(oFolder:aDialogs)
			oFolder:aDialogs[nCntFor]:oFont := oDlgEsp:oFont
		Next nCntFor
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder WMS                                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader 	:={}
		aCols		:={}
		aHeader 	:= aClone(aSvFolder[2,1])
		aCols		:= aClone(aSvFolder[2,2])
		n			:= 1

		o2Get:=MSGetDados():New( aPosGetD[1] ,aPosGetD[2],aPosGetD[3],aPosGetD[4],nOpc,"At250LinOk( 2 )",'AllWaysTrue',"+AAO_ITEM",.T.,,,,MAXGETDAD,,,,,oFolder:aDialogs[2])	
		o2Get:oBrowse:Default()
		o2Get:oBrowse:lDisablePaint := .T.

		If IntTMS() .AND. lExistDUX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Folder TMS                                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader := AClone(aSvFolder[3,1])
			aCols	  := AClone(aSvFolder[3,2])
			n := 1
			o3Get:=MSGetDados():New( aPosGetD[1] ,aPosGetD[2],aPosGetD[3],aPosGetD[4],nOpc,"At250LinOk( 3 )",'AllWaysTrue',"+DUX_ITEM",.T.,,,,MAXGETDAD,,,,'AT250DelOk' ,oFolder:aDialogs[3])		
			o3Get:oBrowse:Default()
			o3Get:oBrowse:lDisablePaint := .T.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder Parceria                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader	:= {}
		aCols		:= {}
		aHeader 	:= aClone(aSvFolder[1,1])
		aCols		:= aClone(aSvFolder[1,2])
		n			:= 1

		lDelLinha := (nOpc==3.OR.nOpc==4)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona a primeira getdados e desabilita o paint da primeira            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		o1Get:=MSGetDados():New(aPosGetD[1] ,aPosGetD[2],aPosGetD[3],aPosGetD[4],nOpc,"At250LinOk( 1 )",'AllWaysTrue',"+AAN_ITEM",lDelLinha,,,,MAXGETDAD,,,,,oFolder:aDialogs[1])	
		o1Get:oBrowse:Default()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o modulo for de Transporte(TMS) ja posiciona o folder do mesmo.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  nModulo == 43 .AND. IntTMS()
			oFolder:nOption:=3 // Folder TMS
			oFolder:Refresh(.T.)

			o3Get:oBrowse:nAt	:= 1
			// Atualiza aHeader e aCols com dados
			aHeader := Aclone(aSvFolder[3,1])
			aCols	  := Aclone(aSvFolder[3,2])
			n		  := Len(aCols)
			// Refresh na tela
			o1Get:oBrowse:lDisablePaint := .T.
			o3Get:oBrowse:lDisablePaint := .F.
			o3Get:oBrowse:Refresh(.T.)
			o3Get:ForceRefresh()
			oDlgEsp:Refresh()
		EndIf
	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca := 1,Iif(!At250TudOk(nOpc),nOpca:=0,oDlgEsp:End())},{||oDlgEsp:End()},, aButtons )

Else

	If EnchAuto(cAlias,aAutoCab,{|| Obrigatorio( aGets,aTela)})

		If aAutoItTec <> NIL 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento dos itens de parceria                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader  := Aclone(aSvFolder[1,1])
			aCols    := Aclone(aSvFolder[1,2])

			MsGetDAuto(aAutoItTEC,"At250LinOk( 1 )" ,nil,aAutoCab,nOpcx)

			aSvFolder[1,1] := aClone( aHeader )
			aSvFolder[1,2] := aClone( aCols )

			nOpca :=1 

		EndIf

		If aAutoItWMS <> NIL

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento dos itens WMS                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader  := Aclone(aSvFolder[2,1])
			aCols    := Aclone(aSvFolder[2,2])

			MsGetDAuto(aAutoItWMS,"At250LinOk( 2 )" ,nil,aAutoCab,nOpcx)

			aSvFolder[2,1] := aClone( aHeader )
			aSvFolder[2,2] := aClone( aCols )


			nOpca :=1

		EndIf

		If aAutoItTMS <> NIL

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento dos itens TMS                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			aHeader  := Aclone(aSvFolder[3,1])
			aCols    := Aclone(aSvFolder[3,2])

			MsGetDAuto(aAutoItTMS,"At250LinOk( 3 )" ,nil,aAutoCab,nOpcx)

			aSvFolder[3,1] := aClone( aHeader )
			aSvFolder[3,2] := aClone( aCols )

			nOpca :=1

		EndIf

	EndIf

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta variavel e setada para controle do inicializador padrao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lCopia
	INCLUI := .F.
	nOpc  := nOpcOld
EndIf

If nOpc <> 2 //-- Se Nao for Visualizacao
	If	nOpca == 1
		At250Grava(nOpc,nStackSX8)
	Else
		While GetSX8Len() > nStackSX8
			RollBackSx8()
		EndDo
		If lAt250Can
			ExecBlock("AT250CAN",.F.,.F.,{nOpc})
		EndIf
	EndIf
EndIf

RestArea(aAreaAnt)
SetKey(VK_F4,bSavKeyF4)
SetKey(VK_F5,bSavKeyF5)
SetKey(VK_F6,bSavKeyF6)
SetKey(VK_F7,bSavKeyF7)
SetKey(VK_F8,bSavKeyF8)

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250IniVar ³ Autor ³ Alex Egydio        ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Configura variaveis para as Pastas                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250IniVar(ExpC1,ExpN1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 = Chave para posicionar o registro                   ³±±
±±³          ³ ExpC3 = Expressao do While                                 ³±±
±±³          ³ ExpN1 = Numero do Indice                                   ³±±
±±³          ³ ExpN2 = Numero da Pasta                                    ³±±
±±³          ³ ExpN3 = Opcao Selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250IniVar(cAlias,cSeek,cWhile,nIndex,nFolder,nOpcx)
Local aAreaAnt	:= GetArea()
Local aHTmp		:= {}
Local aCTmp		:= {}
Local aTamSX3   := {}
Local nCntFor	:= 1
Local nItem		:= 0

aHTmp := At250Header(cAlias,"",nOpcx)

If Len(aHTmp) == 0
	Return
EndIf

DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbSeek( cSeek )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCols                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .AND. &( cWhile ) == cSeek

	At250Cols(cAlias,aHTmp,@aCTmp)

	DbSkip()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se aCols vazio inicializa com uma linha em branco                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Empty(aCTmp)
	Aadd(aCTmp,Array(Len(aHTmp)+1))
	For nCntFor := 1 To Len(aHTmp)
		If IsHeadRec(aHTmp[nCntFor,2])
			aCTmp[1,nCntFor] := 0
		Elseif IsHeadAlias(aHTmp[nCntFor,2])
			aCTmp[1,nCntFor] := cAlias
		Else
			aCTmp[1,nCntFor] := CriaVar(aHTmp[nCntFor,2])
		Endif
	Next nCntFor
	//
	// Inicializa o Item da GetDados com "001"
	//
	nItem := Ascan( aHTmp, {|x| AllTrim(x[2]) == PrefixoCpo(cAlias)+"_ITEM" })
	If !Empty(nItem)
		aTamSX3 := TamSX3(PrefixoCpo(cAlias)+"_ITEM")
		nTamSX3 := aTamSX3[1]
		aCTmp[1,nItem] := StrZero(1, nTamSX3 )
	EndIf
	aCTmp[1,Len(aHTmp)+1] := .F.
EndIf

aSvFolder[nFolder][1] := aClone(aHTmp)
aSvFolder[nFolder][2] := aClone(aCTmp)
aSvFolder[nFolder][3] := Len(aCTmp)

RestArea(aAreaAnt)
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Header ³ Autor ³ Alex Egydio        ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250Header(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 = String com campos que aparecerao no aHeader        ³±±
±±³          ³ ExpN1 = Opcao Selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista    ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cleber M.   ³06/06/06³98346 ³-Alterado X3_TITULO pela funcao X3Titulo, ³±±
±±³            ³        ³      ³para retornar tambem em outros idiomas.   ³±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Header(cAlias,cCampo,nOpcx)
Local aHTmp     := {} //Array aHeader de retorno da funcao
Local lRet      := .T.
Local lPEAltVld := .T.
Local aPECpos   := {}

lAltVldSX3:= IIf(Type('lAltVldSX3') == 'U', .F., lAltVldSX3)

If cAlias == 'DUX' .AND. nOpcx == 4 .AND. IntTMS()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir CTRC utilizando o Contrato, nao permite alterar as linhas ja'   ³
	//³existentes da Getdados. Permite apenas, a inclusao de novas linhas.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet:= AT250Doc()
	If !lRet
		lAltVldSX3 := .T.
	EndIf
EndIf

//-- Ponto de entrada para indicar campos de usuario/cliente para permitir alteracao se contrato possue CTRC.
If ExistBlock( "AT250CPO" )
	aPECpos := ExecBlock( "AT250CPO", .F., .F. )
	If ValType( aPECpos ) <> "A"
		aPECpos := {}
	EndIf
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek(cAlias))
While SX3->( !Eof() .AND. SX3->X3_ARQUIVO==cAlias )
	If( X3Uso(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL )
		lPEAltVld := aScan(aPECpos,{|x|x == TRIM(SX3->X3_CAMPO)}) == 0
		Aadd(aHTmp,{ AllTrim(X3Titulo()),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						AllTrim(SX3->X3_VALID)+IIf(lAltVldSX3 .And. lPEAltVld, IIf(!Empty(SX3->X3_VALID),'.AND.','')+'AT250Vld()', '') ,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT } )
	EndIf
	SX3->(DbSkip())
EndDo

// Inclui coluna de registro atraves de funcao generica
ADHeadRec(cAlias, aHTmp)

Return( aHTmp )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Cols   ³ Autor ³ Alex Egydio        ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aCols                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Cols(ExpC1,ExpA1,ExpA2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpA1 = Vetor aHeader                                      ³±±
±±³          ³ ExpA2 = Vetor aCols, passado por referencia                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo     ³20.04.01³      ³Preenchimento de cpos automaticos no aCols³±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Cols(cAlias,aHTmp,aCTmp)
Local nCntFor

DbSelectArea(cAlias)

Aadd(aCTmp,Array(Len(aHTmp)+1))
For nCntFor := 1 To Len(aHTmp)
	If IsHeadRec(aHTmp[nCntFor,2])
		aCTmp[Len(aCTmp),nCntFor]:= (cAlias)->(Recno())
	Elseif IsHeadAlias(aHTmp[nCntFor,2])
		aCTmp[Len(aCTmp),nCntFor]:= cAlias
	Elseif aHTmp[nCntFor,10] <> "V"
		aCTmp[Len(aCTmp),nCntFor]:=FieldGet(FieldPos(aHTmp[nCntFor,2]))
	Else
		aCTmp[Len(aCTmp),nCntFor]:=CriaVar(aHTmp[nCntFor,2])
	EndIf

	If !inclui .AND. cAlias == "AAO"
		If	aHTmp[nCntFor,2] == "AAO_DESPRO"
			aCtmp[Len( aCtmp )][nCntFor] := Posicione( "SB1", 1, xFilial("SB1") + AAO->AAO_CODPRO, "B1_DESC" )
		ElseIf aHTmp[nCntFor,2] == "AAO_DESSER"
			aCtmp[Len( aCtmp )][nCntFor] := Tabela( "L4", AAO->AAO_SERVIC )
		ElseIf aHTmp[nCntFor,2] == "AAO_DESTAR"
			aCtmp[Len( aCtmp )][nCntFor] := Tabela( "L2", AAO->AAO_TAREFA )
		ElseIf aHTmp[nCntFor,2] == "AAO_DESATI"
			aCtmp[Len( aCtmp )][nCntFor] := Tabela( "L3", AAO->AAO_ATIVID )
		ElseIf aHTmp[nCntFor,2] == "AAO_TPSERV"
			aCtmp[Len( aCtmp )][nCntFor] := Posicione( "DC5", 1, xFilial("DC5") + AllTrim(AAO->AAO_SERVIC), "DC5_TIPO" )
		EndIf
	EndIf

Next nCntFor 
aCTmp[Len(aCTmp),Len(aHTmp)+1]:=.F.

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250ColsInc³ Autor ³ Ricardo Gonçalves  ³ Data ³11.04.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta aCols do contrato WMS com dados pre formatados       ³±±
±±³          ³ pesquisados em outros arquivos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250ColsInc()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function At250ColsInc()
Local aAreaAnt	:= GetArea()
Local aCTmp		:= {}
Local nCntFor	:= 0
Local nItem		:= 0
Local nSeek		:= 0
Local cTlbPrec	:= ''
Local cCondPag	:= ''
Local c1Seek	:= ''
Local c2Seek	:= ''
Local c3Seek	:= ''
Local c4Seek	:= ''
Local nPd		:= Ascan(aSvFolder[2,1],{|x| AllTrim(x[2]) == "AAO_CODPRO" })
Local nSr		:= Ascan(aSvFolder[2,1],{|x| AllTrim(x[2]) == "AAO_SERVIC" })
Local nTr		:= Ascan(aSvFolder[2,1],{|x| AllTrim(x[2]) == "AAO_TAREFA" })
Local nAt		:= Ascan(aSvFolder[2,1],{|x| AllTrim(x[2]) == "AAO_ATIVID" })
Local aSvAnt	:= aClone(aSvFolder[2,2])
Local lRet		:= (nPd + nSr + nTr + nAt) > 0

//-- Clientes x Produtos
DbSelectArea( 'SA7' )
DbSetOrder( 1 )
If	lRet .AND. DbSeek( c1Seek := xFilial('SA7') + M->AAM_CODCLI )

	While SA7->(!Eof() .AND. SA7->A7_FILIAL + SA7->A7_CLIENTE == c1Seek )

		//-- Verifica o nivel do filtro do contrato
		If M->AAM_ABRANG == '1' .AND. !Empty( M->AAM_LOJA ) .AND. M->AAM_LOJA <> SA7->A7_LOJA
			DbSelectArea('SA7')
			DbSkip()
			Loop
		EndIf

		//-- Clientes
		If SA1->( DbSeek( if( !Empty( M->AAM_LOJA ), xFilial('SA1') + M->AAM_CODCLI + M->AAM_LOJA,;
																		xFilial('SA1') + M->AAM_CODCLI )))
			cTlbPrec:= SA1->A1_TABELA
			cCondPag:= SA1->A1_COND
		EndIf

		//-- Varrendo o arquivo de Produto x Servicos
		DbSelectArea( 'DCG' )
		DbSetOrder(1)
		If	DbSeek( c2Seek := xFilial('DCG') + SA7->A7_PRODUTO )

			While DCG->(!Eof() .AND. DCG->DCG_FILIAL + DCG->DCG_CODPRO == c2Seek )

				//-- Varrendo o arquivo Servico x Tarefa
				DbSelectArea('DC5')
				DbSetOrder(1)
				If DbSeek( c3Seek := xFilial('DC5') + DCG->DCG_SERVIC )

					While DC5->(!Eof() .AND. DC5->DC5_FILIAL + DC5->DC5_SERVIC == c3Seek )

						//-- Varrendo o arquivo Tarefa x Atividade
						nSeek:= 0
						DbSelectArea( 'DC6')
						DbSetOrder(1)
						If	DbSeek( c4Seek := xFilial('DC6') + DC5->DC5_TAREFA )

							While DC6->(!Eof() .AND. DC6->DC6_FILIAL + DC6->DC6_TAREFA == c4Seek )

								//-- Verifica se o registro ja foi incluso no aCols
								nSeek := aScan( aCTmp, {|x|	AllTrim( x[nPd] ) + AllTrim( x[nSr] ) +					;
															AllTrim( x[nTr] ) + AllTrim( x[nAt] ) ==					;
															Alltrim( DCG->DCG_CODPRO ) + AllTrim( DCG->DCG_SERVIC ) +	;
															AllTrim( DC5->DC5_TAREFA ) + AllTrim( DC6->DC6_ATIVID ) }	)

								If nSeek <= 0

									++nItem
									Aadd( aCTmp, Array( Len( aSvFolder[2,1] ) + 1 ))

									//-- Inicializando aCTMP
									For nCntFor := 1 To Len(aSvFolder[2,1])
										If !IsHeadRec(aSvFolder[2,1,nCntFor,2]) .AND. !IsHeadAlias(aSvFolder[2,1,nCntFor,2])
											aCTmp[Len(aCTmp),nCntFor]:=CriaVar( aSvFolder[2,1,nCntFor,2] )
										Endif
									Next nCntFor

									aCTmp[Len( aCTmp ),1]:= StrZero( nItem, TamSX3('AAO_ITEM')[1] )

									//-- Preenchendo aCTMP (aCols Temporario)
									For nCntFor:= 1 To Len( aSvFolder[2,1] )
										If	aSvFolder[2,1,nCntFor,2] == 'AAO_CODPRO'
											aCtmp[Len( aCtmp ),nCntFor] := DCG->DCG_CODPRO

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_DESPRO'
											aCtmp[Len( aCtmp ),nCntFor] := Posicione( 'SB1', 1, xFilial('SB1') + DCG->DCG_CODPRO, 'B1_DESC' )

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_CONPAG'
											aCtmp[Len( aCtmp ),nCntFor] := cCondPag

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_SERVIC'
											aCtmp[Len( aCtmp ),nCntFor] := DCG->DCG_SERVIC

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_DESSER'
											aCtmp[Len( aCtmp ),nCntFor] := Tabela( 'L4', DCG->DCG_SERVIC )

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_TAREFA'
											aCtmp[Len( aCtmp ),nCntFor] := DC5->DC5_TAREFA

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_DESTAR'
											aCtmp[Len( aCtmp ),nCntFor] := Tabela( 'L2', DC5->DC5_TAREFA )

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_ATIVID'
											aCtmp[Len( aCtmp ),nCntFor] := DC6->DC6_ATIVID

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_DESATI'
											aCtmp[Len( aCtmp ),nCntFor] := Tabela( 'L3', DC6->DC6_ATIVID )

										ElseIf aSvFolder[2,1,nCntFor,2] == 'AAO_TPSERV'
											aCtmp[Len( aCtmp ),nCntFor] := DC5->DC5_TIPO
										EndIf
									Next nCntFor

									aCtmp[ Len( aCtmp ),Len( aSvFolder[2,1] ) + 1] := .F.

								EndIf

								DbSelectArea( 'DC6' )
								DbSkip()
							EndDo
						EndIf
						//-- Fim do DC6

						DbSelectArea( 'DC5' )
						DbSkip()
					EndDo
				EndIf
				//-- Fim do DC5

				DbSelectArea( 'DCG' )
				DbSkip()
			EndDo
		EndIf
		//-- Fim do DCG

		DbSelectArea( 'SA7' )
		DbSkip()
	EndDo
EndIf
//-- Fim do SA7


//-- Atualiza o aCols salvo no folder 2
If	Empty( aCTmp )
	aSvFolder[2,2] := aClone( aSvAnt )
Else
	aSvFolder[2,2] := aClone( aCTmp )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se oFolder esta criado                                            ³
//³Tratamento para rotina automatica                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Type( "oFolder" ) == "O"

	if oFolder:nOption == 2
		If	Empty( aCTmp )
			aCols := aClone( aSvAnt )
		Else
			aCols := aClone( aCTmp )
		EndIf

		o2get:obrowse:refresh(.T.)
	end
EndIf

RestArea(aAreaAnt)
Return ( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Muda³ Autor ³ Alex Egydio           ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Checa a mudanca de pasta no Objeto Folder                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Muda(ExpN1,ExpN2,ExpO1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero do Folder que se deseja ir. Se igual a zero ³±±
±±³			 ³         foi chamado da funcao At250TudOk, apenas para      ³±±
±±³			 ³         atualizar o vetor aSvFolder.                       ³±±
±±³			 ³ ExpN2 = Numero do Folder que estou                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function At250Muda(nIndo,nEstou)
Local lRet:=.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida a linha antes de mudar o Folder                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := At250LinOk( nEstou )

If lRet

	If nEstou == 1				// Se estiver no folder Parceria
		//
		// Esconde a GetDados Parceria
		//
		o1Get:oBrowse:lDisablePaint := .T. 

		//
		// Atualiza matriz atraves do aCols alterado
		//
		aSvFolder[1][1]:= Aclone(aHeader)
		aSvFolder[1][2]:= Aclone(aCols)
		aSvFolder[1][3]:= Len(aCols)

	ElseIf nEstou == 2		// Se estiver no folder WMS
		//
		// Esconde a GetDados WMS
		//
		o2Get:oBrowse:lDisablePaint := .T.

		//
		// Atualiza matriz atraves do aCols alterado
		//
		aSvFolder[2][1]:= Aclone(aHeader)
		aSvFolder[2][2]:= Aclone(aCols)
		aSvFolder[2][3]:= Len(aCols)

	Else

		If IntTMS() .AND. lExistDUX .AND. nEstou == 3  // Se estiver no folder TMS

			o3Get:oBrowse:lDisablePaint := .T. 

			//
			// Atualiza matriz atraves do aCols alterado
			//
			aSvFolder[3][1]:= Aclone(aHeader)
			aSvFolder[3][2]:= Aclone(aCols)
			aSvFolder[3][3]:= Len(aCols)
		EndIf

	EndIf

	If	nIndo == 1			// Se estiver indo para o folder Parceria
		//
		// Mostra a GetDados Parceria
		//
		o1Get:oBrowse:nAt	:= 1
		//
		// Atualiza aHeader e aCols com dados de Parceria
		//
		aHeader	:={}
		aCols	:={}
		aHeader	:= Aclone(aSvFolder[1,1])
		aCols	:= Aclone(aSvFolder[1,2])
		n		:= Len(aCols)
		//
		// Refresh na tela Parceria
		//
		o1Get:oBrowse:lDisablePaint := .F.
		o1Get:oBrowse:Refresh(.T.)
		o1Get:ForceRefresh()
		oDlgEsp:Refresh()

	ElseIf nIndo == 2
		//
		// Mostra a GetDados WMS
		//
		o2Get:oBrowse:nAt	:= 1
		//
		// Atualiza aHeader e aCols com dados de WMS
		//
		aHeader	:={}
		aCols	:={}
		aHeader	:= Aclone(aSvFolder[2,1])
		aCols	:= Aclone(aSvFolder[2,2])
		n		:= Len(aCols)
		//
		// Refresh na tela WMS
		//
		o2Get:oBrowse:lDisablePaint := .F.
		o2Get:oBrowse:Refresh(.T.)
		o2Get:ForceRefresh()
		oDlgEsp:Refresh()
	Else

		If IntTMS() .AND. lExistDUX .AND. nIndo == 3  // Se estiver no folder TMS
			// Mostra a GetDados TMS
			o3Get:oBrowse:nAt	:= 1
			// Atualiza aHeader e aCols com dados de TMS
			aHeader	:={}
			aCols	:={}
			aHeader	:= Aclone(aSvFolder[3,1])
			aCols	:= Aclone(aSvFolder[3,2])
			n		:= Len(aCols)

			// Refresh na tela TMS
			o3Get:oBrowse:lDisablePaint := .F.
			o3Get:oBrowse:Refresh(.T.)
			o3Get:ForceRefresh()
			oDlgEsp:Refresh()
		EndIf

	EndIf
	oFolder:Refresh(.T.)
	nEstou := nIndo

EndIf

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250SkCli³ Autor ³ Alex Egydio           ³ Data ³06.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca Nome do cliente                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void At250SkCli()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function At250SkCli()
Local lRet    := .T.
Local cCampo  := ReadVar()

Do Case
Case ( cCampo == "M->AAM_LOJA" )
	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+M->AAM_CODCLI+&(ReadVar()))
		lRet := RegistroOk("SA1")
		M->AAM_NOMCLI := SA1->A1_NOME

		//--Tratamento: Modulo TMS
		//--Nao permite o cadastro de contratos para clientes
		//--que nao possuam em seu cadastro o codigo da regiao
		//--informado:
		If IntTMS() .And. nModulo == 43
			If Empty( SA1->A1_CDRDES )
				Help( "", 1, "CDRDES",, AllTrim(RetTitle('A1_COD')) + ': ' + SA1->(A1_COD + '/' + A1_LOJA), 4, 1 ) //--"Informe um código de região válida para este cliente."
				lRet := .F.
			EndIf
		EndIf
	Else
		HELP(" ", 1,"REGNOIS")
		lRet := .F.
	EndIf
Case cCampo == "M->AAM_CODCLI"
	DbSelectArea("SA1")
	DbSetOrder(1)
	If ( xFilial("SA1")+&(ReadVar())<>SA1->A1_FILIAL+SA1->A1_COD )
		DbSeek(xFilial("SA1")+&(ReadVar()))
		lRet := RegistroOk("SA1")
	EndIf
	If lRet
		If ( xFilial("SA1")+&(ReadVar())==SA1->A1_FILIAL+SA1->A1_COD )
			lRet := RegistroOk("SA1")
			M->AAM_NOMCLI := SA1->A1_NOME
			//--Tratamento: Modulo TMS
			//--Nao permite o cadastro de contratos para clientes
			//--que nao possuam em seu cadastro o codigo da regiao
			//--informado:
			If IntTMS() .And. nModulo == 43
				If Empty( SA1->A1_CDRDES )
					Help( "", 1, "CDRDES",, AllTrim(RetTitle('A1_COD')) + ': ' + SA1->(A1_COD + '/' + A1_LOJA), 4, 1 ) //--"Informe um código de região válida para este cliente."
					lRet := .F.
				EndIf
			EndIf
		Else
			HELP(" ", 1,"REGNOIS")
			lRet := .F.
		EndIf
	EndIf
EndCase
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250ValAb³ Autor ³ Sergio Silveira       ³ Data ³27/04/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da digitacao da abrangencia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := At250ValAb()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Validacao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function At250ValAb() 
Local cConteudo := &( ReadVar() )
Local lRet      := .T.
Local cContrat  := ''

If Altera
	If IntTMS() .And. nModulo == 43
		If AT250Vig(@cContrat)
			Help("", 1, "AT250VIG", ,STR0091 +" : "+ cContrat ,3,0)
			lRet := .F.							
		EndIf			
	Else
		If cConteudo == "1"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao permite alterar para Cliente/Loja se estava em Cliente   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If AAM->AAM_ABRANG == "2"
				Help( " ", 1, "AT200ABRAN" ) // Nao e possivel alterar a abrangencia de cliente para cliente / loja  
				lRet := .F.
			EndIf
		EndIf
	EndIf	
EndIf

Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Grava³ Autor ³ Alex Egydio          ³ Data ³12.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Grava(nOpcx,nStackSX8)

Local aTamSX3    := {}
Local bCampo     := { |nCpo| Field(nCpo) }
Local nCntFor    := 0
Local nCntFo1    := 0
Local Item       := 0
Local nPosCpo    := 0
Local n1Cpo      := 0
Local n2Cpo      := 0
Local nPosCampo  := 0
Local cTabSeg    := ''
Local cItem      := ''
Local nZ
Local nY
Local lAt250AAN  := ExistBlock("AT250AAN")

DEFAULT nStackSX8 := 0

If	nOpcx == 5				//Excluir

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui Itens do Contrato de Prestacao de Servicos Parceria                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAN->(DbSetOrder(1))
	While AAN->(DbSeek(xFilial("AAN") + M->AAM_CONTRT ))
		RecLock("AAN",.F.)
		AAN->(DbDelete())
		MsUnLock()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Execblock AT250AAN ap¢s Conf.da Exclusao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAt250AAN 
			ExecBlock("AT250AAN",.F.,.F.,{nOpcx})
		EndIf
	EndDo

	AAN->( FKCommit())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui Itens do Contrato de Prestacao de Servicos WMS                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAO->(DbSetOrder(1))
	While AAO->(DbSeek(xFilial("AAO") + M->AAM_CONTRT ))
		RecLock("AAO",.F.)
		AAO->(DbDelete())
		MsUnLock()
	EndDo

	AAO->( FKCommit())

	If IntTMS() .AND. lExistDUX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui Itens do Contrato de Prestacao de Servicos TMS                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DUX->(DbSetOrder(1))
		While DUX->(DbSeek(xFilial("DUX") + M->AAM_CONTRT ))
			RecLock("DUX",.F.)
			DUX->(DbDelete())
			MsUnLock()
		EndDo

		DUX->( FKCommit() )

		DT9->(DbSetOrder(1))
		While DT9->(DbSeek(xFilial("DT9")+ M->AAM_CONTRT ) )
			RecLock("DT9",.F.)
			DT9->(DbDelete())
			MsUnLock()
		EndDo

		DT9->( FKCommit() )

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui Contrato de Prestacao de Servicos                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAM->(DbSetOrder(1))
	While AAM->(DbSeek(xFilial("AAM") + M->AAM_CONTRT ))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui o campo memo                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM(AAM->AAM_CODMEM,,,,2)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui a amarracao de conhecimentos                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsDocument( "AAM", AAM->( Recno() ), 2, , 3 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada - cabecalho                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("AT250AAM")
			ExecBlock("AT250AAM",.F.,.F.,{nOpcx})
		EndIf

		RecLock("AAM",.F.)
		AAM->(DbDelete())
		MsUnLock()
	EndDo

EndIf

If	nOpcx == 3 .OR. nOpcx == 4	 .Or. nOpcx == 7	// Incluir ou Alterar
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Contrato de Prestacao de Servicos                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAM->(DbSetOrder(1))

		RecLock( "AAM", !AAM->( DbSeek( xFilial( "AAM" ) + M->AAM_CONTRT )) )

		For nCntFor := 1 To FCount()
			If FieldName(nCntFor) == "AAM_FILIAL"
				FieldPut(nCntFor, xFilial("AAM"))
			Else
				If nOpcx == 7 .And. FieldName(nCntFor) == "AAM_CODMEM"   //Copia, grava um novo codigo para observacao
					Loop					
				Else
					FieldPut(nCntFor, M->&(EVAL(bCampo,nCntFor)))
				EndIf	
			EndIf
		Next nCntFor

		MsUnLock()
		While GetSX8Len() > nStackSX8
			ConfirmSX8()
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os campo memo                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSMM( AAM->AAM_CODMEM, , , M->AAM_MEMO, 1, , , ;
			"AAM","AAM_CODMEM")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada - cabecalho                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("AT250AAM")
			ExecBlock("AT250AAM",.F.,.F.,{nOpcx})
		EndIf

		AAM->( FKCommit() )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Itens do Contrato de Prestacao de Servicos Parceria                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader :={}
		aCols   :={}
		aHeader := Aclone(aSvFolder[1,1])
		aCols	  := Aclone(aSvFolder[1,2])
		nPosCpo := Ascan(aHeader,{|x| AllTrim(x[2])=="AAN_ITEM"})
		n1Cpo   := Ascan(aHeader,{|x| AllTrim(x[2])=="AAN_CODPRO"})
		n2Cpo   := Ascan(aHeader,{|x| AllTrim(x[2])=="AAN_VALOR"})
		AAN->(DbSetOrder(1))
		For nCntFor := 1 To Len(aCols)
			If	!aCols[nCntFor,Len(aCols[nCntFor])]
				If !Empty(aCols[nCntFor,n1Cpo]) .AND. !Empty(aCols[nCntFor,n2Cpo])

					cItem := aCols[nCntFor,nPosCpo]

					If	AAN->( DbSeek(xFilial("AAN") + M->AAM_CONTRT + cItem ) )
						RecLock("AAN",.F.)
					Else
						RecLock("AAN",.T.)
						AAN->AAN_FILIAL := xFilial("AAN")
						AAN->AAN_CONTRT := M->AAM_CONTRT
						AAN->AAN_ITEM   := cItem 
					EndIf

					For nCntFo1 := 1 To Len(aHeader)

						If !( AllTrim( aHeader[ nCntFo1, 2 ] ) $ "AAM_FILIAL|AAM_CONTRT|AAM_ITEM" )
							If !Empty( nPosCampo := FieldPos(aHeader[nCntFo1,2] ) )
								FieldPut( nPosCampo, aCols[nCntFor,nCntFo1])
							EndIf
						EndIf

					Next nCntFo1
					MsUnLock()
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Execblock AT250AAN ap¢s Conf.da Inclusao/Altera‡„o ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lAt250AAN
					ExecBlock("AT250AAN",.F.,.F.,{nOpcx})
				EndIf

			Else
				If	AAN->(DbSeek(xFilial("AAN") + M->AAM_CONTRT + aCols[nCntFor,nPosCpo] ))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Execblock AT250AAN ap¢s Conf.da Inclusao/Altera‡„o ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAt250AAN 
						ExecBlock("AT250AAN",.F.,.F.,{nOpcx})
					EndIf

					RecLock("AAN",.F.)
					AAN->(DbDelete())
					MsUnLock()
				EndIf
			EndIf
		Next nCntFor

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Itens do Contrato de Prestacao de Servicos WMS                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader	:={}
		aCols	:={}
		aHeader	:= Aclone(aSvFolder[2,1])
		aCols	:= Aclone(aSvFolder[2,2])
		nPosCpo	:= Ascan(aHeader,{|x| AllTrim(x[2])=="AAO_ITEM"})
		n1Cpo	:= Ascan(aHeader,{|x| AllTrim(x[2])=="AAO_CODPRO"})
		n2Cpo	:= Ascan(aHeader,{|x| AllTrim(x[2])=="AAO_VALOR"})

		AAO->(DbSetOrder(1))
		For nCntFor := 1 To Len(aCols)
			If	!aCols[nCntFor,Len(aCols[nCntFor])]
				If !Empty(aCols[nCntFor,n1Cpo]) .AND. !Empty(aCols[nCntFor,n2Cpo])

					cItem := aCols[nCntFor,nPosCpo]

					If	AAO->( DbSeek(xFilial("AAO") + M->AAM_CONTRT + cItem ) )
						RecLock("AAO",.F.)
					Else
						RecLock("AAO",.T.)
						AAO->AAO_FILIAL := xFilial("AAO")
						AAO->AAO_CONTRT := M->AAM_CONTRT
						AAO->AAO_ITEM   := cItem
					EndIf

					For nCntFo1 := 1 To Len(aHeader)

						If	!( AllTrim( aHeader[ nCntFo1, 2 ] ) $ 'AAO_FILIAL|AAO_CONTRT|AAO_ITEM' )
							If !Empty( nPosCampo := FieldPos(aHeader[nCntFo1,2] ) )
								FieldPut( nPosCampo, aCols[nCntFor,nCntFo1])
							EndIf
						EndIf

					Next nCntFo1
					MsUnLock()
				EndIf
			Else
				If	AAO->(DbSeek(xFilial("AAO") + M->AAM_CONTRT + aCols[nCntFor,nPosCpo] ))
					RecLock("AAO",.F.)
					AAO->(DbDelete())
					MsUnLock()
				EndIf
			EndIf
		Next nCntFor

		If IntTMS() .AND. lExistDUX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava Itens do Contrato de Prestacao de Servicos TMS                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader	   :={}
			aCols	   :={}
			aHeader	   := Aclone(aSvFolder[3,1])
			aCols	   := Aclone(aSvFolder[3,2])
			nPosCpo    := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_ITEM"})
			n1Cpo      := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_SERVIC"})

			DUX->(DbSetOrder(1))
			If n1Cpo > 0 .AND. nPosCpo > 0
				For nCntFor := 1 To Len(aCols)
					If	!aCols[nCntFor,Len(aCols[nCntFor])]
						If !Empty(aCols[nCntFor,n1Cpo])

							cItem   := aCols[nCntFor,nPosCpo]

							If	DUX->( DbSeek(xFilial("DUX") + M->AAM_CONTRT + cItem ) )
								RecLock("DUX",.F.)
							Else
								RecLock("DUX",.T.)
								DUX->DUX_FILIAL := xFilial("DUX")
								DUX->DUX_NCONTR := M->AAM_CONTRT
								DUX->DUX_ITEM   := cItem
							EndIf

							For nCntFo1 := 1 To Len(aHeader)

								If	!( AllTrim( aHeader[ nCntFo1, 2 ] ) $ 'DUX_FILIAL|DUX_NCONTR|DUX_ITEM' )
									If !Empty( nPosCampo := FieldPos(aHeader[nCntFo1,2] ) )
										FieldPut( nPosCampo, aCols[nCntFor,nCntFo1])
									EndIf
								EndIf

							Next nCntFo1
							MsUnLock()
						EndIf

					Else //Se a Linha estiver Deletada

						If	DUX->(DbSeek(xFilial("DUX") + M->AAM_CONTRT + aCols[nCntFor,nPosCpo] ))
							RecLock("DUX",.F.)
							DUX->(DbDelete())
							MsUnLock()
						EndIf
					EndIf
				Next nCntFor
			EndIf

			If Len(aAgrup) > 0
				DT9->(DbSetOrder(1))
				While DT9->(DbSeek(xFilial("DT9")+ M->AAM_CONTRT ) )
					RecLock("DT9",.F.)
					DT9->(DbDelete())
					MsUnLock()
				EndDo
				For nZ := 1 to Len(aAgrup)
					For nY := 1 To Len(aAgrup[nz,2])
						If !aAgrup[nZ][2][nY][Len(aAgrup[nZ][2][nY])]
							RecLock("DT9",.T.)
							For nCntFor := 1 to Len(aHeaderDT9)
								If aHeaderDT9[nCntFor][10] # "V"
									DT9->(FieldPut(FieldPos(Trim(aHeaderDT9[nCntFor][2])),aAgrup[nZ][2][nY][nCntFor]))
								EndIf
							Next nCntFor
							DT9->DT9_FILIAL := xFilial("DT9")
							DT9->DT9_NCONTR := M->AAM_CONTRT
							DT9->DT9_SERVIC := aAgrup[nZ][1]
						EndIf
					Next ny
				Next nZ
			EndIf

		EndIf
		EvalTrigger()
	End Transaction
EndIf
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250LinOk³ Autor ³ Alex Egydio          ³ Data ³12.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da linha                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function At250LinOk( nTpContrato )

Local aAreaAnt   := GetArea()

Local lRet       := .T.

Local nPd        := Ascan(aHeader,{|x| Subs( AllTrim(x[2]),4,7 ) == "_CODPRO" })
Local nConPag    := GDFieldPos( "AAN_CONPAG" ) 
Local cTabFre    := ''
Local cTipTabFre := ''
Local cTabAlt    := ''
Local cTipTabAlt := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida apenas se nao estiver excluido e nao for a linha "fantasma"        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( !GDDeleted() .AND. ( Len( aCols ) > 1 .OR. iif(nTpContrato<> 3,!Empty(aCols[n,nPd]), .T.) ) )

	If nTpContrato <> 3 .AND. !aCols[n,Len(aCols[n])] .AND. Empty( aCols[ n,nPd ] )
		Help( " ", 1, "OBRIGAT2", , RetTitle( If( nTpContrato==1, "AAN_CODPRO", "AAO_CODPRO" ) ), 4, 1 )
		lRet := .F.
	EndIf

	If lRet

		If nTpContrato == 1 

			If !GDDeleted()

				If GDFieldGet( "AAN_FIMCOB" ) < GDFieldGet( "AAN_INICOB" )
					Aviso( STR0036, STR0037 + ; //"Atencao!"###"A data final de cobranca deve ser igual ou superior"
							STR0038, { STR0039 }, 2 )    		 //" a data inicial de cobranca !"###"Ok"
					lRet := .F.
				EndIf

				If Empty(aCols[n,nConPag])	// Nao deixe linhas em branco
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAN_CONPAG" ), 4, 1 )
					lRet := .F.
				EndIf

			EndIf

		ElseIf nTpContrato == 2
			//-- Consiste os campos obrigatorios da linha da getdados
			If	(lRet:=MaCheckCols(aHeader,aCols,n))
				//-- Analisa se ha itens duplicados na GetDados
				lRet := GDCheckKey({'AAO_CODPRO','AAO_SERVIC','AAO_TAREFA','AAO_ATIVID'},4)
			EndIf
		ElseIf nTpContrato == 3

			If !GdDeleted(n) // Verifica se a linha esta deletada

				//-- Verifica a existencia de campos duplicados
				If !GDCheckKey( {'DUX_SERVIC'}, 4 )
					Return ( .F. )
				EndIf

				cTabFre    := GdFieldGet('DUX_TABFRE',n)
				cTipTabFre := GdFieldGet('DUX_TIPTAB',n)
				If !Empty(cTabFre)
					DT0->(DbSetOrder(1))
					If !DT0->(DbSeek(xFilial('DT0')+cTabFre+cTipTabFre ))
						Help(" ", 1, "AT250TABFR") //Tabela de Frete Invalida
						Return ( .F. )
					EndIf
				EndIf

				cTabAlt    := GdFieldGet('DUX_TABALT',n)
				cTipTabAlt := GdFieldGet('DUX_TIPALT',n)
				If lRet .AND. !Empty(cTabAlt)
					If !DT0->(DbSeek(xFilial('DT0')+cTabAlt+cTipTabAlt))
						Help(" ", 1, "AT250TABAL") //Tabela de Frete Alternativa Invalida
						Return ( .F. )
					EndIf
					DTL->( DbSetOrder( 1 ) )
					DTL->( DbSeek( xFilial("DTL") + cTabAlt + cTipTabAlt ) )
					If M->AAM_INIVIG < DTL->DTL_DATDE
						Help("",1, "AT250DTALT") // Tabela Alternativa Invalida ...  A Data de Inicio da Vigencia desta Tabela e' Maior que a Data de Inicio da Vigencia deste Contrato ...
						Return ( .F. )
					EndIf

				EndIf

				If lRet .AND. !Empty(cTabFre) .AND. cTabAlt+cTipTabAlt == cTabFre+cTipTabFre 
					Help(" ",1,"AT250TFINV") // A Tabela de Frete Alternativa nao pode ser igual a Tabela de Frete ...
					Return ( .F. )
				EndIf

			EndIf

		EndIf

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada na validacao da linha                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistBlock("AT250LOK")
		lRet := ExecBlock("AT250LOK",.F.,.F.,{nTpContrato})
	Endif
Endif

RestArea(aAreaAnt)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250TudOk³ Autor ³ Alex Egydio          ³ Data ³12.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Informacoes ao teclar no Botao Ok                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista   ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Cleber M.  ³03/04/07³122772³Tratamento para evitar array out of bounds³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250TudOk(nOpcx)
Local lRet		:= .T.
Local aAreaAnt	:= GetArea()
Local nPd		:= Ascan(aHeader,{|x| Subs( AllTrim(x[2]),4,7 ) == "_CODPRO" })
Local nVl		:= Ascan(aHeader,{|x| Subs( AllTrim(x[2]),4,7 ) == "_VALOR" })
Local nTb		:= Ascan(aHeader,{|x| Subs( AllTrim(x[2]),4,7 ) == "_TABELA" })
Local nCp		:= Ascan(aHeader,{|x| Subs( AllTrim(x[2]),4,7 ) == "_CONPAG" })
Local nSr		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "AAO_SERVIC" })
Local nTr		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "AAO_TAREFA" })
Local nAtv		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "AAO_ATIVID" })
Local nRf		:= Ascan(aHeader,{|x| AllTrim(x[2]) == "AAO_REFCOB" })
Local nDCIni    := Ascan(aHeader,{|x| AllTrim(x[2]) == "AAN_INICOB" })
Local nDCFim    := Ascan(aHeader,{|x| AllTrim(x[2]) == "AAN_FIMCOB" })
Local aSVCols   := {}
Local nCntFor	:= 0
Local nCount    := 0

Local aHeadTeste := {}
Local aColsTeste := {}

Local nDel       := 0
Local nLoop      := 0
Local n1Cpo      := 0
Local n2Cpo      := 0
Local nLinCount  := 0
Local cAliasQry  := GetNextAlias()
Local cContrat   := ''

//-- Verificacoes do Portal
Local aSrvTransp := {}
Local cSerTMS    := ""
Local cTipTra    := ""
Local cPorTMS    := ""

lRet := Obrigatorio(aGets,aTela)  .And. IIf(nOpcx == 3 .OR. nOpcx == 4, At250LinOk(oFolder:nOption),.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir CTRC utilizando o Contrato, nao permite excluir o mesmo         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 5 .And. IntTMS()
	lRet := AT250Doc()
	If !lRet
		Help('',1,'AT250NODEL') // Existe CTRC utilizando este Contrato ...
	Else
		lRet := TecA250Chk('1')
	EndIf
EndIf

If	nOpcx == 3 .OR. nOpcx == 4		// Incluir ou Alterar

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o Tp. de Contrato for igual a "Determinado", o campo AAM_FIMVIG    ³
	//³ (Final Vigencia Contrato) tem que ser informado.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->AAM_TPCONT =="2" .AND. Empty(M->AAM_FIMVIG)
		Help( " ", 1, "OBRIGAT2", , RetTitle( "AAM_FIMVIG" ), 4, 1 )
		lRet := .F.
	EndIf
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se os campos Tab.Frete ou Servico nao foram preenchidos em   ³
	//³ qualquer registro presente no aCols. Apenas para o TMS                ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If IntTMS() .And. nModulo == 43
		 For nCount := 1 To Len(aCols)
			If Empty(GDFieldGet('DUX_TABFRE', nCount))
				Help( " ", 1, "OBRIGAT2", , RetTitle( "DUX_TABFRE" ), 4, 1 )
				lRet := .F.
			EndIf    
			
			If Empty(GDFieldGet('DUX_SERVIC', nCount))
				Help( " ", 1, "OBRIGAT2", , RetTitle( "DUX_SERVIC" ), 4, 1 )
				lRet := .F.
			EndIf
		Next
	EndIf
	//--Consiste se houve alteracao
	//--no Status do contrato.
	//--Status do Contrato: 
	//--1=Ativo | 2=Suspenso | 3=Encerrado
	If lRet .And. nOpcx == 4
		If cStatContr <> M->AAM_STATUS
			If ( cStatContr == StrZero(1,Len(AAM->AAM_STATUS)) .Or. cStatContr == StrZero(2,Len(AAM->AAM_STATUS)) ) .And. ;
				M->AAM_STATUS == StrZero(3,Len(AAM->AAM_STATUS))

				//--Se o contrato estava "Ativo" ou "Suspenso" e 
				//--foi passado para "Encerrado":
				If Aviso( STR0060, STR0061, { STR0062, STR0063} ) == 1 // "AVISO" ### "Deseja Encerrar o Contrato ?" ### "Sim" ### "Nao"
					M->AAM_STATUS := StrZero(3,Len(AAM->AAM_STATUS)) //-- Encerrado
				Else
					lRet := .F.
				EndIf

			ElseIf cStatContr == StrZero(3,Len(AAM->AAM_STATUS)) .And. ; 
					( M->AAM_STATUS == StrZero(1,Len(AAM->AAM_STATUS)) .Or. M->AAM_STATUS == StrZero(2,Len(AAM->AAM_STATUS)) )

				//--Se o contrato estava "Encerrado" e
				//--foi passado para "Ativo" ou "Suspenso":
				If Aviso( STR0060, STR0064, { STR0062, STR0063} ) == 1 // "AVISO" ### "O Contrato encontra-se encerrado. Deseja ativar o Contrato ?" ### "Sim" ### "Nao"
					M->AAM_STATUS := StrZero(1,Len(AAM->AAM_STATUS)) //-- Ativo
				Else
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf

	For nCntFor := 1 To Len( aCols )
		If !aCols[nCntFor,Len(aCols[nCntFor])]
			If nModulo <> 43 //Nao fazer estas validacoes para o modulo de Transporte (TMS)
				If	nPd > 0 .AND. Empty(aCols[nCntFor,nPd])
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAN_CODPRO" ), 4, 1 )
					lRet := .F.
				ElseIf nVl > 0 .AND. Empty(aCols[nCntFor,nVl])
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAN_VALOR"  ), 4, 1 )
					lRet := .F.
				ElseIf nSr > 0 .AND. Empty(aCols[nCntFor,nSr])
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAN_SERVIC" ), 4, 1 )
					lRet := .F.
				ElseIf !Empty( nDCIni ) .AND. !Empty( nDCFim )
					If ACols[ nCntFor, nDCFim ] < ACols[ nCntFor, nDCIni ]
						Aviso(	STR0036, STR0037 + ; //"Atencao!"###"A data final de cobranca deve ser igual ou superior"
								STR0038, { STR0039 }, 2 )    		 //" a data inicial de cobranca !"###"Ok"
						lRet := .F.
					EndIf
				ElseIf nRf > 0 .AND. Empty(aCols[nCntFor,nRf])
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAO_REFCOB" ), 4, 1 )
					lRet := .F.
				ElseIf nCp > 0 .AND. Empty(aCols[nCntFor,nCp])
					Help( " ", 1, "OBRIGAT2", , RetTitle( "AAN_CONPAG" ), 4, 1 )
					lRet := .F.
				EndIf

			Else // Se for o Modulo de Transporte (TMS)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe outro contrato na mesma data de vigencia para o cliente³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AT250Vig(@cContrat)
					Help("", 1, "AT250VIG", ,STR0091 +" : "+ cContrat,3,0)
					lRet := .F.
				EndIf

				If lRet
					aSVCols := AClone(aCols)
					If oFolder:nOption <> 3
						aCols:= AClone(aSVFolder[3][2])
					EndIf
					// Funcao para checar o preenchimento dos campos obrigatorios
					lRet := o3Get:ChkObrigat(o3Get:oBrowse:nAt)
					aCols := AClone(aSVCols)
				EndIf
			EndIf
		EndIf
		If !lRet
			Exit
		EndIf
	Next nCntFor
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada na validacao da linha                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistBlock("AT250TOK")
		lRet := ExecBlock("AT250TOK",.F.,.F.,{nOpcx})
	Endif
Endif

If	lRet
	// Atualizar aCols auxiliar sempre que teclar botao Ok...
	At250Muda(0,oFolder:nOption)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o contrato de parceria esta em branco                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinCount := 0 

	aHeadTeste := AClone( aSvFolder[1,1] )
	aColsTeste := AClone( aSvFolder[1,2] )

	n1Cpo   := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="AAN_CODPRO"})
	n2Cpo   := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="AAN_VALOR"})

	nDel := Len( aColsTeste[ 1 ] )

	For nLoop := 1 To Len( aColsTeste )
		If !aColsTeste[ nLoop, nDel ] .AND. !Empty( aColsTeste[ nLoop, n1Cpo ] ) .AND. !Empty( aColsTeste[ nLoop, n2Cpo ] )
			nLinCount++
		EndIf
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o contrato WMS esta em branco                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeadTeste := AClone( aSvFolder[2,1] )
	aColsTeste := AClone( aSvFolder[2,2] )

	n1Cpo   := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="AAO_CODPRO"})
	n2Cpo   := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="AAO_VALOR"})

	nDel := Len( aColsTeste[ 1 ] )

	For nLoop := 1 To Len( aColsTeste )
		If !aColsTeste[ nLoop, nDel ] .AND. !Empty( aColsTeste[ nLoop, n1Cpo ] ) .AND. !Empty( aColsTeste[ nLoop, n2Cpo ] )
			nLinCount++
		EndIf
	Next nLoop

	If IntTMS() .AND. lExistDUX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o contrato TMS esta em branco                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeadTeste := AClone( aSvFolder[3,1] )
		aColsTeste := AClone( aSvFolder[3,2] )

		n1Cpo := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="DUX_SERVIC"})
		n2Cpo := Ascan(aHeadTeste,{|x| AllTrim(x[2])=="DUX_PORTMS"})
		nDel := Len( aColsTeste[ 1 ] )

		If nDel > 0 .AND. n1Cpo > 0
			For nLoop := 1 To Len( aColsTeste )
				If !aColsTeste[ nLoop, nDel ] .AND. !Empty( aColsTeste[ nLoop, n1Cpo ] ) 
					nLinCount++
					If n2Cpo > 0
						//-- Verificacao do Portal
						cPorTMS := aColsTeste[ nLoop, n2Cpo ]
						If cPorTMS == '1' //- Utiliza no Portal
							cSerTMS := Posicione('DC5',1,xFilial('DC5')+aColsTeste[ nLoop, n1Cpo ],'DC5_SERTMS')
							cTipTra := DC5->DC5_TIPTRA
							If Ascan(aSrvTransp,{ | e | e[1]+e[2] == cSerTMS+cTipTra }) > 0
								Help( " ", 1, "AT250PORTMS" ) //Nao e permitido mais de um servico de negociacao por contrato do mesmo servico e tipo de transporte para ser utilizado no portal TMS
								lRet := .F.
								Exit
							Else
								Aadd(aSrvTransp,{ cSerTms, cTipTra })
							EndIf
						EndIf
					EndIf
				EndIf
			Next nLoop
		EndIf
	EndIf

	If lRet
		lRet := !Empty( nLinCount )
		If !lRet
			Help( " ", 1, "AT250NOIT" ) // Nao e permitido cadastrar um contrato sem itens 
			lRet := .F.
			//Refresh da Tela	
			If oFolder:nOption == 1
				o1Get:oBrowse:lDisablePaint := .F.
				o1Get:oBrowse:Refresh(.T.)
				o1Get:ForceRefresh()
				oDlgEsp:Refresh()
			ElseIf oFolder:nOption == 2
				o2Get:oBrowse:lDisablePaint := .F.
				o2Get:oBrowse:Refresh(.T.)
				o2Get:ForceRefresh()
				oDlgEsp:Refresh()
			Else
				If IntTMS() .AND. lExistDUX
					o3Get:oBrowse:lDisablePaint := .F.
					o3Get:oBrowse:Refresh(.T.) 
					o3Get:ForceRefresh()
					oDlgEsp:Refresh()
				EndIf	
			EndIf     
		EndIf	
	EndIf
EndIf



RestArea(aAreaAnt)
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250ProcR³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicia o Processo de Reajuste do Contrato                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250ProcR()
Local aArea		:= GetArea()
Local aSay		:= {}
Local aButtons	:= {}
Local nOpcA		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                  ³
//³-----------------------------------------------------------------------³
//³ mv_par01	// Contrato      De  ?                            F3   AAM ³
//³ mv_par02	//               Ate ?                            F3   AAM ³
//³ mv_par03	// Cliente       De  ?                            F3   CLI ³
//³ mv_par04	//               Ate ?                            F3   CLI ³
//³ mv_par05	// Classificacao De  ?                            F3   A1  ³
//³ mv_par06	//               Ate ?                            F3   A1  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("ATA250",.F.)

Aadd(aSay,STR0017) //"Esta rotina realiza o rejuste de valores dos contratos de "
Aadd(aSay,STR0018) //"manutencao, conforme os parametros solicitados."

AADD(aButtons, { 5,.T.,{|| Pergunte("ATA250",.T.)	}})
AADD(aButtons, { 1,.T.,{|o| nOpcA:= 1,o:oWnd:End()	}})
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }})

FormBatch( STR0019, aSay, aButtons,,200,405 ) //"Reajuste do Contrato"
If ( nOpcA == 1 )
	Processa({|lEnd| At250SelCtr(@lEnd)},,,.T. )
EndIf
RestArea(aArea)
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250SelCtr³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Seleciona contratos conforme parametrizacao do usuario     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250SelCtr(lEnd)
Local aArea		:= GetArea()
Local cQuery

#IFNDEF TOP
	Local cIndTmp
	Local nIndex
#ENDIF

#IFDEF TOP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a Query                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cAliasQry := CriaTrab( , .F. )

	cQuery := " SELECT AAM_FILIAL, AAM_CONTRT, AAM_CODCLI, AAM_CLASSI"
	cQuery += " FROM"
	cQuery += " "+RetSqlName('AAM')+" AAM"
	cQuery += " WHERE"
	cQuery += " D_E_L_E_T_<>'*'"
	cQuery += " AND AAM_FILIAL = '"+xFilial('AAM')+"'"
	cQuery += " AND AAM_CONTRT BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	cQuery += " AND AAM_CODCLI BETWEEN '"+mv_par03+"' AND '"+mv_par05+"'"
	cQuery += " AND AAM_LOJA   BETWEEN '"+mv_par04+"' AND '"+mv_par06+"'"
	cQuery += " AND AAM_CLASSI BETWEEN '"+mv_par07+"' AND '"+mv_par08+"'"
	cQuery += " AND AAM_INIVIG>='"+DToS( mv_par12 )+"'"
	cQuery += " AND AAM_FIMVIG<='"+DToS( mv_par13 )+"'"
	cQuery += " ORDER BY "+SqlOrder(AAM->(IndexKey()))
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	DbSelectArea(cAliasQry)
#ELSE
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Indice Temporario                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndTmp:=CriaTrab(NIL,.F.)
	cQuery:='AAM_FILIAL=="'+xFilial("AAM")+'".AND.'
	cQuery+='AAM_CONTRT>="'+mv_par01+'".AND.'
	cQuery+='AAM_CONTRT<="'+mv_par02+'".AND.'
	cQuery+='AAM_CODCLI>="'+mv_par03+'".AND.'
	cQuery+='AAM_CODCLI<="'+mv_par05+'".AND.'
	cQuery+='AAM_LOJA>="'+mv_par04+'".AND.'
	cQuery+='AAM_LOJA<="'+mv_par06+'".AND.'
	cQuery+='AAM_CLASSI>="'+mv_par07+'".AND.'
	cQuery+='AAM_CLASSI<="'+mv_par08+'".AND.'
	cQuery+='DTOS(AAM_INIVIG)>="'+DToS( mv_par12 )+'".AND.'
	cQuery+='DTOS(AAM_FIMVIG)<="'+DToS( mv_par13 )+'"'

	IndRegua("AAM",cIndTmp,AAM->(IndexKey()),,cQuery,STR0020) //"Selecionando Registros ..."
	nIndex:=RetIndex("AAM")
	DbSelectArea("AAM")
	DbSetIndex(cIndTmp+OrdBagExt())
	DbSetOrder(nIndex+1)
#ENDIF

cAlias := Alias()

ProcRegua(RecCount())
DbGoTop()
While !Eof()
	If lEnd
		Exit
	EndIf
	IncProc()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aplica o reajuste                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
		#IFDEF TOP	
			At250Reaju((cAliasQry)->AAM_CONTRT,mv_par11)
		#ELSE		
			At250Reaju(AAM->AAM_CONTRT,mv_par11)
		#ENDIF	
	End Transaction

	DbSelectArea(cAlias)
	DbSkip()
EndDo         

#IFDEF TOP
	If	Select(cAliasQry) > 0
		DbSelectArea(cAliasQry)
		DbCloseArea()
	EndIf
#ELSE
	If	File(cIndTmp + OrdBagExt())
		DbSelectArea("AAM")
		Set Filter To
		Ferase(cIndTmp + OrdBagExt())
	EndIf
#ENDIF
RetIndex("AAM")

RestArea(aArea)
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250Reaju³ Autor ³ Alex Egydio           ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de reajuste de contratos.                            ³±±
±±³          ³Esta rotina reajusta o valor do contrato e atualiza o perio-³±±
±±³          ³do de validade e cobranca para o periodo posterior ao cadas-³±±
±±³          ³trado no contrato de Manutencao. Ex. Se o periodo de valida ³±±
±±³          ³de for: 01/01/99 a 31/12/99 o novo periodo sera: 01/01/2000 ³±±
±±³          ³a 31/12/2000.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Reaju(ExpC1,ExpC2,ExpC3,ExpN1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Contrato                                 ³±±
±±³          ³ ExpC2 = Codigo do Cliente                                  ³±±
±±³          ³ ExpC3 = Loja do Cliente                                    ³±±
±±³          ³ ExpN1 = Fator de Reajuste                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ O contrato deve estar posicionado.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Henry Fila  ³11/08/06³85113 ³Implementacao do ponto de entrada AT250REJ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Reaju(cContr,nFator)
Local aArea		:= GetArea()			//Armazena o ambiente atual
Local aAreaAAM	:= AAM->(GetArea())	//Armazena o ambiente da tabela AAM
Local aAreaAAN	:= AAN->(GetArea())	//Armazena o ambiente da tabela AAN
Local aAreaAAO	:= AAO->(GetArea())	//Armazena o ambiente da tabela AA0
Local nValor	:= 0					//Variavel acumuladora de valor
Local nDias		:= 0					//Variavel acumuladora de dias
Local cSeek		:= ''					//Variavel para busca da tabela AAN
Local lAt250Rej := ExistBlock("AT250REJ")

If	cContr == NIL .OR. Empty(cContr) .OR. ValType(cContr)<>"C"
	Return NIL
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do Contrato de Prestacao de Servicos Parceria                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek := xFilial("AAN") + cContr

AAN->(DbSetOrder(1))
AAN->(DbSeek( cSeek ))
While AAN->(!Eof() .AND. AAN_FILIAL + AAN_CONTRT == cSeek )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra por produto / reajuste                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AAN->AAN_CODPRO >= MV_PAR09 .AND. AAN->AAN_CODPRO <= MV_PAR10 .AND. ;
				( ( AAN->AAN_ULTREA >= MV_PAR14 .AND. AAN->AAN_ULTREA <= MV_PAR15 ) .OR. Empty( AAN->AAN_ULTREA ) ) 


		RecLock("AAN",.F.)
		AAN->AAN_VLRUNI *= nFator
		AAN->AAN_VALOR := AAN->AAN_VLRUNI * AAN->AAN_QUANT

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reajuste do periodo de cobranca                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDias := AAN->AAN_FIMCOB-AAN->AAN_INICOB
		AAN->AAN_INICOB := AAN->AAN_FIMCOB + 1
		AAN->AAN_FIMCOB += nDias + 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava a data do ultimo reajuste                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAN->AAN_ULTREA := dDataBase

		MsUnLock()
		nValor += AAN->AAN_VALOR

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada após a gravacao do AAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If lAt250Rej
			ExecBlock("AT250REJ",.F.,.F.)
		Endif

	EndIf

	AAN->(DbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do Contrato de Prestacao de Servicos WMS                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek := xFilial('AAO') + cContr

AAO->(DbSetOrder(1))
AAO->(DbSeek( cSeek ))
While AAO->(!Eof() .AND. AAO_FILIAL + AAO_CONTRT == cSeek )

	If AAO->AAO_CODPRO >= MV_PAR09 .AND. AAO->AAO_CODPRO <= MV_PAR10

		//If	nFator == NIL .OR. Empty(nFator) .OR. ValType(nFator)<>"N"
		//   nFator := At250Fator(AAO->AAO_TABELA,AAO->AAO_CODPRO)
		//EndIf

		RecLock("AAO",.F.)
		AAO->AAO_VALOR *= nFator
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reajuste do periodo de cobranca                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDias := AAO->AAO_FIMCOB-AAO->AAO_INICOB
		AAO->AAO_INICOB := AAO->AAO_FIMCOB + 1
		AAO->AAO_FIMCOB += nDias + 1
		MsUnLock()
		nValor += AAO->AAO_VALOR

	EndIf
	AAO->(DbSkip())
EndDo
RestArea(aAreaAAM)
RestArea(aAreaAAN)
RestArea(aAreaAAO)
RestArea(aArea)
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Fator³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acha o fator de correcao da tabela de preco                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Fator(cTabela,cProduto)
Local nRet
Local aAreaDA1	:= DA1->(GetArea())

If	cTabela == NIL .OR. Empty(cTabela) .OR. ValType(cTabela)<>"C"
	nRet := 1
Else
	DA1->(DbSetOrder(1))
	If DA1->(DbSeek( xFilial("DA1") + cTabela + cProduto, .F. ))
		nRet := Iif( Empty( DA1->DA1_PERDES ), 1, DA1->DA1_PERDES )
	Else
		nRet := 1
	EndIf
EndIf
RestArea(aAreaDA1)
Return(nRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Total³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Totaliza valores                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250Total()
Local cCampo:= AllTrim(ReadVar())
Local n1Cpo	:= Ascan(aSvFolder[1,1],{ |x| AllTrim(x[2]) == "AAN_QUANT"})
Local n2Cpo	:= Ascan(aSvFolder[1,1],{ |x| AllTrim(x[2]) == "AAN_VLRUNI"})
Local n3Cpo	:= Ascan(aSvFolder[1,1],{ |x| AllTrim(x[2]) == "AAN_VALOR"})
If cCampo == "M->AAN_QUANT"
	aCols[n,n3Cpo] := M->AAN_QUANT * aCols[n,n2Cpo]
ElseIf cCampo == "M->AAN_VLRUNI"
	aCols[n,n3Cpo] := aCols[n,n1Cpo] * M->AAN_VLRUNI
EndIf
Return( .T. )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250GPVen³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara o Processo de Geracao de Pedidos de Venda, baseado ³±±
±±³          ³ nos Contratos.   (Manual)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function At250GPVen()

Local aSay     := {}
Local aButtons := {}

Local nOpca    := 0 

Aadd(aSay, STR0048)  //"Esta rotina dispara o processamento dos contratos"
Aadd(aSay, STR0049)  //"de servico para a geracao de pedidos de venda."

AADD(aButtons, { 1,.T.,{|o| nOpcA:= 1,o:oWnd:End()	}})
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }})

FormBatch( STR0050, aSay, aButtons,,200,405 ) //"Processamento dos pedidos de venda"
If ( nOpcA == 1 )

	If RecLock("SX6")
		Processa({|lEnd| At250GeraPv(@lEnd, SuperGetMV("MV_ULCTSER") ) },STR0021,,.T. ) //"Gerando P.Vendas por Contrato"		
		DbSelectArea("SX6")
		PutMV( "MV_ULCTSER", dDataBase )
	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Auto ³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dispara o Processo de Geracao de Pedidos de Venda, baseado ³±±
±±³          ³ nos Contratos.   (Automatico)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Auto( [ ExpC1 ] ) - Disparado do campo X2_ROTINA      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do usuario que ira disparar o processo      ³±±
±±³          ³ ( opcional )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function At250Auto( cCodUser )

Local aArea	:= GetArea()
Local dUlCtSer 

cCodUser := If( ValType( cCodUser ) == "C", cCodUser, "" )

If SuperGetMv("MV_CONTRSR") .AND. If( Empty( cCodUser ), .T., ( cCodUser == RetCodUsr() ) )
	If ( dDataBase > ( dUlCtSer := SuperGetMV("MV_ULCTSER") ) )
		If ( RecLock("SX6") )
			Processa({|lEnd| At250GeraPv(@lEnd, dUlCtSer ) },STR0021,,.T. ) //"Gerando P.Vendas por Contrato"
			DbSelectArea("SX6")
			PutMV( "MV_ULCTSER", dDataBase )
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250GeraPV³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento dos contratos                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250GeraPV(ExpL1,ExpD1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = .F. = Cancelar o processamento                     ³±±
±±³          ³ ExpD1 = Data do Ultimo Processamento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andrea F.   ³26/04/05³79097 ³Forcar a liberacao do numero reservado    ³±±
±±³            ³        ³      ³na funcao FreeUsedCode() com parametro .T.³±±
±±³Cleber M.   ³14/06/06³101529³Tratamento para proteger o fonte de erro  ³±±
±±³            ³        ³      ³de "array out of bounds" no aCondPag.     ³±±
±±³Cleber M.   ³01/11/06³102074³Incluido o param. MV_ULCTDIA para permitir³±±
±±³            ³        ³      ³a geracao do PV no ultimo dia do mes, no  ³±±
±±³            ³        ³      ³caso dos meses que nao terminam em 30 ou  ³±±
±±³            ³        ³      ³31 dias (ex.: Fevereiro).		          ³±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function At250GeraPV(lEnd, dUlCtSer)

Local aCondPag		:= {}
Local aDadosIt      := {}
Local aRecs         := {}
Local aDataOri      := {}
Local aContPed      := {}
Local aDadosCFO     := {}
Local aRetPE		:= {}

Local cCfo          := ""
Local cEstado       := SuperGetMV( "MV_ESTADO" )
Local cItem         := "00"
Local cSeekAAN      := ""
Local cSeekAAO      := ""

Local dProcesso	 	:= Iif( ValType( dUlCtSer ) == "D", dUlCtSer, dDataBase )
Local dUltRea       := CToD( "" )
Local dDataAAN      := CToD( "" )
Local dDataAAO      := CToD( "" )

Local lAT250FIL     := ExistBlock("AT250FIL")
Local lFiltro       := .T.

Local lAt250Ped     := ExistBlock( "AT250PED" )
Local lATA250PV     := ExistBlock( "ATA250PV" )
Local lATA250CD     := ExistBlock( "ATA250CD" )
Local lAt250Mov		:= ExistBlock( "AT250MOV" )
Local lGeraPV       := .T.
Local lUltimoDia	:= SuperGetMV( "MV_ULCTDIA",.F.,.F.)	//Indica se deve gerar PV no ultimo dia do mes
Local nCampos	  	:= 0
Local nCntFor       := 0
Local nValor        := 0
Local nLoop         := 0
Local nQtdMeses     := 0
Local nQtMesUltRea  := 0
Local nDiaUltRea    := 0
Local nValorReaj    := 0
Local nScanAAN      := 0
Local nScanAAO      := 0
Local nPosPrcVen    := 0
Local nPosQtdVen    := 0
Local nStackSX8     := GetSX8Len()
Local cEventID      := ""                              // Id do Evento a ser disparado pelo Event Viewer
Local cMensagem     := ""                              // Mensagem que sera enviada por e-mail ou RSS pelo Event Viewer
Local aSocios 		:= {} 							   // Array para armazenar os socios do grupo societario
Local nX 			:= 0                               // Incremento utilizado no laco for
Local lRateio 		:= .F.                             // Define se o Pedido de Venda será rateado
Local nQtd 			:= 0                               // Quantidade do Item
Local lCarga		:= .F.                             // Controla a carga do rateio
Local aQtdxAAN		:= {}                              // Array que contem a quantidade rateada para cada item da tabela AAN
Local aQtdxAAO		:= {}                              // Array que contem a quantidade rateada para cada item da tabela AAO

Private bCampo	  	:= {|x| FieldName(x) }
Private aCols	   	:= {}
Private aHeader     := {}
Private aDistrInd   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
	 Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
	 Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
	 Final("Atualizar SIGACUSB.PRX !!!")
Endif

ProcRegua(dDataBase-dProcesso)

aHeader := At250Header("SC6","")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Percorre todos os dias desde o ultimo processamento ate hoje            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While dProcesso <= dDataBase
	If lEnd
		Exit
	EndIf

	DbSelectArea("AAM")
	DbSetOrder(1)

	DbSeek(xFilial("AAM"))

	While AAM->(!Eof() .AND. AAM_FILIAL == xFilial("AAM") )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Zera os arrays de controle                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRecs    := {}
		aContPed := {}

		If lEnd
			Exit
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Execblock AT250FIL                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAT250FIL
			lFiltro := ExecBlock("AT250FIL",.F.,.F.)
		EndIf

		If AAM->(FieldPos("AAM_PROPOS")) > 0 .AND. AAM->(FieldPos("AAM_REVPRO")) > 0

			DbSelectArea("AAS")
			DbSetOrder(1)

			//AAS_FILIAL+AAS_PROPOS+AAS_PREVIS+AAS_CLIENT+AAS_LOJA
			If DbSeek(xFilial("AAS")+AAM->AAM_PROPOS+AAM->AAM_REVPRO)

				lRateio := .T.
				lCarga  := .T.  //Indica que devera fazer a carga da quantidade de cada item.

				While (AAS->(!EOF()) .AND. AAS->AAS_FILIAL == xFilial("AAS") .AND. ;
				AAS->AAS_PROPOS == AAM->AAM_PROPOS .AND. AAS->AAS_PREVIS == AAM->AAM_REVPRO)
					aAdd(aSocios,{AAS->AAS_CLIENT,AAS->AAS_LOJA,AAS->AAS_PERCEN})
				AAS->(DbSkip())
				End

			EndIf

		EndIf

		If !lRateio
			aAdd(aSocios,{AAM->AAM_CODCLI,AAM->AAM_LOJA})
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicio da transacao                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction

		For nX := 1 To Len(aSocios)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o contrato esta ativo  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If AAM->AAM_STATUS == "1" .AND. lFiltro

				aContPed := {}
				aDadosIt := {}
				cItem    := "00"

				AAN->(DbSetOrder(1))
				cSeekAAN := xFilial("AAN") + AAM->AAM_CONTRT

				If	AAN->( DbSeek( cSeekAAN ) )

					While AAN->(!Eof() .AND. AAN_FILIAL + AAN_CONTRT == cSeekAAN )
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Obtem a data original ( antes de iniciar o processamento ) ³
						//³ Isso eh necessario pois o programa deve considerar o campo ³
						//³ AAN_DATA antes de ser manipulado                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty( nScan := AScan( aDataOri, { |x| x[1]=="AAN" .AND. x[2] == AAN->( Recno() ) } ) ) 
							dDataAAN := AAN->AAN_DATA
							AAdd( aDataOri, { "AAN", AAN->( Recno() ), dDataAAN } )
						Else
							dDataAAN := aDataOri[ nScan, 3 ]
						EndIf

						If	dProcesso >= AAN->AAN_INICOB .AND. Iif( AAM->AAM_TPCONT=="1", .T., dProcesso <= AAN->AAN_FIMCOB )

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Caso necessario, efetua o reajuste                   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If !Empty( AAN->AAN_CODIND ) .AND. !Empty( AAN->AAN_PERREA )

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Calcula o numero de meses decorridos                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dUltRea := If( Empty( AAN->AAN_ULTREA ), AAN->AAN_INICOB, AAN->AAN_ULTREA )

								nQtMesUltRea := Year( AAN->AAN_ULTREA ) * 12 + Month( AAN->AAN_ULTREA )
								nDiaUltRea   := Day( AAN->AAN_ULTREA )

								nQtdMeses    := Year( dProcesso ) * 12 + Month( dProcesso ) - nQtMesUltRea - If( Day( dProcesso ) < nDiaUltRea, 1, 0 )

								If nQtdMeses >= AAN->AAN_PERREA

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Chama a funcao de calculo do reajuste                ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									nValorReaj := AtCalcReaj( AAN->AAN_VLRUNI, AAN->AAN_CODIND, dUltRea + 1, dProcesso )

									RecLock( "AAN", .F. )

									AAN->AAN_ULTREA := dProcesso
									AAN->AAN_VLRUNI := nValorReaj
									AAN->AAN_VALOR  := AAN->AAN_VLRUNI * AAN->AAN_QUANT

									AAN->( MsUnLock() )

								EndIf

							EndIf

							dbSelectArea("SE4")
							SE4->(dbSetOrder(1))
							SE4->(dbSeek(xFilial("SE4")+AAN->AAN_CONPAG ))

							nValor += AAN->AAN_VALOR
							aCondPag := Condicao(nValor,AAN->AAN_CONPAG,0,dProcesso-Day(dProcesso)+1)
							nVlrDif 	:= nValor
							For nCntFor := 1 To Len(aCondPag)
								nVlrDif -= aCondPag[nCntFor][2]
							Next nCntFor
							If Len(aCondPag) > 0
								aCondPag[Len(aCondPag)][2] += nVlrDif
							EndIf
							nValor := 0

							For nCntFor := 1 To Len(aCondPag)
								If ( dDataAAN < aCondPag[nCntFor][1] .AND. nValor == 0 )
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Verifica se a data de processamento e igual a data da condicao ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If ( dProcesso == aCondPag[nCntFor][1] )
										nValor := aCondPag[nCntFor][2]
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Verifica se esta usando param. p/ gerar PV no ultimo dia do mes³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									ElseIf ( lUltimoDia .AND. dProcesso == LastDay(dProcesso) ) 
										If dProcesso < aCondPag[nCntFor][1]
											nValor := aCondPag[nCntFor][2]
										EndIf
									EndIf
								EndIf
							Next nCntFor

							If	( nValor > 0 )

								lGeraPV := .T.

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Ponto de entrada para permitir ou nao a geracao        ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lAta250CD
									lGeraPV := ExecBlock( "ATA250CD",.F., .F., { dProcesso, nValor } )
								EndIf

								If lGeraPV

									lTravas := .T. 

									SB1->(DbSetOrder(1))
									SB1->(DbSeek( xFilial("SB1") + AAN->AAN_CODPRO ))

									cLocPad := If( Empty( RetFldProd(SB1->B1_COD,"B1_LOCPAD") ), "01", RetFldProd(SB1->B1_COD,"B1_LOCPAD") ) 

									SB2->(DbSetOrder(1))
									If SB2->(DbSeek( xFilial("SB2") + AAN->AAN_CODPRO + cLocPad ))
										If !( SoftLock("SB2") )
											lTravas := .F.
										EndIf
									EndIf

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ O produto deve possuir TES de saida                  ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									SF4->(DbSetOrder(1))
									If SF4->(DbSeek( xFilial("SF4") + RetFldProd(SB1->B1_COD,"B1_TS") )) .AND. lTravas 

										Aadd( aCols, Array(Len(aHeader)+1) )
										nCampos := Len( aCols )

										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Posiciona no cliente                                 ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										SA1->( DbSetOrder( 1 ) ) 
										SA1->( DbSeek( xFilial( "SA1" ) + aSocios[nX][1] + aSocios[nX][2] ) )

										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Define o CFO                                         ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										aDadosCFO := {}
										Aadd(aDadosCfo,{"OPERNF","S"})
										Aadd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO})
										Aadd(aDadosCfo,{"UFDEST"  ,SA1->A1_EST})
										Aadd(aDadosCfo,{"INSCR"   ,SA1->A1_INSCR})
										cCfo := MaFisCfo(,SF4->F4_CF,aDadosCfo)

										cItem := SomaIt( cItem )

										AAdd( aDadosIt, Array( 5 ) )

										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Preenche antecipadamente o valor unitario e a quantidade ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										If !Empty( nPosPrcVen := AScan( aHeader, { |x| AllTrim( x[ 2 ] ) == "C6_PRCVEN" } ) ) 
											aCols[ nCampos, nPosPrcVen ] := NoRound( AAN->AAN_VLRUNI, aHeader[ nPosPrcVen, 5 ] )
											aDadosIt[ Len( aDadosIt ), 3 ] := aCols[ nCampos, nPosPrcVen ]
										EndIf

										If lRateio

											If lCarga
												aAdd(aQtdxAAN,{cItem,AAN->AAN_QUANT})
											EndIf

											 If (nX == Len(aSocios))

												If !Empty( nPosQtdVen := AScan( aHeader, { |x| AllTrim( x[ 2 ] ) == "C6_QTDVEN" } ) )
													nY	 := aScan(aQtdxAAN,{|x| x[1] == cItem })
													nQtd := aQtdxAAN[nY][2]
													aCols[ nCampos, nPosQtdVen ]	:= NoRound(nQtd, aHeader[ nPosQtdVen, 5 ] )
													aDadosIt[ Len( aDadosIt ), 2 ] := aCols[ nCampos, nPosQtdVen ]

												EndIf

											 Else

												If !Empty( nPosQtdVen := AScan( aHeader, { |x| AllTrim( x[ 2 ] ) == "C6_QTDVEN" } ) )
													nQtd := Round((AAN->AAN_QUANT/100) * aSocios[nX][3],TAMSX3("AAN_QUANT")[2])
													aCols[ nCampos, nPosQtdVen ]	:= NoRound(nQtd,aHeader[ nPosQtdVen, 5 ] )
													aDadosIt[ Len( aDadosIt ), 2 ] := aCols[ nCampos, nPosQtdVen ]
													nY := aScan(aQtdxAAN,{|x| x[1] == cItem })
													aQtdxAAN[nY][2] -= nQtd
												EndIf

											EndIf
										Else

											If !Empty( nPosQtdVen := AScan( aHeader, { |x| AllTrim( x[ 2 ] ) == "C6_QTDVEN" } ) )
												aCols[ nCampos, nPosQtdVen ]	:= NoRound( AAN->AAN_QUANT, aHeader[ nPosQtdVen, 5 ] )
												aDadosIt[ Len( aDadosIt ), 2 ] := aCols[ nCampos, nPosQtdVen ]
											EndIf

										EndIf

										For nCntFor := 1 To Len(aHeader)
											If	AllTrim(aHeader[nCntFor,2]) == "C6_ITEM"
												aCols[nCampos,nCntFor]	:= cItem
												aDadosIt[Len(aDadosIt),5] := cItem
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PRODUTO"
												aCols[nCampos,nCntFor]	:= AAN->AAN_CODPRO
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_UM"
												aCols[nCampos,nCntFor]	:= SB1->B1_UM
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_VALOR"
												aCols[nCampos,nCntFor]	:= NoRound( aCols[nCampos,nPosPrcVen]*;
															aCols[nCampos,nPosQtdVen], aHeader[ nCntFor, 5 ] )
												aDadosIt[ Len( aDadosIt ), 4 ] := aCols[nCampos,nCntFor]
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_TES"
												aCols[nCampos,nCntFor]	:= RetFldProd(SB1->B1_COD,"B1_TS")
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_CODISS"
												aCols[nCampos,nCntFor]	:= SB1->B1_CODISS
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_CF"
												aCols[nCampos,nCntFor]	:= cCfo
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_SEGUM"
												aCols[nCampos,nCntFor]	:= SB1->B1_SEGUM
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_LOCAL"
												aCols[nCampos,nCntFor]	:= RetFldProd(SB1->B1_COD,"B1_LOCPAD")
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_ENTREG"
												aCols[nCampos,nCntFor]	:= dDataBase
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PEDCLI"
												aCols[nCampos,nCntFor]	:= AAN->AAN_CONTRT
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_DESCRI"
												aCols[nCampos,nCntFor]	:= SB1->B1_DESC
												aDadosIt[ Len( aDadosIt ), 1 ] := SB1->B1_DESC
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PRUNIT"
												aCols[nCampos,nCntFor]	:= AAN->AAN_VLRUNI
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_CONTRT"
												aCols[nCampos,nCntFor]	:= AAN->AAN_CONTRT
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_ITCONTR"
												aCols[nCampos,nCntFor]	:= AAN->AAN_ITEM
											ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_TPCONTR"
												aCols[nCampos,nCntFor]	:= "1"
											ElseIf IsHeadRec(aHeader[nCntFor,2])
												aCols[nCampos,nCntFor]	:= 0
											Elseif IsHeadAlias(aHeader[nCntFor,2])
												aCols[nCampos,nCntFor]	:= ""
											ElseIf AllTrim(aHeader[nCntFor,2]) <> "C6_PRCVEN" .AND. ;
													AllTrim(aHeader[nCntFor,2]) <> "C6_QTDVEN"
												aCols[nCampos,nCntFor] := CriaVar(aHeader[nCntFor,2],.T.)
											EndIf
										Next nCntFor
										aCols[nCampos,Len(aHeader)+1] := .F.

										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Armazena os itens que geraram PV                     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										AAdd( aContPed, { "AAN", AAN->AAN_CONTRT + AAN->AAN_ITEM, NIL } )

									EndIf

								EndIf

							EndIf

						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Armazena os itens que foram processados              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty( AScan( aRecs, { |x| x[1] == "AAN" .AND. x[2]==AAN->AAN_CONTRT + AAN->AAN_ITEM } ) )
							AAdd( aRecs, { "AAN", AAN->AAN_CONTRT + AAN->AAN_ITEM, AAN->( RecNo() ) } )
						EndIf

						AAN->(DbSkip())
					EndDo

				EndIf
				// Contrato de WMS
				AAO->(DbSetOrder(1))
				If	AAO->(DbSeek( xFilial("AAO") + AAM->AAM_CONTRT ))

					While AAO->(!Eof() .AND. AAO_FILIAL + AAO_CONTRT == xFilial("AAO") + AAM->AAM_CONTRT)
						If	dProcesso >= AAO->AAO_INICOB .AND. Iif( AAM->AAM_TPCONT == "1", .T., dProcesso <= AAO->AAO_FIMCOB )

							nValor += AAO->AAO_VALOR
							aCondPag := Condicao(nValor,AAO->AAO_CONPAG,0,dProcesso-Day(dProcesso)+1)
							nVlrDif 	:= nValor
							For nCntFor := 1 To Len(aCondPag)
								nVlrDif -= aCondPag[nCntFor][2]
							Next nCntFor
							If Len(aCondPag) > 0
								aCondPag[Len(aCondPag)][2] += nVlrDif
							EndIf
							nValor := 0

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Obtem a data original ( antes de iniciar o processamento ) ³
							//³ Isso eh necessario pois o programa deve considerar o campo ³
							//³ AAO_DATA antes de ser manipulado                           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If Empty( nScan := AScan( aDataOri, { |x| x[1]=="AAO" .AND. x[2]==AAO->( Recno() ) } ) ) 
								dDataAAO := AAO->AAO_DATA
								AAdd( aDataOri, { "AAO", AAO->( Recno() ), dDataAAO } )
							Else 
								dDataAAO := aDataOri[ nScan, 3 ]
							EndIf

							For nCntFor := 1 To Len(aCondPag)
								If ( dDataAAO < aCondPag[nCntFor][1] .AND. nValor == 0 .AND. dProcesso == aCondPag[nCntFor][1] )
									nValor := aCondPag[nCntFor][2]
								EndIf
							Next nCntFor

							SB1->(DbSetOrder(1))
							SB1->(DbSeek( xFilial("SB1") + AAO->AAO_CODPRO ))
							cLocPad := Iif(Empty(RetFldProd(SB1->B1_COD,'B1_LOCPAD')),'01',RetFldProd(SB1->B1_COD,'B1_LOCPAD'))
							//-- Obtem quantidade de movimentos conforme referencia de cobranca do contrato
							nQuant := 0

							If	AAO->(FieldPos('AAO_FORMUL'))>0 .And. !Empty(AAO->AAO_FORMUL)
								nQuant := Formula(AAO->AAO_FORMUL)
								nBkpQtd := nQuant
							Else
								nQuant := DL250Movto(cLocPad,AAO->AAO_REFCOB,AAO->AAO_SERVIC,AAO->AAO_TAREFA,AAO->AAO_ATIVID,AAM->AAM_CODCLI,Iif(AAM->AAM_ABRANG=='1',AAM->AAM_LOJA,Space(Len(AAM->AAM_LOJA))))
								nBkpQtd := nQuant
							EndIf

							If	lAt250Mov
								aRetPE:=ExecBlock("AT250MOV",.F.,.F.,{nQuant,dProcesso})
								If	ValType(aRetPE) == 'A' .And. !Empty(aRetPE) .And. ValType(aRetPE[1])=='N'
									nQuant := aRetPE[1]
								EndIf
							EndIf

							If	( nValor > 0 .AND. nQuant > 0 )
								lTravas := .T.
								SB2->(DbSetOrder(1))
								If SB2->(DbSeek( xFilial("SB2") + AAO->AAO_CODPRO + cLocPad ))
									If !( SoftLock("SB2") )
										lTravas := .F.
									EndIf
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ O produto deve possuir TES de saida                  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								SF4->(DbSetOrder(1))
								If SF4->(DbSeek( xFilial("SF4") + RetFldProd(SB1->B1_COD,"B1_TS") )).AND. lTravas // .AND. !lTravas 

									M->C5_EMISSAO:= dProcesso

									Aadd( aCols, Array(Len(aHeader)+1) )
									nCampos := Len( aCols )

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Posiciona no cliente                                 ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									SA1->( DbSetOrder( 1 ) ) 
									SA1->( DbSeek( xFilial( "SA1" ) + aSocios[nX][1] + aSocios[nX][2] ) ) 
	
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Define o CFO                                         ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									aDadosCFO := {}
									Aadd(aDadosCfo,{"OPERNF","S"})
									Aadd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO})
									Aadd(aDadosCfo,{"UFDEST"  ,SA1->A1_EST})
									Aadd(aDadosCfo,{"INSCR"   ,SA1->A1_INSCR})
									cCfo := MaFisCfo(,SF4->F4_CF,aDadosCfo)

									cItem := SomaIt( cItem )

									AAdd( aDadosIt, Array( 5 ) )

									If lRateio 

										If lCarga
											aAdd(aQtdxAAO,{cItem,nBkpQtd})
										EndIf

										If (nX == Len(aSocios))
												nY	 := aScan(aQtdxAAO,{|x| x[1] == cItem }) 
												nQuant := aQtdxAAO[nY][2]
										Else
												nQtd := Round((nQuant/100) * aSocios[nX][3],TAMSX3("DB_QUANT")[2])
												nQuant := nQtd
												nY := aScan(aQtdxAAO,{|x| x[1] == cItem })
												aQtdxAAO[nY][2] -= nQtd
										EndIf

									EndIf

									For nCntFor := 1 To Len(aHeader)
										If	AllTrim(aHeader[nCntFor,2]) == "C6_ITEM"
											aCols[nCampos,nCntFor]	:= cItem
											aDadosIt[Len(aDadosIt),5] := cItem
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PRODUTO"
											aCols[nCampos,nCntFor]	:= AAO->AAO_CODPRO
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_UM"
											aCols[nCampos,nCntFor]	:= SB1->B1_UM
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_QTDVEN"
											aCols[nCampos,nCntFor]	:= nQuant
											aDadosIt[ Len( aDadosIt ), 2 ] := nQuant
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PRCVEN"
											//-- Obtem preco conforme a tabela de preco informada no contrato
											nPrcVen := 0
											nPrcVen := DL250Preco(AAO->AAO_TABELA,AAO->AAO_CODPRO,nQuant)
											aCols[nCampos,nCntFor]	:= nPrcVen
											aDadosIt[ Len( aDadosIt ), 3 ] := nPrcVen
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_VALOR"
											aCols[nCampos,nCntFor]	:= nQuant * nPrcVen
											aDadosIt[ Len( aDadosIt ), 4 ] := nQuant * nPrcVen
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_TES"
											aCols[nCampos,nCntFor]	:= RetFldProd(SB1->B1_COD,"B1_TS")
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_CF"
											aCols[nCampos,nCntFor]	:= cCfo 
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_SEGUM"
											aCols[nCampos,nCntFor]	:= SB1->B1_SEGUM
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_LOCAL"
											aCols[nCampos,nCntFor]	:= RetFldProd(SB1->B1_COD,"B1_LOCPAD")
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_ENTREG"
											aCols[nCampos,nCntFor]	:= M->C5_EMISSAO
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PEDCLI"
											aCols[nCampos,nCntFor]	:= AAO->AAO_CONTRT
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_DESCRI"
											aCols[nCampos,nCntFor]	:= SB1->B1_DESC
											aDadosIt[ Len( aDadosIt ), 1 ] := SB1->B1_DESC
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_PRUNIT"
											aCols[nCampos,nCntFor]	:= nQuant * nPrcVen
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_CONTRT"
											aCols[nCampos,nCntFor]	:= AAO->AAO_CONTRT
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_ITCONTR"
											aCols[nCampos,nCntFor]	:= AAO->AAO_ITEM
										ElseIf AllTrim(aHeader[nCntFor,2]) == "C6_TPCONTR"
											aCols[nCampos,nCntFor]	:= "2"
										ElseIf IsHeadRec(aHeader[nCntFor,2])
											aCols[nCampos,nCntFor]	:= AAN->(Recno())
										Elseif IsHeadAlias(aHeader[nCntFor,2])
											aCols[nCampos,nCntFor]	:= "AAN"
										Else
											aCols[nCampos,nCntFor] := CriaVar(aHeader[nCntFor,2],.T.)
										EndIf
									Next nCntFor
									aCols[nCampos,Len(aHeader)+1] := .F.
				
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Armazena os itens que geraram PV                     ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									AAdd( aContPed, { "AAO", AAO->AAO_CONTRT + AAO->AAO_ITEM, NIL } ) 

								EndIf

							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Armazena os itens que foram processados              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty( AScan( aRecs, { |x| x[1] == "AAO" .AND. x[2] == AAO->AAO_CONTRT + AAO->AAO_ITEM } ) )
							AAdd( aRecs, { "AAO", AAO->AAO_CONTRT + AAO->AAO_ITEM, AAO->( RecNo() ), "" } ) 
						EndIf

						AAO->(DbSkip())
					EndDo

				EndIf

				If	nCampos > 0
					SA1->(DbSetOrder(1))
					SA1->(DbSeek( xFilial("SA1") + aSocios[nX][1] + aSocios[nX][2] ))

					DbSelectArea("SC5")
					nCampos := SC5->( FCount() )
					For nCntFor := 1 To nCampos
						M->&(Eval(bCampo,nCntFor)) := CriaVar(FieldName(nCntFor),.T.)
					Next nCntFor
					M->C5_TIPO    := "N"
					M->C5_CLIENTE := aSocios[nX][1]
					M->C5_LOJACLI := aSocios[nX][2]
					M->C5_TIPOCLI := SA1->A1_TIPO 
					M->C5_DESC1   := 0
					M->C5_DESC2   := 0
					M->C5_DESC3   := 0
					M->C5_DESC4   := 0
					M->C5_ACRSFIN := SE4->E4_ACRSFIN 

					If AAM->(FieldPos('AAM_GRPVOP')) > 0
						If AAM->AAM_GRPVOP == '2'
							M->C5_FILIAL := SuperGetMV('MV_APDLFOP', .F.)
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os campos padroes para cliente / loja          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ALTERA := .F.
					A410Cli("C5_CLIENTE",M->C5_CLIENTE,.F.)
					A410Loja("C5_LOJACLI",M->C5_LOJACLI,.F.)

					M->C5_CLIENT  := Iif((!Empty(AAM->(FieldGet(FieldPos("AAM_CLIENT"))))),AAM->AAM_CLIENT,AAM->AAM_CODCLI)     ///  Alterado para assumir cliente de entrega cadastrado no contrato
					M->C5_LOJAENT := Iif((!Empty(AAM->(FieldGet(FieldPos("AAM_LOJENT"))))),AAM->AAM_LOJENT,AAM->AAM_LOJA)	  ///  Alterado para assumir Loja do cliente de entrega cadastrado no contrato 
					M->C5_CONDPAG := AAM->AAM_CPAGPV
					M->C5_TABELA  := &( GetNewPar( "MV_ATCSTAB", '"1"' ) )

					Begin Transaction
					Inclui := .T.

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ponto de entrada antes da gravacao do pedido         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAt250Ped
						ExecBlock( "AT250PED", .F., .F., { dProcesso } )
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ funcao de gravacao de pedido. Padrao                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A410Grava("SC5","SC6")
					While GetSX8Len() > nStackSX8 
						ConfirmSx8()
					EndDo
					EvalTrigger()

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Libera numeros reservados                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FreeUsedCode(.T.)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Associa os itens do contrato ao pedido               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nLoop := 1 To Len( aContPed ) 
						aContPed[ nLoop, 3 ] := M->C5_NUM 
					Next nLoop

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Ponto de entrada apos a gravacao do pedido           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lATA250PV
						ExecBlock("ATA250PV",.F.,.F., { dProcesso } )
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Event Viewer - Envia e-mail ou RSS para Geracao ³
					//³ de Pedido de Venda - Contrato de Servicos.      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If GetRpoRelease("R5") // Verfica o se o Release e 11.5
						cEventID  := "014" 
						cMensagem := M->C5_NUM + SA1->A1_COD + "/" + SA1->A1_LOJA + "-" + SA1->A1_NOME + "-" + AAM->AAM_CONTRT
						EventInsert(FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, cEventID, FW_EV_LEVEL_INFO,""/*cCargo*/,STR0075,cMensagem)
					Else
						MEnviaMail( "014", { 3, M->C5_NUM, SA1->A1_COD + "/" + SA1->A1_LOJA + "-" + SA1->A1_NOME,;
									AAM->AAM_CONTRT, dProcesso, aDadosIt } )
					EndIf

					End Transaction

					While GetSX8Len() > nStackSX8
						RollBackSx8()
					EndDo

				EndIf

				aCols   := {}
				nCampos := 0

			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz a gravacao da ultima data de processamento e numeros de pedido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nLoop := 1 to Len( aRecs )

				If aRecs[ nLoop, 1 ] == "AAN"

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no AAN                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AAN->( MsGoto( aRecs[ nLoop, 3 ] ) )

					RecLock( "AAN", .F. )

					AAN->AAN_DATA   := dProcesso

					If !Empty( nScan := AScan( aContPed, { |x| x[1] == "AAN" .AND. ;
							x[2] == AAN->AAN_CONTRT + AAN->AAN_ITEM } ) )

						AAN->AAN_ULTPED := aContPed[ nScan, 3 ]
						AAN->AAN_ULTEMI := dDataBase

					EndIf

				ElseIf aRecs[ nLoop, 1 ] == "AAO" 

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no AAO                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AAO->( MsGoto( aRecs[ nLoop, 3 ] ) ) 

					RecLock( "AAO", .F. )

					AAO->AAO_DATA   := dProcesso

					If !Empty( nScan := AScan( aContPed, { |x| x[1] == "AAO" .AND. ;
							x[2] == AAO->AAO_CONTRT + AAO->AAO_ITEM } ) )
						
						AAO->AAO_ULTPED := aContPed[ nScan, 3 ]
						AAO->AAO_ULTEMI := dDataBase

					EndIf

				EndIf
			Next nLoop

			lCarga 	 := .F.

		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Final da transacao                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		End Transaction

		aSocios  := {}
		aQtdxAAN := {}
		aQtdxAAO := {}
		lRateio  := .F.

		AAM->(DbSkip())
	EndDo

	IncProc()
	dProcesso++
EndDo


Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DL250Movto³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Quantidade para o pedido baseado na referencia de cobranca ³±±
±±³          ³ do contrato                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DL250Movto(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Almoxarifado                                       ³±±
±±³          ³ ExpC3 = Referencia para cobranca                           ³±±
±±³          ³ ExpC4 = Servico                                            ³±±
±±³          ³ ExpC5 = Tarefa                                             ³±±
±±³          ³ ExpC6 = Atividade                                          ³±±
±±³          ³ ExpC7 = Cliente/Fornecedor                                 ³±±
±±³          ³ ExpC8 = Loja                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Function DL250Movto(cAlmox,cRefCob,cServico,cTarefa,cAtivid,cCliFor,cLoja)
Local aAreaAnt	:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local nRet		:= 0
Local lRet		:= .T.
Default cRefCob:= '0004'		//-- Movimentacoes

//-- Nao gera mais de 1 PV por periodo
If AAO->(FieldPos('AAO_PPERMA')) > 0
	If !Empty(AAO->AAO_PPERMA) .AND. dDataBase >= (AAO->AAO_DATA+AAO->AAO_PPERMA)
		lRet := .F.
	EndIf
EndIf

If	lRet
	//-- DB_FILIAL + DB_CLIFOR + DB_LOJA + DB_SERVIC + DB_TAREFA + DB_ATIVID + DB_ESTORNO
	SDB->(DbSetOrder(13))
	SDB->(DbSeek(xFilial('SDB')+cCliFor+cLoja))
	While SDB->(!Eof() .AND. SDB->DB_FILIAL + SDB->DB_CLIFOR + SDB->DB_LOJA == xFilial('SDB')+cCliFor+cLoja)
		If	SDB->DB_LOCAL == cAlmox .AND. SDB->DB_ATUEST == 'N' .AND. (SDB->DB_ESTORNO==' ' .Or. SDB->DB_STATUS=='F') .AND.;
			DtoS(SDB->DB_DATA)>=DtoS(AAM->AAM_INIVIG) .AND. Iif(Empty(AAM->AAM_FIMVIG),.T.,DtoS(SDB->DB_DATA) <= DtoS(AAM->AAM_FIMVIG))
			If	Iif(Empty(SDB->DB_SERVIC),.T.,AllTrim(SDB->DB_SERVIC) == AllTrim(cServico)).AND.;
				Iif(Empty(SDB->DB_TAREFA),.T.,AllTrim(SDB->DB_TAREFA) == AllTrim(cTarefa)) .AND.;
				Iif(Empty(SDB->DB_ATIVID),.T.,AllTrim(SDB->DB_ATIVID) == AllTrim(cAtivid))
				If AllTrim(cRefCob) == '0001'						//-- Peso
					SB1->(DbSetOrder(1))
					SB1->(DbSeek(xFilial('SB1')+SDB->DB_PRODUTO))
					If	Upper(AllTrim(SB1->B1_UM)) == STR0026 //-- 'KG'
						nRet += SDB->DB_QUANT
					Else
						nRet += SDB->DB_QUANT * SB1->B1_PESO
					EndIf
				ElseIf AllTrim(cRefCob) == '0002'				//-- Volume M3
					SB5->(DbSetOrder(1))
					SB5->(DbSeek(xFilial('SB5')+SDB->DB_PRODUTO))
					nRet	+= SDB->DB_QUANT * (SB5->B5_ALTURLC*SB5->B5_LARGLC*SB5->B5_COMPRLC)
				ElseIf AllTrim(cRefCob) == '0003'				//-- Itens
					nRet	+= SDB->DB_QTSEGUM						//-- embalagem com 4 garrafas e igual a 1 item
				ElseIf AllTrim(cRefCob) == '0004'				//-- Movimentacoes
					nRet	+= 1
				ElseIf AllTrim(cRefCob) == '0005'				//-- Paletes
					nRet	+= 1
				ElseIf AllTrim(cRefCob) == '0006'				//-- Quantidade
					nRet	+= SDB->DB_QUANT
				EndIf
			EndIf
		EndIf
		SDB->(DbSkip())
	EndDo
	If	nRet <= 0
		Aviso(STR0022, STR0027+cServico+' / '+cTarefa+' / '+cAtivid+STR0028, {STR0014}) //'SIGAWMS'###'Movimentacoes do Servico/Tarefa/Atividade '###' nao encontrado no SDB.'###'Ok'
		nRet := 0
	EndIf
EndIf
RestArea(aAreaSB1)
RestArea(aAreaAnt)
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DL250Preco³ Autor ³ Alex Egydio          ³ Data ³21.03.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca o preco correspondente a qtde digitada               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DL250Movto(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Tabela de preco                                    ³±±
±±³          ³ ExpC2 = Produto                                            ³±±
±±³          ³ ExpC3 = Quantidade                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Static Function DL250Preco(cTabela,cProduto,nQtde)
Local aAreaDA1	:= DA1->(GetArea())
Local nRet		:= 1
Local cSeek		:= ''

DA1->(DbSetOrder(1))
If DA1->(DbSeek( cSeek := xFilial("DA1") + cTabela + cProduto, .F. ))
	While DA1->( !Eof() .AND. DA1_FILIAL + DA1_CODTAB + DA1_CODPRO == cSeek )
		//-- Busca o preco correspondente a qtde digitada
		If	nQtde <= DA1->DA1_QTDLOT
			nRet := DA1->DA1_PRCVEN
			Exit
		EndIf
		DA1->(DbSkip())
	EndDo
Else
	Aviso(STR0022, STR0030+cTabela+STR0031+cProduto+STR0032, {STR0014}) //'SIGAWMS'###'Tabela de precos '###' do Produto '###' nao encontrado no DA1.'###'Ok'
	lRet := .F.
EndIf

RestArea(aAreaDA1)
Return( nRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AT250Cfg ³ Autor ³Patricia A. Salomao    ³ Data ³18.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configuracao de Componentes                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250Cfg(ExpN1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada (Inc./Alt./Exc./Vis.)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Cfg(nOpcx)

Local oDlg,oGetDados
Local nOpc        := 0
Local l250Visual  := .F.
Local nPosItem    := aScan(aHeader,{|x| AllTrim(x[2]) == 'DUX_SERVIC'} )
Local nCntFor     := 0
Local nExistTab   := If(nPosItem>0,aScan(aAgrup,{|x| x[1] == aCols[n][nPosItem]}), 0)
Local cServico    := ""
Local cDescServ   := ""
Local nSavN       := n
Local ny          := 0
Local aSavaRotina := aClone(aRotina)
Local aSavHeader  := aClone(aHeader)
Local aSavCols    := aClone(aCols)
Private cTabela   := ""
Private cTipTab   := ""

If nPosItem==0
	Aviso("AVISO",STR0044, {"OK"}) //"Botao Nao Disponivel para esta Pasta  !!!"
	Return Nil
EndIf

If Empty(GDFieldGet( 'DUX_SERVIC', n ))
	Aviso('AVISO',STR0046, {'OK'}) //'Informe o servico !!!'
	Return Nil
EndIf

If aRotina[ nOpcx, 4 ] == 2 .OR. aRotina[ nOpcx, 4 ] == 5
	l250Visual := .T. 
EndIf

cServico  := GDFieldGet("DUX_SERVIC",n)
cTabela   := GDFieldGet("DUX_TABFRE",n)
cTipTab   := GDFieldGet("DUX_TIPTAB",n)
cDescServ := cServico + " - " + Tabela("L4", cServico, .F.)
n         := 1
aCols     := {}
aHeader   := {}
aRotina[2][4] := 2
aRotina[3][4] := 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeaderDT9) == 0
	aHeader    := At250Header("DT9","")
	aHeaderDT9 := AClone(aHeader)
Else
	aHeader    := Aclone(aHeaderDT9)
EndIf

If nExistTab  > 0
	aCols	:= aClone(aAgrup[nExistTab ][2])
Else
	aadd(aCols,Array(Len(aHeader)+1))
	For ny := 1 to Len(aHeader)
		If IsHeadRec(aHeader[nY][2])
			aCols[1][ny] := 0
		Elseif IsHeadAlias(aHeader[nY][2])
			aCols[1][ny] := "DT9"
		Else
			aCols[1][ny] := CriaVar(aHeader[nY][2])
		Endif
		aCols[1][Len(aHeader)+1] := .F.
	Next ny	
EndIf

DEFINE MSDIALOG oDlg FROM 94 ,104 TO 340,650 TITLE STR0041 + " - " +  STR0042 + M->AAM_CONTRT Of oMainWnd PIXEL //"Configuracao de Componentes"
	oGetDados := MSGetDados():New(30,2,121,273,IIF(l250Visual,2,nOpcx),'aGrupLinOk','AllwaysTrue()',,.T.,,,,MAXGETDAD,,,,If(l250Visual,"AlwaysFalse",NIL))	
	@ 6  ,116 SAY ''			Of oDlg PIXEL SIZE  26 ,9
	@ 18 ,003 SAY STR0043		Of oDlg PIXEL SIZE  60 ,9 //"Cliente : "
	@ 18 ,130 SAY STR0047		Of oDlg PIXEL SIZE  60 ,9 //"Servico : "
	@ 18 ,030 SAY M->AAM_NOMCLI	Of oDlg PIXEL SIZE 140 ,9
	@ 18 ,160 SAY cDescServ		Of oDlg PIXEL SIZE 140 ,9
ACTIVATE MSDIALOG oDlg ON INIT (oGetdados:Refresh(),EnchoiceBar(oDlg, {||IIF(oGetDados:TudoOk(),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()}) )

If nOpc == 1 .AND. !l250Visual
	If nExistTab > 0
		aAgrup[nExistTab][2]	:= aClone(aCols)
	Else
		AAdd(aAgrup,{aSavCols[nSavN][nPosItem],aClone(aCols)})
	EndIf
EndIf

aRotina	:= aClone(aSavaRotina)
aHeader := aClone(aSavHeader)
aCols	:= aClone(aSavCols)
n		:= nSavN

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³aGrupLinOk³ Autor ³Patricia A. Salomao    ³ Data ³18.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³LinhaOk da Tela de Configuracao de Componentes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³aGrupLinOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function aGrupLinOk()

Local lRet    := .T.
Local cCodPas := GDFieldGet('DT9_CODPAS',n)
Local cAgrPas := GDFieldGet('DT9_AGRPAS',n)

DVE->(DbSetOrder(2))

If !GdDeleted(n)
	//-- Valida o preenchimento dos campos obrigatorios
	lRet := MaCheckCols(aHeader,aCols,n)

	If lRet .AND. (!DVE->(DbSeek(xFilial('DVE')+cCodPas+cTabela+cTipTab)) .OR.;
		IIf(!Empty(cAgrPas), !DVE->(DbSeek(xFilial('DVE')+cAgrPas+cTabela+cTipTab)) , .F.) )
		Help('',1,'AT250NOCOM') // Este Componente nao faz parte da Config. da Tabela de Frete Informada ...
		Return ( .F. )
	EndIf

	If lRet .AND. GdFieldGet('DT9_CODPAS',n) == GdFieldGet('DT9_AGRPAS',n)
		Help(" ",1,"AT250AGRUP") // Os Codigos dos Componentes informados estao Iguais.
		Return ( .F. )
	EndIf

	If lRet
		lRet := GDCheckKey( {'DT9_CODPAS'}, 4 )
	EndIf

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250When ³ Autor ³Patricia A. Salomao    ³ Data ³05.04.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Determinar permissao de edicao dos campos dos contrato      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250When( cExpC1 )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExpC1: Campo a ser considerado para validacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function AT250When( cCampo )
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaDC5 := DC5->(GetArea())

Default cCampo := ReadVar()

If cCampo $ 'M->AAM_FIMVIG'
	lRet := M->AAM_TPCONT == "2"

ElseIf cCampo $ 'M->DUX_VALFIX|M->DUX_FIXVAR'

	//--Somente habilita os campos DUX_VALFIX
	//--e DUX_FIXVAR quando o servico configurado
	//--no contrato estiver amarrado a um docto. 
	//--de apoio	
	DC5->(DbSetOrder(1)) //--DC5_FILIAL+DC5_SERVIC+DC5_ORDEM
	If DC5->(DbSeek(xFilial('DC5')+GDFieldGet('DUX_SERVIC',n)))
		If !(DC5->DC5_DOCTMS $ '|B|C|H|I|')
			lRet := .F.
			GDFieldPut('DUX_VALFIX', 0, n)
			GDFieldPut('DUX_FIXVAR', '0', n)	//--"0"=Nao Utilizado
		EndIf
	EndIf

ElseIf cCampo $ 'M->DUX_CRIRAT'
	// Sendo Criterio Sendo NAO UTILIZA, os outros campos de Rateio tambem	//
	// serao gatilhados automaticamente como NAO UTILIZA e bloqueados		//
	If GDFieldGet('DUX_BACRAT',n) == StrZero(1, Len(DUX->DUX_BACRAT))
		lRet := .F.
	EndIf

ElseIf cCampo $ 'M->DUX_PRORAT'

	// Sendo NAO UTILIZA, os outros campos de Rateio tambem			 //
	// serao gatilhados automaticamente como NAO UTILIZA e bloqueados//
	If GDFieldGet('DUX_BACRAT',n) == StrZero(1, Len(DUX->DUX_BACRAT))
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaDC5)
RestArea(aArea)
Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250Perfi³ Autor ³Patricia A. Salomao    ³ Data ³10.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Perfil do Cliente                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250Perfil(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Perfil(nOpcx)
Local   aArea    := GetArea()
Local   aSavTela := aClone(aTela)
Local   aSavGets := aClone(aGets)
Local   cFuncao  := 'AT250Pre'
Private cCodcli  := M->AAM_CODCLI
Private cLoja    := M->AAM_LOJA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva as variaveis utilizadas na GetDados Anterior.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SAVEINTER()

cCadastro := STR0045 // "Perfil do Cliente"

If Empty(M->AAM_CODCLI) .OR. Empty(M->AAM_LOJA)
	Help('',1,'AT250NOCLI') //Informe o Codigo do Cliente / Loja
	Return .T.
EndIf

DbSelectArea('DUO')
DbSetOrder(1)
DbSeek(xFilial('DUO')+M->AAM_CODCLI+M->AAM_LOJA)
If DUO->(Eof())
	Inclui := .T.
	Altera := .F.                                         
	FWExecView (, "TMSA480" , 3 , ,{|| .T. }, , , , , , , ) 
Else
	Inclui := .F.
	Altera := .T.
	FWExecView (, "TMSA480" , 4 , ,{|| .T. }, , , , , , , ) 
EndIf

aTela     := aClone(aSavTela)
aGets     := aClone(aSavGets)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura as variaveis utilizadas na GetDados Anterior. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RESTINTER()

RestArea(aArea)

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250Pre  ³ Autor ³Patricia A. Salomao    ³ Data ³10.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa Algumas Variaveis (Perfil do Cliente)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250Pre()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Pre()

M->DUO_CODCLI := cCodCli
M->DUO_LOJCLI := cLoja
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250Vld  ³ Autor ³Patricia A. Salomao    ³ Data ³10.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se os campos poderao ser Alterados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250Vld()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Vld()
Local lRet    := .T.
Local cServic := GdFieldGet('DUX_SERVIC',n)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir CTRC utilizando o Servico, nao permite Alterar / Deletar a linha³
//³da GetDados.                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAltVldSX3 .AND. !Empty(cServic)
	lRet:= AT250Doc(cServic)
	If !lRet
		Help('',1,"AT250NOVLD") // Este Campo Nao podera ser alterado, pois Existe CTRC Utizando este Servico ...
	EndIf
EndIf

Return( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250Val  ³ Autor ³Patricia A. Salomao    ³ Data ³26.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao dos  campos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250Val()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Val()

Local lRet      := .T.
Local cCampo    := ReadVar()
Local cTabela   := ""
Local cTipo     := ""

If cCampo == 'M->DUX_SERVIC'
	DC5->(DbSetOrder(1))
	If DC5->(DbSeek(xFilial('DC5')+M->DUX_SERVIC)) .AND. DC5->DC5_CATSER <> StrZero(1,Len(DC5->DC5_CATSER))
		Help("",1,"AT250NOSER") //-- Serviço inválido. Selecione um serviço de categoria operacional.
		lRet := .F.
	Else
		//--Se o Docto. de Transporte amarrado
		//--ao servico nao for um Docto. de Apoio,
		//--Zera os campos referente a cobranca do
		//--valor fixo do contrato:
		If DUX->( FieldPos('DUX_VALFIX') > 0 .And. FieldPos('DUX_FIXVAR') > 0 )
			If !(DC5->DC5_DOCTMS $ '|B|C|H|I|')
				GDFieldPut('DUX_VALFIX', 0, n)
				GDFieldPut('DUX_FIXVAR', '0', n)	//--"0"=Nao Utilizado
			EndIf
		EndIf
	EndIf
	If	lRet
		lRet := TecA250Chk('2')
	EndIf

ElseIf cCampo $ 'M->DUX_TABFRE.M->DUX_TIPTAB'
	lRet := TecA250Chk('2',.T.,.F.)
	If	lRet
		If cCampo == 'M->DUX_TABFRE'
			cTabela := M->DUX_TABFRE
			cTipo   := GDFieldGet( 'DUX_TIPTAB', n )
		ElseIf cCampo == 'M->DUX_TIPTAB'
			cTabela := GDFieldGet( 'DUX_TABFRE', n )
			cTipo   := M->DUX_TIPTAB
		EndIf
		If !Empty(cTabela) .AND. !Empty(cTipo) .AND. ExistCpo('DTL',cTabela+cTipo,1)
			lRet := TMSTbAtiva( cTabela, cTipo, , , , .T. )
		EndIf
	EndIf

ElseIf cCampo $ 'M->DUX_TABALT.M->DUX_TIPALT'
	lRet := TecA250Chk('2',.F.,.T.)
	If	lRet
		If cCampo == 'M->DUX_TABALT'
			cTabela := M->DUX_TABALT
			cTipo   := GDFieldGet( 'DUX_TIPALT', n )
		ElseIf cCampo == 'M->DUX_TIPALT'
			cTabela := GDFieldGet( 'DUX_TABALT', n )
			cTipo   := M->DUX_TIPALT
		EndIf
		If !Empty(cTabela) .AND. !Empty(cTipo) .AND. ExistCpo('DTL',cTabela+cTipo,1)
			lRet := TMSTbAtiva( cTabela, cTipo )
		EndIf
	EndIf

ElseIf cCampo $ 'M->DUX_BACRAT'

	// 1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado //
	// Sendo Criterio Consolidado, o Criterio de Calculo (DUX_CRIRAT)     //
	// sera gatilhado automaticamente como 2=Orig/Dest e o campo bloqueado//
	If M->DUX_BACRAT == StrZero(3, Len(DUX->DUX_BACRAT))
		GDFieldPut('DUX_CRIRAT', StrZero(2, Len(DUX->DUX_BACRAT)), n) // 1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3

	// Sendo NAO UTILIZA, os outros campos de Rateio tambem //
	// serao gatilhados automaticamente como NAO UTILIZA	//
	ElseIf M->DUX_BACRAT == StrZero(1, Len(DUX->DUX_BACRAT))
		GDFieldPut('DUX_CRIRAT', StrZero(1, Len(DUX->DUX_BACRAT)), n) // 1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3
		GDFieldPut('DUX_PRORAT', StrZero(1, Len(DUX->DUX_BACRAT)), n) // 1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp
	EndIf

ElseIf cCampo $ 'M->DUX_CRIRAT'
	// 3=Consolidado E 3=Maior Vlr.Comp
	If GDFieldGet( 'DUX_BACRAT', n ) == StrZero(3, Len(DUX->DUX_BACRAT)) .And. M->DUX_CRIRAT == StrZero(3, Len(DUX->DUX_CRIRAT))
		Aviso("AVISO",STR0077, {"OK"}) //"Opção 3=Maior Vlr.Comp não pode ser Selecionada quando Consolidado !"
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250DelOK³ Autor ³Patricia A. Salomao    ³ Data ³10.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a Delecao de Linhas da GetDados                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AT250DelOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Integracao com o Modulo de Transporte (TMS)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250DelOk()

Local cServic  := GdFieldGet('DUX_SERVIC',n)
Local lRet     := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir CTRC utilizando o Servico, nao permite Alterar / Deletar a linha³
//³da GetDados.                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cServic)
	lRet:= AT250Doc(cServic)

	If lRet .And. !lAltVldSX3
		lRet := TecA250Chk('2')
	EndIf

EndIf

Return ( lRet )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250WhCfg³ Autor ³Alex Egydio            ³ Data ³10.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Nao permite editar campos se encontrar documentos que usem o³±±
±±³          ³numero do contrato e servico.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±³          ³DT9_CODPAS,DT9_SERVIC,DT9_CALPES,DT9_CALPAS,DT9_AGRPAS      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250WhCfg()
Local aAreaDT6	:= DT6->(GetArea())
Local	cServic	:= GdFieldGet('DT9_SERVIC',n)
Local lRet		:= .T.
If !Inclui .AND. IntTMS() .AND. ! Empty( cServic )
	lRet:= AT250Doc(cServic)
	If !lRet
		Help('',1,"AT250NOVLD") // Este Campo Nao podera ser alterado, pois Existe CTRC Utizando este Servico ...
	EndIf
EndIf
RestArea(aAreaDT6)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250Reset³ Autor ³ Sergio Silveira      ³ Data ³12/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da funcao que reinicializa as datas de controle dos³±±
±±³          ³ itens do contrato de servico e WMS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250Reset()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function At250Reset()

Local aSay      := {}
Local aButtons  := {}

Local lPergunte := .F.

Local nOpca     := 0

Aadd(aSay, STR0052 ) //"Esta rotina reinicializa as datas de controle dos itens "
Aadd(aSay, STR0053 ) //"do contrato de parceria e WMS permitindo que os mesmos "
Aadd(aSay, STR0054 ) //"sejam avaliados novamente."
Aadd(aSay, STR0055 ) //"Atencao : Esta rotina deve ser utilizada apenas "
Aadd(aSay, STR0056 ) //"quando se deseja avaliar / gerar pedidos novamente."

AADD(aButtons, { 5,.T.,{|o| lPergunte := Pergunte( "ATA251", .T. )}})
AADD(aButtons, { 1,.T.,{|o| nOpcA:= 1,o:oWnd:End()	}})
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }})

FormBatch( STR0051, aSay, aButtons,,200,405 )  // Restaura datas
If ( nOpcA == 1 )

	If !lPergunte
		Pergunte( "ATA251", .F. )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega os parametros para a chamada da funcao de processamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParam := {}

	AAdd( aParam, { "CONTR_FROM" , MV_PAR01 } )
	AAdd( aParam, { "CONTR_TO"   , MV_PAR02 } )
	AAdd( aParam, { "CUSTID_FROM", MV_PAR03 } )
	AAdd( aParam, { "CUSTID_TO"  , MV_PAR04 } )
	AAdd( aParam, { "PRODID_FROM", MV_PAR05 } )
	AAdd( aParam, { "PRODID_TO"  , MV_PAR06 } )
	AAdd( aParam, { "ITEM_FROM"  , MV_PAR07 } )
	AAdd( aParam, { "ITEM_TO"    , MV_PAR08 } )
	AAdd( aParam, { "DATE"       , MV_PAR09 } )
	AAdd( aParam, { "TYPE"       , MV_PAR10 } )
	AAdd( aParam, { "UPDPAR"     , MV_PAR11 } )

	If RecLock("SX6")
		Processa({|lEnd| At250ResPr( aParam ) },STR0057,,.T. ) // "Reinicializando datas"
		DbSelectArea("SX6")
		SX6->( MsUnLock() )
	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ At250ResPr³ Autor ³ Sergio Silveira      ³ Data ³12/06/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reinicializa as datas de controle dos itens do contrato de ³±±
±±³          ³ servico e WMS                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ At250ResPr( ExpA1 )                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function At250ResPr( aParam )

Local cContrIni  := Space( Len( AAM->AAM_CONTRT ) )
Local cContrFim  := Replicate( "z", Len( AAM->AAM_CONTRT ) )
Local cCodCliIni := Space( Len( AAM->AAM_CODCLI ) )
Local cCodCliFim := Replicate( "z", Len( AAM->AAM_CODCLI ) )
Local cCodProIni := Space( Len( AAN->AAN_CODPRO ) )
Local cCodProFim := Replicate(  "z", Len( AAN->AAN_CODPRO ) )
Local cItemIni   := Space( Len( AAN->AAN_ITEM ) )
Local cItemFim   := Replicate( "z", Len( AAN->AAN_ITEM ) )
Local dDataReset := CTOD( "01/01/80" )

Local cTipo   := ""

Local nLoop   := 0
Local nAtuSX6 := 2
Local nAbrang := 3

#IFDEF TOP
	Local cQuery    := ""
	Local cAliasQry := ""
#ENDIF

For nLoop := 1 To Len( aParam )

	cTipo    := aParam[ nLoop, 1 ]

	Do Case
	Case cTipo == "CONTR_FROM"
		cContrIni    := aParam[ nLoop, 2 ]
	Case cTipo == "CONTR_TO"
		cContrFim    := aParam[ nLoop, 2 ]
	Case cTipo == "CUSTID_FROM"
		cCodCliIni   := aParam[ nLoop, 2 ]
	Case cTipo == "CUSTID_TO"
		cCodCliFim   := aParam[ nLoop, 2 ]
	Case cTipo == "PRODID_FROM"
		cCodProIni   := aParam[ nLoop, 2 ]
	Case cTipo == "PRODID_TO"
		cCodProFim   := aParam[ nLoop, 2 ]
	Case cTipo == "ITEM_FROM"
		cItemIni     := aParam[ nLoop, 2 ]
	Case cTipo == "ITEM_TO"
		cItemFim     := aParam[ nLoop, 2 ]
	Case cTipo == "DATE"
		dDataReset   := aParam[ nLoop, 2 ]
	Case cTipo == "TYPE"
		nAbrang      := aParam[ nLoop, 2 ]
	Case cTipo == "UPDPAR"
		nAtuSX6      := aParam[ nLoop, 2 ]
	EndCase

Next nLoop

#IFDEF TOP

	If nAbrang == 1 .OR. nAbrang == 3

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Contrato de parceria                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasQRY := GetNextAlias()

		cQuery := ""
		cQuery += "SELECT AAN.R_E_C_N_O_ AANRECNO FROM " + RetSqlName("AAM") + " AAM," + RetSqlName("AAN") + " AAN "
		cQuery += "WHERE "
		cQuery += "AAM_FILIAL='"  + xFilial( "AAM" ) + "' AND "
		cQuery += "AAM_CONTRT>='" + cContrINI  + "' AND AAM_CONTRT<='" + cContrFIM  + "' AND "
		cQuery += "AAM_CODCLI>='" + cCodCliINI + "' AND AAM_CODCLI<='" + cCodCliFIM + "' AND "
		cQuery += "AAM.D_E_L_E_T_=' ' AND "

		cQuery += "AAM_CONTRT=AAN_CONTRT AND "

		cQuery += "AAN_FILIAL='"  + xFilial( "AAN" ) + "' AND "
		cQuery += "AAN_ITEM>='"   + cItemIni   + "' AND AAN_ITEM<='"   + cItemFIM   + "' AND "
		cQuery += "AAN_CODPRO>='" + cCodProIni + "' AND AAN_CODPRO<='" + cCodProFim + "' AND "
		cQuery += "AAN.D_E_L_E_T_=' '"

		cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQRY, .F., .T. )

		While !( cAliasQry )->( Eof() )
			AAN->( dbGoto( ( cAliasQRY )->AANRECNO ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reinicializa a data                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock( "AAN", .F. )
			AAN->AAN_DATA := dDataReset
			AAN->( MsUnlock() )
			( cAliasQry )->( DbSkip() )
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha a area de trabalho da query                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		( cAliasQry )->( dbCloseArea() )
		DbSelectArea( "AAM" )

	EndIf

	If nAbrang == 2 .OR. nAbrang == 3

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Contrato WMS                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAliasQRY := GetNextAlias()

		cQuery := ""
		cQuery += "SELECT AAO.R_E_C_N_O_ AAORECNO FROM " + RetSqlName("AAM") + " AAM," + RetSqlName("AAO") + " AAO "
		cQuery += "WHERE "
		cQuery += "AAM_FILIAL='"  + xFilial( "AAM" ) + "' AND "
		cQuery += "AAM_CONTRT>='" + cContrINI  + "' AND AAM_CONTRT<='" + cContrFIM  + "' AND "
		cQuery += "AAM_CODCLI>='" + cCodCliINI + "' AND AAM_CODCLI<='" + cCodCliFIM + "' AND "
		cQuery += "AAM.D_E_L_E_T_=' ' AND "

		cQuery += "AAM_CONTRT=AAO_CONTRT AND "

		cQuery += "AAO_FILIAL='"  + xFilial( "AAO" ) + "' AND "
		cQuery += "AAO_ITEM>='"   + cItemIni   + "' AND AAO_ITEM<='"   + cItemFIM   + "' AND "
		cQuery += "AAO_CODPRO>='" + cCodProIni + "' AND AAO_CODPRO<='" + cCodProFim + "' AND "
		cQuery += "AAO.D_E_L_E_T_=' '"

		cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQRY, .F., .T. )

		While !( cAliasQry )->( Eof() )
			AAO->( dbGoto( ( cAliasQRY )->AAORECNO ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Reinicializa a data                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock( "AAO", .F. )
			AAO->AAO_DATA := dDataReset
			AAO->( MsUnlock() )
			( cAliasQry )->( DbSkip() )
		EndDo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fecha a area de trabalho da query                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		( cAliasQry )->( dbCloseArea() )
		DbSelectArea( "AAM" )

	EndIf

#ELSE

	AAM->( DbSetOrder( 1 ) )
	AAM->( DbSeek( xFilial( "AAM" ) + cContrINI, .T. ) )

	While !AAM->( Eof() ) .AND. xFilial( "AAM" ) == AAM->AAM_FILIAL .AND. ;
				AAM->AAM_CONTRT <= cContrFIM

		If AAM->AAM_CODCLI >= cCodCliINI .AND. AAM->AAM_CODCLI <= cCodCliFIM

			If nAbrang == 1 .OR. nAbrang == 3

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Contrato de parceria                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AAN->( DbSetOrder( 1 ) )
				AAN->( DbSeek( xFilial( "AAN" ) + AAM->AAM_CONTRT + cItemINI, .T. ) )

				While !AAN->( Eof() ) .AND. xFilial( "AAN" ) == AAN->AAN_FILIAL .AND. ;
					AAN->AAN_CONTRT==AAM->AAM_CONTRT .AND. AAN->AAN_ITEM <= cItemFIM

					If AAN->AAN_CODPRO >= cCodProIni .AND. AAN->AAN_CODPRO <= cCodProFim

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Reinicializa a data                                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock( "AAN", .F. )
						AAN->AAN_DATA := dDataReset
						AAN->( MsUnlock() )
					EndIf

					AAN->( DbSkip() )

				EndDo

			EndIf

			If nAbrang == 2 .OR. nAbrang == 3

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Contrato WMS                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AAO->( DbSetOrder( 1 ) )
				AAO->( DbSeek( xFilial( "AAO" ) + cItemINI, .T. ) )

				While !AAO->( Eof() ) .AND. xFilial( "AAO" ) == AAO->AAO_FILIAL .AND. ;
					AAO->AAO_CONTRT==AAM->AAM_CONTRT .AND. AAO->AAO_ITEM <= cItemFIM

					If AAO->AAO_CODPRO >= cCodProIni .AND. AAO->AAO_CODPRO <= cCodProFim

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Reinicializa a data                                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock( "AAO", .F. )
						AAO->AAO_DATA := dDataReset
						AAO->( MsUnlock() )
					EndIf

					AAO->( DbSkip() )

				EndDo

			EndIf

		EndIf

		AAM->( DbSkip() )

	EndDo

#ENDIF

If nAtuSX6 == 1
	PutMV( "MV_ULCTSER", dDataReset )
EndIf

Return( .T. )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TecA250Chk³ Autor ³ Alex Egydio           ³ Data ³24.09.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se ha ajustes utilizando o servico do contrato    ³±±
±±³          ³ Funcao utilizada pelo SIGATMS                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - 1 = Avalia todos os servicos, utilizado na exclusao³±±
±±³          ³         2 = Avalia o servico posicionado na getdados,      ³±±
±±³          ³             utilizado na delecao da linha e na digitacao   ³±±
±±³          ³             do codigo do servico                           ³±±
±±³          ³ ExpL1 - .T. = Avalia a tabela de frete                     ³±±
±±³          ³         .F. = Nao avalia a tabela de frete                 ³±±
±±³          ³ ExpL2 - .T. = Avalia a tabela de frete alternativa         ³±±
±±³          ³         .F. = Nao avalia a tabela de frete alternativa     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TecA250Chk(cAcao,lTabFre,lTabAlt)
Local lRet		:= .T.
Local cServic	:= ''
Local cTabFre	:= ''
Local cTipTab	:= ''
Local nCntFor	:= 0
DEFAULT lTabFre:= .T.
DEFAULT lTabAlt:= .T.
//-- Verifica se o indice(7) do arquivo(DVC) foi criado
If	SIX->(DbSeek('DVC7')) .AND. AllTrim(SIX->CHAVE)=='DVC_FILIAL+DVC_SERVIC+DVC_TABFRE+DVC_TIPTAB+DVC_CODCLI+DVC_LOJCLI'
	//-- Executado pela exclusao de contratos
	If	cAcao == '1'
		//-- Nao permite a exclusao do contrato se houver ajustes utilizando o servico
		For nCntFor := 1 To Len(aCols)
			cServic := GdFieldGet('DUX_SERVIC',nCntFor)
			cTabFre := GdFieldGet('DUX_TABFRE',nCntFor)
			cTipTab := GdFieldGet('DUX_TIPTAB',nCntFor)
			//-- Verifica se ha ajustes utilizando o servico e tabela de frete
			If	TecA250DVC(cServic,cTabFre,cTipTab,M->AAM_CODCLI,M->AAM_LOJA)
				lRet := .F.
				Exit
			EndIf
			cTabFre := GdFieldGet('DUX_TABALT',nCntFor)
			cTipTab := GdFieldGet('DUX_TIPALT',nCntFor)
			//-- Verifica se ha ajustes utilizando o servico e tabela de frete alternativa
			If	TecA250DVC(cServic,cTabFre,cTipTab,M->AAM_CODCLI,M->AAM_LOJA)
				lRet := .F.
				Exit
			EndIf
		Next nCntFor
	//-- Executado na digitacao do codigo do servico, tabela de frete, tabela de frete alternativa e delecao do item do contrato
	ElseIf cAcao == '2'
		cServic := GdFieldGet('DUX_SERVIC',n)
		If	lTabFre
			cTabFre := GdFieldGet('DUX_TABFRE',n)
			cTipTab := GdFieldGet('DUX_TIPTAB',n)
			//-- Verifica se ha ajustes utilizando o servico e tabela de frete
			If	TecA250DVC(cServic,cTabFre,cTipTab,M->AAM_CODCLI,M->AAM_LOJA)
				lRet := .F.
			EndIf
		EndIf
		If	lRet .AND. lTabAlt
			cTabFre := GdFieldGet('DUX_TABALT',n)
			cTipTab := GdFieldGet('DUX_TIPALT',n)
			//-- Verifica se ha ajustes utilizando o servico e tabela de frete alternativa
			If	TecA250DVC(cServic,cTabFre,cTipTab,M->AAM_CODCLI,M->AAM_LOJA)
				lRet := .F.
			EndIf
		EndIf
	EndIf
	If !lRet
		//-- Nao sera permitido a alteracao do contrato pois ha ajustes para a tabela de frete
		Help('',1,'AT250AJUST',,STR0047 + cServic + CHR(13) + CHR(10) +;
		RetTitle('DUX_TABFRE')+' : '+cTabFre+' / '+cTipTab + CHR(13) + CHR(10) +;
		STR0043 + M->AAM_CODCLI+' / '+M->AAM_LOJA,4,1)
	EndIf
EndIf
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TecA250DVC³ Autor ³ Alex Egydio           ³ Data ³24.09.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se ha ajustes utilizando o servico do contrato    ³±±
±±³          ³ Funcao utilizada pelo SIGATMS                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do servico                                  ³±±
±±³          ³ ExpC2 - Tabela de frete ou tabela de frete alternativa     ³±±
±±³          ³ ExpC3 - Tipo da tabela                                     ³±±
±±³          ³ ExpC4 - Codigo do cliente                                  ³±±
±±³          ³ ExpC5 - Loja                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TecA250DVC(cServic,cTabFre,cTipTab,cCliente,cLojCli)
Local lRet := .F.
DVC->(DbSetOrder(7))
If	!Empty(cServic) .AND. !Empty(cTabFre) .AND. !Empty(cTipTab) .AND. !Empty(cCliente) .AND.;
	!Empty(cLojCli) .AND. DVC->(DbSeek(xFilial('DVC')+cServic+cTabFre+cTipTab+cCliente+cLojCli))
	lRet := .T.
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250REL  ³ Autor ³ Patricia A. Salomao   ³ Data ³04.08.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador padrao do campo DT9_PERCOB                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Conteudo do campo DT9_PERCOB                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Conrado Q.  ³08/01/07³115744³Adaptada para utilização do Walk-Thru.    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function AT250Rel()
Local  nValor := 0
If Inclui .OR. ValType(DT9->DT9_PERCOB) <> 'N'
	nValor := 100
EndIf
Return nValor

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250Ajust³ Autor ³Eduardo de Souza       ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajustes do Cliente (Ultima Sequencia)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AT250Ajust( nOpcx )

Local oDlg
Local oList
Local cVar       := ''
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aButtons   := {}
Local cTabFre    := ''
Local cTipTab    := ''
Local cServic    := ''
Local nPosTabFre := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_TABFRE"})
Local nPosTipTab := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_TIPTAB"})
Local nPosServic := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_SERVIC"})
Local aAjustes   := {}
Local bSavKeyF4  := SetKey(VK_F4,Nil)
Local aCabec     := {}
Local aCabec1    := {}
Local IncOld     := Inclui

cTabFre  := aCols[n,nPosTabFre]
cTipTab  := aCols[n,nPosTipTab]
cServic  := aCols[n,nPosServic]
aAjustes := AT250GerAj(cTabFre,cTipTab,cServic,@aCabec,@aCabec1) //-- Cria array com os ajustes do cliente

bSavKeyF4 := SetKey( VK_F4 , {|| AT250VerAj(aAjustes,oListBox:nAt,cTabFre,cTipTab,aCabec1) } )
Aadd(aButtons,	{'PRECO'  ,{|| AT250VerAj(aAjustes,oListBox:nAt,cTabFre,cTipTab,aCabec1) } , STR0065+ ' - <F4>', STR0066 })  //"Ajustes do Cliente" ### "Ajuste"
Aadd(aButtons,	{'BTPESQ' , {|| oListBox:nAt := AT250Pesq(aCabec, aAjustes, oListBox:nAt) } , STR0002, STR0002 })  //"Pesquisa"

//-- Dimensoes padroes
aSize   := MsAdvSize(.T.)

If nOpcx <> 3 .And. Inclui
	Inclui := .F.
EndIf

If Len(aAjustes) > 0

	aObjects := {}
	AAdd( aObjects, { 100, 100 , .t., .t.,.t. } )

	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	aPosObj := MsObjSize( aInfo, aObjects)

	DEFINE MSDIALOG oDlg FROM aSize[7], 000 TO aSize[6],aSize[5]	 TITLE STR0065 OF oMainWnd PIXEL   //"Operacoes"

	oListBox := TWBrowse():New( 12,.7,510,270, NIL, ;
											aCabec, NIL, oDlg, NIL, NIL, NIL,,,,,,,,,, "ARRAY", .T. )
	oListBox:SetArray( aAjustes )

	oListBox:bLine:= &('{ || Teca250bLi(oListBox:nAT,aAjustes) }')

	ACTIVATE MSDIALOG  oDlg ON INIT EnchoiceBar( oDlg, { || nOpca := 1,oDlg:End()}, {||oDlg:End()},,aButtons)
Else
	HELP(" ", 1,"REGNOIS")
Endif

SetKey(VK_F4,bSavKeyF4)

Inclui := IncOld

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250GerAj³ Autor ³Eduardo de Souza       ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera array com os Ajustes do Cliente (Ultima Sequencia)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ AT250GerAj()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AT250GerAj(cTabFre,cTipTab,cServic,aCabec,aCabec1)

Local cQuery     := ''
Local aAjustes   := {}
Local cDesServ   := ''
Local aArea      := GetArea()
Local lAt250Aju  := ExistBlock("AT250AJU")
Local aUserCamp  := {}
Local aAreaSx3   := {}
Local nCount     := 0
Local nPadrao    := 0
Local aCabec2    := {}
Private cAt250Qry:= GetNextAlias()
AADD( aCabec1, { '10', "DVC_CDRORI" , 'R','' } )
AADD( aCabec1, { '20', "DVC_REGORI" , 'R','' } )
AADD( aCabec1, { '30', "DVC_CDRDES" , 'R','' } )
AADD( aCabec1, { '40', "DVC_REGDES" , 'R','' } )
AADD( aCabec1, { '50', "DVC_SEQTAB" , 'R','' } )
AADD( aCabec1, { '60', "DVC_SERVIC" , 'R','' } )
AADD( aCabec1, { '70', "DVC_DESSER" , 'V','' } )
AADD( aCabec1, { '80', "DVC_CODPRO" , 'R','' } )
AADD( aCabec1, { '90', "B1_DESC" , 'R','' } )
nPadrao := Len(aCabec1)
If lAt250Aju
	aUserCamp := ExecBlock("AT250AJU",.F.,.F.,  )
	aAreaSX3  := SX3->( GetArea() )
	SX3->( DbSetOrder(2) )
	For nCount := 1 To Len(aUserCamp)
		If !( ValType(aUserCamp) == "A" .And. ValType(aUserCamp[nCount,1]) == "C" .And. !Empty( aUserCamp[nCount,1] ) ;
				.And. SX3->( DbSeek( aUserCamp[nCount,1] ) ) )
			aCabec2 := {}
			Exit
		EndIf
		//caso o ponto de entrada retorne um campo virtual e nao foi preenchido o codigo para alimentar o mesmo,
		//desconsidera o ponto de entrada.
		If Empty(aUserCamp[nCount,3]) .And. SX3->X3_CONTEXT == "V"
			aCabec2 := {}
			Exit
		EndIf
		//pesquisa no acabec1 para nao colocar 2 vezes o mesmo campo
		If Ascan( aCabec1, {|x| AllTrim(x[2]) == AllTrim( aUserCamp[nCount,2] ) }) == 0
			//acrescenta num array de apoio ate verificar se nao existe algum campo com problema em todo o array
			If SX3->X3_CONTEXT == "V"
				Aadd( aCabec2, { aUserCamp[nCount,2], aUserCamp[nCount,1] , SX3->X3_CONTEXT, aUserCamp[nCount,3] } )
			Else
				Aadd( aCabec2, { aUserCamp[nCount,2], aUserCamp[nCount,1] , SX3->X3_CONTEXT, '' } )
			EndIf
		EndIf
	Next nCount
	//caso esteja tudo bem acrescenta no array principal o array de apoio
	If Len(aCabec2) > 0
		For nCount := 1 To Len(aCabec2)
			Aadd( aCabec1, { aCabec2[nCount,1], aCabec2[nCount,2] , aCabec2[nCount,3], aCabec2[nCount,4] } )
		Next nCount
	EndIf
	RestArea( aAreaSx3 )
EndIf


cQuery := " SELECT DVC_CDRORI DVC_CDRORI , MAX(DUY1.DUY_DESCRI) DVC_REGORI, DVC_CDRDES DVC_CDRDES, "
cQuery += "        MAX(DUY2.DUY_DESCRI) DVC_REGDES, DVC_SERVIC DVC_SERVIC,  DVC_CODPRO DVC_CODPRO, "
cQuery += "        MAX(B1_DESC) B1_DESC       , MAX(DVC_SEQTAB) DVC_SEQTAB "
For nCount := nPadrao To Len(aCabec1)
	If aCabec1[nCount,3] <> "V"
		cQuery += " , MAX(" + aCabec1[nCount,2] + ") " + aCabec1[nCount,2] + " "
	EndIf
Next nCount

aCabec1 := aSort(aCabec1,,,{|x,y| x[1] < y[1] })

For nCount := 1 To Len(aCabec1)
	Aadd( aCabec , RetTitle( aCabec1[nCount,2] ) )
Next nCount

cQuery += "    FROM " + RetSqlName("DVC") + " DVC  "
cQuery += "    JOIN " + RetSqlName("DUY") + " DUY1 "
cQuery += "      ON  DUY1.DUY_FILIAL = '" + xFilial("DUY") + "' "
cQuery += "      AND DUY1.DUY_GRPVEN = DVC_CDRORI 	"
cQuery += "      AND DUY1.D_E_L_E_T_ = ' ' "
cQuery += "    JOIN " + RetSqlName("DUY") + " DUY2 "
cQuery += "      ON  DUY2.DUY_FILIAL = '" + xFilial("DUY") + "' "
cQuery += "      AND DUY2.DUY_GRPVEN = DVC_CDRDES "
cQuery += "      AND DUY2.D_E_L_E_T_ = ' ' "
cQuery += "    LEFT JOIN " + RetSqlName("SB1") + " SB1 "
cQuery += "      ON  B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += "      AND B1_COD    = DVC_CODPRO "
cQuery += "      AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "      WHERE DVC_FILIAL = '" + xFilial("DVC") + "' "
cQuery += "        AND DVC_TABFRE = '" + cTabFre + "' "
cQuery += "        AND DVC_TIPTAB = '" + cTipTab + "' "
cQuery += "        AND DVC_CODCLI = '" + M->AAM_CODCLI + "' "
cQuery += "        AND DVC_LOJCLI = '" + M->AAM_LOJA   + "' "
cQuery += "        AND ( DVC_SERVIC = ' ' OR DVC_SERVIC = '" + cServic + "' ) "
cQuery += "        AND DVC.D_E_L_E_T_ = ' ' "
cQuery += " GROUP BY DVC_TABFRE, DVC_TIPTAB, DVC_CODCLI, DVC_LOJCLI, DVC_CDRORI , DVC_CDRDES, DVC_SERVIC, DVC_CODPRO "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAt250Qry, .F., .T.)

While (cAt250Qry)->(!Eof())
	cDesServ := ''
	If !Empty((cAt250Qry)->DVC_SERVIC)
		cDesServ := Tabela( "L4", (cAt250Qry)->DVC_SERVIC )
	EndIf

	Aadd( aAjustes, {  } )

	For nCount := 1 To Len(aCabec1)
		If aCabec1[nCount,2] == "DVC_DESSER"
			Aadd( aAjustes[Len(aAjustes)] , cDesServ )
		ElseIf aCabec1[nCount,3] == "V"
			Aadd( aAjustes[Len(aAjustes)] , &(aCabec1[nCount,4] ) )
		Else
			Aadd( aAjustes[Len(aAjustes)] , &("(cAt250Qry)->" + aCabec1[nCount,2]) )
		EndIf
	Next nCount

	(cAt250Qry)->(DbSkip())
EndDo

(cAt250Qry)->(DbCloseArea())

RestArea( aArea )

Return aAjustes

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AT250VerAj³ Autor ³Eduardo de Souza       ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza os Ajustes do Cliente                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ AT250VerAj()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AT250VerAj(aAjustes,nAt,cTabFre,cTipTab,aCabec1)

Local nCdrOri  := Ascan( aCabec1, {|x| AllTrim(x[2]) == "DVC_CDRORI" })
Local nCdrDes  := Ascan( aCabec1, {|x| AllTrim(x[2]) == "DVC_CDRDES" })
Local nSeqTab  := Ascan( aCabec1, {|x| AllTrim(x[2]) == "DVC_SEQTAB" })
Local nCodPro  := Ascan( aCabec1, {|x| AllTrim(x[2]) == "DVC_CODPRO" })
Local nServic  := Ascan( aCabec1, {|x| AllTrim(x[2]) == "DVC_SERVIC" })

Local cCdrOri  := aAjustes[nAt,nCdrOri]
Local cCdrDes  := aAjustes[nAt,nCdrDes]
Local cSeqTab  := aAjustes[nAt,nSeqTab]
Local cCodPro  := aAjustes[nAt,nCodPro]
Local cServic  := aAjustes[nAt,nServic]
Private cCadastro := STR0065
Private aFolder   := {}

SaveInter()

DVC->( DbSetOrder( 3 ) )
If DVC->(DbSeek(xFilial('DVC')+M->AAM_CODCLI+M->AAM_LOJA+cCdrOri+cCdrDes+cTabFre+cTipTab+cSeqTab+cCodPro+cServic))
	TMSA011Mnt('DVC' ,DVC->(Recno() ), 2 )
	//-- Restaura a tecla F4
	SetKey( VK_F4 , {|| AT250VerAj(aAjustes,nAt,cTabFre,cTipTab) } )
EndIf

RestInter()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSHisTabF³ Autor ³Eduardo de Souza       ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Historico da Tabela de Frete                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ TMSHisTabF()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSHisTabF()

Local oGet
Local oDlg
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aNoFields  := {}
Local aYesFields := {}
Local nPosTabFre := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_TABFRE"})
Local nPosTipTab := Ascan(aHeader,{|x| AllTrim(x[2])=="DUX_TIPTAB"})
Local aButtons   := {}

cTabFre  := aCols[n,nPosTabFre]
cTipTab  := aCols[n,nPosTipTab]

SaveInter()

Private aHeader := {}
Private aCols   := {}
Private aTela[0][0]
Private aGets[0]

//-- Dimensoes padroes
aSize   := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DWP->(DbSetOrder(1))
If DWP->(DbSeek(xFilial("DWP")+cTabFre+cTipTab))

	Aadd(aButtons, {'PARAMETROS',	{||TMSVisHTabF()},STR0067,STR0068 }) // 'Hist. Tabela de Frete', 'Hist.Tab.Frt'

	DEFINE MSDIALOG oDlg TITLE STR0069 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL // 'Historico de Reajuste de Tabela de Frete'

	TMSFillGetDados(2, "DWP", 1, xFilial("DWP") + cTabFre + cTipTab, { || DWP->DWP_FILIAL + DWP->DWP_TABFRE + DWP->DWP_TIPTAB }, { || .T. }, aNoFields, aYesFields)
	oGet := MSGetDados():New(aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4],2,'AllWaysTrue','AllWaysTrue',,.F.,,,,,,,,)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End() },, aButtons )

EndIf

RestInter()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSVisHTbF³ Autor ³Eduardo de Souza       ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Historico da Tabela de Frete                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ TMSVisHTabF()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSVisHTabF()

Local oGet
Local oDlg
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aNoFields  := {}
Local aYesFields := {}
Local aButtons   := {}
Local cNumIde    := aCols[n,GDFieldPos('DWP_NUMIDE')]

SaveInter()

Private aHeader := {}
Private aCols   := {}
Private aTela[0][0]
Private aGets[0]

//-- Dimensoes padroes
aSize   := MsAdvSize()
AAdd( aObjects, { 100, 050, .T., .T. } )
AAdd( aObjects, { 100, 050, .T., .T. } )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DWP->(DbSetOrder(3))
If DWP->(DbSeek(xFilial("DWP")+cNumIde))
	RegToMemory("DWP",.F.)
	DEFINE MSDIALOG oDlg TITLE STR0069 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

	oEnch := MsMGet():New('DWP',DWP->(Recno()),2,,,,,aPosObj[1],,3,,,,,,.T.)

	DWQ->(DbSetOrder(1))
	If DWQ->(DbSeek(xFilial("DWQ")+DWP->DWP_NUMIDE))
		TMSFillGetDados(2, "DWQ", 1, xFilial("DWQ") + cNumIde, { || DWQ->DWQ_FILIAL + DWQ->DWQ_NUMIDE }, { || .T. }, aNoFields, aYesFields)
		oGet := MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4],2,'AllWaysTrue','AllWaysTrue',,.F.,,,,,,,,)
	EndIf

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End() } ) 

EndIf

RestInter()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSHisCli ³ Autor ³Eduardo de Souza       ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Historico de reajuste do cliente                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ TMSHisCli()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSHisCli()

Local oGet
Local oDlg
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aNoFields  := {}
Local aYesFields := {}
Local aButtons   := {}

SaveInter()

Private aHeader := {}
Private aCols   := {}
Private aTela[0][0]
Private aGets[0]

//-- Dimensoes padroes
aSize   := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

DWR->(DbSetOrder(1))
If DWR->(DbSeek(xFilial("DWR")+M->AAM_CODCLI+M->AAM_LOJA))

	Aadd(aButtons, {'PARAMETROS',	{||TMSVisHCli()},STR0070,STR0071 }) // "Hist. Reajuste Cliente", "His.Reaj.Cli"

	DEFINE MSDIALOG oDlg TITLE STR0072 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL // 'Historico de Reajuste de Clientes'

	TMSFillGetDados(2, "DWR", 1, xFilial("DWR") + M->AAM_CODCLI + M->AAM_LOJA, { || DWR->DWR_FILIAL + DWR->DWR_CODCLI + DWR->DWR_LOJCLI }, { || .T. }, aNoFields, aYesFields)
	oGet := MSGetDados():New(aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4],2,'AllWaysTrue','AllWaysTrue',,.F.,,,,,,,,)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End() },, aButtons )

EndIf

RestInter()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSVisHCli³ Autor ³Eduardo de Souza       ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Historico de Reajuste de Clientes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ TMSVisHCli()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TECA250 - Somente se tiver Integracao com o TMS (Transporte)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSVisHCli()

Local oGet
Local oDlg
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aNoFields  := {}
Local aYesFields := {}
Local aButtons   := {}
Local cNumIde    := aCols[n,GDFieldPos('DWR_NUMIDE')]
Local lDWR       := .F.
Local lDWS       := .F.

SaveInter()

Private aHeader := {}
Private aCols   := {}
Private aTela[0][0]
Private aGets[0]

DWR->(DbSetOrder(3))
If DWR->(DbSeek(xFilial("DWR")+cNumIde))
	lDWR := .T.
	DWS->(DbSetOrder(1))
	If DWS->(DbSeek(xFilial("DWS")+DWR->DWR_NUMIDE))
		lDWS := .T.
	EndIf
EndIf

//-- Dimensoes padroes
aSize   := MsAdvSize()
If lDWS
	AAdd( aObjects, { 100, 050, .T., .T. } )
	AAdd( aObjects, { 100, 050, .T., .T. } )
Else
	AAdd( aObjects, { 100, 100, .T., .T. } )
EndIf
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

If lDWR
	RegToMemory("DWR",.F.)

	DEFINE MSDIALOG oDlg TITLE STR0072 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

	oEnch := MsMGet():New('DWR',DWR->(Recno()),2,,,,,aPosObj[1],,3,,,,,,.T.)
	If lDWS
		TMSFillGetDados(2, "DWS", 1, xFilial("DWS") + cNumIde, { || DWS->DWS_FILIAL + DWS->DWS_NUMIDE }, { || .T. }, aNoFields, aYesFields)
		oGet := MSGetDados():New(aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4],2,'AllWaysTrue','AllWaysTrue',,.F.,,,,,,,,)
	EndIf

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() },{|| oDlg:End() } )

EndIf

RestInter()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Teca250bLi³ Autor ³Wellington A Santos    ³ Data ³06.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna os campos a serem exibidos na tela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nExpN1 - Posicao do Array na chamada da funcao              ³±±
±±³          ³aExpA2 - Array com os campos do ListBox                     ³±±
±±³          ³aExpA3 - Array com o cabecalho a ser exibido                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tm500BLin                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Teca250bLi(nAt,aList)

Local abLine  := {}
Local nCont   := 0

If nAt > Len(aList)
	Return abLine
EndIf

For nCont := 1 To Len(aList[nAT])
	Aadd( abLine, aList[nAT,nCont])
Next nCont

Return abLine
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AT250Gat  ³ Autor ³Fernando Ribeiro       ³ Data ³ 04.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Retornar a Descricao do Grupo de Regioes       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AT250Gat(cCodigo)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodigo = Codigo do Grupo de Regioes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AT250Gat(cCodigo)

Local cDescri	:= ""
cDescri := Posicione("DUY", 1, xFilial("DUY") + cCodigo, "DUY_DESCRI")

Return cDescri



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AT250Pesq ³ Autor ³Fernando Ribeiro       ³ Data ³ 04.07.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para pesquisa do Ajuste de Frete                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AT250Pesq(aCabec,aAjustes,nPosicao)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCabec = Array contendo o cabecalho da TWBrowse            ³±±
±±³          ³ aAjustes = Array contendo os conteudo da TWBrowse          ³±±
±±³          ³ nPosicao = Posicao atual da TWBrowse                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AT250Pesq(aCabec, aAjustes, nPosicao)

Local oDlg		:= Nil
Local cGetCORI	:= Space(TamSX3("DVC_CDRORI")[1])
Local oGetCORI	:= Nil
Local cGetDORI	:= Space(TamSX3("DVC_REGORI")[1])
Local oGetDORI	:= Nil
Local cGetCDES	:= Space(TamSX3("DVC_CDRDES")[1])
Local oGetCDES	:= Nil
Local cGetDDES	:= Space(TamSX3("DVC_REGDES")[1])
Local oGetDDES	:= Nil
Local nOpca		:= 0
Local nPosVet  	:= nPosicao

DEFINE MSDIALOG oDlg FROM 5, 5 TO 14, 50 TITLE STR0065

@ 0.4,1.2 Say aCabec[1] Size 120,20 COLOR CLR_BLACK OF oDlg 
@ 1.1,1.2 MsGet oGetCORI Var cGetCORI F3 "DUY" Valid(cGetDORI := AT250Gat(cGetCOri)) Size 40,10 COLOR CLR_BLACK Picture "@!" OF oDlg

@ 0.4,7.8 Say aCabec[2] Size 120,20 COLOR CLR_BLACK OF oDlg
@ 1.1,7.8 MsGet oGetDORI Var cGetDORI Size 115,10 COLOR CLR_BLACK Picture "@!" OF oDlg When .F.

@ 2.2,1.2 Say aCabec[3] Size 120,20 COLOR CLR_BLACK OF oDlg 
@ 2.9,1.2 MsGet oGetCDES Var cGetCDES F3 "DUY" Valid(cGetDDes := AT250Gat(cGetCDes)) Size 40,10 COLOR CLR_BLACK Picture "@!" OF oDlg 

@ 2.2,7.8 Say aCabec[4] Size 120,20 COLOR CLR_BLACK OF oDlg
@ 2.9,7.8 MsGet oGetDDES Var cGetDDES Size 115,10 COLOR CLR_BLACK Picture "@!" OF oDlg When .F.

DEFINE SBUTTON FROM 054,122	TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 054,149.1 TYPE 2 ACTION (oDlg  :End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	nPosVet := aScan(aAjustes, { |x| x[1] == cGetCORI .AND. x[3] == cGetCDES } )
	If (nPosVet == 0)
		Help(" ",1,"PESQ01")
		nPosVet := nPosicao
	EndIf
EndIf
lRefresh := .T.

Return nPosVet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AT250Vlr  ºAutor  ³Vendas Clientes     º Data ³  04/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca o valor vigente no contrato de um produto para um	  º±±
±±º          ³determinado cliente                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cCliente  - Codigo do cliente                               º±±
±±º          ³cLoja     - Loja do cliente                                 º±±
±±º          ³cProduto  - Cod. do produto                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³nValor: Valor do item/produto no contrato (AAN_VLRUNI)      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CRM                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AT250Vlr(cCliente, cLoja, cProduto)

Local aArea		:= GetArea()		//Guarda a area atual
Local nValor	:= 0				//Valor do produto no contrato (retorno da funcao)
Local cAlias	:= ""				//Alias da query
Local cQuery	:= ""				//Expressao da query a executar

#IFNDEF TOP
	Local cIndTmp					//Arquivo de trabalho temporario
	Local nIndex					//Indice do arquivo
#ENDIF

#IFDEF TOP
	If TcSrvType() <> "AS/400"
		cAlias := GetNextAlias()

		cQuery := ""
		cQuery += "SELECT AAM_CODCLI, AAM_LOJA, AAN_CODPRO, AAN_VLRUNI "
		cQuery += "FROM " + RetSqlName("AAM") + " AAM," + RetSqlName("AAN") + " AAN "
		cQuery += "WHERE "
		cQuery += "AAM_FILIAL='"  + xFilial( "AAM" ) + "' AND "
		cQuery += "AAM_CODCLI='" + cCliente + "' AND "
		cQuery += "AAM_LOJA='" + cLoja + "' AND "
		cQuery += "AAM_STATUS='1' AND "	//Ativo
		cQuery += "AAM_INIVIG<='"+DToS( dDataBase )+"' AND "
		cQuery += "(AAM_FIMVIG>='"+DToS( dDataBase )+"' OR AAM_FIMVIG=' ') AND "
		cQuery += "AAM.D_E_L_E_T_=' ' AND "
		cQuery += "AAN_FILIAL='"  + xFilial( "AAN" ) + "' AND "
		cQuery += "AAN_CONTRT = AAM_CONTRT AND "
		cQuery += "AAN_CODPRO='" + cProduto + "' AND "
		cQuery += "AAN_INICOB<='"+DToS( dDataBase )+"' AND "
		cQuery += "AAN_FIMCOB>='"+DToS( dDataBase )+"' AND "
		cQuery += "AAN.D_E_L_E_T_=' '"

		cQuery := ChangeQuery( cQuery )
		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAlias, .F., .T. )
		DbSelectArea(cAlias)

		If !(cAlias)->(Eof())
			nValor := (cAlias)->AAN_VLRUNI
		EndIf
	Else
#ENDIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Indice Temporario                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAlias := "AAM"

		cIndTmp:=CriaTrab(NIL,.F.)
		cQuery:='AAM_FILIAL=="'+xFilial("AAM")+'".AND.'
		cQuery+='AAM_CODCLI="'+cCliente+'".AND.'
		cQuery+='AAM_LOJA="'+cLoja+'".AND.'
		cQuery+='AAM_STATUS="1" .AND.'
		cQuery+='DTOS(AAM_INIVIG)<="'+DToS( dDataBase )+'".AND.'
		cQuery+='DTOS(AAM_FIMVIG)>="'+DToS( dDataBase )+'"'	

		IndRegua(cAlias,cIndTmp,AAM->(IndexKey()),,cQuery,STR0020) //"Selecionando Registros ..."
		nIndex:=RetIndex("AAM")
		DbSelectArea("AAM")
		DbSetIndex(cIndTmp+OrdBagExt())
		DbSetOrder(nIndex+1)
		DbGotop()

		While !AAM->(Eof())
			DbSelectArea("AAN")
			DbSetOrder(1)
			DbSeek(xFilial("AAN")+AAM->AAM_CONTRT)
			While !AAN->(Eof()) .AND. AAN->AAN_FILIAL+AAN->AAN_CONTRT == xFilial("AAN")+AAM->AAM_CONTRT 
				If (AAN->AAN_CODPRO == cProduto) .AND. ;
					(dDataBase >= AAN->AAN_INICOB .AND. IIf( AAM->AAM_TPCONT=="1", .T., dDataBase <= AAN->AAN_FIMCOB ))
					nValor := AAN->AAN_VLRUNI
				EndIf
				AAN->(dbSkip())
			End

			AAM->(DbSkip())
		End

#IFDEF TOP
	EndIf
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	If TcSrvType() <> "AS/400"
		If	Select(cAlias) > 0
			DbSelectArea(cAlias)
			DbCloseArea()
		EndIf
	Else
#ENDIF
		If	File(cIndTmp + OrdBagExt())
			DbSelectArea("AAM")
			Set Filter To
			Ferase(cIndTmp + OrdBagExt())
		EndIf
#IFDEF TOP
	EndIf
#ENDIF

RestArea(aArea)
Return nValor

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AT250Doc  ³ Autor ³Katia                  ³ Data ³ 24.09.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para verificar se existe CTRC utilizando o Servico  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AT250Doc()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AT250Doc(cServic)

Local cAliasTop:= ''
Local lRet     := .T.
Local aAreaAnt := GetArea()

cAliasTop :=GetNextAlias()
cQuery := " SELECT 1 FROM " + RetSqlName("DT6") + " DT6 "
cQuery += " WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += " AND DT6_NCONTR = '"   + M->AAM_CONTRT  + "' "
If !Empty(cServic)
	cQuery += " AND DT6_SERVIC = '" + cServic + "' "
EndIf
If !Empty(M->AAM_FILIAL)
	cQuery += " AND DT6_FILDOC = '" + M->AAM_FILIAL + "' "
EndIf
cQuery += " AND DT6_CLIDEV = '" + M->AAM_CODCLI + "' "
cQuery += " AND DT6_LOJDEV = '" + M->AAM_LOJA + "' "
cQuery += " AND D_E_L_E_T_   = ' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTop,.F.,.T.)
If !(cAliasTop)->(EOF())
	lRet:= .F.
EndIf
(cAliasTop)->( DbCloseArea() )

RestArea(aAreaAnt)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AT250Vig  ³ Autor ³Raspa                  ³ Data ³ 20.Abr.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste a data de vigencia informada X Contratos existen_ ³±±
±±³          ³ tes p/ o cliente                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AT250Vig(cContrat)
Local lRet       := .T.
Local cQuery     := ''
Local cAliasQry  := ''

Default cContrat := ''

cQuery := "SELECT AAM.AAM_CONTRT "
cQuery += "FROM " + RetSQLTab('AAM')
cQuery += "WHERE AAM.AAM_FILIAL = '" + xFilial('AAM') + "' AND "
cQuery += "      AAM.AAM_CODCLI = '" + M->AAM_CODCLI + "' AND "

If  M->AAM_ABRANG == "2" //--Abrangencia: 2=Cliente
	cQuery += "      AAM.AAM_ABRANG   = '" + M->AAM_ABRANG + "' AND "	
EndIf

If M->AAM_ABRANG == "1" //--Abrangencia: 1=Cliente/Loja
	cQuery += "      AAM.AAM_LOJA   = '" + M->AAM_LOJA + "' AND "
EndIf

cQuery += "      AAM.AAM_TIPFRE =  '" + M->AAM_TIPFRE + "' AND "
cQuery += "      AAM.AAM_CONTRT <> '" + M->AAM_CONTRT + "' AND "
cQuery += "      AAM.AAM_STATUS IN ('" + StrZero(1, Len(AAM->AAM_STATUS)) + "','" + StrZero(2, Len(AAM->AAM_STATUS)) + "') AND " //--Status: 1=Ativo | 2=Suspenso

//--Tipo Contrato:
//--1=Vitalicio | 2=Tempo Determ.
If M->AAM_TPCONT == "1"
	//--Novo cadastro: Contrato Vitalicio
	//--Verifica se existe algum contato vitalicio cujo inicio da vigiencia
	//--eh inferior a data de inicio informada ou se existe algum contrato
	//--cuja vigencia eh posterior a data de inicio informada.
	cQuery += "      ( (AAM.AAM_INIVIG <= '" + DtoS(M->AAM_INIVIG) + "' AND AAM.AAM_FIMVIG = ' ') OR "
	cQuery += "        (AAM.AAM_INIVIG >= '" + DtoS(M->AAM_INIVIG) + "') ) AND

ElseIf M->AAM_TPCONT == "2" 
	//--Novo cadastro: Contrato p/ tempo determinado
	//-- 1o) Verifica se a data de inicio informada nao coincide com a data
	//--     de inicio/fim de outro contrato; 
	//-- 2o) Verifica se a data de termino informada nao coincide com a data
	//--     de inicio fim de outro contrato;
	//-- 3o) Verifica se existe algum contrato vitalicio a partir da data de
	//--     inicio informada
	cQuery += "      ( ('" + DtoS(M->AAM_INIVIG) + "' BETWEEN AAM.AAM_INIVIG AND AAM.AAM_FIMVIG) OR
	cQuery += "        ('" + DtoS(M->AAM_FIMVIG) + "' BETWEEN AAM.AAM_INIVIG AND AAM.AAM_FIMVIG) OR
	cQuery += "        (AAM.AAM_INIVIG BETWEEN '" + DtoS(M->AAM_INIVIG) + "' AND '" + DtoS(M->AAM_FIMVIG) + "') OR "
	cQuery += "        (AAM.AAM_FIMVIG BETWEEN '" + DtoS(M->AAM_INIVIG) + "' AND '" + DtoS(M->AAM_FIMVIG) + "') OR "
	cQuery += "        ('" + DtoS(M->AAM_INIVIG) + "' >= AAM.AAM_INIVIG AND AAM.AAM_FIMVIG = ' ' ) ) AND "

EndIf
cQuery += "      AAM.D_E_L_E_T_ = ' '"

//--Processamento da Query:
cQuery    := ChangeQuery(cQuery)
cAliasQry := GetNextAlias()
DbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T. )


	
	cContrat := (cAliasQry)->AAM_CONTRT 
	lRet := IIF (!Empty(cContrat), .T., .F.)

	(cAliasQry)->(DbCloseArea())

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³At250AtCrt³ Autor ³ Vendas CRM            ³ Data ³16/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Não permite ativacao do contrato cancelado.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := At200AtCtr()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Validacao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TECA200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function At250AtCrt()

Local cConteudo	:= &(ReadVar())  	// Variavel corrente que esta sendo editada.
Local lRet	:= .T.					// Retorno da validacao. 
 
If ( AAM->(FieldPos('AAM_STATUS')) > 0 )
	
	If Altera
		 
		Do Case 
		
			Case ( AAM->AAM_STATUS == '4' .AND. cConteudo == '1' )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³	 Problema: Não será possível ativar um contrato cancelado. ³	
				//³	 Solucao: Inclua um novo contrato.                    	   ³	
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help("",1,"CONTRCAN")
				lRet := .F.
			
				Case ( AAM->AAM_STATUS == '4' .AND. cConteudo <> '4' )
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³	 Problema: Não será possível alterar o status de um contrato cancelado. ³	
				//³	 Solucao: Inclua um novo contrato.									    ³	
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help("",1,"STSCONTR") 	
				lRet := .F.	         
			
		EndCase	
																				  
	EndIf
	
EndIf		 

Return ( lRet )



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MyTeca250 ³ Autor ³ Sergio Silveira       ³ Data ³26/05/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de teste da rotina automatica do programa TECA250     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo efetuar testes na rotina de    ³±±
±±³          ³contratos prestacao servicos                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MyTeca250()

Local aCabec    := {}
Local aItens    := {}
Local aItem     := {}

Local cContrato := ""

Local lOk       := .T.

PRIVATE lMsErroAuto := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Abertura do ambiente                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ConOut(Repl("-",80))
ConOut(PadC("Teste de Inclusao de 1 contrato de parceria com 1 item",80))
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "TEC" // TABLES "AB1","AB2","SA1","AA3","AAG"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verificacao do ambiente para teste                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SA1->( DbSetOrder(1) ) 
If !SA1->(DbSeek(xFilial("SA1")+"00000101"))
	lOk := .F.
	ConOut("Cadastrar cliente: 00000101")
EndIf

SB1->( DbSetOrder(1) ) 
If !SB1->(DbSeek(xFilial("SB1")+Padr( "PA1",15 ))) 
	lOk := .F.
	ConOut("Cadastrar produto: " + Padr( "PA1",15 ) )
EndIf

If !SB1->(DbSeek(xFilial("SB1")+Padr( "PA2",15 )))  
	lOk := .F.
	ConOut("Cadastrar produto: " + Padr( "PA2",15 ) )  
EndIf

SE4->( DbSetOrder(1) ) 

If !SE4->(DbSeek(xFilial("SE4")+"1") ) 
	lOk := .F.
	ConOut("Cadastrar condicao de pagto : 1" )
EndIf


If lOk

	ConOut("Inicio inclusao : "+Time())

	cContrato := GetSXENum("AAM","AAM_CONTRT")
	RollBackSx8()
	
	aCabec := {}
	aItens := {}
	
	aAdd(aCabec,{"AAM_CONTRT" ,cContrato    ,Nil})
	aAdd(aCabec,{"AAM_CODCLI" ,"000001"     ,Nil})
	aAdd(aCabec,{"AAM_LOJA"   ,"01"         ,Nil})
	aAdd(aCabec,{"AAM_TPCONT" ,"2"          ,Nil})
	aAdd(aCabec,{"AAM_CLASSI" ,"001"        ,Nil})	      
	aAdd(aCabec,{"AAM_ABRANG" ,"2"          ,Nil})	
	aAdd(aCabec,{"AAM_STATUS" ,"1"          ,Nil})		
	aAdd(aCabec,{"AAM_INIVIG" ,dDataBase    ,Nil})
	aAdd(aCabec,{"AAM_FIMVIG" ,dDataBase+100,Nil})
	aAdd(aCabec,{"AAM_CPAGPV" ,"1"          ,Nil})		
	
	aItem := {}
	AAdd(aItem,{"LINPOS","AAN_ITEM",StrZero(1,2)})
	AAdd(aItem,{"AAN_ITEM",StrZero(1,2),NIL })		
	aAdd(aItem,{"AAN_CODPRO"  , Padr( "PA1",15 ),NIL } )
	aAdd(aItem,{"AAN_QUANT"   , 1 ,NIL }  )		
	aAdd(aItem,{"AAN_VLRUNI"  , 10,NIL } )				
	aAdd(aItem,{"AAN_CONPAG"  ,"1",NIL } )				
	aAdd(aItem,{"AAN_INICOB"  ,dDataBase    , NIL } )
	aAdd(aItem,{"AAN_FIMCOB"  ,dDataBase+100, NIL } )
	aAdd(aItem,{"AAN_CODIND"  ,Space(Len(AAN->AAN_CODIND) ) , NIL } )
	aAdd(aItem,{"AAN_PERREA"  ,0 , NIL } )
	
	aAdd(aItens,aItem)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Teste de Inclusao                                            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TECA250(NIL,aCabec,aItens,NIL,NIL,3)
	If !lMsErroAuto
		ConOut("Incluido com sucesso! " + cContrato )	
	Else
		ConOut("Erro na inclusao!")
	EndIf

	ConOut("Fim inclusao : "+Time())                    
	
	
EndIf
RESET ENVIRONMENT
Return(.T.)
