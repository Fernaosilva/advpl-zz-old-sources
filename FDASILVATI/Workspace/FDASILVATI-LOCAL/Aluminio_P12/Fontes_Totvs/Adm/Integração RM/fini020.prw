#Include "Protheus.ch"
#Include "FINI020.ch"
#DEFINE nAgrAlu  1
#DEFINE nAgrBol  2
#DEFINE nAgrPrd  3
#DEFINE nAgrOnly 4
#DEFINE nAgrNot  5

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINI020   บAutor  ณAlberto Deviciente  บ Data ณ 30/Out/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de integracao entre o Protheus e RM Classis,         บฑฑ
ฑฑบ          ณcom geracao de notas fiscais a partir dos titulos da SE1.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFinanceiro - NF-e Educacional com Integracao RM             บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADOR ณ DATA    ณ FNC  ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ             ณ         ณ      ณ                                        ณฑฑ
ฑฑณ             ณ         ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FINI020()
Local lContinue		:= .T.
Local aCores 		:= {{	"FRJ_STATUS == '1'"		, 	"BR_VERDE"		},;	   		// Itens ainda nao faturados
						{ 	"FRJ_STATUS == '2' "	,	"BR_AMARELO" 	},; 		// Itens Faturados Parcialmente
						{ 	"FRJ_STATUS == '4' "	,	"BR_VERMELHO" 	},; 		// Itens Faturados Integralmente
						{ 	"FRJ_STATUS == '3' "	, 	"BR_VERMELHO" 	}} 			// Nota fiscal gerada (Fatura Global)
										
Private cCadastro	:= STR0001 //"NF-e Educacional"
Private aRotina		:= {}
Private oAzul  		:= LoadBitmap( GetResources(), "BR_AZUL" )                                           
Private oVerde  	:= LoadBitmap( GetResources(), "BR_VERDE" )
Private oAmarelo	:= LoadBitmap( GetResources(), "BR_AMARELO" )                                                                                                                                                                                                                                                                                                                                                                                                                              
Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Private oNoMarked  	:= LoadBitmap( GetResources(), 'LBNO' )
Private oMarked	  	:= LoadBitmap( GetResources(), 'LBOK' )
Private cCond		:= GetNewPar("MV_ACFISCP", "")	   				// Condicao de pagamento   
Private cMV_ACFISCL := GetNewPar("MV_ACFISCL","")	    			// Cliente padrao para geracao de NF Global (Mexico)
Private lMsErroAuto := .F.
Private lAluno      := .F.
Private cRetRaAlu 	:= ""
Private cRetNomAlu	:= ""
Private cRAAlu		:= Space(TamSx3("E1_NUMRA")[1])
Private ddt1NFE		:= ctod( space(8) )
Private ddt2NFE		:= ctod( space(8) )
Private aPrefixos   := {}
Private cNumPro 	:= ""
Private lGlobal		:= .F.
Private oDlgCon		:= Nil
Private oDlgFil		:= Nil            
Private oDlgGeNf	:= Nil
Private oDlgNf		:= Nil
Private nConfIt	 
Private aCols		:= {}
Private aHeader		:= {}	
Private aCmpBrw		:= {}
Private cMarca  	:= GetMark()
Private cArqTRB		:= ""
Private cIndTRB1	:= ""
Private oClientes	:= Nil

dbSelectArea("FRJ") 	//Header NF-e Educacional
dbSelectArea("FRK") 	//Itens NF-e Educacional
dbSelectArea("FRL") 	//Filtros NF-e Educacional
dbSelectArea("SF2") 	//Cabe็alho das NF de Saํda
dbSelectArea("SD2") 	//Itens de Venda da NF
dbSelectArea("SF4") 	//Tipos de Entrada e Saida
dbSelectArea("SB1") 	//Descri็ใo Generica do Produto

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se esta utilizando a integracao Protheus x Classisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRotina	:= MenuDef()
if lContinue .and. !GetNewPar("MV_RMCLASS", .F.) 	//Verifica se Integracao Protheus X RM Classis Net (RM Sistemas) estah ativa
	MsgStop(STR0002) 								//"Esta rotina pode ser utilizada somente se a integra็ใo entre os sistemas Microsiga Protheus x TOTVS Educacional estiver ativa."
	lContinue := .F.
elseif lContinue .and. !TCCanOpen("INT_ALUNO") 		//Verifica se a tabela INT_ALUNO existe na base.
   	MsgStop(STR0003) 								//"A tabela INT_ALUNO nใo foi encontrada na base de dados do Protheus."
	lContinue := .F.
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se esta em um pais nao-homologado para usoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lContinue .and. !(cPaisLoc $ "BRA;MEX")
	Aviso(STR0151,STR0152,{STR0153}) 				//Esta rotina nใo esta homologada para uso nesta localiza็ใo. Por favor, entre em contato com o suporte TOTVS
	lContinue := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui o campo "Produto". Se nao possui entao bloqueiaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lContinue .and. !ClsVersion("TIT_PRODUTO")
	Aviso(STR0074,STR0169,{STR0153})
	lContinue := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui ao menos 1 condicao de pagamento "A VISTA"ณ
//ณSe nao possuir, entao cria                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lContinue
	Fi020CPag()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a Browseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lContinue
	mBrowse( 6, 1, 22, 75, "FRJ",,,,,2,aCores)
EndIf

Return
             
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRJ020Man บAutor  ณAlberto Deviciente  บ Data ณ 30/Out/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de manutencao para gerar as simulacoes.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FRJ020Man( cAlias, nReg, nOpc )
Local lRet			:= .F.
Local aDefPrefs		:= FI020Prfx()
Local cQuery
Local lTdPrefixos	:= .F.   
Local lTdGrupos		:= .F.
Local lTdUnidades	:= .F.
Local i  
Private oListPref,oBoxAgrup,oItenAgrup,oSayDtIni,oGetDtIni,oSayDtFin,oGetDtFin,oBoxOpc,oItenOpc,oChkBolsa,oBoxPref,oBtCancel,oBtProsseguir,oItenFil,oBoxFil,oSayAluno,oAlunos,oGetAluno,oBtAdd,oBtRemov,oSayLote,oSayLotee,oSayProc,oGetProc,oChkTitBx

Private cLoteNFE	:= if( nOpc == 3, Space(TamSx3("FRJ_LOTE")[1]), FRJ->FRJ_LOTE )
Private lBaixado	:= .F.
Private lBolsas		:= .F.
Private nSaveSX8	:= GetSX8Len()
Private nTipdata
Private nTpValor	:= 1
Private nAgrupar


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta as variaveis auxiliaresณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cNumPro	:= if(nOpc == 3, CriaVar("FRJ_NUMPRO"),FRJ->FRJ_NUMPRO)
ddt1NFE := ctod( space(8) )
ddt2NFE := ctod( space(8) )
cRAAlu  := Space(TamSx3("E1_NUMRA")[1])

//busca os filtros do processo
FRL->( dbSetOrder(1) )
if nOpc <> 3 //3=Geracao de Simulacao
	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"AG" ) )
	   	nAgrupar := Val(FRL->FRL_CONTEU)
	endif
	
	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"DT" ) )
	   	nTipData := Val(FRL->FRL_CONTEU)
	endif

	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"D1" ) )
		ddt1NFE := stod( FRL->FRL_CONTEU )
	endif

	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"D2" ) )
		ddt2NFE := stod( FRL->FRL_CONTEU )
	endif

	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"TV" ) )
		nTpValor := val( FRL->FRL_CONTEU )
	endif

	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"BA" ) )
		lBaixado := &(FRL->FRL_CONTEU)	 
	Endif

	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"BO" ) )
		lBolsas := &(FRL->FRL_CONTEU)
	endif    
	
	if FRL->( dbSeek( xFilial("FRL")+cNumPro+"LO" ) )
		cLoteNFE := FRL->FRL_CONTEU	 
	Endif
endif

// Ponto de Entrada para adicionar Prefixos Customizados pelo Cliente
If ExistBlock( "FI020Pfx" )
	aDefPrefs := ExecBlock( "FI020Pfx", .f., .f., {aDefPrefs} )
Endif

aPrefixos := {}
// Alimenta a aPrefixos com os prefixos disponiveis
// para integracao, somente estes prefixos serao validos
aEval( aDefPrefs, {|x| aAdd( aPrefixos, {nOpc == 3 .or. FRL->( dbSeek( xFilial("FRL")+cNumPro+"PR"+x ) ), x} ) } )

// Seta uma area de trabalho qualquer
dbSelectArea("FRJ")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a dialog principal (formulario)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgFil := MSDIALOG():Create()
oDlgFil:cName 		:= "oDlgFil"
oDlgFil:cCaption 	:= STR0001 + " - " +  Iif(lGlobal,STR0154,STR0004) + " - " + STR0005 + cNumPro //"NF-e Educacional" + " - " +"Simulaci๓n Generar "+" Processo N.บ "
oDlgFil:nLeft 		:= 0
oDlgFil:nTop 		:= 0
oDlgFil:nWidth 		:= 880
oDlgFil:nHeight 	:= 550
oDlgFil:lShowHint 	:= .F.
oDlgFil:lCentered 	:= .T.
oDlgFil:bInit 		:= {|| EnchoiceBar(oDlgFil, {||( lRet := F020BOk(nOpc) )} , {||( oDlgFil:End(), lRet := .F. )},, Fi020ButEn() ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Processo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayProc:= TSAY():Create(oDlgFil)
oSayProc:cName 		:= "oSayProc"
oSayProc:cCaption 	:= STR0006 //"Processo:"
oSayProc:nLeft 		:= 10
oSayProc:nTop 		:= 30
oSayProc:nWidth 	:= 50
oSayProc:nHeight 	:= 16
oSayProc:lShowHint 	:= .F.
oSayProc:lReadOnly 	:= .F.
oSayProc:Align 		:= 0
oSayProc:lWordWrap 	:= .F.
oSayProc:lTransparent := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Get "Processo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetProc:= TGET():Create(oDlgFil)
oGetProc:cName 		:= "oGetProc"
oGetProc:nLeft 		:= 65
oGetProc:nTop 		:= 31
oGetProc:nWidth 	:= 80
oGetProc:nHeight 	:= 20
oGetProc:lShowHint 	:= .F.
oGetProc:Align 		:= 0
oGetProc:cVariable 	:= "cNumPro"
oGetProc:bSetGet 	:= {|u| If(PCount()>0,cNumPro:=u,cNumPro) }
oGetProc:lPassword 	:= .F.
oGetProc:Picture	:= "@!"
oGetProc:lHasButton := .F.
oGetProc:bWhen		:= { || .F. } 
oGetProc:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Lote"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayLote:= TSAY():Create(oDlgFil)
oSayLote:cName 		:= "oSayLote"
oSayLote:cCaption 	:= "Lote:"
oSayLote:nLeft 		:= 300
oSayLote:nTop 		:= 30
oSayLote:nWidth 	:= 35
oSayLote:nHeight 	:= 16
oSayLote:lShowHint 	:= .F.
oSayLote:lReadOnly 	:= .F.
oSayLote:Align 		:= 0
oSayLote:lWordWrap	:= .F.
oSayLote:lTransparent := .F.
oSayLote:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Lote"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cLoteNFE := iif(lGlobal,STR0150,cLoteNFE)
oGetLote:= TGET():Create(oDlgFil)
oGetLote:cName 		:= "oGetLote"
oGetLote:nLeft 		:= 335
oGetLote:nTop 		:= 31
oGetLote:nWidth 	:= 200
oGetLote:nHeight 	:= 20
oGetLote:lShowHint 	:= .F.
oGetLote:Align 		:= 0
oGetLote:cVariable 	:= "cLoteNFE"
oGetLote:bSetGet 	:= {|u| If(PCount()>0,cLoteNFE:=u,cLoteNFE) }
oGetLote:lPassword 	:= .F.
oGetLote:Picture 	:= "@!" 
oGetLote:lHasButton	:= .F.
oGetLote:bWhen		:={ || If(lGlobal,.F.,If(nOpc==3,.T.,.F.)) } 
oGetLote:lVisibleControl := .T.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Definicoes"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxDef:= TGROUP():Create(oDlgFil)
oBoxDef:cName 			:= "oBoxDef"
oBoxDef:cCaption 		:= STR0007 //"Defini็๕es"
oBoxDef:nLeft 			:= 8
oBoxDef:nTop 			:= 63
oBoxDef:nWidth 			:= 842
oBoxDef:nHeight 		:= 420
oBoxDef:lShowHint 		:= .F.
oBoxDef:lReadOnly 		:= .F.
oBoxDef:Align 			:= 0
oBoxDef:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Relacao Itens"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxAgrup:= TGROUP():Create(oDlgFil)
oBoxAgrup:cName 	:= "oBoxAgrup"
oBoxAgrup:cCaption 	:= STR0008 //"Relac. Itens:"
oBoxAgrup:nLeft 	:= oBoxDef:nLeft + 10
oBoxAgrup:nTop 		:= oBoxDef:nTop + 20 
oBoxAgrup:nWidth 	:= 140
oBoxAgrup:nHeight 	:= 135
oBoxAgrup:lShowHint	:= .F.
oBoxAgrup:lReadOnly := .F.
oBoxAgrup:Align 	:= 0
oBoxAgrup:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Conf. Itens"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxIteN:= TGROUP():Create(oDlgFil)
oBoxIteN:cName 	  		:= "IteN"
oBoxIteN:cCaption 		:= STR0176 //"Conf. Itens
oBoxIteN:nLeft 	   		:= 185
oBoxIteN:nTop 	   		:= oBoxDef:nTop + 20
oBoxIteN:nWidth 		:= 140
oBoxIteN:nHeight   		:= 135
oBoxIteN:lShowHint 		:= .F.
oBoxIteN:lReadOnly 		:= .F.
oBoxIteN:Align	 		:= 0
oBoxIteN:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Filtrar por Data"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxFil:= TGROUP():Create(oDlgFil)
oBoxFil:cName 		:= "oBoxFil"
oBoxFil:cCaption 	:= STR0012 //"Filtrar por data:"
oBoxFil:nLeft 		:= 355
oBoxFil:nTop 		:= oBoxDef:nTop + 20
oBoxFil:nWidth 		:= 140
oBoxFil:nHeight 	:= 135
oBoxFil:lShowHint 	:= .F.
oBoxFil:lReadOnly 	:= .F.
oBoxFil:Align	 	:= 0
oBoxFil:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Considerar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxOpc:= TGROUP():Create(oDlgFil)
oBoxOpc:cName 		:= "oBoxOpc"
oBoxOpc:cCaption 	:= STR0017 //"Considerar:"
oBoxOpc:nLeft 		:= 530
oBoxOpc:nTop 		:= oBoxDef:nTop + 20
oBoxOpc:nWidth 		:= 140
oBoxOpc:nHeight 	:= 135
oBoxOpc:lShowHint	:= .F.
oBoxOpc:lReadOnly 	:= .F.
oBoxOpc:Align 		:= 0
oBoxOpc:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Prefixos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxPref:= TGROUP():Create(oDlgFil)
oBoxPref:cName 		:= "oBoxPref"
oBoxPref:cCaption 	:= STR0022 //Prefixos:
oBoxPref:nLeft 		:= 700
oBoxPref:nTop 		:= oBoxDef:nTop + 20
oBoxPref:nWidth 	:= 140
oBoxPref:nHeight 	:= 135
oBoxPref:lShowHint 	:= .F.
oBoxPref:lReadOnly 	:= .F.
oBoxPref:Align 		:= 0
oBoxPref:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os Itens do Agrupamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nAgrupar := Iif(nOpc == 3,5,nAgrupar)		
oItenAgrup:= TRADMENU():Create(oDlgFil)
oItenAgrup:cName 	:= "oItenAgrup"
oItenAgrup:nLeft 	:= oBoxAgrup:nLeft+7
oItenAgrup:nTop 	:= oBoxAgrup:nTop+15
oItenAgrup:nWidth 	:= 110
oItenAgrup:nHeight 	:= 80
oItenAgrup:lShowHint:= .F.
oItenAgrup:Align 	:= 0
oItenAgrup:cVariable:= "nAgrupar"
oItenAgrup:bSetGet 	:= {|u| If(PCount()>0,nAgrupar:=u,nAgrupar) }
oItenAgrup:aItems 	:= {STR0009,STR0010,STR0128,STR0129,STR0011} //{"Por Aluno", "Por Num de Boleto", "Por Aluno", "Unico Item", "Sem Agrupamento" } 
oItenAgrup:nOption 	:= nAgrupar
oItenAgrup:bWhen	:={ ||If(nOpc==3,.T.,.F.) }
oItenAgrup:lVisibleControl := .T. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os Itens da opcao "Conf. Itens" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nConfIt := Iif(nOpc == 3,2,nConfIt)
oItenParam:= TRADMENU():Create(oDlgFil)
oItenParam:cName 	:= "oItenAgrup"
oItenParam:nLeft 	:= oBoxIteN:nLeft+7
oItenParam:nTop 	:= oBoxIteN:nTop+15
oItenParam:nWidth 	:= 118
oItenParam:nHeight 	:= 80
oItenParam:lShowHint:= .F.
oItenParam:Align 	:= 0
oItenParam:cVariable:= "nConfIt"
oItenParam:bSetGet 	:= {|u| If(PCount()>0,nConfIt:=u,nConfIt) }
oItenParam:aItems 	:= {STR0174,STR0175}
oItenParam:nOption 	:= nConfIt
oItenParam:bWhen	:={ ||If(nOpc==3,.T.,.F.) }
oItenParam:lVisibleControl := .T.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o checkBox "Titulos Baixados"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lGlobal
	lBaixado := iif(cPaisLoc=="MEX",.F.,lBaixado)
	oChkTitBx:= TCHECKBOX():Create(oDlgFil)
	oChkTitBx:cName 	:= "oChkTitBx"
	oChkTitBx:cCaption 	:= STR0020 //"Tํtulos Baixados"
	oChkTitBx:nLeft 	:= oBoxOpc:nLeft+5
	oChkTitBx:nTop 		:= oBoxOpc:nTop+80
	oChkTitBx:nWidth 	:= 110
	oChkTitBx:nHeight 	:= 16
	oChkTitBx:lShowHint := .F.
	oChkTitBx:Align 	:= 0
	oChkTitBx:cVariable := "lBaixado"
	oChkTitBx:bSetGet 	:= {|u| If(PCount()>0,lBaixado:=u,lBaixado) }
	oChkTitBx:bWhen 	:={ || If(nOpc==3,.T.,.F.)}
	oChkTitBx:lVisibleControl := .T.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os itens do "Filtro de Datas"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTipdata := Iif(nOpc == 3,1,nTipdata)
nTipdata := Iif(lGlobal,2,nTipdata)
oItenFil:= TRADMENU():Create(oDlgFil)
oItenFil:cName 		:= "oItenFil"
oItenFil:nLeft 		:= oBoxFil:nLeft+7
oItenFil:nTop 		:= oBoxFil:nTop+15
oItenFil:nWidth 	:= 110
oItenFil:nHeight 	:= 50                                               
oItenFil:lShowHint 	:= .F.
oItenFil:Align 		:= 0
oItenFil:cVariable 	:= "ntipdata"
oItenFil:bSetGet 	:= {|u| If(PCount()>0,nTipdata:=u,nTipdata) }
oItenFil:aItems 	:= {STR0013,STR0014,STR0177}  //{"Emissใo","Vencimento","Compet. (Vencto)"}
oItenFil:nOption 	:= nTipdata
oItenFil:bWhen 		:={ || if(lGlobal,.F.,If(nOpc==3,.T.,.F.)) }	
oItenFil:bChange 	:={ || Fn020ForBx(nTipdata,nOpc)  }	
oItenFil:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o rotulo "Data Inicial"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayDtIni:= TSAY():Create(oDlgFil)
oSayDtIni:cName 	:= "oSayDtIni"
oSayDtIni:cCaption 	:= STR0015 //Data inicial:
oSayDtIni:nLeft 	:= oBoxFil:nLeft+7
oSayDtIni:nTop 		:= oBoxFil:nTop+80
oSayDtIni:nWidth 	:= 70
oSayDtIni:nHeight 	:= 16
oSayDtIni:lShowHint := .F.
oSayDtIni:lReadOnly := .F.
oSayDtIni:Align 	:= 0
oSayDtIni:lWordWrap := .F.
oSayDtIni:lTransparent := .F.
oSayDtIni:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "Data Inicial"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ddt1NFE := iif(lGlobal,FirstDay(dDatabase),ddt1NFE)
oGetDtIni:= TGET():Create(oDlgFil)
oGetDtIni:cName := "oGetDtIni"
oGetDtIni:nLeft 	:= oBoxFil:nLeft+63
oGetDtIni:nTop 		:= oBoxFil:nTop+78
oGetDtIni:nWidth 	:= 70
oGetDtIni:nHeight 	:= 21
oGetDtIni:lShowHint := .F.
oGetDtIni:Align 	:= 0
oGetDtIni:cVariable := "ddt1NFE"
oGetDtIni:bSetGet 	:= {|u| If(PCount()>0,ddt1NFE:=u,ddt1NFE) }
oGetDtIni:lPassword	:= .F.
oGetDtIni:Picture 	:= "@D"
oGetDtIni:lHasButton:= .F.
oGetDtIni:bWhen 	:= { || If(lGlobal,.F.,If(nOpc==3,.T.,.F.)) }	
oGetDtIni:bValid	:= { || FI020ValDt(ddt1NFE, ddt2NFE, "1") }
oGetDtIni:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o rotulo "Data Final"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayDtFin:= TSAY():Create(oDlgFil)
oSayDtFin:cName 	:= "oSayDtFin"
oSayDtFin:cCaption 	:= STR0016 //Data final:
oSayDtFin:nLeft 	:= oBoxFil:nLeft+7
oSayDtFin:nTop 		:= oBoxFil:nTop+107
oSayDtFin:nWidth 	:= 65
oSayDtFin:nHeight 	:= 16
oSayDtFin:lShowHint := .F.
oSayDtFin:lReadOnly := .F.
oSayDtFin:Align 	:= 0
oSayDtFin:lWordWrap := .F.
oSayDtFin:lTransparent 		:= .F.
oSayDtFin:lVisibleControl 	:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Data Final"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ddt2NFE := iif(lGlobal,dDataBase,ddt2NFE)
oGetDtFin:= TGET():Create(oDlgFil)
oGetDtFin:cName 	:= "oGetDtFin"
oGetDtFin:nLeft 	:= oBoxFil:nLeft+63
oGetDtFin:nTop 		:= oBoxFil:nTop+104
oGetDtFin:nWidth 	:= 70
oGetDtFin:nHeight 	:= 21
oGetDtFin:lShowHint	:= .F.
oGetDtFin:Align 	:= 0
oGetDtFin:cVariable := "ddt2NFE"
oGetDtFin:bSetGet 	:= {|u| If(PCount()>0,ddt2NFE:=u,ddt2NFE) }
oGetDtFin:lPassword := .F.
oGetDtFin:Picture 	:= "@D"
oGetDtFin:lHasButton:= .F.
oGetDtFin:bWhen 	:= { || If(lGlobal,.F.,If(nOpc==3,.T.,.F.)) }	        
oGetDtFin:bValid	:= { || FI020ValDt(ddt1NFE, ddt2NFE, "2") }
oGetDtFin:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os itens "Considerar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oItenOpc:= TRADMENU():Create(oDlgFil)
oItenOpc:cName 		:= "oItenOpc"
oItenOpc:nLeft 		:= oBoxOpc:nLeft+5
oItenOpc:nTop 		:= oBoxOpc:nTop+15
oItenOpc:nWidth 	:= 100
oItenOpc:nHeight 	:= 50
oItenOpc:lShowHint 	:= .F.
oItenOpc:Align 		:= 0
oItenOpc:cVariable 	:= "nTpValor"
oItenOpc:bSetGet 	:= {|u| If(PCount()>0,nTpValor:=u,nTpValor) }
oItenOpc:aItems 	:= {STR0018,STR0019} //{"Valor Lํquido","Valor Bruto"}
oItenOpc:nOption 	:= nTpValor
oItenOpc:bWhen 		:= { ||If(nOpc==3,.T.,.F.) }
oItenOpc:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o checkBox "Desconto Bolsas"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cPaisLoc != "MEX"
	oChkBolsa:= TCHECKBOX():Create(oDlgFil)
	oChkBolsa:cName 	:= "oChkBolsa"
	oChkBolsa:cCaption 	:= STR0021 //"Desc. Bolsas"
	oChkBolsa:nLeft 	:= oBoxOpc:nLeft+5
	oChkBolsa:nTop 		:= oBoxOpc:nTop+100
	oChkBolsa:nWidth 	:= 90
	oChkBolsa:nHeight 	:= 16
	oChkBolsa:lShowHint	:= .F.
	oChkBolsa:Align 	:= 0
	oChkBolsa:cVariable := "lBolsas"
	oChkBolsa:bSetGet 	:= {|u| If(PCount()>0,lBolsas:=u,lBolsas) }
	oChkBolsa:bWhen 	:= { ||If(nOpc==3,.T.,.F.) }
	oChkBolsa:lVisibleControl := .T.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o ListBox "Prefixos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oListPref:= TWBrowse():New( 49/*<nRow>*/, 352/*<nCol>*/, 65/*<nWidth>*/, 55/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {"X", STR0023}/*[\{<aHeaders>\}]*/, {1, 10}/*[\{<aColSizes>\}]*/, oDlgFil/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oListPref:SetArray(aPrefixos)
oListPref:bLine := {|| { if(aPrefixos[oListPref:nAt,1], oMarked, oNoMarked), aPrefixos[oListPref:nAt,2] } }
if nOpc == 3 //3=Geracao de Simulacao
	oListPref:bLDblClick := {|| F020MrkPfx( @oListPref, @aPrefixos ) }
	oListPref:bHeaderClick := {|x,y| if(y==1, F020MrkAll( @oListPref, @aPrefixos ),nil) }
endif
oListPref:lHScroll := .F.
oListPref:lNoHScroll := .T.
oListPref:bWhen	:= {|| iif(lGlobal,.F.,If(nOpc==3,.T.,.F.))}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o box "Alunos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrpAlunos := TGROUP():Create(oDlgFil)
oGrpAlunos:cName 		:= "oGrpAlunos"
oGrpAlunos:cCaption 	:= STR0024 //"Alunos"
oGrpAlunos:nLeft 		:= oBoxDef:nLeft + 10
oGrpAlunos:nTop 		:= oBoxDef:nTop + 167
oGrpAlunos:nWidth 		:= 400
oGrpAlunos:nHeight 		:= 245
oGrpAlunos:lShowHint	:= .F.
oGrpAlunos:lReadOnly	:= .F.
oGrpAlunos:Align 		:= 0
oGrpAlunos:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o box "Responsavel / Cliente"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrpClientes:= TGROUP():Create(oDlgFil)
oGrpClientes:cName := "oGrpClientes"
oGrpClientes:cCaption := STR0027 //"Responsแvel / Cliente"
oGrpClientes:nLeft := oBoxDef:nLeft + 10 + oGrpAlunos:nWidth + 20
oGrpClientes:nTop := oBoxDef:nTop + 167
oGrpClientes:nWidth := 400
oGrpClientes:nHeight := 245
oGrpClientes:lShowHint := .F.
oGrpClientes:lReadOnly := .F.
oGrpClientes:Align := 0
oGrpClientes:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "RA do Aluno"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayAluno:= TSAY():Create(oDlgFil)
oSayAluno:cName    		:= "oSayAluno"
oSayAluno:cCaption 		:= STR0025 //"RA do Aluno:"
oSayAluno:nLeft 		:= oGrpAlunos:nLeft + 4
oSayAluno:nTop 			:= oGrpAlunos:nTop + 15
oSayAluno:nWidth 		:= 100
oSayAluno:nHeight 		:= 16
oSayAluno:lShowHint		:= .F.
oSayAluno:lReadOnly		:= .F.
oSayAluno:Align 		:= 0
oSayAluno:lWordWrap 	:= .F.
oSayAluno:lTransparent	:= .F.
oSayAluno:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "RA do Aluno"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetAluno:= TGET():Create(oDlgFil)
oGetAluno:cName 	:= "oGetAluno"
oGetAluno:nLeft 	:= oGrpAlunos:nLeft + 70
oGetAluno:nTop 		:= oGrpAlunos:nTop + 14
oGetAluno:nWidth	:= 150
oGetAluno:nHeight 	:= 20
oGetAluno:lShowHint := .F.
oGetAluno:Align 	:= 0
oGetAluno:cVariable := "cRAAlu"
oGetAluno:bSetGet 	:= {|u| If(PCount()>0,cRAAlu:=u,cRAAlu) }
oGetAluno:lPassword := .F.
oGetAluno:Picture 	:= "@!"
oGetAluno:lHasButton:= .F.
oGetAluno:cF3		:= "SE1ALU"
oGetAluno:bWhen		:= { ||If(nOpc==3,.T.,.F.)}
oGetAluno:lVisibleControl := .T.
oGetAluno:bWhen		:= {|| if(lGlobal,.F.,.T.)}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os botoes "Adicionar" e "Remover"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtAdd	 := TBtnBmp2():New( 245, 245, 30, 20, "DOWN"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| Fi020LoadA() } , oDlgFil, " Adicionar " /*"Adicionar" <cMsg>*/,{ || If(lGlobal,.F.,If(nOpc==3,.T.,.F.)) }, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"
oBtRemov := TBtnBmp2():New( 245, 270, 30, 20, "UP"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| FI020Remov() } , oDlgFil, " Remover "  /*"Remover" <cMsg>*/, { || If(lGlobal,.F.,If(nOpc==3,.T.,.F.)) }/*{|| oListVar:nAt > 1 }*/ /*<{uWhen}>*/, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botใo "Carregar Alunos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnLoad:= TButton():Create(oDlgFil)
oBtnLoad:cName 		:= "oBtnLoad"
oBtnLoad:cCaption 	:= STR0026 //"Carregar Alunos..."
oBtnLoad:nLeft 		:= oGrpAlunos:nTop + 80
oBtnLoad:nTop 		:= oGrpAlunos:nTop + 14
oBtnLoad:nWidth 	:= 90
oBtnLoad:nHeight	:= 25
oBtnLoad:lShowHint 	:= .F.
oBtnLoad:lReadOnly 	:= .F.
oBtnLoad:Align 		:= 0
oBtnLoad:bWhen 		:= { || if(lGlobal,.F.,nOpc==3 .and. !Empty(ddt1NFE) .and. !Empty(ddt2NFE)) }
oBtnLoad:bAction 	:= {|| Fi020LoadA() } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a MarkBrowse "Clientes"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ReNewMark()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta GetDados "Aluno"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := Fi020NHead()
aCols 	:= Fi020NLine()
oAlunos := MsNewGetDados():New(135,oGrpAlunos:nLeft - 5, 230, 205 ,/*GD_DELETE+GD_UPDATE*/, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,/*aCamposAlt*/{},/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlgFil,aHeader,aCols)
oAlunos:bChange := {|| Fi020FilResp() }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe for fatura global, carrega os alunosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lGlobal
	Fi020LoadA()
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a Dialog (show)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgFil:Activate()
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConfirma o codigo utilizadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If  __lSX8 .and. lRet
	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End	
Else
	RollBackSX8()
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui arquivos de trabalho temporariosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   


Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF020BOk   บAutor  ณMicrosiga           บ Data ณ  12/14/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAcoes do bloco do botao "Ok" presente na EnchoiceButtons de บฑฑ
ฑฑบ          ณacordo com o nOpc utilizado                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F020BOk(nOpc)
Local bBloco	:= {}
Local lRet		:= .F.

CursorWait()
BeginTran()
If nOpc == 3
	MsgRun(STR0031,STR0032,{|| if(F020VldFil(aPrefixos) .and. FI020Procs(nTipData, aPrefixos, nTpValor, lBaixado, lBolsas, nSaveSX8 ), (lRet := .T., oDlgFil:End()), nil ) })
Else
	oDlgFil:End()
EndIf

If lRet 
	EndTran()
Else
	DisarmTransaction()
EndIf
CursorArrow()

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF020MrkPfxบAutor  ณ Alberto Deviciente บ Data ณ 07/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de duplo click na ListBox de Prefixos.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F020MrkPfx( oList, aArray )

aArray[oList:nAt,1] := !aArray[oList:nAt,1]
oList:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF020MrkAllบAutor  ณ Alberto Deviciente บ Data ณ 07/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de "Marca Tudo" na ListBox.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function F020MrkAll( oList, aArray )
Local nCont := 0

aEval( aArray, { |x| nCont += iif( x[1], 1, 0 ) } )

if nCont == len(aArray)
	aEval( aArray, {|x| x[1] := .F.} )
else
	aEval( aArray, {|x| x[1] := .T.} )
endif

oList:Refresh()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF020VldFilบAutor  ณ Alberto Deviciente บ Data ณ 12/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os filtros informados na tela inicial                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F020VldFil(aPrefixos)
Local lRet	:= .T.
Local nX    := 0

if Empty(ddt1NFE) //Verifica se a DATA1 foi informada
	Aviso( STR0034,STR0036, {STR0035} ) //"Data inicial nใo foi informada. Informe a data inicial antes de prosseguir."
	lRet := .F.
elseif Empty(ddt2NFE) //Verifica se a DATA2 foi informada
	Aviso( STR0034, STR0037, {STR0035} ) //Data final nใo foi informada. Informe a data final antes de prosseguir."
	lRet := .F.
elseif aScan( aPrefixos, {|x| x[1] } ) == 0 //Verifica se os Prefixos foram informados
	Aviso( STR0034,STR0038, {STR0035} ) // "Nenhum prefixo foi selecionado. Selecione os prefixos que deseja considerar antes de prosseguir."
	lRet := .F.
elseif len(aCols) == 0 .or. ( len(aCols) == 1 .and. empty(aCols[1][1]) ) //Verifica se alunos foram selecionados
	Aviso( STR0034, STR0039, {STR0035} ) // "Nenhum aluno foi selecionado."
	lRet := .F.
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020ProcsบAutor  ณAlberto Deviciente  บ Data ณ 12/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama o Processamento de geracao da Simulacao.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Procs(nTipData, aPrefixos, nTpValor, lBaixado, lBolsas, nSaveSX8)
Local lRet := .F.

Processa( { |lEnd| lRet := FI020Simul(nTipData, aPrefixos, nTpValor, lBaixado, lBolsas, nSaveSX8) }, STR0041 ) //"Gerando Simula็ใo..." 

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020SimulบAutor  ณAlberto Deviciente  บ Data ณ 23/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta o Processamento de geracao da Simulacao.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FI020Simul(nTipData, aPrefixos, nTpValor, lBaixado, lBolsas, nSaveSX8)
Local dDtSimu	:= Date()
Local cHrSimu	:= Time()
Local cUsSimu	:= Subs( cUsuario, 7, TamSX3("FRJ_USSIMU")[1] )
Local dDtEfet	:= ctod(space(8))
Local cHrEfet	:= space(8)
Local cUsEfet	:= space(TamSX3("FRJ_USGENF")[1])
Local lRet		:= .T.
Local lTemTit 	:= .F.
Local lValLiq   := nTpValor==1
Local cQryFixa  := ""
Local cQuery	:= ""
Local cOrderBy  := ""
Local cInPref	:= ""
Local cNumRA 	:= ""
Local cInClient	:= ""
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())
Local lOracle	:= "ORACLE"$Upper(TCGetDB())
Local nCount  	:= 0
Local nX 		:= 0
Local nY 		:= 0
Local nQtdAlu   := len(aCols)
Local cTotAlu   := alltrim(str(nQtdAlu))
Local cChaveAnt
Local cProdAnt 	:= ""
Local nValor    := 0
Local nDesconto := 0
Local nVlrBolsa := 0
Local cCodCli 	:= ""
Local ddtVencto
Local cNumTit   := ""
Local cClients  := ""
Local nIDBoleto	:= 0
Local aItensNF	:= {}
Local cCont		:= ""
Local cCodTES	:= ""
Local cCCusto	:= ""
Local cCValor	:= ""
Local cItemC	:= ""
Local nSeq		:= 0
Local aClientes := {}
Local nPos		:= 0
Local cSeq 		:= ""
Local cRaOld	:= ""
Local cQrySE5	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta os tipos de prefixosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval( aPrefixos, {|x| if( x[1], cInPref += "'"+x[2]+"',", nil )} )
cInPref := Left( cInPref, Len(cInPref)-1 )
dbSelectArea("SE1")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a legenda do agrupamento escolhidoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nAgrupar == nAgrAlu
	cAgrupa := "A" //Aluno
Elseif nAgrupar == nAgrBol
	cAgrupa := "B" //Boleto
Elseif nAgrupar == nAgrPrd
	cAgrupa := "P" //Produto
Elseif nAgrupar == nAgrOnly
	cAgrupa := "U" //Unico Item
Elseif nAgrupar == nAgrNot
	cAgrupa := "S" //Sem Agrupamento
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o filtro Fixo da Query para selecao dos titulos conforme filtros definidos na tela              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nAgrupar == nAgrAlu
	//Agrupado por Aluno + Responsavel/Cliente
	cQryFixa := "SELECT E1_NUMRA, E1_CLIENTE, "
	if lMSSQL
		cQryFixa += " (E1_NUMRA+E1_CLIENTE) CHAVE, 
	else
		cQryFixa += " (E1_NUMRA||E1_CLIENTE) CHAVE, 
	endif
	cQryFixa += "E1_LOJA, E1_PRODUTO, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_VALOR, E1_SALDO, E1_DECRESC, E1_DESCONT, E1_VENCTO, E1_VLBOLSA, "
	cQryFixa += " E1_VLFIES, E1_VLBOLP, E1_IDBOLET, E1_CCD, E1_CLVLDB, E1_ITEMD, R_E_C_N_O_ SE1_RECNO "
	cOrderBy := " ORDER BY E1_NUMRA, E1_CLIENTE, E1_PRODUTO, E1_VENCTO"

Elseif nAgrupar == nAgrBol
	//Agrupado por IDBOLETO
	cQryFixa := "SELECT SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_IDBOLET CHAVE, SE1.E1_LOJA, SE1.E1_PRODUTO, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, "
	cQryFixa += " SE1.E1_TIPO, SE1.E1_VALOR, SE1.E1_SALDO, SE1.E1_DECRESC, SE1.E1_DESCONT, SE1.E1_VENCTO, SE1.E1_VLBOLSA, SE1.E1_VLFIES, SE1.E1_VLBOLP, "
	cQryFixa += " SE1.E1_IDBOLET, SE1.E1_CCD, SE1.E1_CLVLDB, SE1.E1_ITEMD, SE1.R_E_C_N_O_ SE1_RECNO "
	cOrderBy := " ORDER BY SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_IDBOLET, SE1.E1_PRODUTO, SE1.E1_VENCTO"	
	
Elseif nAgrupar == nAgrPrd
    //Agrupamento por Produto
   	cQryFixa := "SELECT SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_IDBOLET, SE1.E1_LOJA, SE1.E1_PRODUTO CHAVE, SE1.E1_PREFIXO, SE1.E1_PRODUTO, SE1.E1_NUM, "
   	cQryFixa += " SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_VALOR, SE1.E1_CCD, SE1.E1_CLVLDB, SE1.E1_ITEMD, SE1.E1_SALDO, SE1.E1_DECRESC, SE1.E1_DESCONT, "
   	cQryFixa += " SE1.E1_VENCTO, SE1.E1_VLBOLSA, SE1.E1_VLFIES, SE1.E1_VLBOLP, SE1.E1_IDBOLET, SE1.R_E_C_N_O_ SE1_RECNO "
	cOrderBy := " ORDER BY SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_VENCTO "
     
Elseif nAgrupar == nAgrOnly
    //Agrupamento por Unico Item
   	cQryFixa := "SELECT SE1.E1_NUMRA, SE1.E1_CLIENTE CHAVE, SE1.E1_CLIENTE, SE1.E1_IDBOLET, SE1.E1_LOJA, SE1.E1_PRODUTO, SE1.E1_PREFIXO, SE1.E1_NUM, "
	cQryFixa += " SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_VALOR, SE1.E1_SALDO, SE1.E1_CCD, SE1.E1_CLVLDB, SE1.E1_ITEMD, SE1.E1_DECRESC, SE1.E1_DESCONT, "
	cQryFixa += " SE1.E1_VENCTO, SE1.E1_VLBOLSA, SE1.E1_VLFIES, SE1.E1_VLBOLP, SE1.E1_IDBOLET, SE1.R_E_C_N_O_ SE1_RECNO "
	cOrderBy := " ORDER BY SE1.E1_CLIENTE, SE1.E1_NUMRA "	

Elseif nAgrupar == nAgrNot
	//Sem Agrupamento
	If lMsSql
		cQryFixa := "SELECT (SE1.E1_PREFIXO + SE1.E1_NUM + SE1.E1_PARCELA + SE1.E1_TIPO) CHAVE,
	Else
		cQryFixa := "SELECT (SE1.E1_PREFIXO || SE1.E1_NUM || SE1.E1_PARCELA || SE1.E1_TIPO) CHAVE,
	EndIf
	cQryFixa += " SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_PRODUTO, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_VALOR, "
	cQryFixa += " SE1.E1_SALDO, SE1.E1_DECRESC, SE1.E1_DESCONT, SE1.E1_VENCTO, SE1.E1_CCD, SE1.E1_CLVLDB, SE1.E1_ITEMD, SE1.E1_VLBOLSA, SE1.E1_VLFIES, "
	cQryFixa += " SE1.E1_VLBOLP, SE1.E1_IDBOLET, SE1.R_E_C_N_O_ SE1_RECNO "
	cOrderBy := " ORDER BY SE1.E1_NUMRA, SE1.E1_CLIENTE, SE1.E1_NUM, SE1.E1_PRODUTO, SE1.E1_VENCTO"
endif 
cQryFixa += " FROM " + RetSQLName("SE1") + " SE1 "
cQryFixa += " WHERE SE1.E1_FILIAL = '"+xFilial("SE1")+"'"
cQryFixa += " AND SE1.E1_NUMPRO = ' '" 						//Considera apenas Titulos que ainda nao foram processados em nenhuma simulacao
cQryFixa += " AND SE1.E1_PREFIXO IN ("+cInPref+")"			//Considera apenas os prefixos selecionados.	


If nTipData	== 1 
	//Filtrar Por data de Emissao
	cQryFixa += " AND SE1.E1_EMISSAO BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'" 	
	If lBaixado
		cQryFixa += " AND SE1.E1_BAIXA <> ' '"
		cQryFixa += " AND SE1.E1_STATUS = 'B'"
	Else
		cQryFixa += " AND SE1.E1_BAIXA = ' '"
	Endif	
ElseIF nTipData	== 2
	//Filtrar Por data de Vencimento
	cQryFixa += " AND SE1.E1_VENCTO BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'" 	
	If lBaixado
		cQryFixa += " AND SE1.E1_BAIXA <> ' '"
		cQryFixa += " AND SE1.E1_STATUS = 'B'"
	Else
		cQryFixa += " AND SE1.E1_BAIXA = ' '"
	Endif
		
ElseIf nTipData == 3
	If lBaixado
		//Se baixado, pega os titulos baixados no mes e desconsidera os baixados por CCL ou DAC
		cQryFixa += " 		AND SE1.E1_VENCTO >= '" + dtos(ddt1NFE) + "' "
		cQryFixa += " 		AND SE1.E1_BAIXA BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'"
		cQryFixa += " 		AND 0 >= ("
		cQryFixa += " 	   		SELECT COUNT(*) FROM " + RetSqlName("SE5") + " SE5 "
		cQryFixa += " 	   		WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "'"
		cQryFixa += " 			AND SE5.E5_PREFIXO = SE1.E1_PREFIXO "
		cQryFixa += " 			AND SE5.E5_NUMERO = SE1.E1_NUM "
		cQryFixa += "			AND SE5.E5_PARCELA = SE1.E1_PARCELA "
		cQryFixa += " 			AND SE5.E5_TIPO = SE1.E1_TIPO "
		cQryFixa += " 			AND (SE5.E5_MOTBX = 'CCL' OR SE5.E5_MOTBX = 'DAC') " 
		cQryFixa += " 			AND SE5.D_E_L_E_T_ = ' ' )"
	Else
		//Se nao baixado, pega os titulos em aberto e que vencem no mes atual
		cQryFixa += " 		AND SE1.E1_VENCTO BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'"
		cQryFixa += " 		AND SE1.E1_BAIXA = ' ' "
		cQryFixa += " 		AND SE1.E1_STATUS = 'A' "
	EndIf
Endif

If ExistBlock("Fi020Qry")
	cQryFixa += ExecBlock("Fi020Qry",.F.,.F.)	// Acrescenta condicoes na query
EndIf
                     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona areas e inicia transacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SE5")
SE5->( dbSetOrder(7))
BeginTran()
ProcRegua( nQtdAlu )

For nX:=1 to nQtdAlu
	nCount++
	IncProc( STR0042 +AllTrim(str(nCount)) + " / " +cTotAlu) //"Processando Simula็ใo - Aluno: "
	
	//Aluno
	cNumRA := aCols[nX,1]
	
	//Clientes
	cInClient := ""
	dbSelectArea('TRB')
	If TRB->(dbSeek(alltrim(aCols[nX,1])))
		While alltrim(cNumRa) == alltrim(TRB->TRB_NUMRA) .and. TRB->(!Eof())
			If (!Empty(TRB->TRB_OK))  .and. !(TRB->TRB_CODIGO $ cInClient)
				If !Empty(cInClient)
					cInClient += ","			
				EndIf
				cInClient += "'" + alltrim(TRB->TRB_CODIGO) + "'"  
			EndIF	
			TRB->(dbSkip())			
		EndDo
	EndIf
	
	//Termina de Montar o Filtro da Query para o Aluno em questao
	If !Empty(cInClient) .and. !Empty(cNumRa)
		cQuery := cQryFixa
		cQuery += "   AND SE1.E1_CLIENTE IN ("+cInClient+")"
		cQuery += "   AND SE1.E1_NUMRA   = '"+cNumRA+"'"
		cQuery += "   AND SE1.D_E_L_E_T_ = ' '"
		cQuery += cOrderBy
	Else
		MsgAlert(STR0043) //"Nใo hแ titulos para esse filtro"
		lRet:= .F.
		Return lRet
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a Query para selecao dos titulos na SE1   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY", .F., .F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInicializa variaveisณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If QRY->( !EoF() )
	    lTemTit := .T.
		cChaveAnt 	:= QRY->CHAVE
		cProdAnt 	:= QRY->E1_PRODUTO
		cCodCli 	:= Iif(lGlobal,cMV_ACFISCL,QRY->E1_CLIENTE)
		cNumTit 	:= if(nAgrupar == nAgrNot,QRY->E1_NUM,Space(TamSx3("FRK_NUMTIT")[1]))
		ddtVencto 	:= sTod(QRY->E1_VENCTO)
		nValor 		:= 0
		nDesconto 	:= 0 //QRY->DESCGERAL
		nVlrBolsa 	:= 0
		nIDBoleto 	:= QRY->E1_IDBOLET
		cCont 		:= "001"
	Endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVarre os itens do agrupamento especificaddoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While QRY->(!EoF())
		cCont := Soma1(cCont)
		While QRY->(!Eof()) .and. cChaveAnt == QRY->CHAVE
			    
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDefine o codigo de produto utilizado para o itemณ
			//ณSe houver agrupamento por produto, coleta da SE1ณ
			//ณCaso contrario, coleta do MV_ACFISPR, devido agrณ
			//ณpoder permitir E1_PRODUTO diferentes - SIGA3286 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If nAgrupar == nAgrPrd .or. nAgrupar == nAgrNot
				cProdAnt := Iif(!Empty(QRY->E1_PRODUTO),QRY->E1_PRODUTO,GetNewPar("MV_ACFISPR",""))
				
				//Coleta centro de custo, classe de valor e item contabil
				cCCusto := QRY->E1_CCD
				cCValor := QRY->E1_CLVLDB
				cIemC   := QRY->E1_ITEMD
			else
				cProdAnt := GetNewPar("MV_ACFISPR","")
				
				//Coleta centro de custo, classe de valor e item contabil
				cCCusto := GetNewPar("MV_ACFISCC","")
				cCValor := GetNewPar("MV_ACFISCL","")
				cIemC   := GetNewPar("MV_ACFISIC","")
			endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se o foi encontrado ao menos um codigo de produto para uso.    ณ
			//ณSe sim, entao coleta a TES associada ao produto						   ณ
			//ณCaso contrario exibe mensagem de alerta ao usuario, bloqueado a operacaoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If empty(cProdAnt)
				Aviso(STR0139,STR0140,{STR0141}) //"Um ou mais titulos selecionados para gera็ใo da NF nใo possuem vinculo com um produto vแlido (E1_PRODUTO) e/ou o parametro de produto padrใo (MV_ACFISPR) encontra-se vazio."
				DisarmTran()
				Return .F.
			Else
				dbSelectArea('SB1')
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial('SB1')+cProdAnt))
					cCodTES	:= SB1->B1_TS
				Else
					Aviso(STR0145,STR0143 + alltrim(cProdAnt) + STR0144,{STR0141}) //"O produto: XXXX nใo foi localizado no cadastro de produtos (SB1) do Microsiga Protheus. Verifique se o mesmo foi corretamente informado nos cadastros do TOTVS Educacional e ou parametro MV_ACFISPR"
					DisarmTran()
					Return .F.				
				EndIf
			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณValida a TES encontrada ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Empty(cCodTES) .or. !ClsValTes(cCodTES)
				Aviso(STR0146,STR0147 + alltrim(cProdAnt) + " " + STR0148 + STR0149, {STR0141})
				DisarmTran()
				Return .F.
			EndIf
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula valores de descontoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lValLiq //Considera Valor Liquido, entao calcula os descontos p/ deduzir do valor
				If QRY->E1_VALOR == QRY->E1_SALDO			
					nDesconto := nDesconto+QRY->E1_DECRESC+QRY->E1_DESCONT+QRY->E1_VLBOLSA+QRY->E1_VLFIES
				Else
					//Se titulo eh baixado, entao busca os descontos da SE5
					cQrySE5 := " SELECT SE5.E5_VLDESCO, SE5.E5_TIPODOC FROM " + RetSqlName('SE5') + " SE5 "
					cQrySE5 += " WHERE SE5.E5_FILIAL = '" + xFilial('SE5') + "' "
					cQrySE5 += " 	AND SE5.E5_PREFIXO = '" + QRY->E1_PREFIXO + "' "
					cQrySE5 += " 	AND SE5.E5_NUMERO = '" + QRY->E1_NUM + "' "
					cQrySE5 += " 	AND SE5.E5_PARCELA = '" + QRY->E1_PARCELA + "'"
					cQrySE5 += " 	AND SE5.E5_TIPO = '" + QRY->E1_TIPO + "'"
					cQrySE5 += " 	AND SE5.E5_CLIENTE = '" + QRY->E1_CLIENTE + "'"
					cQrySE5 += " 	AND SE5.E5_TIPODOC IN ('VL','CP','BA','ES') "
					cQrySE5 += " 	AND SE5.D_E_L_E_T_ = ' ' "
					cQrySE5 := ChangeQuery(cQrySE5)
					iif(Select("QRYSE5")>0,QRYSE5->(dbCloseArea()),Nil)
					dbUseArea(.T., "TopConn", TCGenQry(,,cQrySE5), "QRYSE5", .F., .F.)
					While QRYSE5->(!Eof())
						If QRYSE5->E5_TIPODOC == "VL" .or. QRYSE5->E5_TIPODOC == "CP" .or. QRYSE5->E5_TIPODOC == "BA" 
							//Se for titulo recebido, RECEBIMENTO ANTECIPADO / NOTA CREDITO CLIENTE ou  for Baixa Automatica
							nDesconto := nDesconto + QRYSE5->E5_VLDESCO 				//Valor de desconto dado
						Elseif QRYSE5->E5_TIPODOC == "ES"
	 						//Se for cancelamento da baixa, subtrai o valor de desconto do titulo cancelado
							nDesconto := nDesconto - QRYSE5->E5_VLDESCO
						Endif
						QRYSE5->(dbskip())
					EndDo
				Endif
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula valor do item (soma dos itens agrupados)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nValor := nValor+QRY->E1_VALOR

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula valores de Bolsas Condicionaisณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if lBolsas
				nVlrBolsa += QRY->E1_VLBOLP
			endif
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula o valor de descontos (considera a BOLSA no desconto)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nDesconto := nDesconto + nVlrBolsa			

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a SE1 (E1_NUMPRO) com o numero do Processo e itemณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SE1->(dbGoTo(QRY->SE1_RECNO))
			RecLock("SE1",.F.)
	    	SE1->E1_NUMPRO 		:= cNumPro
	    	SE1->E1_ITEPRO 		:= cCont
	    	SE1->( MsUnlock() )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณProximo Itemณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤู
			QRY->(dbSkip())
		EndDo
  
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณControla a Sequenciaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        nPos := aScan(aClientes, { |x| Alltrim(x[1]) == alltrim(cCodCli) } )
        If nPos > 0
        	cSeq := Soma1(aClientes[nPos,2]	)
        	aClientes[nPos,2] := cSeq
        Else
	       	cSeq := "001"
	       	aAdd(aClientes,{cCodCli,cSeq})
        EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava FRK (Itens NF-e Educacional)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("FRK",.T.)
		FRK->FRK_FILIAL	:= xFilial("FRK")
		FRK->FRK_NUMPRO	:= cNumPro
		FRK->FRK_ITEM  	:= cCont
		FRK->FRK_CLIENT := cCodCli	
		FRK->FRK_ITPROC	:= cSeq 
		FRK->FRK_LOTE  	:= cLoteNFE
		FRK->FRK_VENCTO	:= ddtVencto
		FRK->FRK_NUMTIT	:= cNumTit
		FRK->FRK_PRODUT	:= cProdAnt
		FRK->FRK_VALOR	:= nValor
		FRK->FRK_DEDUC  := nDesconto
		FRK->FRK_AGRUP	:= cAgrupa
		FRK->FRK_TES	:= cCodTES
		FRK->FRK_CCUSTO := cCCusto
		FRK->FRK_CLVL  	:= cCValor
		FRK->FRK_ITEMCC := cIemC
		FRK->FRK_CONITE	:=  nConfIt
		if nAgrupar == nAgrBol
			FRK->FRK_IDBOLE	:= nIDBoleto
		endif
		If nAgrupar == nAgrAlu
			FRK->FRK_NUMRA	:= cNumRa
		EndIf
		FRK->(MsUnlock())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณReinicializa variaveisณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cChaveAnt 	:= QRY->CHAVE
		cProdAnt 	:= QRY->E1_PRODUTO
		cCodCli 	:= Iif(lGlobal,cMV_ACFISCL,QRY->E1_CLIENTE) 
		cNumTit 	:= if(nAgrupar == nAgrNot,QRY->E1_NUM,Space(TamSx3("FRK_NUMTIT")[1]))
		ddtVencto 	:= StoD(QRY->E1_VENCTO)
		nValor 		:= 0
		nDesconto 	:= 0
		nVlrBolsa 	:= 0
		nVlrDeduc 	:= 0
		nIDBoleto 	:= QRY->E1_IDBOLET
	EndDo
	QRY->(dbCloseArea())	
Next nX

if lTemTit  	
  	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava FRJ (Header NF-e Educacional)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock("FRJ", .T. )
	FRJ->FRJ_FILIAL	:= xFilial("FRJ")
	FRJ->FRJ_NUMPRO	:= cNumPro
	FRJ->FRJ_STATUS	:= "1"
	FRJ->FRJ_DTSIMU	:= dDtSimu
	FRJ->FRJ_HRSIMU	:= cHrSimu
	FRJ->FRJ_USSIMU	:= cUsSimu
	FRJ->FRJ_LOTE	:= cLoteNFE
	FRJ->( MsUnlock() )

   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava FRL (Filtros NF-e Educacional)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//Agrupamento
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "AG"
	FRL->FRL_CONTEU	:= alltrim(Str(nAgrupar))
	FRL->( MsUnlock() )
	
	//Tipo de Data
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "DT"
	FRL->FRL_CONTEU	:= alltrim(str(nTipData))
	FRL->( msUnlock() )
	
	//Data inicial
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "D1"
	FRL->FRL_CONTEU	:= dToS( ddt1NFE )
	FRL->( msUnlock() )
	
	//Data final
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "D2"
	FRL->FRL_CONTEU	:= dToS( ddt2NFE )
	FRL->( msUnlock() )
	
	//Tipo de valor
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "TV"
	FRL->FRL_CONTEU	:= alltrim(str(nTpValor))
	FRL->( msUnlock() )
	
	//Considera Baixados
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "BA"
	FRL->FRL_CONTEU	:= if( lBaixado, ".T.", ".F." )
	FRL->( msUnlock() )
	
	//Considera bolsas
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "BO"
	FRL->FRL_CONTEU	:= if( lBolsas, ".T.", ".F." )
	FRL->( msUnlock() )
	
	//Prefixos
	for nX := 1 to len( aPrefixos )
		if aPrefixos[nX,1]
			RecLock("FRL",.T.)
			FRL->FRL_FILIAL	:= xFilial("FRL")
			FRL->FRL_NUMPRO	:= cNumPro
			FRL->FRL_TIPFIL	:= "PR"
			FRL->FRL_CONTEU	:= aPrefixos[nX,2]
			FRL->( msUnlock() )
		endif
	next nX
	
	//Alunos / Clientes
	/*
	cSeq := "001"
	For nX := 1 to len(aCols)
		dbSelectArea('TRB')
		If TRB->(dbSeek(alltrim(aCols[nX,1])))
			cClients := ""
			While alltrim(TRB->TRB_NUMRA) == alltrim(aCols[nX,1]) .and. TRB->(!Eof())	
				If !Empty(TRB->TRB_OK)
					cClients += alltrim(TRB->TRB_CODIGO)+"|"									
				EndIf
				TRB->(dbSkip())
			EndDo
		EndIf
		 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณControla a sequenciaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        If alltrim(cRaOld) <> alltrim(aCols[nX,1])
        	cRaOld := alltrim(aCols[nX,1])
        	cSeq := "001"
        Else
	        cSeq := Soma1(cSeq)
        EndIf

		RecLock("FRL",.T.)
		FRL->FRL_FILIAL	:= xFilial("FRL")
		FRL->FRL_NUMPRO	:= cNumPro
		FRL->FRL_TIPFIL	:= "AL"
		FRL->FRL_NUMRA	:= alltrim(aCols[nX,1])
		FRL->FRL_CONTEU	:= cClients
		FRL->FRL_ITPROC	:= cSeq 
		FRL->( msUnlock() )
	Next nX
	*/
	
	//Lote
	RecLock("FRL",.T.)
	FRL->FRL_FILIAL	:= xFilial("FRL")
	FRL->FRL_NUMPRO	:= cNumPro
	FRL->FRL_TIPFIL	:= "LO"
	FRL->FRL_CONTEU	:= cLoteNFE
	FRL->( msUnlock() )
	
	while GetSX8Len() > nSaveSX8
		ConfirmSX8()
	end

endif

EndTran()

If !lTemTit
	MsgAlert(STR0043) //"Nใo hแ titulos para esse filtro"
	lRet:= .F.
endif

dbSelectArea("FRK")

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRJ020Exc บAutor  ณAlberto Deviciente  บ Data ณ 18/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclui a simulacao, desde que ainda nao se tenha gerado    บฑฑ
ฑฑบ          ณ Nota Fiscal.                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FRJ020Exc( cAlias, nReg, nOpc )
Local lRet 		:= .T.
Local cQuery    := ""
Local cNumProc  := FRJ->FRJ_NUMPRO
Local aArea		:= GetArea()
Local cAliasQry	:= GetNextAlias()


dbSelectArea("FRJ")
FRJ->( dbSetOrder(1) ) //FRJ_FILIAL+FRJ_NUMPRO
If FRJ->( dbSeek( xFilial("FRJ")+ cNumProc ) ) 
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se ainda nao foi gerado NF para a simulacao selecionadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If FRJ->FRJ_STATUS == "1"
        If MsgNoYes(STR0044) //"Deseja realmente excluir essa Simula็ใo?"
        	CursorWait()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExclui registro da tabela FRJณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			RecLock("FRJ", .F.)	
			FRJ->( dbDelete() )
			FRJ->( msUnlock() )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExclui registro da tabela FRKณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("FRK")
			FRK->( dbSetOrder(1) )
			cQuery := "SELECT FRK.R_E_C_N_O_ RECN FROM " + RetSqlName("FRK") + " FRK "
			cQuery += " WHERE FRK.FRK_FILIAL = '" + xFilial('FRK') + "' "
			cQuery += " 	AND FRK.FRK_NUMPRO = '" + cNumProc + "'"
			cQuery += "		AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select(cAliasQry)>0,(cAliasQry)->(dbCloseArea()),Nil)
			dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), cAliasQry, .F., .F.)
			
			While (cAliasQry)->(!Eof())
				FRK->(dbGoTo((cAliasQry)->RECN))
				RecLock('FRK',.F.)
				FRK->(dbDelete())
				FRK->(msUnlock())
				(cAliasQry)->(dbSkip())
			EndDo					
			iif(Select(cAliasQry)>0,(cAliasQry)->(dbCloseArea()),Nil)
			
		 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExclui registro da tabela FRLณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("FRL")
			FRL->( dbSetOrder(1) )
			cQuery := "SELECT FRL.R_E_C_N_O_ RECN FROM " + RetSqlName("FRL") + " FRL "
			cQuery += " WHERE FRL.FRL_FILIAL = '" + xFilial('FRL') + "' "
			cQuery += " 	AND FRL.FRL_NUMPRO = '" + cNumProc + "'"
			cQuery += "		AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select(cAliasQry)>0,(cAliasQry)->(dbCloseArea()),Nil)
			dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), cAliasQry, .F., .F.)
			
			While (cAliasQry)->(!Eof())
				FRL->(dbGoTo((cAliasQry)->RECN))
				RecLock('FRL',.F.)
				FRL->(dbDelete())
				FRL->(msUnlock())
				(cAliasQry)->(dbSkip())
			EndDo					
			iif(Select(cAliasQry)>0,(cAliasQry)->(dbCloseArea()),Nil)


		    //Atualiza registros da tabela SE1, limpando informacao do campo E1_NUMPRO
	  		cQuery := "SELECT R_E_C_N_O_ RecnoSe1 "
	   		cQuery += "  FROM "+RetSQLName("SE1")
			cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"' "
			cQuery += "   AND E1_NUMPRO = '"+ cNumProc +"' " 
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRYSE1')>0,QRYSE1->(dbCloseArea()),Nil)
			dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYSE1", .F., .F.)
	   		
	   		While QRYSE1 ->( !Eof() )
	   			SE1->( DbGOTO( QRYSE1->RecnoSe1 ) )
	   			RecLock("SE1", .F.)
		  		SE1->E1_NUMPRO := ""
		  		SE1->( msUnlock() )
		  		QRYSE1->( DbSkip() )
		 	End
		 	QRYSE1->( DbCloseArea() )
			
			dbSelectArea("FRJ")
			CursorArrow()
		Endif
	Else
		MsgAlert(STR0045) //"Nใo ้ permitido a exclusใo dessa simula็ใo, pois jแ foram geradas notas fiscais"
	Endif
Endif

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020GerNFบAutor  ณAlberto Deviciente  บ Data ณ 19/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChamada para funcao que processara a Nota Fiscal.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Function FI020GerNF(cAlias, nReg, nOpc, nItem )
Local lRet 		:= .T.
Local cSerie	:= ""
Local lSerie	:= .F.   
Local aGerNF 	:= {}  
Local lValid	:= .F. 
Local dDataNf1  := Date() 
Local cProcNF1  := FRJ->FRJ_NUMPRO
Local nCount	:= 0
Local oDifnf, oBtGera, oBtVoltar, oDataNf, oDataNf1, oProcNF, oProcNF1
Local cQuery 	:= ""

cNumPro	:= FRJ->FRJ_NUMPRO

cQuery := "SELECT COUNT(*) QTD "
cQuery += "  FROM "+RetSQLName("FRK")
cQuery += " WHERE FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += "   AND FRK_NUMPRO = '"+cNumPro+"'"
cQuery += "   AND FRK_NOTA = ' '"
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)                                   
iif(Select("QRYVERFRK")>0,QRYVERFRK->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRYVERFRK", .F., .F.) 

if QRYVERFRK->QTD > 0
	
	lSerie := Sx5NumNota(@cSerie,SuperGetMV("MV_TPNRNFS")) 	  
	
	if lSerie
	   
		aGerNF := FI20SelFRK(@nCount)
		
		If nCount > 0
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Dialog de "Geracao de NFs"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oDlgGeNf := MSDIALOG():Create()
			oDlgGeNf:cName := "oDlgGeNf"
			oDlgGeNf:cCaption := STR0046  //"Gera็ใo de NFs "
			oDlgGeNf:nLeft := 0
			oDlgGeNf:nTop := 0
			oDlgGeNf:nWidth := 700
			oDlgGeNf:nHeight := 400
			oDlgGeNf:lShowHint := .F.
			oDlgGeNf:lCentered := .T.
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta a getDados de "Geracao de NFs"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oDifnf := TWBrowse():New( 01,01,345,150/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {"X", STR0047, STR0048, STR0049, STR0050, STR0130 }/*[\{<aHeaders>\}]*/, {20, 35, 80, 35, 80,80}/*[\{<aColSizes>\}]*/, oDlgGeNf/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
			oDifnf:SetArray(aGerNF)
			oDifnf:bLine := {|| {if(aGerNF[oDifnf:nAt,1], oMarked, oNoMarked), aGerNF[oDifnf:nAt,2], aGerNF[oDifnf:nAt,3], aGerNF[oDifnf:nAt,4], aGerNF[oDifnf:nAt,5],aGerNF[oDifnf:nAt,6] } }
			oDifnf:bLDblClick := {|| FI020Mark( @oDifnf, @aGerNF  ) }
			oDifnf:bHeaderClick := {|x,y| if(y==1, F020MrkAll(@oDifnf, @aGerNF), FI020Ordem(@oDifnf, @aGerNF, y)) }
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Say "Processo"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcNF:= TSAY():Create(oDlgGeNf)
			oProcNF:cName := "oProcNF"
			oProcNF:cCaption := STR0006 //"Processo:"
			oProcNF:nLeft := 10
			oProcNF:nTop := 334
			oProcNF:nWidth := 70
			oProcNF:nHeight := 16
			oProcNF:lShowHint := .F.
			oProcNF:lReadOnly := .F.
			oProcNF:Align := 0
			oProcNF:lVisibleControl := .T.
			oProcNF:lWordWrap := .F.
			oProcNF:lTransparent := .F.
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Get "Processo"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcNF1:= TGET():Create(oDlgGeNf)
			oProcNF1:cName := "oProcNF1"
			oProcNF1:nLeft := 65
			oProcNF1:nTop := 332
			oProcNF1:nWidth := 80
			oProcNF1:nHeight := 21
			oProcNF1:lShowHint := .F.
			oProcNF1:Align := 0
			oProcNF1:cVariable := "cProcNF1"
			oProcNF1:bSetGet := {|u| If(PCount()>0,cProcNF1:=u,cProcNF1) }
			oProcNF1:lVisibleControl := .T.
			oProcNF1:lPassword := .F.
			oProcNF1:Picture := "@!"
			oProcNF1:lHasButton := .F.
			oProcNF1:bWhen := {|| .F.}
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Say "Data Emissao NF"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oDataNf:= TSAY():Create(oDlgGeNf)
			oDataNf:cName := "oDataNf"
			oDataNf:cCaption := STR0051 //"Data Emissใo NF:"
			oDataNf:nLeft := 200
			oDataNf:nTop := 334
			oDataNf:nWidth := 80
			oDataNf:nHeight := 16
			oDataNf:lShowHint := .F.
			oDataNf:lReadOnly := .F.
			oDataNf:Align := 0
			oDataNf:lVisibleControl := .T.
			oDataNf:lWordWrap := .F.
			oDataNf:lTransparent := .F.
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o get "Data Emissao NF"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oDataNf1:= TGET():Create(oDlgGeNf)
			oDataNf1:cName := "oDataNf1"
			oDataNf1:nLeft := 285
			oDataNf1:nTop := 332
			oDataNf1:nWidth := 80
			oDataNf1:nHeight := 21
			oDataNf1:lShowHint := .F.
			oDataNf1:Align := 0
			oDataNf1:cVariable := "dDataNf1"
			oDataNf1:bSetGet := {|u| If(PCount()>0,dDataNf1:=u,dDataNf1) }
			oDataNf1:lVisibleControl := .T.
			oDataNf1:lPassword := .F.
			oDataNf1:Picture := "@D"
			oDataNf1:lHasButton := .F.
			oDataNf1:bValid := {|| FI020VldDT(@dDataNf1,@oDataNf1)}
		   
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Botao "Gerar NFs"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oBtGera:= TButton():Create(oDlgGeNf)
			oBtGera:cName := "oBtGera"
			oBtGera:cCaption := STR0052 //"Gerar NF"
			oBtGera:nLeft := 450
			oBtGera:nTop := 330
			oBtGera:nWidth := 90
			oBtGera:nHeight := 25
			oBtGera:lShowHint := .F.
			oBtGera:lReadOnly := .F.
			oBtGera:Align := 0
			oBtGera:bAction := {|| Processa( { |lEnd| lValid:= FI020VLD( @aGerNF, @oDifnf, @dDataNf1,@oDataNf1 ),if(lValid,lRet := FRJ020NF(cSerie, aGerNF, dDataNf1),lRet:=.F.)}, STR0142 ) , If(lRet,oDlgGeNf:End(),lRet:=.F.) }     //Processando...

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o Botใo "Voltar"ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oBtVoltar:= TButton():Create(oDlgGeNf)
			oBtVoltar:cName 	:= "oBtVoltar"
			oBtVoltar:cCaption 	:= STR0033 //"Voltar"
			oBtVoltar:nLeft 	:= 550
			oBtVoltar:nTop 		:= 330
			oBtVoltar:nWidth 	:= 90
			oBtVoltar:nHeight 	:= 25
			oBtVoltar:lShowHint := .F.
			oBtVoltar:lReadOnly := .F.
			oBtVoltar:Align 	:= 0
			oBtVoltar:bAction 	:= {|| oDlgGeNf:End() }

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExibe (show) a dialog escolhidaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lGlobal
				aGerNF[1,1] := .T.
				oDifnf:Refresh()
				Eval(oBtGera:bAction)
				Eval(oBtVoltar:bAction)
			Else
				oDlgGeNf:Activate()
			EndIf
			
		Else
			MsgInfo(STR0053) //"Nใo hแ dados para gera็ใo de nota Fiscal"
		Endif
	Endif	
Else	
	MsgInfo(STR0054)   //"Para estแ Simula็ใo jแ foram geradas todas as Notas"
Endif

QRYVERFRK->( dbCloseArea() )

Return( lRet ) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRJ020NF  บAutor  ณAlberto Deviciente  บ Data ณ  19/Nov/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Notas Fiscais (Varios itens por NF)             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Frj020Nf(cSerie, aGerNF, dDataNf1)

nConfIt := FRK->FRK_CONITE
If nConfIt == 2
	//Gera Nota Fiscal com varios itens por nota
	Fi020VIte(cSerie, aGerNF, dDataNf1)
Else
	//Gera Nota Fiscal com varios 1 iten por nota
	Fi020UIte(cSerie, aGerNF, dDataNf1)
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020VIte บAutor  ณAlberto Deviciente  บ Data ณ  19/Nov/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Notas Fiscais (Varios itens por NF)             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020VIte(cSerie, aGerNF, dDataNf1)
Local aNotas		:= {}
Local aCabec		:= {}
Local aItem			:= {}
Local nValPed		:= 0
Local nValDeducao	:= 0
Local j				:= 0
Local nItemSD2		:= 0
Local n				:= 0
Local cQuery		:= "" 
Local cQuery1		:= ""
Local aItens		:= {}
Local aBloq			:= {}
Local cNota			:= ""   
Local dDtEfet
Local cHrEfet
Local cUsEfet 
Local cCurso		:=""
Local nRegs			:= 0
Local nInd			:= 0             
Local aStruSD2   	:= SD2->(dbStruct())
Local aStruSF2   	:= SF2->(dbStruct())
Local _aItens    	:= {}
Local aSF2RecNo  	:= {}
Local nProcTot		:= 0 
Local nCont			:= 0
Local cProduto		:= "" 
Local i				:= 0
Local lFaltadt      := .F.
Local lDif			:= .F.     
Local lOracle		:= "ORACLE"$Upper(TCGetDB())
Local cCountTot 	:= ""
Local lRespo		:= .F.
Local lidBoleto		:= .F.
Local cCdCli    	:= ""
Local cRaAluno      := ""
Local cCodTES 		:= ""
Local cOrderBy 		:= ""
Local aInRecFRK 	:= {}
Local cNumero		:= ""
Local cAgrup		:= ""
Local cCCusto		:= ""
Local cCValor		:= ""
Local cItemC		:= ""
Local cPdVen		:= ""
Local aAreaSA1		:= {}
Local aAreaSB1		:= {}
Local aArea			:= {}
Local aTitulos		:= {}
Local lGerou		:= .F.

aEval( aGerNF, {|x| nProcTot += if(x[1], 1, 0)} )
cCountTot := AllTrim(str(nProcTot))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre e seta areasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SB1")
dbSelectArea("SD2")
dbSelectArea("SA1")
dbSelectArea("FRK")
SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
SA1->(dbSetOrder(1)) 	//A1_FILIAL+A1_COD+A1_LOJA

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua( nProcTot )
IncProc()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime todas as notas dos Clientes marcadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nInd:=1 to len(aGerNF)
	
	If aGerNF[nInd,1]
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta cod. cli e cod RA e incrementa reguaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nCont++		
		IncProc( STR0055 +AllTrim(str(nCont)) + " / " +cCountTot) //"Gerando NF: "
		cCdCli 		:= aGerNF[nInd,2]
		cRaAluno 	:= aGerNF[nInd,4]		
		If !SA1->( dbSeek( xFilial("SA1")+cCdCli ) )
			MsgAlert(STR0056 + cCdCli + CHR(10)+CHR(10) + STR0057) //"Nao foi encontrado o Cliente: " "O processamento serแ abortado!"
			Return .F.
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSeleciona os itens ja agrupados deste Clienteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := "SELECT FRK_VALOR VALOR, FRK_PRODUT PRODUTO, FRK_TES TES, FRK_AGRUP AGRUP, "
		cQuery += "  FRK_CCUSTO, FRK_CLVL, FRK_ITEMCC, FRK_DEDUC DESCON,R_E_C_N_O_ RECFRK "  
		cQuery += "  FROM "+ RetSQLName("FRK")
		cQuery += " WHERE FRK_FILIAL  = '"+xFilial("FRK")+"'" 
		cQuery += "   AND FRK_NUMPRO  = '"+cNumPro+"'"
		cQuery += "   AND FRK_CLIENT  = '"+cCdCli+"'"
		cQuery += "   AND FRK_NOTA    = ' ' "
		cQuery += "   AND FRK_SERIE   = ' ' "
		cQuery += "   AND D_E_L_E_T_  = ' ' "
		cQuery += " ORDER BY FRK_FILIAL, FRK_CLIENT, FRK_NUMPRO, FRK_ITEM "
		cQuery := ChangeQuery(cQuery)                                   
		iif(Select("QRY080NF")>0,QRY080NF->(dbCloseArea()),Nil)
		dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080NF", .F., .F.) 
		
		if QRY080NF->( !EoF() )
			//Inicializa variaveis
			aCabec		:= {}
			aItem		:= {}
			aSF2RecNo   := {}
		 	nItemSD2	:= 0
		 	aInRecFRK	:= {}
	 	endif
	 	
		//Percorre os Itens a serem adicionados na NF				
		While QRY080NF->( !EoF() )
						
			if !SB1->( dbSeek( xFilial("SB1")+ QRY080NF->PRODUTO ) )
				MsgAlert(STR0058 + "("+QRY080NF->PRODUTO+")" + CHR(10)+CHR(10) + STR0059) //"Nใo foi encontrado o Produto: " "O processamento serแ abortado!"
				QRY080NF->(dbCloseArea())
				Return .F.
			endif
						
			cCodTES := QRY080NF->TES
			nValPed	:= QRY080NF->VALOR
			nValDeducao := Round(QRY080NF->DESCON,2)
			cAgrup  := QRY080NF->AGRUP			
			cCCusto	:= QRY080NF->FRK_CCUSTO
			cCValor	:= QRY080NF->FRK_CLVL
			cItemC	:= QRY080NF->FRK_ITEMCC
			

			aadd(aItem,{})
			nItemSD2++
						
			SF4->(DbSetOrder(1)) //F4_FILIAL+F4_CODIGO
			if !SF4->(DbSeek(xFilial("SF4") + cCodTES ))
				MsgAlert(STR0060 +cCodTES + CHR(10)+CHR(10) + STR0059 ) //"Nใo foi encontrado o TES: " "O processamento serแ abortado!"
				QRY080NF->( dbCloseArea() )
				Return .F.
			endif
			
			aAdd( aInRecFRK, QRY080NF->RECFRK)
			aAdd( aSF2RecNo, 0 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPonto de entrada para o cliente criar um pedido de venda customizado caso desejeณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 			If ExistBlock("Fi020PrvNf")
				aAreaSA1 := SA1->(getArea())
				aAreaSB1 := SB1->(getArea())
				aArea	 := getArea()
				cPdVen 	:= ExecBlock("Fi020PrvNf", .F., .F., { } )
				RestArea(aAreaSA1)
				RestArea(aAreaSB1)
				RestArea(aArea)
			Endif	
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta os itens da NF (Mexico)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If cPaisLoc == "MEX"
				cNumero := NxtSX5Nota( cSerie , .T. )
				
				For j := 1 to len(aStruSD2)		
					Do Case
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_FILIAL'
							Aadd(aItem[nItemSD2],{'D2_FILIAL'	,xFilial("SD2")		,Nil	})		// Filial

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DOC'
							Aadd( aItem[nItemSD2],{'D2_DOC'		,cNumero			,Nil	})		// Documento
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_SERIE'
							Aadd( aItem[nItemSD2],{'D2_SEIRE'	,cSerie				,Nil	})		// Serie
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TIPO'
							Aadd( aItem[nItemSD2],{'D2_TIPO'	,"N"				,Nil	})		// Tipo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLIENTE'
							Aadd( aItem[nItemSD2],{'D2_CLIENTE',SA1->A1_COD 		,Nil	})		// Cliente
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_LOJA'
							Aadd( aItem[nItemSD2],{'D2_LOJA'	,SA1->A1_LOJA		,Nil 	})		// Loja
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEM'
							Aadd( aItem[nItemSD2],{'D2_ITEM'	,StrZero(nItemSD2,2),Nil	})		// Item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_COD'
							Aadd( aItem[nItemSD2],{'D2_COD'		,SB1->B1_COD 		,Nil	})		// Produto
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_UM'
							Aadd( aItem[nItemSD2],{'D2_UM'		,SB1->B1_UM 		,Nil	})		// Unidade de medida
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_QUANT'
							Aadd( aItem[nItemSD2],{'D2_QUANT'	,1 					,Nil	})		// Quantidade
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRCVEN'
							Aadd( aItem[nItemSD2],{'D2_PRCVEN'	,nValPed			,Nil	}) 		// Preco unitario
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TOTAL'
							Aadd( aItem[nItemSD2],{'D2_TOTAL'	,nValPed  			,Nil  	}) 		// Valor total do item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRUNIT'
							Aadd( aItem[nItemSD2],{'D2_PRUNIT'	,nValPed  			,Nil	}) 		// Valor unitario do item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_EMISSAO'
							Aadd( aItem[nItemSD2],{'D2_EMISSAO'	,dDataBase			,Nil	})		// Emissao
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CF'
							Aadd( aItem[nItemSD2],{'D2_CF'		,SF4->F4_CF 		,Nil	})		// Codigo Fiscal    
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCON'
							Aadd( aItem[nItemSD2],{'D2_DESCON'	,nValDeducao 		,Nil	})		// Desc
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CODISS'
							Aadd( aItem[nItemSD2],{'D2_CODISS'	,SB1->B1_CODISS		,Nil	})	    // Codigo de imposto sobre servicos (ISS)
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TES'
							Aadd( aItem[nItemSD2],{'D2_TES'		,cCodTES			,Nil 	})		// TES

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CCUSTO'
							Aadd( aItem[nItemSD2],{'D2_CCUSTO'		,cCCusto		,Nil 	})	// Centro de Custo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLVL'
							Aadd( aItem[nItemSD2],{'D2_CLVL'		,cCValor		,Nil 	})	// Classe de Valor

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEMCC'
							Aadd( aItem[nItemSD2],{'D2_ITEMCC'		,cItemC			,Nil 	})	// Item Contabil
                                                          
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCEXT'
							Aadd( aItem[nItemSD2],{'D2_DESCEXT'		,' '			,Nil 	})		// Descricao externa
							
						/*
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_GRUPO'
							//Aadd( aItem[nItemSD2],{'D2_GRUPO'	,SB1->B1_GRUPO		,Nil 	})		// TES
                                               					
						Otherwise
							Aadd( aItem[nItemSD2],{aStruSD2[j][1], CriaVar(aStruSD2[j][1]) ,Nil	}) // demais campo da estrutura da tabela SD2 necessarios na criacao da nota fiscal sem pedido de vendas*/	
					EndCase
				Next J							
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta os itens da NF (Brasil)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Else // "BRA", "PTG", "COL"
				For j := 1 to len(aStruSD2)		
					Do Case
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_FILIAL'
							Aadd( aItem[nItemSD2], xFilial("SD2")	)		// Filial
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEM'
							Aadd( aItem[nItemSD2], StrZero(nItemSD2,2)	)	// Item
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_COD'
							Aadd( aItem[nItemSD2], SB1->B1_COD 	)			// Produto
	
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_UM'
							Aadd( aItem[nItemSD2], SB1->B1_UM 		)		// Unidade de medida
                                                         
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_QUANT'
							Aadd( aItem[nItemSD2],  1         		)		// Quantidade

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRCVEN'
							Aadd( aItem[nItemSD2], nValPed	   		) 		// Preco unitario
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TOTAL'
							Aadd( aItem[nItemSD2], nValPed    		) 		// Valor total do item

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TES'
							Aadd( aItem[nItemSD2], cCodTES 			)		// TES

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CF'
							Aadd( aItem[nItemSD2], SF4->F4_CF 		)		// Codigo Fiscal    
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCON'
							Aadd( aItem[nItemSD2],  nValDeducao		)		// Desconto 
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PEDIDO'
							Aadd( aItem[nItemSD2], cPdVen 		)		// Pedido de Venda

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLIENTE'
							Aadd( aItem[nItemSD2], SA1->A1_COD 	)			// Cliente
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_LOJA'
							Aadd( aItem[nItemSD2], SA1->A1_LOJA 	)		// Loja

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TP'
							Aadd( aItem[nItemSD2], SB1->B1_TIPO		)		// Tp Produto

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_EMISSAO'
							Aadd( aItem[nItemSD2], dDataBase  		)		// Emissao

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRUNIT'
							Aadd( aItem[nItemSD2], nValPed    		) 		// Valor unitario do item

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TIPO'
							Aadd( aItem[nItemSD2], "N"	        	)		// Tipo											

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CODISS'
							Aadd( aItem[nItemSD2], SB1->B1_CODISS 	)	    // Codigo de imposto sobre servicos (ISS)
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CCUSTO'
							Aadd( aItem[nItemSD2], 	cCCusto 		)		// Centro de Custo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLVL'
							Aadd( aItem[nItemSD2], cCValor 			)		// Classe de Valor

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEMCC'
							Aadd( aItem[nItemSD2], cItemC 			)		// Item Contabil
							
					   	Otherwise
							Aadd( aItem[nItemSD2], CriaVar(aStruSD2[j][1]) ) // demais campo da estrutura da tabela SD2 necessarios na criacao da nota fiscal sem pedido de vendas
						
					EndCase
				Next j
			EndIf

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a FRK, com o nro do item de NF referente ao registroณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea('FRK')
			FRK->(dbGoTo(QRY080NF->RECFRK))
			RecLock('FRK',.F.)
			FRK->FRK_NFITEM := Replicate("0",2-len(alltrim(str(nItemSD2)))) + alltrim(str(nItemSD2))
			FRK->(msUnlock())
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณProximo Itemณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤู
			QRY080NF->( dbSkip() )
		EndDo
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta o cabecalho da NFณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If cPaisLoc == "MEX"
			
			For j := 1 to len(aStruSF2)
				Do Case
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_FILIAL'
						Aadd( aCabec,{'F2_FILIAL'	, xFilial("SF2") 	})			// Filial
					
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_SERIE'
						Aadd( aCabec,{'F2_SERIE'	, cSerie 			})			// Serie					

					Case ALLTRIM(aStruSF2[j][1]) == 'F2_DOC'
						Aadd( aCabec,{'F2_DOC'		, cNumero 			})			// Numero					

					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENTE'
						Aadd( aCabec,{'F2_CLIENTE'	, SA1->A1_COD   	})			// Cliente

					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJA'
						Aadd( aCabec,{'F2_LOJA'		, SA1->A1_LOJA   	})			// Loja
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENT'
						Aadd( aCabec,{'F2_CLIENT'	, SA1->A1_COD    	})			// Cliente
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJENT'
						Aadd( aCabec,{'F2_LOJENT'	, SA1->A1_LOJA   	})			// Loja
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPO'
						Aadd( aCabec,{'F2_TIPO' 	, "N"        		})		    // Tipo (Normal)
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPOCLI'
						Aadd( aCabec,{'F2_TIPOCLI'	, SA1->A1_PESSOA 	})		    // Tipo de cliente (F=Pessoa Fisica; J=Pessoa Juridica)
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EMISSAO'
						Aadd( aCabec,{'F2_EMISSAO'	, dDataBase     	})		    // Data de emissao
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_COND'
						Aadd( aCabec,{'F2_COND'		, cCond	    		})	     	// Condicao de pagamento
											
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_HORA'
						Aadd( aCabec,{'F2_HORA'		, SubStr(Time(),1,5)})			// Hora do processamento
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EST'
						Aadd( aCabec,{'F2_EST'		, SA1->A1_EST   	}) 	        // Estado
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_NEXTDOC'
						Aadd( aCabec,{'F2_NEXTDOC'	, "      "      	})		    // Proximo docto
					 					
					Otherwise
						Aadd( aCabec,{aStruSF2[j][1], CriaVar(aStruSF2[j][1]) }) 	//Outros
				EndCase
			Next j
		Else // "BRA", "PTG", "COL"
			For j := 1 to len(aStruSF2)
				Do Case
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_FILIAL'
						Aadd( aCabec, xFilial("SF2") )			// Filial
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENTE'
						Aadd( aCabec, SA1->A1_COD    )			// Cliente
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJA'
						Aadd( aCabec, SA1->A1_LOJA   )			// Loja
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENT'
						Aadd( aCabec, SA1->A1_COD    )			// Cliente
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJENT'
						Aadd( aCabec, SA1->A1_LOJA   )			// Loja
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPO'
						Aadd( aCabec,     "N"        )		    // Tipo (Normal)
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPOCLI'
						Aadd( aCabec, SA1->A1_PESSOA )		    // Tipo de cliente (F=Pessoa Fisica; J=Pessoa Juridica)
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EMISSAO'
						Aadd( aCabec,  dDataBase     )		    // Data de emissao
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_COND'
						Aadd( aCabec,    cCond	     )	     	// Condicao de pagamento
																	
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_HORA'
						Aadd( aCabec, SubStr(Time(),1,5) )		// Hora do processamento
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_EST'
						Aadd( aCabec, SA1->A1_EST    ) 	        // Estado
						
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_NEXTDOC'
						Aadd( aCabec, "      "       )		    // Proximo docto

					Case ALLTRIM(aStruSF2[j][1]) == 'F2_TPNFEXP'
						Aadd( aCabec, " "       )		    	// TEMPORARIO - REMOVER FUTURAMENTE
					Case ALLTRIM(aStruSF2[j][1]) == 'F2_DTLANC'
						Aadd( aCabec, CtoD("  /  /    " ))    	// Data do lancamento
						
					Otherwise
						Aadd( aCabec, CriaVar(aStruSF2[j][1]) ) 
						// Campos excedentes do cabecalho da nota fiscal, necessarios na rotina mata461 
						// para geracao de nota sem pedido de venda.
				EndCase
			Next j
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPontos de Entrada para cliente alterar informacoes antes do ExecAutoณ
		//ณOu Adicionar campos de usuario.									   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If ExistBlock("Fi020Cabec")
			aCabec := ExecBlock("Fi020Cabec", .F., .F., {aCabec})
		Endif
		If ExistBlock("Fi020Itens")
			aItem := ExecBlock("Fi020Itens", .F., .F., {aItem})
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGera a NF   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SF2")
		If cPaisLoc == "MEX"
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณNOTA FISCAL MEXICOณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lGerou := .F.
			Mata467n(aCabec,aItem,3)
			if lMsErroAuto
				If Aviso(STR0155,STR0156,{STR0157,STR0158}) == 1 //Ocorreram erros na execu็ใo da rotina automatica de gera็ใo de notas fiscais. Deseja visualizar o log de inconsistencias ?
					MostraErro()
				EndIf
				lGerou := .F.
			Else
				cNota := cNumero
				lGerou := .T.
				dbSelectArea('SF2')
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial('SF2') + cNumero + cSerie))
								
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณSe for uma fatura global, deve atualizar o campo F2_GLOBALณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
					If lGlobal
						RecLock('SF2',.F.)
						SF2->F2_GLOBAL := "S"
						SF2->(msUnLock())
					EndIf
				EndIf
			EndIf
		Else // "BRA", "PTG", "COL"
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณNOTA FISCAL BRASILณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
			cNota := MaNfs2Nfs(,,SA1->A1_COD,SA1->A1_LOJA,cSerie,,,,,,,,,,,,,{|| .T.},aSF2RecNo,aItem,aCabec,.F.,{|| .T.},,{|| .T.})
			If !Empty(cNota)
				lGerou := .T.
			Else
				lGerou := .F.
			EndIf
		EndIf		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe nota foi gerada com exito, entao atualiza variaveisณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if !empty(cNota) .and. lGerou
			aTitulos := {}
			For i:=1 to len(aInRecFRK)
				
				// Atualiza a FRK com o numero da NF gerada
				FRK->(dbGoTo(aInRecFRK[i]) )
				RecLock("FRK",.F.)
				FRK->FRK_SERIE 	:= cSerie
				FRK->FRK_NOTA 	:= cNota
				FRK->FRK_DTFAT 	:= dDataNf1
				FRK->( msUnlock() )

				//Armazena o numero do Titulo
				aAdd(aTitulos,{FRK->FRK_NUMTIT,cNumPro,cCdCli,cSerie,cNota})
				
				// Atualiza a SE1 com o numero da NF gerada
		 		cQuery1 := " UPDATE " + RetSQLName("SE1")
		   		cQuery1 += " SET E1_SERIE = '"+ cSerie +"', E1_NUMNOTA = '"+ cNota +"'"
				cQuery1 += " WHERE E1_FILIAL  = '"+xFilial("SE1")+"'"
				cQuery1 += "   AND E1_NUMPRO  = '"+cNumPro+"'"
				cQuery1 += "   AND E1_CLIENTE = '"+ cCdCli +"'"
				If cAgrup == "B"
					cQuery1 += " AND E1_IDBOLET = "+alltrim(str(FRK->FRK_IDBOLE))
				Elseif cAgrup == "S"
					cQuery1 += " AND E1_NUM = '"+FRK->FRK_NUMTIT+"'"
				Elseif cAgrup == "A"
					cQuery1 += " AND E1_NUMRA = '"+ cRaAluno +"'"
				Elseif cAgrup ==  "P"
					cQuery1 += " AND (E1_PRODUTO = '"+FRK->FRK_PRODUT+"' OR E1_PRODUTO = ' ')"
				Endif
				cQuery1 += "  AND D_E_L_E_T_ = ' '"
				if TcSqlExec(cQuery1) < 0
					MsgStop( TcSqlError() ) //Retornando erro caso ocorra
				else
					TCSQLExec("commit")
				EndIf
			Next i
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGuarda a nota gerada no array de notasณ		
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If cPaisLoc == "MEX"
				aAdd(aNotas,{cSerie,cNota})			
			EndIf
	    Endif
	    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de entrada executado apos a geracao da NF ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If ExistBlock("Fi020PosNf")
			aAreaSA1 := SA1->(getArea())
			aAreaSB1 := SB1->(getArea())
			aArea	 := getArea()
			ExecBlock("Fi020PosNf", .F., .F., {aTitulos} )
			RestArea(aAreaSA1)
			RestArea(aAreaSB1)
			RestArea(aArea)
		Endif	

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณReinicializa variaveis e pula para proximo cliente marcadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aTitulos	:= {}
		aCabec		:= {}
		aItem		:= {}
		aSF2RecNo   := {}
	 	nItemSD2	:= 0
		aInRecFRK   := {}		
		QRY080NF->( dbCloseArea() )
	Endif
Next nInd

dDtEfet	:= dDataNf1
cHrEfet	:= Time()
cUsEfet	:= Subs( cUsuario, 7, TamSX3("FRJ_USGENF")[1] )

FRJ->(DbSetOrder( 1 ) ) //FRJ_FILIAL+FRJ_NUMPRO
FRJ->(DbSeek(xfilial("FRJ")+ cNumPro))

//Atualiza o Status do Processo para "Nota Gerada"
RecLock("FRJ",.F.)
FRJ->FRJ_STATUS	:= Iif(!lGlobal,Iif(Fi020FatOk(FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE),"4","2"),"3") //2=Nota Gerada
FRJ->FRJ_DTGENF	:= dDtEfet
FRJ->FRJ_HRGENF	:= cHrEfet
FRJ->FRJ_USGENF	:= cUsEfet
FRJ->( msUnlock() ) 

//Atualiza os campos de impostos da SE1
If cPaisLoc == "MEX" .and. len(aNotas) > 0
	For i := 1 to len(aNotas)
		dbSelectarea("SF2")	
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(xFilial('SF2') + aNotas[i,2] + aNotas[i,1]))
			ClsUpdImp(aNotas[i,2],aNotas[i,1])
		Endif
	Next i
EndIf

//Exibe mensagem de alerta ao usuario 
If !Empty(cNota)
	RecLock("FRJ",.F.)
	If !lGlobal .and. Fi020FatOk(FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE)
		FRJ->FRJ_STATUS	:= 	"4"
	ElseIf !lGlobal .and. !Fi020FatOk(FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE)	
		FRJ->FRJ_STATUS	:= 	"2"
	ElseIf lGlobal
		FRJ->FRJ_STATUS	:= 	"3"
	EndIf
	FRJ->(msUnlock())
	MsgInfo(STR0061) 	//"Gerado com Sucesso."
Else
	MsgAlert(STR0138) 	//'Ocorreram erros durante a gera็ใo das notas fiscais'
EndIF

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020Mark บAutor  ณ Alberto Deviciente บ Data ณ 18/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de duplo click na ListBox.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Mark( oList, aArray )

aArray[oList:nAt,1] := !aArray[oList:nAt,1]
oList:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020OrdemบAutor  ณ Alberto Deviciente บ Data ณ 19/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOrdena o List conforme coluna clicada.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Ordem( oList, aArray, nColClick )

Static nColAnt

if nColAnt == nil
	nColAnt := 0
endif

if nColAnt <> nColClick
	Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] }) //Ordena o array
	oList:Refresh()
	nColAnt := nColClick
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020CON  บAutor  ณAlberto Deviciente  บ Data ณ 17/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama a consulta                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FI020CON()  
Local lRet := .T.

lGlobal := Iif(FRJ->FRJ_STATUS=='3',.T.,.F.)

Processa( { |lEnd| lRet := FRJ020CON()}, STR0062) //"Aguarde o processamento..." 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRJ020CON บAutor  ณAlberto Deviciente  บ Data ณ 17/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta Simulacao.                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FRJ020CON()
Local aLotes	:= {}
Local aHedNF	:= {}
Local aIteNF	:= {}
Local cData1	:= FRJ->FRJ_DTSIMU
Local cHora1	:= FRJ->FRJ_HRSIMU
Local cUser1	:= FRJ->FRJ_USSIMU
Local cProc1	:= FRJ->FRJ_NUMPRO
Local cQuant1	:= ""  
Local cQutAlu1	:= "" 
Local cValor1	:= space(TamSx3("FRK_VALOR")[1]) 
Local cQutNF1	:= ""
Local oAluno,oInfPro,oData,oData1,oHora,oHora1,oUser,oUser1,oQuant,oQuant1,oQutAlu,oQutAlu1,oValor,oValor1,oQutNF,oQutNF1,oBtFil,oBtVoltar,oBtVisNf,oBtEx
Local cQuery 	:= ""
Local nPos		:= 0
Local nVlrTot	:= 0
Private oItenNF 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o valor total das NFsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FI020Tota(@cQuant1, @cQutAlu1, @cValor1, @cQutNF1 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os dados (Header e Itens) da NFณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT FRK_CLIENT CLIENTE, FRK_NUMPRO PROCESSO, FRK_LOTE LOTE, FRK_VALOR VALOR, "
cQuery += "  FRK_DTFAT FAT, FRK_SERIE SERIE, FRK_NOTA NOTA, FRK_PRODUT, FRK_ITEM "
cQuery += "  FROM "+RetSQLName("FRK")+" FRK, "
cQuery += "       "+RetSQLName("SA1")+" SA1 "
cQuery += " WHERE FRK_FILIAL = '" + xFilial("FRK") + "'"
cQuery += "   AND A1_FILIAL  = '" + xFilial("SA1") + "'"
cQuery += "   AND FRK_NUMPRO = '" + FRJ->FRJ_NUMPRO + "'" 
cQuery += "   AND FRK_LOTE = '" + FRJ->FRJ_LOTE + "'"
cQuery += "   AND FRK_CLIENT = A1_COD"
cQuery += "   AND FRK.D_E_L_E_T_ = ' '"
cQuery += "   AND SA1.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY FRK_NUMPRO "
cQuery := ChangeQuery( cQuery )
iif(Select('QRYCON')>0,QRYCON->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYCON", .F., .F.)
TCSetField( "QRYCON", "VALOR"  , "N", TamSx3("FRK_VALOR")[1], 2 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Headerณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
QRYCON->(dbGoTop())
While QRYCON->(!Eof())
 	
 	If aScan(aLotes,QRYCON->PROCESSO+QRYCON->LOTE+QRYCON->CLIENTE) <= 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualiza o valor total com a soma dos itens encontradosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        nPos := 0
        nPos := aScan(aHedNF, { |x| alltrim(x[3])  == QRYCON->CLIENTE } )
        if nPos > 0
         	aHedNF[nPos,3] := Transform(Round(nVlrTot,2) , PesqPict("FRK","FRK_VALOR")) 
		EndIf
  
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdiciona o novo item no arrayณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Aadd(aHedNF, { 	QRYCON->CLIENTE,; 													//01 - Cod. Cliente
		 				Posicione("SA1",1,xFilial("SA1")+QRYCON->CLIENTE, "A1_NOME"),;		//02 - Nome do Cliente
		 				Transform(Round(QRYCON->VALOR,2), PesqPict("FRK","FRK_VALOR")),; 	//03 - Valor
		 				alltrim(QRYCON->SERIE),;											//04 - Serie da Nota Fiscal
		 				alltrim(QRYCON->NOTA),; 											//05 - Numero da Nota Fiscal
		 				sTod(QRYCON->FAT),;													//06 - Data da Nota Fiscal
		 				QRYCON->FRK_PRODUT } )												//07 - Produto
		 				
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณContabiliza o valor do itemณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nVlrTot := QRYCON->VALOR
		
		aAdd(aLotes,QRYCON->PROCESSO+QRYCON->LOTE+QRYCON->CLIENTE)
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณContabiliza o valor do itemณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		nVlrTot += QRYCON->VALOR	
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualiza o valor total com a soma dos itens encontradosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        nPos := 0
        nPos := aScan(aHedNF, { |x| alltrim(x[1])  == QRYCON->CLIENTE } )
        if nPos > 0
         	aHedNF[nPos,3] := Transform(Round(nVlrTot,2) , PesqPict("FRK","FRK_VALOR")) 
        EndIf
	EndIf
 
	QRYCON->(DbSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta Itensณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
QRYCON->(dbGoTop())
While QRYCON->(!Eof())

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdiciona o novo item no arrayณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		Aadd(aIteNF, { QRYCON->FRK_ITEM,; 															//01 - Item
		 				QRYCON->FRK_PRODUT,; 														//02 - Produto
		 				alltrim(Posicione('SB1',1,xFilial('SB1')+QRYCON->FRK_PRODUT,'B1_DESC')),;	//03 - Cod. Cliente
		 				Transform(Round(QRYCON->VALOR,2), PesqPict("FRK","FRK_VALOR")),; 			//05 - Valor
		 				alltrim(QRYCON->SERIE),;													//06 - Serie da Nota Fiscal
		 				alltrim(QRYCON->NOTA),; 													//07 - Numero da Nota Fiscal
		 				sTod(QRYCON->FAT),;															//08 - Data da Nota Fiscal
		 				QRYCON->FRK_PRODUT } )														//09 - Produto
		 				 
	QRYCON->(dbSkip())
EndDo
QRYCON->(dbCloseArea())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona uma linha em branco na aCols caso retorno da query seja vazioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(aHedNF)
 	aHedNF 	:= { {"","","","","","",""} }
	aIteNF	:= { {"","","","","","",""} }
Endif	


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ    Monta a interface grafica    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a dialog principal (formulario)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCon := MSDIALOG():Create()
oDlgCon:cName 		:= "oDlgCon"
oDlgCon:cCaption 	:= STR0063 //"Consultar Simula็ใo"
oDlgCon:nLeft 		:= 0
oDlgCon:nTop 		:= 0
oDlgCon:nWidth 		:= 850
oDlgCon:nHeight	 	:= 650
oDlgCon:lShowHint 	:= .F.
oDlgCon:lCentered 	:= .T.
oDlgCon:bInit 		:= {|| EnchoiceBar(oDlgCon, {|| oDlgCon:End()} , {|| oDlgCon:End()},, {/*aButons*/} ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Header NF"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxHead := TGROUP():Create(oDlgCon)
oBoxHead:cName 			:= "oBoxHead"
oBoxHead:cCaption 		:= STR0136 //"Header NF"
oBoxHead:nLeft 			:= oDlgCon:nLeft + 8
oBoxHead:nTop 			:= oDlgCon:nTop + 30
oBoxHead:nWidth 		:= oDlgCon:nWidth - 20
oBoxHead:nHeight 		:= 140
oBoxHead:lShowHint		:= .F.
oBoxHead:lReadOnly		:= .F.
oBoxHead:Align 	  		:= 0
oBoxHead:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados "Header NFs"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู																						//"Cliente","Nome","Valor","Serie","Nota","Emissใo"
oHeadNF := TWBrowse():New( 23 /*<nRow>*/, 06/*<nCol>*/, 410/*<nWidth>*/, 60/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0028,STR0103,STR0133,STR0095,STR0107,STR0108}/*[\{<aHeaders>\}]*/, {50,100,30,40,25,TamSx3("FRK_NOTA")[1]+20,TamSx3("FRK_DTFAT")[1]+ 15}/*[\{<aColSizes>\}]*/, oDlgCon/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oHeadNF:SetArray(aHedNF)
oHeadNF:bLine 		:= {|| { aHedNF[oHeadNF:nAt,1], aHedNF[oHeadNF:nAt,2],aHedNF[oHeadNF:nAt,3],aHedNF[oHeadNF:nAt,4],aHedNF[oHeadNF:nAt,5],aHedNF[oHeadNF:nAt,6] } }
oHeadNF:blClicked	:= {|| Fi020LoadI(aHedNF[oHeadNF:nAt,1],FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE,@aIteNF) }
oHeadNF:bLDblClick	:= {|| Fi020LoadI(aHedNF[oHeadNF:nAt,1],FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE,@aIteNF) }
oHeadNF:bChange		:= {|| Fi020LoadI(aHedNF[oHeadNF:nAt,1],FRJ->FRJ_NUMPRO,FRJ->FRJ_LOTE,@aIteNF) }
oHeadNF:bLDblClick := {|| FI20Tit(aHedNF[oHeadNF:nAt,1], cProc1 )}  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInsere o Box "Itens NF"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxIten := TGROUP():Create(oDlgCon)
oBoxIten:cName 			:= "oBoxHead"
oBoxIten:cCaption 		:= STR0137 //"Itens NF"
oBoxIten:nLeft 			:= oBoxHead:nLeft 
oBoxIten:nTop 			:= oBoxHead:nTop + oBoxHead:nHeight + 13 
oBoxIten:nWidth 		:= oBoxHead:nWidth
oBoxIten:nHeight 		:= 270
oBoxIten:lShowHint		:= .F.
oBoxIten:lReadOnly		:= .F.
oBoxIten:Align 	  		:= 0
oBoxIten:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados "Itens NFs"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู																						 //"Iten","Cod. Produto","Desc. Produto","Valor","Serie","Nota","Emissใo"
oItenNF := TWBrowse():New( 100 /*<nRow>*/, 06/*<nCol>*/, 410/*<nWidth>*/, 120/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0132,STR0134,STR0135,STR0091,STR0095,STR0107,STR0108}/*[\{<aHeaders>\}]*/, {50,100,30,40,25,TamSx3("FRK_NOTA")[1]+20,TamSx3("FRK_DTFAT")[1]+ 15}/*[\{<aColSizes>\}]*/, oDlgCon/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oItenNF:SetArray(aIteNF)
oItenNF:bLine := {|| { aIteNF[oItenNF:nAt,1], aIteNF[oItenNF:nAt,2],aIteNF[oItenNF:nAt,3],aIteNF[oItenNF:nAt,4],aIteNF[oItenNF:nAt,5],aIteNF[oItenNF:nAt,6],aIteNF[oItenNF:nAt,7] } }
oItenNF:bLDblClick := {|| FI20Tit(aHedNF[oHeadNF:nAt,1], cProc1, aIteNF[oItenNF:nAt,1] )}  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Informacoes da Simulacao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oInfPro:= TGROUP():Create(oDlgCon)
oInfPro:cName 		:= "oInfPro"
oInfPro:cCaption 	:= STR0064 //" Informa็๕es da Simula็ใo"
oInfPro:nWidth 		:= oDlgCon:nWidth - 24
oInfPro:nHeight 	:= 125
oInfPro:nLeft 		:= oDlgCon:nLeft + 8
oInfPro:nTop 		:= oDlgCon:nHeight - oInfPro:nHeight - 70 
oInfPro:lShowHint 	:= .F. 
oInfPro:lReadOnly 	:= .F.
oInfPro:Align 		:= 0
oInfPro:lVisibleControl := .T.  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o box "Processo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oProcesso := TSAY():Create(oDlgCon)
oProcesso:cName 	:= "oProcesso"
oProcesso:cCaption 	:= STR0006 //"Processo:"
oProcesso:nLeft 	:= oInfPro:nLeft + 20
oProcesso:nTop 		:= oInfPro:nTop + 16
oProcesso:nWidth 	:= 70
oProcesso:nHeight 	:= 16
oProcesso:lShowHint := .F.
oProcesso:lReadOnly := .F.
oProcesso:Align 	:= 0
oProcesso:lVisibleControl := .T.
oProcesso:lWordWrap := .F.
oProcesso:lTransparent := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "Processo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oProcesso1 := TGET():Create(oDlgCon)
oProcesso1:cName 		:= "oProcesso1"
oProcesso1:nLeft 		:= oProcesso:nLeft + oProcesso:nWidth + 10
oProcesso1:nTop 		:= oProcesso:nTop - 1
oProcesso1:nWidth 		:= 90
oProcesso1:nHeight 		:= 21
oProcesso1:lShowHint 	:= .F.
oProcesso1:Align 		:= 0
oProcesso1:cVariable 	:= "cProc1"
oProcesso1:bSetGet 		:= {|u| If(PCount()>0,cProc1:=u,cProc1) }
oProcesso1:lPassword 	:= .F.
oProcesso1:lHasButton 	:= .F.
oProcesso1:bWhen 		:= {|| .F.}
oProcesso1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Data:"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oData := TSAY():Create(oDlgCon)
oData:cName 		:= "oData"
oData:cCaption 		:= STR0065 //"Data:"
oData:nLeft 		:= oProcesso:nLeft
oData:nTop 			:= oProcesso:nTop + 27
oData:nWidth 		:= 70
oData:nHeight 		:= 16
oData:lShowHint 	:= .F.
oData:lReadOnly 	:= .F.
oData:Align 		:= 0
oData:lWordWrap 	:= .F.
oData:lTransparent 	:= .F.
oData:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "Data"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oData1 := TGET():Create(oDlgCon)
oData1:cName 		:= "oData1"
oData1:nWidth 		:= 70
oData1:nHeight 		:= 21
oData1:nLeft 		:= oData:nLeft + oData:nWidth + 10
oData1:nTop 		:= oData:nTop - 1
oData1:lShowHint	:= .F.
oData1:Align 		:= 0
oData1:cVariable 	:= "cData1"
oData1:bSetGet 		:= {|u| If(PCount()>0,cData1:=u,cData1) }
oData1:lPassword 	:= .F.
oData1:Picture 		:= "@D"
oData1:lHasButton 	:= .F.
oData1:bWhen 		:= {|| .F.}
oData1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Hora"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oHora := TSAY():Create(oDlgCon)
oHora:cName 		:= "oHora"
oHora:cCaption 		:= STR0066 //"Hora:"
oHora:nWidth 		:= 70
oHora:nHeight 		:= 16
oHora:nLeft 		:= oData:nLeft
oHora:nTop 			:= oData:nTop + 27
oHora:lShowHint 	:= .F.
oHora:lReadOnly 	:= .F.
oHora:Align 		:= 0
oHora:lWordWrap 	:= .F.
oHora:lTransparent 	:= .F.
oHora:lVisibleControl := .T.
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Hora"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oHora1 := TGET():Create(oDlgCon)
oHora1:cName 		:= "oHora1"
oHora1:nWidth 		:= 70
oHora1:nHeight 		:= 21
oHora1:nLeft 		:= oHora:nLeft + oHora:nWidth + 10
oHora1:nTop 		:= oHora:nTop - 1
oHora1:lShowHint	:= .F.
oHora1:Align 		:= 0
oHora1:cVariable 	:= "cHora1"
oHora1:bSetGet 		:= {|u| If(PCount()>0,cHora1:=u,cHora1) }
oHora1:lPassword 	:= .F.
oHora1:lHasButton 	:= .F. 
oHora1:bWhen 		:= {|| .F.}
oHora1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Usuario"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oUser := TSAY():Create(oDlgCon)
oUser:cName 		:= "oUser"
oUser:cCaption 		:= STR0067 //"Usuแrio:"
oUser:nWidth 		:= 70
oUser:nHeight 		:= 16
oUser:nLeft 		:= oHora:nLeft
oUser:nTop 			:= oHora:nTop + 27
oUser:lShowHint 	:= .F.
oUser:lReadOnly 	:= .F.
oUser:Align 		:= 0
oUser:lWordWrap 	:= .F.
oUser:lTransparent 	:= .F.
oUser:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Get "Usuarios"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oUser1 := TGET():Create(oDlgCon)
oUser1:cName 		:= "oUser1"
oUser1:nWidth 		:= 200
oUser1:nHeight 		:= 21
oUser1:nLeft 		:= oUser:nLeft + oUser:nWidth + 10
oUser1:nTop 		:= oUser:nTop - 1
oUser1:lShowHint 	:= .F.
oUser1:Align 		:= 0
oUser1:cVariable 	:= "cUser1"
oUser1:bSetGet 		:= {|u| If(PCount()>0,cUser1:=u,cUser1) }
oUser1:lPassword 	:= .F.
oUser1:lHasButton 	:= .F.
oUser1:bWhen 		:= {|| .F.}
oUser1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Qtd Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQuant := TSAY():Create(oDlgCon)
oQuant:cName 		:= "oQuant"
oQuant:cCaption 	:= STR0068 //"Qtde. Tํtulos:"
oQuant:nLeft 		:= oInfPro:nWidth / 2
oQuant:nTop 		:= oProcesso:nTop
oQuant:nWidth 		:= 70
oQuant:nHeight 		:= 16
oQuant:lShowHint 	:= .F.
oQuant:lReadOnly 	:= .F.
oQuant:Align 		:= 0
oQuant:lWordWrap 	:= .F.
oQuant:lTransparent := .F.
oQuant:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Qtd Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQuant1 := TGET():Create(oDlgCon)
oQuant1:cName 		:= "oQuant1"
oQuant1:nLeft 		:= oQuant:nLeft + oQuant:nWidth + 10
oQuant1:nTop 		:= oQuant:nTop - 1
oQuant1:nWidth 		:= 90
oQuant1:nHeight 	:= 21
oQuant1:lShowHint 	:= .F.
oQuant1:Align 		:= 0
oQuant1:cVariable 	:= "cQuant1"
oQuant1:bSetGet 	:= {|u| If(PCount()>0,cQuant1:=u,cQuant1) }
oQuant1:lPassword 	:= .F.
oQuant1:lHasButton	:= .F.
oQuant1:bWhen 		:= {|| .F.}
oQuant1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Qtd Alunos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQutAlu:= TSAY():Create(oDlgCon)
oQutAlu:cName 		:= "oQutAlu"
oQutAlu:cCaption	:= STR0069 //"Qtde. Alunos:"
oQutAlu:nLeft 		:= oQuant:nLeft
oQutAlu:nTop 		:= oQuant:nTop + 27
oQutAlu:nWidth 		:= 70
oQutAlu:nHeight 	:= 16
oQutAlu:lShowHint 	:= .F.
oQutAlu:lReadOnly 	:= .F.
oQutAlu:Align 		:= 0
oQutAlu:lWordWrap 	:= .F.
oQutAlu:lTransparent:= .F.
oQutAlu:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Qtd Alunos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQutAlu1:= TGET():Create(oDlgCon)
oQutAlu1:cName 		:= "oQutAlu1"
oQutAlu1:nLeft 		:= oQutAlu:nLeft + oQutAlu:nWidth + 10
oQutAlu1:nTop 		:= oQutAlu:nTop - 1
oQutAlu1:nWidth 	:= 90
oQutAlu1:nHeight 	:= 21
oQutAlu1:lShowHint 	:= .F.
oQutAlu1:Align 		:= 0
oQutAlu1:cVariable 	:= "cQutAlu1"
oQutAlu1:bSetGet 	:= {|u| If(PCount()>0,cQutAlu1:=u,cQutAlu1) }
oQutAlu1:lPassword 	:= .F.
oQutAlu1:lHasButton := .F. 
oQutAlu1:bWhen := {|| .F.}
oQutAlu1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Valor Total"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oValor:= TSAY():Create(oDlgCon)
oValor:cName 		:= "oValor"
oValor:cCaption 	:= STR0070 //"Valor Total:"
oValor:nLeft 		:= oQutAlu:nLeft
oValor:nTop 		:= oQutAlu:nTop + 27
oValor:nWidth 		:= 70
oValor:nHeight 		:= 16
oValor:lShowHint 	:= .F.
oValor:lReadOnly 	:= .F.
oValor:Align 		:= 0
oValor:lWordWrap 	:= .F.
oValor:lTransparent := .F.
oValor:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Valor Total"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oValor1:= TGET():Create(oDlgCon)
oValor1:cName 		:= "oValor1"
oValor1:nLeft 		:= oValor:nLeft + oValor:nWidth + 10
oValor1:nTop 		:= oValor:nTop - 1
oValor1:nWidth 		:= 90
oValor1:nHeight 	:= 21
oValor1:lShowHint 	:= .F.
oValor1:Align 		:= 0
oValor1:cVariable 	:= "cValor1"
oValor1:bSetGet 	:= {|u| If(PCount()>0,cValor1:=u,cValor1) }
oValor1:lPassword 	:= .F.
oValor1:lHasButton 	:= .F.   
oValor1:bWhen 		:= {|| .F.}
oValor1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Qtd NFs"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQutNF:= TSAY():Create(oDlgCon)
oQutNF:cName 		:= "oQutNF"                    
oQutNF:cCaption 	:= STR0071 //"Qtde. Nfs:"
oQutNF:nLeft 		:= oValor:nLeft
oQutNF:nTop 		:= oValor:nTop + 27
oQutNF:nWidth 		:= 70
oQutNF:nHeight 		:= 16
oQutNF:lShowHint 	:= .F.
oQutNF:lReadOnly 	:= .F.
oQutNF:Align 		:= 0
oQutNF:lWordWrap 	:= .F.
oQutNF:lTransparent := .F.
oQutNF:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Qtd NFs"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oQutNF1:= TGET():Create(oDlgCon)
oQutNF1:cName 		:= "oQutNF1"
oQutNF1:nLeft 		:= oQutNF:nLeft + oQutNF:nWidth + 10
oQutNF1:nTop 		:= oQutNF:nTop - 1
oQutNF1:nWidth 		:= 90
oQutNF1:nHeight 	:= 21
oQutNF1:lShowHint 	:= .F.
oQutNF1:Align 		:= 0
oQutNF1:cVariable 	:= "cQutNF1"
oQutNF1:bSetGet 	:= {|u| If(PCount()>0,cQutNF1:=u,cQutNF1) }
oQutNF1:lPassword 	:= .F.
oQutNF1:lHasButton 	:= .F.
oQutNF1:bWhen 		:= {|| .F.} 
oQutNF1:lVisibleControl := .T.
 
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao "Filtro Utilizado"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
/*
oBtFil:= TButton():Create(oDlgCon)
oBtFil:cName 		:= "oBtFil"
oBtFil:cCaption		:= STR0073 //"Filtro Utilizado"
oBtFil:nLeft 		:= oInfPro:nLeft + oInfPro:nWidth - 290
oBtFil:nTop 		:= oInfPro:nTop  + oInfPro:nHeight + 10
oBtFil:nWidth 		:= 90
oBtFil:nHeight 		:= 25
oBtFil:lShowHint	:= .F.
oBtFil:lReadOnly	:= .F.
oBtFil:Align 		:= 0
oBtFil:bAction 		:= {|| FRJ020Man() }
*/
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao "Exportar Excel"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtEx:= TButton():Create(oDlgCon)
oBtEx:cName 		:= "oBtEx"
oBtEx:cCaption 		:= STR0072 //" Exportar Excel"
oBtEx:nLeft 		:= oInfPro:nLeft + oInfPro:nWidth - 190
oBtEx:nTop 			:= oInfPro:nTop  + oInfPro:nHeight + 10
oBtEx:nWidth		:= 90
oBtEx:nHeight 		:= 25
oBtEx:lShowHint 	:= .F.
oBtEx:lReadOnly 	:= .F.
oBtEx:Align 		:= 0
oBtEx:bAction 		:= {|| FI020Excel(aHedNF) }


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe o botao "Visualizar NF's"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtVisNf:= TButton():Create(oDlgCon)
oBtVisNf:cName 		:= "oBtVisNf"
oBtVisNf:cCaption 	:= STR0127 //"Visualizar NFs"
oBtVisNf:nLeft 		:= oInfPro:nLeft + oInfPro:nWidth - 90
oBtVisNf:nTop 		:= oInfPro:nTop  + oInfPro:nHeight + 10
oBtVisNf:nWidth 	:= 90
oBtVisNf:nHeight 	:= 25
oBtVisNf:lShowHint 	:= .F.
oBtVisNf:lReadOnly 	:= .F.
oBtVisNf:Align 		:= 0
oBtVisNf:bAction 	:= {|| FI20FilNf() }
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a telaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCon:Activate()   

Return .T. 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020LoadIบAutor  ณCesar A. Bianchi    บ Data ณ  20/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega o array de itens da consulta simulacao              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020LoadI(cCodCli,cCodPro,cCodLote,aIteNF)
Local aArea 	:= getArea()
Local cQuery    := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os dados (Header e Itens) da NFณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cCodCli) .and. !Empty(cCodPro) .and. !Empty(cCodLote) .and. ValType(oItenNF) == 'O'
	cQuery := "SELECT FRK_NUMRA RA, FRK_CLIENT CLIENTE, FRK_NUMPRO PROCESSO, FRK_VALOR VALOR, "
	cQuery += " FRK_DTFAT FAT, FRK_SERIE SERIE, FRK_NOTA NOTA, FRK_PRODUT, FRK_ITEM "
	cQuery += "  FROM "+RetSQLName("FRK")+" FRK, "
	cQuery += "       "+RetSQLName("SA1")+" SA1 "
	cQuery += " WHERE FRK_FILIAL = '" + xFilial("FRK") + "'"
	cQuery += "   AND A1_FILIAL  = '" + xFilial("SA1") + "'"
	cQuery += "   AND FRK_CLIENT = '" + cCodCli + "'"
	cQuery += "   AND FRK_NUMPRO = '" + cCodPro + "'"
	cQuery += "   AND FRK_LOTE = '" + cCodLote + "'"
	cQuery += "   AND FRK_CLIENT = A1_COD"
	cQuery += "   AND FRK.D_E_L_E_T_ = ' '"
	cQuery += "   AND SA1.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY FRK_NUMRA "
	cQuery := ChangeQuery( cQuery )
	iif(Select('QRYLOA')>0,QRYLOA->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYLOA", .F., .F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe resultado eh vazio, entao adiciona linha em branco. ณ
	//ณDo contrario, limpa o array para comecar a popula-lo   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If QRYLOA->(Eof())
		aIteNF	:= { {"","","","","","","",""} }	
	Else
		aIteNF	:= {}	
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPreenche o array de itensณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While QRYLOA->(!Eof())			
				
		Aadd(aIteNF, { QRYLOA->FRK_ITEM,; 															//01 - Item
		 				QRYLOA->FRK_PRODUT,; 														//02 - Produto
		 				alltrim(Posicione('SB1',1,xFilial('SB1')+QRYLOA->FRK_PRODUT,'B1_DESC')),; //03 - Desc Produto
		 				Transform(Round(QRYLOA->VALOR,2), PesqPict("FRK","FRK_VALOR")),; 			//05 - Valor
		 				alltrim(QRYLOA->SERIE),;													//06 - Serie da Nota Fiscal
		 				alltrim(QRYLOA->NOTA),; 													//07 - Numero da Nota Fiscal
		 				sTod(QRYLOA->FAT),;															//08 - Data da Nota Fiscal
		 				QRYLOA->FRK_PRODUT })														//09 - Produto
			
		 QRYLOA->(dbSkip())
	EndDo
Endif
iif(Select('QRYLOA')>0,QRYLOA->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a grid de itensณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(oItenNF) == "O"
	oItenNF:SetArray(aIteNF)
	oItenNF:bLine := {|| { aIteNF[oItenNF:nAt,1], aIteNF[oItenNF:nAt,2],aIteNF[oItenNF:nAt,3],aIteNF[oItenNF:nAt,4],aIteNF[oItenNF:nAt,5],aIteNF[oItenNF:nAt,6],aIteNF[oItenNF:nAt,7] } }
	oItenNF:Refresh() 
EndIf

RestArea(aArea)
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020LoadAบAutor  ณCesar A. Bianchi    บ Data ณ  16/03/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a funcao de carregamento de alunos/titulos          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fi020LoadA()

//Carrega Alunos
CursorWait()
MsgRun(STR0173,,{ || FI020Add() } )  //"Carregando Alunos.."
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020Add  บAutor  ณAlberto Deviciente  บ Data ณ 11/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona o aluno selecionado no objeto oAlunos, para o      บฑฑ
ฑฑบ          ณfiltro.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FI020Add()
Local cQuery 	:= ""
Local nInd 	 	:= 1
Local cRa 	 	:= ""
Local aRAs 		:= {}
Local nQtdAlunos:= 0
Local cInPref   := ""
Local cNomeAlu	:= ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine os prefixos que serao considerados na buscaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEval( aPrefixos, {|x| if( x[1], cInPref += "'"+x[2]+"',", nil )} )
if empty(cInPref)
	cInPref := "' '"
else
	cInPref := Left( cInPref, Len(cInPref)-1 )
endif

//Limpa objetos
aCols := Fi020NLine()
Fi020ZapTrb()
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca Alunos a partir dos parametros informadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT DISTINCT SE1.E1_NUMRA NUMRA "
cQuery += " FROM " + RetSQLName("SE1") + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '"+xFilial("SE1")+"'"
If !Empty(cRAAlu)
	//Pesquisa feita com RA especifico
	cQuery += "	AND SE1.E1_NUMRA = '" + cRAAlu + "'"							
Else
	//Pesquisa feita sem RA especifico
	cQuery += "   AND SE1.E1_NUMRA <> ' ' "
EndIf
cQuery += "   AND SE1.E1_NUMPRO = ' '"
cQuery += "   AND SE1.E1_PREFIXO IN ("+cInPref+")"

if nTipData == 1 
	//Filtra por data de emissao
	cQuery += "   AND SE1.E1_EMISSAO between '"+dtos(ddt1NFE)+"' and '"+dtos(ddt2NFE)+"'"	
	If lBaixado
		cQuery += " AND SE1.E1_BAIXA <> ' '"
		cQuery += " AND SE1.E1_STATUS = 'B'"
	Else
		cQuery += " AND SE1.E1_BAIXA = ' '"
	Endif	
ElseIF  nTipData == 2
	//Filtra por data de vencimento
	cQuery += "   AND SE1.E1_VENCTO between '"+dtos(ddt1NFE)+"' and '"+dtos(ddt2NFE)+"'"		
	If lBaixado
		cQuery += " AND SE1.E1_BAIXA <> ' '"
		cQuery += " AND SE1.E1_STATUS = 'B'"
	Else
		cQuery += " AND SE1.E1_BAIXA = ' '"
	Endif
ElseIf nTipData == 3
	If lBaixado
		//Se baixado, pega os titulos baixados no mes e desconsidera os baixados por CCL ou DAC
	   	cQuery += " AND SE1.E1_VENCTO >= '" + dtos(ddt1NFE) + "' "
		cQuery += " AND SE1.E1_BAIXA BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'"
		cQuery += " AND 0 >= (
		cQuery += "    		SELECT COUNT(*) FROM " + RetSqlName("SE5") + " SE5 "
		cQuery += "    		WHERE SE5.E5_FILIAL = '" + xFilial("SE5") + "'"
		cQuery += " 		AND SE5.E5_PREFIXO = SE1.E1_PREFIXO "
		cQuery += " 		AND SE5.E5_NUMERO = SE1.E1_NUM "
		cQuery += "			AND SE5.E5_PARCELA = SE1.E1_PARCELA "
		cQuery += " 		AND SE5.E5_TIPO = SE1.E1_TIPO "
		cQuery += " 		AND (SE5.E5_MOTBX = 'CCL' OR SE5.E5_MOTBX = 'DAC') " 
		cQuery += " 		AND SE5.D_E_L_E_T_ = ' ' )"
	Else
		//Se nao baixado, pega os titulos em aberto e que vencem no mes atual
		cQuery += " AND SE1.E1_VENCTO BETWEEN '"+dtos(ddt1NFE)+"' AND '"+dtos(ddt2NFE)+"'"
		cQuery += " AND SE1.E1_BAIXA = ' ' "
		cQuery += " AND SE1.E1_STATUS = 'A' "
	EndIf
Endif

If lBaixado
	cQuery += " AND SE1.E1_BAIXA <> ' '"
	cQuery += " AND SE1.E1_STATUS = 'B'"
Endif

If !Empty(cInPref)
	cQuery += " AND SE1.E1_PREFIXO IN ("+cInPref+")"
Endif

cQuery += " AND SE1.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY NUMRA"
cQuery := ChangeQuery(cQuery)
iif(Select('QRYALUNOS')>0,QRYALUNOS->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYALUNOS", .F., .F.)
If QRYALUNOS->(!EoF())
	aCols := {}
	While QRYALUNOS->(!EoF())
				
		//Adiciona os Alunos encontrados na aCols
		cNomeAlu := ClsRetAluName(QRYALUNOS->NUMRA)
		aAdd(aCols,{ QRYALUNOS->NUMRA, cNomeAlu ,	.F. } )
		
		//Adiciona os responsaveis com titulos em aberto e nao faturados deste aluno no TRB
	    Fi020LoadTRB(QRYALUNOS->NUMRA)
		
		//Proximo aluno
		QRYALUNOS->(dbSkip())
	EndDo
	QRYALUNOS->(dbCloseArea())
Else
	If Empty(cRAAlu)
		Aviso(STR0074,STR0078 , {STR0076}) //"Nใo foram encontrados alunos que possuem tํtulos no perํodo da data inicial e data final informada ou que ainda nใo nใo tenha sido gerada a Simula็ใo."
	Else
		Aviso(STR0074,STR0077,  {STR0076}) // "Aluno nใo encontrado."
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFaz Refresh dos objetosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oClientes:oBrowse:Refresh(.T.)
oAlunos:aCols := aClone(aCols)
oAlunos:oBrowse:Refresh()
oAlunos:Refresh() 

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020RemovบAutor  ณAlberto Deviciente  บ Data ณ 11/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Remove o aluno selecionado do objeto oAlunos               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FI020Remov()  
Local nPos := 0

If !Empty(cRAAlu)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ1* Remove o RA da getDados de Alunos (aCols)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nPos := aScan(aCols,{ |x| Alltrim(x[1]) == alltrim(cRAAlu) } )
    If nPos > 0
		//Deleta posicao do aCols
		aDel(aCols, nPos)
		aSize(aCols,len(aCols)-1)
		//Refresh no objeto para tirar o item invalido
		oAlunos:aCols := aClone(aCols)
		oAlunos:oBrowse:Refresh()
		oAlunos:Refresh() 		
	EndIf
		
	//Atualiza o List de Responsaveis/Clientes
	F020AtuCli()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRJ020Leg บAutor  ณAlberto Deviciente  บ Data ณ 16/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda da rotina                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FRJ020Leg()

BrwLegenda(STR0001, STR0082, { 	{ "BR_VERDE"	, STR0083 },; //"Itens ainda nใo faturados"
								{ "BR_AMARELO"	, STR0178 },; //"Itens Parcialmente faturados"
								{ "BR_VERMELHO"	, STR0084 }}) //"Todos os itens Faturados"
Return( .T. )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020Tota บAutor  ณAlberto Deviciente  บ Data ณ  03/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณtotaliza os valores da consulta de simula็ใo                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Tota(cQuant1, cQutAlu1, cValor1, cQutNF1 )    
Local lRet 		:= .T. 
Local cQUery	:= "" 
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTotal de alunos da simula็ใoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cQuery := "select Count (distinct FRK_NUMRA) Aluno"
cQuery += "  from "+RetSQLName("FRK")
cQuery += " where FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += "   and FRK_NUMPRO = '"+ FRJ->FRJ_NUMPRO +"'"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select('QRYALU')>0,QRYALU->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYALU", .F., .F.)  

cQutAlu1 := QRYALU->Aluno

QRYALU->( DbCloseArea() )  
                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValor total  da simula็ใo   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "select SUM(FRK_VALOR) VALOR"
cQuery += "  from "+RetSQLName("FRK")
cQuery += " where FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += "   and FRK_NUMPRO = '"+ FRJ->FRJ_NUMPRO +"'"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select('QRYVAL')>0,QRYVAL->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYVAL", .F., .F.)  

cValor1 := Transform(QRYVAL->VALOR, PesqPict("FRK","FRK_VALOR"))

QRYVAL->( DbCloseArea() ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuantidade total de NFs da simula็ใo    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lMSSQL
	cQuery := "select Count (distinct FRK_NOTA + FRK_SERIE) NF"  
Else
	cQuery := "select Count (distinct FRK_NOTA || FRK_SERIE) NF" 
Endif
cQuery += "  from "+RetSQLName("FRK")
cQuery += " where FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += "   and FRK_NUMPRO = '"+ FRJ->FRJ_NUMPRO +"'"
cQuery += "   and FRK_NOTA <> ' '"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select("QRYNF")>0,QRYNF->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYNF", .F., .F.)  

cQutNF1:= QRYNF->NF

QRYNF->( dbCloseArea() ) 
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuantidade total de titulos da simula็ใo    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "select Count (distinct E1_NUM) TIT "
cQuery += "  from "+RetSQLName("SE1")
cQuery += " where E1_FILIAL = '"+xFilial("SE1")+"'"
cQuery += "   and E1_NUMPRO = '"+ FRJ->FRJ_NUMPRO +"'"
cQuery += "   and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select("QRYTIT")>0,QRYTIT->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTIT", .F., .F.)  

cQuant1:= QRYTIT->TIT

QRYTIT->( dbCloseArea() ) 

Return ( lRet )  


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI20Tit   บAutor  ณAlberto Deviciente  บ Data ณ  24/Nov/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVisualiza os titulos do aluno selecionado na consulta       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FI20Tit(cClient ,cProcesso,cItemProc )
Local lRet 		:= .T.
Local cQuery	:= ""
Local aVisTit	:= {}    
Local i 		:= 0     
Local nCount	:= 0  
Local nTpValor	:= 1
Local lBolsas	:= .F.
Local lBaixado	:= .F.
Local lOracle	:= "ORACLE"$Upper(TCGetDB()) 
Local oVisTit,oTit,oBTTit
Default cItemProc	:= ""
Default cClient		:= ""
Default cProcesso	:= "" 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRecupera o tipo de agrupamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FRL->( DbSetOrder(1) )
if FRL->( dbSeek( xFilial("FRL")+cProcesso+"AG" ) )
   	nAgrupar := Val(FRL->FRL_CONTEU)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRecupera o tipo de filtro     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FRL->( DbSetOrder(1) )
If FRL->( dbSeek( xFilial("FRL")+cProcesso+"TV" ) )
	nTpValor := val( FRL->FRL_CONTEU )
endif

If FRL->( dbSeek( xFilial("FRL")+cProcesso+"BO" ) )
	lBolsas := &(FRL->FRL_CONTEU)
endif 

If FRL->( dbSeek( xFilial("FRL")+cProcesso+"BA" ) )
	lBaixado := &(FRL->FRL_CONTEU)
endif   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณquery para trazer os titulos do aluno selecionadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT E1_PREFIXO PREFIXO, E1_NUM TIT, E1_PARCELA PARCELA , E1_TIPO TIPO, E1_NATUREZ NATUREZA , E1_VENCTO VENCTO, E1_EMISSAO EMISSAO, E1_VALOR  VALOR"
cQuery += "  FROM "+RetSQLName("SE1")+" SE1"
cQuery += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'"
If !lGlobal
	cQuery += " AND E1_CLIENTE = '"+cClient+"'"
EndIf
cQuery += " AND E1_NUMPRO = '"+cProcesso+"'" 
//Se nao tem item da NF preenchido, entao o clique foi na header - Traz todos os titulos da NF associada.
If !Empty(cItemProc)
	cQuery += " AND E1_ITEPRO = '" + cItemProc + "'"
EndIf
cQuery += " AND D_E_L_E_T_ = ' '"
cQuery += " ORDER BY E1_NUM "  
cQuery := ChangeQuery( cQuery )
iif(Select('QRYTIT')>0,QRYTIT->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYTIT", .F., .F.)

QRYTIT->( dbEval( {|| nCount++ } ) )
QRYTIT->( dbGoTop() )

While QRYTIT->( !eof() )    
	Aadd( aVisTit, { QRYTIT->PREFIXO, QRYTIT->TIT, QRYTIT->PARCELA, QRYTIT->NATUREZA , QRYTIT->TIPO, Transform(QRYTIT->VALOR, PesqPict("FRK","FRK_VALOR")), sTod(QRYTIT->EMISSAO), sTod(QRYTIT->VENCTO) } )
	QRYTIT->( DbSkip() )
End
QRYTIT->( dbCloseArea() )		

If nCount == 0
	aVisTit := { {"","","","","","","",""} }
Endif	 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Dialog "Consultar Titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oVisTit:= MSDIALOG():Create()
oVisTit:cName 		:= "oVisTit"
oVisTit:cCaption 	:= Iif(Empty(cItemProc),STR0085,STR0168) //"Consultar Titulos "
oVisTit:nLeft 		:= 0
oVisTit:nTop 		:= 0
oVisTit:nWidth 		:= 500
oVisTit:nHeight 	:= 300
oVisTit:lShowHint 	:= .F.
oVisTit:lCentered 	:= .T.                                                                                                          //Prefixos,"Num. Tํtulo","Parcela","Natureza","Tipo","Valor","Emissใo", "Vencimento"
oVisTit:bInit 		:= {|| EnchoiceBar(oVisTit, {|| oVisTit:End()} , {|| oVisTit:End()},, {/*aButons*/} ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados de "titulos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oTit := TWBrowse():New( 15 /*<nRow>*/, 03 /*<nCol>*/, 240 /*<nWidth>*/, 120 /*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0086,STR0087,STR0088,STR0089,STR0090,STR0091,STR0092,STR0093}/*[\{<aHeaders>\}]*/, {25, 55,26,30,30,35,35,35}/*[\{<aColSizes>\}]*/, oVisTit/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oTit :SetArray(aVisTit)
oTit :bLine := {|| { aVisTit[oTit:nAt,1], aVisTit[oTit:nAt,2],aVisTit[oTit:nAt,3],aVisTit[oTit:nAt,4],aVisTit[oTit:nAt,5],aVisTit[oTit:nAt,6],aVisTit[oTit:nAt,7], aVisTit[oTit:nAt,8] } }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a tela (show)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oVisTit:Activate()   

Return lRet          

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI20FilNf บAutor  ณAlberto Deviciente  บ Data ณ  11/Mar/08  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Carrega o array com as notas fiscais geradas na simula็ใo บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FI20FilNf()

Local lRet 		:= .T.
Local aNotas    := {}
Local cQuery	:= ""
Local nCount	:= 0
Local oNfs, oBtVoltar

cQuery := "Select Sum(FRK_VALOR)VALOR,FRK_NOTA NOTAS, FRK_SERIE SERIE, FRK_DTFAT FAT"
cQuery += "  from "+RetSQLName("FRK")+" FRK"
cQuery += " where FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += " and FRK_NUMPRO = '"+FRJ->FRJ_NUMPRO+"'" 
cQuery += " and FRK_SERIE <> ' ' "
cQuery += " and D_E_L_E_T_ = ' '"
cQuery += " Group By FRK_NOTA, FRK_SERIE, FRK_DTFAT " 

cQuery := ChangeQuery( cQuery )
iif(Select('QRYNFS')>0,QRYNFS->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYNFS", .F., .F.)

QRYNFS->( dbEval( {|| nCount++ } ) )
QRYNFS->( dbGoTop() )

While QRYNFS->( !eof() )    
	Aadd( aNotas, { QRYNFS->SERIE, QRYNFS->NOTAS, Transform(QRYNFS->VALOR, PesqPict("FRK","FRK_VALOR")), sTod(QRYNFS->FAT) } )
	QRYNfs->( DbSkip() )
End
QRYNFS->( dbCloseArea() )		
                                                                                          
If nCount == 0
	aNotas := { {"","","",""} }
Endif	 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Dialog de consulta de Notas Fiscias da Simulacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgNf := MSDIALOG():Create()
oDlgNf:cName 		:= "oDlgNf"
oDlgNf:cCaption 	:= STR0094	//"Consultar Notas fiscais da Simula็ใo"
oDlgNf:nLeft 		:= 0
oDlgNf:nTop 		:= 0
oDlgNf:nWidth 		:= 420
oDlgNf:nHeight 		:= 318
oDlgNf:lShowHint 	:= .F.
oDlgNf:lCentered 	:= .T.   
oDlgNf:bInit 		:= {|| EnchoiceBar(oDlgNf, {|| oDlgNf:End()} , {|| oDlgNf:End()},, {/*aButons*/} ) }
		                                                                                                                         //"Serie","Nota", "Valor", "Emissใo"
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados de NFs da Simulacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oNfs := TWBrowse():New( 14/*<nRow>*/, 03/*<nCol>*/, 203/*<nWidth>*/, 125/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {STR0095, STR0096, STR0097, STR0098}/*[\{<aHeaders>\}]*/, {20,40,25,35}/*[\{<aColSizes>\}]*/, oDlgNf/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //"Op็๕es"
oNfs :SetArray(aNotas)
oNfs :bLine := {|| { aNotas[oNfs:nAt,1], aNotas[oNfs:nAt,2], aNotas[oNfs:nAt,3], aNotas[oNfs:nAt,4]} }

/*
oBtVoltar:= TButton():Create(oDlgNf)
oBtVoltar:cName := "oBtVoltar"
oBtVoltar:cCaption := STR0033	//"Voltar"
oBtVoltar:nLeft := 222
oBtVoltar:nTop := 160
oBtVoltar:nWidth := 90
oBtVoltar:nHeight := 25
oBtVoltar:lShowHint := .F.
oBtVoltar:lReadOnly := .F.
oBtVoltar:Align := 0
oBtVoltar:bAction := {|| oDlgNf:End() }
*/
	
oDlgNf:Activate()   

Return lRet 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI20SelFRKบAutor  ณAlberto Deviciente  บ Data ณ 19/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca registros disponiveis na tabela FRK.                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ Financeiro - NF-e Educacional com Integracao RM            ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI20SelFRK(nCount)
Local aRet 		:= {}
Local cQuery 	:= ""
Local cNomeCli 	:= ""
Local cNomAlu 	:= ""
Local cDescAgr	:= ""

If lGlobal
	cQuery := "SELECT FRK_NUMPRO PROCESSO, FRK_AGRUP AGRUPA, FRK_LOTE LOTE, FRK_CLIENT CLIENTE "
Else	
	cQuery := "SELECT FRK_NUMPRO PROCESSO, FRK_AGRUP AGRUPA, FRK_LOTE LOTE, FRK_CLIENT CLIENTE, FRK_NUMRA NUMRA"
EndIf
cQuery += "  from "+RetSQLName("FRK")+" FRK"
cQuery += " where FRK_FILIAL = '"+xFilial("FRK")+"'"
cQuery += "   AND FRK_NUMPRO = '"+cNumPro+"'"
cQuery += "   and FRK_DTFAT  = ' '"
cQuery += "   and FRK_VENCTO <> ' '"
cQuery += "   and D_E_L_E_T_ = ' '"
If lGlobal
	cQuery += " GROUP BY FRK_NUMPRO, FRK_AGRUP, FRK_LOTE, FRK_CLIENT "
Else
	cQuery += " GROUP BY FRK_NUMPRO, FRK_AGRUP, FRK_LOTE, FRK_CLIENT,FRK_NUMRA "
EndIf
cQuery += " Order By FRK_NUMPRO "
cQuery := ChangeQuery( cQuery )
iif(Select('QRYMARK')>0,QRYMARK->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYMARK", .F., .F.) 

QRYMARK->( dbEval( {|| nCount++ } ) )
QRYMARK->( dbGoTop() )

While QRYMARK->( !eof() )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o nome do Clienteณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cNomeCli := alltrim(Posicione("SA1",1,xFilial("SA1")+QRYMARK->CLIENTE, "A1_NOME"))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o nome do Alunoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lGlobal
		cNomAlu := "***"
	Else
		cNomAlu := FI020NmAlu(SM0->M0_CODIGO,QRYMARK->NUMRA)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta a descricao do agrupamentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Do Case
		Case lGlobal
			cDescAgr := STR0150 //Fatura Global
		//Aluno
		Case QRYMARK->AGRUPA == "A"
			cDescAgr := STR0009        
		//Id Boleto
		Case QRYMARK->AGRUPA == "B"
			cDescAgr := STR0010        	
		//Produto		
		Case QRYMARK->AGRUPA == "P"
			cDescAgr := STR0128		         
		//Unico Item
		Case QRYMARK->AGRUPA == "U"
			cDescAgr := STR0129		
		//Sem Agrupamento
		Case QRYMARK->AGRUPA == "S"
			cDescAgr := STR0011
	End Case
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o retorno (aCols)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lGlobal
		Aadd( aRet, {.F.,QRYMARK->CLIENTE,cNomeCli,"***",cNomAlu,cDescAgr} )
	Else
		Aadd( aRet, {.F.,QRYMARK->CLIENTE,cNomeCli,Iif(!Empty(QRYMARK->NUMRA),QRYMARK->NUMRA,"***"),iif(!Empty(cNomAlu),cNomAlu,"***"),cDescAgr} )
	EndIf
	QRYMARK->( DbSkip() )
End

QRYMARK->( dbCloseArea() )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FI020VLD บAutor  ณAlberto Deviciente  บ Data ณ  19/Nov/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se esta correta a selecao por agrupamento,nao permi- บฑฑ
ฑฑบ          ณtindo agrupamentos diferentes.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020VLD( aGerNF, oDifnf, dDataNf1, oDataNf1 )
Local lRet 	:= .T.
Local nCont	:= 0

lRet := FI020VldDT(@dDataNf1,@oDataNf1)

If !lRet
	Return ( lRet )
Endif

aEval( aGerNF, {|x| nCont += if(x[1], 1, 0)} )

If nCont == 0
	lRet := .F.
	MsgInfo(STR0099) //"Informe as simula็๕es para gera็ใo da NF"
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020VldDTบAutor  ณAlberto Deviciente  บ Data ณ  19/Nov/09  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se a data de emissใo da nota eh valida.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020VldDT(dDataNf1,oDataNf1)
Local lRet 		:= .T.
Local cQuery	:= ""
Local dData 	:= Date()

cQuery := " select distinct FRJ_NUMPRO PROCESSO, FRJ_DTSIMU DTSIMU "
cQuery += "   From " + RetSQLName("FRJ")+ " FRJ "
cQuery += "  where FRJ_FILIAL = '"+xFilial("FRJ")+"'"
cQuery += "    and FRJ_NUMPRO = '"+cNumPro+"'" 
cQuery += "    and D_E_L_E_T_ = ' '"
cQuery += " Order by FRJ_DTSIMU "
cQuery := ChangeQuery( cQuery )
iif(Select('QRYSIMU')>0,QRYSIMU->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYSIMU", .F., .F.) 

While QRYSIMU->( !eof() )
	If  QRYSIMU->DTSIMU < dTos(dData)
		dData := sTod( QRYSIMU->DTSIMU )
	Endif
	
	QRYSIMU->( DbSkip() )
End

QRYSIMU->( dbCloseArea() )

If dDataNf1 <  dData
	lRet := .F.
	dDataNf1:= dData
	MsgInfo(STR0100) //"A data de emissใo das Notas Fiscais nใo pode ser menor que a data das simula็๕es selecionadas"
	oDataNf1:bSetGet := {|u| If(PCount()>0,dDataNf1:=u,dDataNf1) }
	oDataNf1:Refresh()
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณFI020Excel ณ Autor ณ Alberto Deviciente   ณ Data ณ 18/Nov/2009ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณExporta a planilha de trabalho para o Excel.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Financeiro - NF-e Educacional com Integracao RM              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Excel(aAluno)
Processa( { || FI020ProcEx(aAluno) } )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณFI020ProcExณ Autor ณ Alberto Deviciente   ณ Data ณ 18/Nov/2009ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณProcessa a exportacao da planilha de trabalho para o Excel.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Financeiro - NF-e Educacional com Integracao RM              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020ProcEx(aAluno)
Local aStru		:= {}
Local cArquivo 	:= CriaTrab(,.F.)
LOCAL cDirDocs 	:= MsDocPath()
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local cRaAnt 	:= ""
Local nX, nY
Local cVlrNF 	:= ""


//"RA","Nome","Cliente","Processo","Valor","Serie","Nota","Emissao"
aStru := {	{STR0101	, "C", 20, 0},;  	//RA
			{STR0102	, "C", 40, 0},;		//Aluno
			{STR0103	, "C", 08, 0},;		//"Cliente"
			{STR0104	, "C", 40, 0},;		//"Nome"
			{STR0105	, "N", 10, 2},;		//"Valor"
			{STR0106	, "C", 10, 0},;		//"Serie"
			{STR0107	, "C", 15, 0},;		//"Nota"
			{STR0108	, "D", 10, 0} }		//"Emissao"
			
ProcRegua(Len(aAluno)+2)

dbCreate(cDirDocs+"\"+cArquivo,aStru)
dbUseArea(.T.,,cDirDocs+"\"+cArquivo,cArquivo,.F.,.F.)

// Grava o cabecalho do arquivo
IncProc(STR0109) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."

cRaAnt := aAluno[1][1]

For nX := 1 to Len(aAluno)
	IncProc(STR0109) //"Aguarde! Gerando arquivo de integra็ใo com Excel..."
	
	if cRaAnt <> aAluno[nX][1]
//		(cArquivo)->( dbAppend() )
//		(cArquivo)->( FieldPut(1, "") ) // Pula linha
		cRaAnt := aAluno[nX][1]
	endif
	
	(cArquivo)->( dbAppend() )
	For nY:= 1 To Len(aStru)
		if (cArquivo)->( Fieldname(nY) ) == Upper("Valor")
			cVlrNF := alltrim(Transform(ALLTRIM(aAluno[nX][nY]), "@R 9999999999999999"))
			cVlrNF := SubStr(cVlrNF,1,len(cVlrNF)-2)+"."+SubStr(cVlrNF,len(cVlrNF)-1)
			(cArquivo)->( FieldPut(nY, val(cVlrNF)) )
		else
			(cArquivo)->( FieldPut(nY, aAluno[nX][nY]) )
		endif
	Next

Next

IncProc(STR0110 ) //"Aguarde! Abrindo o arquivo..."

(cArquivo)->( dbCloseArea() )
CpyS2T( cDirDocs+"\"+cArquivo+".DBF" , cPath, .T. )

//Envia ao Excel
If ! ApOleClient( 'MsExcel' ) 
	MsgAlert(STR0111) //"MsExcel nใo instalado."
	Return
Else
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".DBF" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
EndIf


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020ValDtบAutor  ณ Alberto Deviciente บ Data ณ 07/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a data informada                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020ValDt( dDt1, dDt2, cCmpVal )
Local lRet := .T.

if !empty(dDt1) .and. !empty(dDt2)
	if cCmpVal == "1" //Valida DATA1
		if dDt1 > dDt2
			MsgStop(STR0112) //"A data inicial nใo pode ser maior que a data final."
			lRet := .F.
		endif
	else //Valida DATA2
		if dDt2 < dDt1
			MsgStop(STR0113) //"A data final nใo pode ser menor que a data inicial."
			lRet := .F.
		endif
	endif 
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF020AtuCliบAutor  ณ Alberto Deviciente บ Data ณ 08/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ ReLoad da MarkBrowse de clientes			                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F020AtuCli()
Local nI := 0

//Limpa o TRB
Fi020ZapTrb()

//Recarrega o TRB
For nI := 1 to len(aCols)
	Fi020LoadTRB(aCols[nI,1])
Next nI

//Refresh de Objetos
oClientes:oBrowse:Refresh(.T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020SXBAlบAutor  ณAlberto Deviciente  บ Data ณ 14/Nov/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Montagem de Consulta tipo RE relativa a sele็ใo de         บฑฑ
ฑฑบ          ณ Alunos.                                                    บฑฑ
ฑฑบ          ณ Utilizada na consulta padrao SE1ALU                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FI020SXBAl()
Local oDlgSXB, oCmbPesq, oGetSeek, oBtnSeek, oGridSel, oBtnOk, oBtnCancel
Local aArea 	:= GetArea()
Local aStru 	:= {}
Local aCpos 	:= {}
Local cTRB020ALU:= ""
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nRecno	:= 0
Local lRet 		:= .T.
Local nTamNome  := 45
Local ldtEmiss 	:= nTipData==1
Local cInPrfx   := ""

if Empty(ddt1NFE)
	MsgAlert(STR0114) //"Informe a Data Inicial."
	Return .F.
elseif Empty(ddt2NFE)
	MsgAlert(STR0115) //"Informe a Data Final."
	Return .F.
endif

aEval( aPrefixos, {|x| if( x[1], cInPrfx += "'"+x[2]+"',", nil )} )
if empty(cInPrfx)
	MsgAlert(STR0116) //"Selecione os prefixos a serem considerados no filtro."
	Return .F.
else
	cInPrfx := Left( cInPrfx, Len(cInPrfx)-1 )
endif

//Estrutura do Arquivo
AADD(aStru,{ "NUMRA", "C", TamSx3("E1_NUMRA")[1], 0})
AADD(aStru,{ "NOME",  "C", nTamNome				, 0})

//Campos
aAdd( aCpos, { "NUMRA",, "RA"	, "@!" } )
aAdd( aCpos, { "NOME" ,, "Nome"	, "@!" } )

cTRB020ALU := CriaTrab( aStru, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe a area estiver aberta, fecha   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Select("TRB020ALU") > 0
	TRB020ALU->( dbCloseArea() )
EndIf
iif(Select('TRB020ALU')>0,TRB020ALU->(dbCloseArea()),Nil)
dbUseArea( .T., "DBFCDX", cTRB020ALU, "TRB020ALU", .F., .F. )

//Seleciona Alunos
cQuery := "SELECT DISTINCT ALU_NUMRA NUMRA, ALU_NOME NOME "
cQuery += "  FROM INT_ALUNO, "+ RetSQLName("SE1") + " SE1 "
cQuery += " WHERE ALU_COLIGADA = "+alltrim(Str(val(SM0->M0_CODIGO)))
cQuery += "   AND E1_FILIAL = '"+xFilial("SE1")+"'"
cQuery += "   AND ALU_NUMRA = E1_NUMRA"
cQuery += "   AND E1_NUMRA <> ' '"
cQuery += "   AND E1_NUMPRO = ' '" //Filtra apenas Aluno que possuem Titulos que ainda nao foram processados em nenhuma simulacao
cQuery += "   AND E1_PREFIXO IN ("+cInPrfx+")"
if ldtEmiss //Filtra por data de emissao
	cQuery += "   AND E1_EMISSAO between '"+dtos(ddt1NFE)+"' and '"+dtos(ddt2NFE)+"'"
else //Filtra por data de vencimento
	cQuery += "   AND E1_VENCTO between '"+dtos(ddt1NFE)+"' and '"+dtos(ddt2NFE)+"'"
endif
cQuery += "   AND SE1.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY NUMRA"
cQuery := ChangeQuery( cQuery )
iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

dbSelectArea("SE1")
SE1->( dbSetOrder(18) ) //E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO

//Adiciona registros no TRB020ALU
if (cAlias)->( Eof() ) //Se nao encontrar nenhum registro, adiciona uma linha em branco
	RecLock( "TRB020ALU", .T. )
	TRB020ALU->NUMRA 	:= Space(TamSX3("E1_NUMRA")[1])
	TRB020ALU->NOME 	:= Space(nTamNome)
  	TRB020ALU->( MsUnlock() )
else
	While (cAlias)->( !Eof() )
		RecLock( "TRB020ALU", .T. )
		if (cAlias)->NUMRA == cRAAlu
			nRecno := TRB020ALU->( RECNO() ) //Pega o Recno para ja posicionar no professor escolhido anteriormente
		endif
		TRB020ALU->NUMRA 	:= (cAlias)->NUMRA
		TRB020ALU->NOME  	:= (cAlias)->NOME
	  	TRB020ALU->( MsUnlock() )
	  	(cAlias)->( dbSkip() )
	Enddo
endif

(cAlias)->( dbCloseArea() )

TRB020ALU->( dbGoTop() )

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0117 //"Alunos"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 450
oDlgSXB:nHeight := 380
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

@ 10,02 Say STR0118 Size 120,21 PIXEL OF oDlgSXB //"Selecione o aluno:"

oGridSel := MsSelect():New( "TRB020ALU", , , aCpos, , , { 020, 002, 150, 220 } ,,, oDlgSXB )
oGridSel:oBrowse:BLDBLCLICK := {|| lRet := .T., cRetRaAlu:=TRB020ALU->NUMRA, cRetNomAlu:=TRB020ALU->NOME, oDlgSXB:End() } 

oBtnOk:= TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := STR0035 //"Ok"
oBtnOk:nLeft := 05
oBtnOk:nTop  := 315
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .T., cRetRaAlu:=TRB020ALU->NUMRA, cRetNomAlu:=TRB020ALU->NOME, oDlgSXB:End() } 

//Posiciona no TRB caso o RA do Aluno ja tenha sido informado antes
if nRecno > 0
	TRB020ALU->( dbGoTo(nRecno) )
	cRetRaAlu	:= TRB020ALU->NUMRA
	cRetNomAlu	:= TRB020ALU->NOME
else
	//Desposiciona do primeiro registro a tabela SE1, pois qdo. monta o botao [OK] ja deixa posicionado no primeiro registro da SE1
	TRB020ALU->( dbGoTop() )
	cRetRaAlu 	:= ""
	cRetNomAlu 	:= ""
endif

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0119 //"Cancelar"
oBtnCancel:nLeft := 100
oBtnCancel:nTop  := 315
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .F., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณApaga o arquivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRB020ALU->( dbCloseArea() )
FErase( cTRB020ALU + GetDBExtension() )

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFI020NmAluบAutor  ณAlberto Deviciente  บ Data ณ 14/Nov/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o nome do aluno conforme tabela INT_ALUNO          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FI020NmAlu(cEmp,cRa)
Local cQuery := ""
Local cRet   := ""
Default cEmp := SM0->M0_CODIGO

cQuery := "SELECT ALU_NOME FROM INT_ALUNO "
cQuery += " WHERE ALU_COLIGADA = "+cEmp
cQuery += "   AND ALU_NUMRA = '"+RTrim(cRa)+"'"
cQuery := ChangeQuery( cQuery )
iif(Select('_FINI020ALU')>0,_FINI020ALU->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "_FINI020ALU", .F., .F.)
if _FINI020ALU->( !EoF() )
	cRet := Rtrim(_FINI020ALU->ALU_NOME)
endif

_FINI020ALU->( dbCloseArea() )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ FI020Prfx บ Autor ณ Alberto Deviciente บ Data ณ 24/Nov/09  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna os possiveis prefixos para um titulo no SE1        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Vetor com os possiveis prefixos:                           บฑฑ
ฑฑบ          ณ aPrf[1] - "ADA" - Adaptacao                                บฑฑ
ฑฑบ          ณ aPrf[2] - "DEP" - Dependencia                              บฑฑ
ฑฑบ          ณ aPrf[3] - "DIS" - Disciplina                               บฑฑ
ฑฑบ          ณ aPrf[4] - "MAT" - Matricula                                บฑฑ
ฑฑบ          ณ aPrf[5] - "MEN" - Mensalidade                              บฑฑ
ฑฑบ          ณ aPrf[6] - "MES" - Mensalidade                              บฑฑ
ฑฑบ          ณ aPrf[7] - "NEG" - Negociacao                               บฑฑ
ฑฑบ          ณ aPrf[8] - "REQ" - Requerimento                             บฑฑ
ฑฑบ          ณ aPrf[9] - "TUT" - Tutoria                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FI020Prfx()
Static aPrfx

If aPrfx == NIL
	aPrfx := { "ADA", "DEP", "DIS", "MAT", "MEN", "MES", "NEG", "REQ", "TUT", "FAC" }
EndIf

Return aPrfx

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020ButEnบAutor  ณCesar A. Bianchi    บ Data ณ  14/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona botoes de usuario na EnchoiceButton                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020ButEn()
Local aButtons := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona Botoes de Usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("Fi020But")
	//Layout Modelo: aAdd(aButtons,{'SALARIOS', {|| Fn220DsbKy(), F220MixDlg(), Fn220EnbKy()} , 'tag' , 'tag' })
	aButtons := ExecBlock("Fi020But", .F., .F., {aButtons})
EndIf

Return aButtons

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020NfGlbบAutor  ณCesar A. Bianchi    บ Data ณ  03/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a emissao da NF Global                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fi020NfGlb(cAlias, nReg, nOpc)
Local lOk 		:= .T.
Local lGerou    := .F.
Local cQuery	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se existe um cliente padrao definido no parametro MV_ACFISCL e se o mesmo ้ validoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cMV_ACFISCL)
	dbSelectArea('SA1')	
	SA1->(dbSetOrder(1))
	If !SA1->(dbSeek(xFilial('SA1')+cMV_ACFISCL))
		Aviso(STR0159,STR0160 + " (" + alltrim(cMV_ACFISCL) + ") " + STR0161 ,{STR0162}) //"O c๓digo de cliente padrใo "definido no parametro MV_ACFISCL nใo foi localizado no Cad. de Clientes (SA1). Corrija o conte๚do do parametro e tente novamente."		 
		lOk := .F.
	EndIf
Else
	Aviso(STR0159,STR0163,{STR0162}) //"O Parametro MV_ACFISCL nใo possui conte๚do definido ou nao foi localizado no cadastro de parametros do SIGACFG (SX6)"
	lOk := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se ja gerou alguma NF Global com F2_EMISSAO igual ou superior a dDataBaseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT COUNT(*) TOTAL FROM " + RetSqlName('SF2') + " SF2 "
cQuery += " WHERE SF2.F2_FILIAL = '" + xFilial('SF2') + "' "
cQuery += " 	AND SF2.F2_EMISSAO >= '" + Dtos(dDataBase) + "' "
cQuery += " 	AND SF2.F2_GLOBAL = 'S' " 
cQuery += "		AND SF2.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F.)
if TCQ->TOTAL > 0
	Aviso(STR0164,STR0165 + Dtoc(dDataBase) + STR0166,{STR0162}) //"Foi encontrada 1 ou mais NF Globais emitidas com data igual ou superior a xxxx Impossํvel gerar nova NF-Global neste periodo."
	lOk := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณApresenta a dialog "Gerar Simulacao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lOk
	lGlobal := .T.
	lGerou := FRJ020Man(cAlias, nReg, 3)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe gerou a simula็ใo, entao gera a NF da Simulacao-Global feita no passo anteriorณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lGerou
		FI020GerNF()
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMata o objeto oDlgGeNf (Forca a destruicao)       ณ
//ณpois o mesmo estava apresentando problema de focusณ
//ณcom a mBrowse ao termino da rotina (SIGA3286)     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(oDlgGeNf) == "O"
	oDlgGeNf:End()	
	FreeObj(oDlgGeNf)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDef  บ Autor ณ Alberto Deviciente บ Data ณ 24/Nov/2009 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MenuDef()
Local aRotina 	:= 	{}

If cPaisLoc == "MEX"
	Aadd( aRotina, { STR0120		, "axPesqui"	,  0, 1 } )		// Pesquisar
	Aadd( aRotina, { STR0121		, "FI020CON"	,  0, 2 } )		// Cons. Simula็ใo
	Aadd( aRotina, { STR0122   		, "FRJ020Man"	,  0, 3 } )		// Gerar Simula็ใo
	Aadd( aRotina, { STR0123		, "FRJ020Exc"   ,  0, 4 } )		// Excluir
	Aadd( aRotina, { STR0124		, "FI020GerNF" 	,  0, 5 } )		// Gerar NF
	Aadd( aRotina, { STR0150		, "Fi020NfGlb"	,  0, 8 } )		// Fat. Global
	Aadd( aRotina, { STR0125		, "Fini021"		,  0, 6 } )		// Relat๓rio
	Aadd( aRotina, { STR0126		, "FRJ020Leg"	,  0, 7 } )		// Legenda
Else // "BRA", "PTG", "COL"
	Aadd( aRotina, { STR0120		, "axPesqui"	,  0, 1 } )		// Pesquisar
	Aadd( aRotina, { STR0121		, "FI020CON"	,  0, 2 } )		// Cons. Simula็ใo
	Aadd( aRotina, { STR0122   		, "FRJ020Man"	,  0, 3 } )		// Gerar Simula็ใo
	Aadd( aRotina, { STR0123		, "FRJ020Exc"   ,  0, 4 } )		// Excluir
	Aadd( aRotina, { STR0124		, "FI020GerNF" 	,  0, 7 } )		// Gerar NF
	Aadd( aRotina, { STR0125		, "Fini021"		,  0, 6 } )		// Relat๓rio
	Aadd( aRotina, { STR0126		, "FRJ020Leg"	,  0, 7 } )		// Legenda                    
EndIf	

Return aRotina

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdf40CPagบAutor  ณCesar A. Bianchi    บ Data ณ  17/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria ao menos 1 registro de condicao de pagamento a vista caบฑฑ
ฑฑบ          ณso o sistema ainda nao tenha, para utilizacao na rotina de  บฑฑ
ฑฑบ          ณAtualizacao de campos da SE1 de impostos (MEX)			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x RM Classis Net (RM Sistemas)         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fi020CPag()
Local aArea 	:= getArea()
Local cQuery	:= "" 
Local nLenSX8 	:= IIf( __lSX8, GetSX8Len(), 0)
Local lCodOk	:= .F.
Local cCodSE4	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta apenas se localizacao for MEXณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc == "MEX"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o ambiente ja possui ao menos uma condicao "A Vista"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    cQuery := "SELECT COUNT(*) TOTAL FROM " + RetSqlName("SE4") + " SE4 "
    cQuery += " WHERE SE4.E4_FILIAL = '" + xFilial('SE4') + "'"
    cQuery += " 	AND SE4.E4_COND = '00' "
    cQuery += " 	AND SE4.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)    
    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F.)
	If TCQ->TOTAL <= 0
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCria uma nova condicao e batiza-a de "Educacional"ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        While !lCodOk
			cCodSE4 := GetSxeNum('SE4','E4_CODIGO')
			
			//Verifica se este codigo ja existe.
			cQuery := "SELECT COUNT(*) EXISTE FROM " + RetSqlName('SE4') + " SE4 "
			cQuery += " WHERE SE4.E4_FILIAL = '" + xFilial('SE4') + "'"
			cQuery += " 	AND SE4.E4_CODIGO = '" + cCodSE4 + "'"
			cQuery += " 	AND SE4.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
		    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F.)
			lCodOk := TCQ->EXISTE <= 0
        EndDo
	    
	    //Grava na SE4
		RecLock('SE4',.T.)
        SE4->E4_FILIAL := xFilial('SE4')
        SE4->E4_CODIGO := cCodSE4
        SE4->E4_TIPO   := "1"
        SE4->E4_COND   := "00"
        SE4->E4_DESCRI := STR0167
        SE4->(msUnlock())

		If __lSX8
			Do While GetSX8Len() > nLenSX8
				RollBackSX8()
			EndDo
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020VIte บAutor  ณMicrosiga           บ Data ณ  18/03/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Geracao de Notas Fiscais (Unico iten por NF)               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020UIte(cSerie, aGerNF, dDataNf1)
Local aNotas		:= {}
Local aCabec		:= {}
Local aItem			:= {}
Local nValPed		:= 0
Local nValDeducao	:= 0
Local j				:= 0
Local nItemSD2		:= 0
Local n				:= 0
Local cQuery		:= "" 
Local cQuery1		:= ""
Local aItens		:= {}
Local aBloq			:= {}
Local cNota			:= ""   
Local dDtEfet
Local cHrEfet
Local cUsEfet 
Local cCurso		:=""
Local nRegs			:= 0
Local nInd			:= 0             
Local aStruSD2   	:= SD2->(dbStruct())
Local aStruSF2   	:= SF2->(dbStruct())
Local _aItens    	:= {}
Local aSF2RecNo  	:= {}
Local nProcTot		:= 0 
Local nCont			:= 0
Local cProduto		:= "" 
Local i				:= 0
Local lFaltadt      := .F.
Local lDif			:= .F.     
Local lOracle		:= "ORACLE"$Upper(TCGetDB())
Local cCountTot 	:= ""
Local lRespo		:= .F.
Local lidBoleto		:= .F.
Local cCdCli    	:= ""
Local cRaAluno      := ""
Local cCodTES 		:= ""
Local cOrderBy 		:= ""
Local aInRecFRK 	:= {}
Local cNumero		:= ""
Local cAgrup		:= ""
Local cCCusto		:= ""
Local cCValor		:= ""
Local cItemC		:= ""
Local cPdVen		:= ""
Local aAreaSA1		:= {}
Local aAreaSB1		:= {}
Local aArea			:= {}

aEval( aGerNF, {|x| nProcTot += if(x[1], 1, 0)} )
cCountTot := AllTrim(str(nProcTot))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre e seta areasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SB1")
dbSelectArea("SD2")
dbSelectArea("SA1")
dbSelectArea("FRK")
SB1->( dbSetOrder(1) ) //B1_FILIAL+B1_COD
SA1->(dbSetOrder(1)) 	//A1_FILIAL+A1_COD+A1_LOJA

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua( nProcTot )
IncProc()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImprime todas as notas dos Clientes marcadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nInd := 1 to len(aGerNF)
	If aGerNF[nInd,1]
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta cod. cli e cod RA e incrementa reguaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		nCont++		
		IncProc( STR0055 +AllTrim(str(nCont)) + " / " +cCountTot) //"Gerando NF: "
		cCdCli 		:= aGerNF[nInd,2]
		cRaAluno 	:= aGerNF[nInd,4]		
		If !SA1->( dbSeek( xFilial("SA1")+cCdCli ) )
			MsgAlert(STR0056 + cCdCli + CHR(10)+CHR(10) + STR0057) //"Nao foi encontrado o Cliente: " "O processamento serแ abortado!"
			Return .F.
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSeleciona os itens ja agrupados deste Clienteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := "SELECT FRK_VALOR VALOR, FRK_PRODUT PRODUTO, FRK_TES TES, FRK_AGRUP AGRUP, FRK_CCUSTO, FRK_CLVL, FRK_ITEMCC,  FRK_DEDUC DESCON, R_E_C_N_O_ RECFRK "  
		cQuery += "  FROM "+ RetSQLName("FRK")
		cQuery += " WHERE FRK_FILIAL  = '"+xFilial("FRK")+"'" 
		cQuery += "   AND FRK_NUMPRO  = '"+cNumPro+"'"
		cQuery += "   AND FRK_CLIENT  = '"+cCdCli+"'"
		cQuery += "   AND FRK_NOTA    = ' ' "
		cQuery += "   AND FRK_SERIE   = ' ' "
		cQuery += "   AND D_E_L_E_T_  = ' ' "
		cQuery += " ORDER BY FRK_FILIAL, FRK_CLIENT, FRK_NUMPRO, FRK_ITEM "
		cQuery := ChangeQuery(cQuery)                                   
		iif(Select("QRY080NF")>0,QRY080NF->(dbCloseArea()),Nil)
		dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRY080NF", .F., .F.) 
		
		if QRY080NF->( !EoF() )
			//Inicializa variaveis
			aCabec		:= {}
			aItem		:= {}
			aSF2RecNo   := {}
		 	nItemSD2	:= 0
		 	aInRecFRK	:= {}
	 	endif
	 	
		//Pra Cada Itens a serem gera uma NF
		While QRY080NF->( !EoF() )
			
			//Valida produto			
			if !SB1->( dbSeek( xFilial("SB1")+ QRY080NF->PRODUTO ) )
				MsgAlert(STR0058 + "("+QRY080NF->PRODUTO+")" + CHR(10)+CHR(10) + STR0059) //"Nใo foi encontrado o Produto: " "O processamento serแ abortado!"
				QRY080NF->(dbCloseArea())
				Return .F.
			endif
						
			cCodTES := QRY080NF->TES
			nValPed	:= QRY080NF->VALOR
			nValDeducao := Round(QRY080NF->DESCON,2)
			cAgrup  := QRY080NF->AGRUP			
			cCCusto	:= QRY080NF->FRK_CCUSTO
			cCValor	:= QRY080NF->FRK_CLVL
			cItemC	:= QRY080NF->FRK_ITEMCC

			aadd(aItem,{})
			nItemSD2++
						
			SF4->(DbSetOrder(1)) //F4_FILIAL+F4_CODIGO
			if !SF4->(DbSeek(xFilial("SF4") + cCodTES ))
				MsgAlert(STR0060 +cCodTES + CHR(10)+CHR(10) + STR0059 ) //"Nใo foi encontrado o TES: " "O processamento serแ abortado!"
				QRY080NF->( dbCloseArea() )
				Return .F.
			endif
			
			aAdd( aInRecFRK, QRY080NF->RECFRK)
			aAdd( aSF2RecNo, 0 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPonto de entrada para o cliente criar um pedido de venda customizado caso desejeณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 			If ExistBlock("Fi020PrvNf")
				aAreaSA1 := SA1->(getArea())
				aAreaSB1 := SB1->(getArea())
				aArea	 := getArea()
				cPdVen 	:= ExecBlock("Fi020PrvNf", .F., .F., { } )
				RestArea(aAreaSA1)
				RestArea(aAreaSB1)
				RestArea(aArea)
			Endif	
			
			If cPaisLoc == "MEX"
				cNumero := NxtSX5Nota( cSerie , .T. )
				
				For j := 1 to len(aStruSD2)		
					Do Case
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_FILIAL'
							Aadd(aItem[nItemSD2],{'D2_FILIAL'	,xFilial("SD2")		,Nil	})		// Filial

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DOC'
							Aadd( aItem[nItemSD2],{'D2_DOC'		,cNumero			,Nil	})		// Documento
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_SERIE'
							Aadd( aItem[nItemSD2],{'D2_SEIRE'	,cSerie				,Nil	})		// Serie
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TIPO'
							Aadd( aItem[nItemSD2],{'D2_TIPO'	,"N"				,Nil	})		// Tipo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLIENTE'
							Aadd( aItem[nItemSD2],{'D2_CLIENTE',SA1->A1_COD 		,Nil	})		// Cliente
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_LOJA'
							Aadd( aItem[nItemSD2],{'D2_LOJA'	,SA1->A1_LOJA		,Nil 	})		// Loja
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEM'
							Aadd( aItem[nItemSD2],{'D2_ITEM'	,StrZero(nItemSD2,2),Nil	})		// Item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_COD'
							Aadd( aItem[nItemSD2],{'D2_COD'		,SB1->B1_COD 		,Nil	})		// Produto
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_UM'
							Aadd( aItem[nItemSD2],{'D2_UM'		,SB1->B1_UM 		,Nil	})		// Unidade de medida
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_QUANT'
							Aadd( aItem[nItemSD2],{'D2_QUANT'	,1 					,Nil	})		// Quantidade
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRCVEN'
							Aadd( aItem[nItemSD2],{'D2_PRCVEN'	,nValPed			,Nil	}) 		// Preco unitario
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TOTAL'
							Aadd( aItem[nItemSD2],{'D2_TOTAL'	,nValPed  			,Nil  	}) 		// Valor total do item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRUNIT'
							Aadd( aItem[nItemSD2],{'D2_PRUNIT'	,nValPed  			,Nil	}) 		// Valor unitario do item
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_EMISSAO'
							Aadd( aItem[nItemSD2],{'D2_EMISSAO'	,dDataBase			,Nil	})		// Emissao
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CF'
							Aadd( aItem[nItemSD2],{'D2_CF'		,SF4->F4_CF 		,Nil	})		// Codigo Fiscal    

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCON'
							Aadd( aItem[nItemSD2],{'D2_DESCON'	,nValDeducao 		,Nil	})		// Desconto
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CODISS'
							Aadd( aItem[nItemSD2],{'D2_CODISS'	,SB1->B1_CODISS		,Nil	})	    // Codigo de imposto sobre servicos (ISS)
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TES'
							Aadd( aItem[nItemSD2],{'D2_TES'		,cCodTES			,Nil 	})		// TES

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CCUSTO'
							Aadd( aItem[nItemSD2],{'D2_CCUSTO'		,cCCusto		,Nil 	})	// Centro de Custo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLVL'
							Aadd( aItem[nItemSD2],{'D2_CLVL'		,cCValor		,Nil 	})	// Classe de Valor

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEMCC'
							Aadd( aItem[nItemSD2],{'D2_ITEMCC'		,cItemC			,Nil 	})	// Item Contabil
                                                          
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCEXT'
							Aadd( aItem[nItemSD2],{'D2_DESCEXT'		,' '			,Nil 	})		// Descricao externa
							
						/*
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_GRUPO'
							//Aadd( aItem[nItemSD2],{'D2_GRUPO'	,SB1->B1_GRUPO		,Nil 	})		// TES
                                               
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_SEGUM'
							//Aadd( aItem[nItemSD2],{'D2_SEGUM'	,SB1->B1_SEGUM 		,Nil	})		// Quantidade
						
						Otherwise
							Aadd( aItem[nItemSD2],{aStruSD2[j][1], CriaVar(aStruSD2[j][1]) ,Nil	}) // demais campo da estrutura da tabela SD2 necessarios na criacao da nota fiscal sem pedido de vendas*/	
					EndCase
				Next J							
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o iten da NF (Brasil)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Else // "BRA", "PTG", "COL"
				For j := 1 to len(aStruSD2)		
					Do Case
   						Case ALLTRIM(aStruSD2[j][1]) == 'D2_FILIAL'
							Aadd( aItem[nItemSD2], xFilial("SD2")	)		// Filial
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEM'
							Aadd( aItem[nItemSD2], StrZero(nItemSD2,2)	)	// Item
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_COD'
							Aadd( aItem[nItemSD2], SB1->B1_COD 	)			// Produto
	
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_UM'
							Aadd( aItem[nItemSD2], SB1->B1_UM 		)		// Unidade de medida
                                                         
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_QUANT'
							Aadd( aItem[nItemSD2],  1         		)		// Quantidade

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRCVEN'
							Aadd( aItem[nItemSD2], nValPed	   		) 		// Preco unitario
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TOTAL'
							Aadd( aItem[nItemSD2], nValPed    		) 		// Valor total do item

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TES'
							Aadd( aItem[nItemSD2], cCodTES 			)		// TES

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CF'
							Aadd( aItem[nItemSD2], SF4->F4_CF 		)		// Codigo Fiscal    
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_DESCON'
							Aadd( aItem[nItemSD2],  nValDeducao		)		// Desconto 

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PEDIDO'
							Aadd( aItem[nItemSD2], ' '  			)		// Pedido de Venda

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLIENTE'
							Aadd( aItem[nItemSD2], SA1->A1_COD 	)			// Cliente
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_LOJA'
							Aadd( aItem[nItemSD2], SA1->A1_LOJA 	)		// Loja

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TP'
							Aadd( aItem[nItemSD2], SB1->B1_TIPO		)		// Tp Produto

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_EMISSAO'
							Aadd( aItem[nItemSD2], dDataBase  		)		// Emissao

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_PRUNIT'
							Aadd( aItem[nItemSD2], nValPed    		) 		// Valor unitario do item

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_TIPO'
							Aadd( aItem[nItemSD2], "N"	        	)		// Tipo											

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CODISS'
							Aadd( aItem[nItemSD2], SB1->B1_CODISS 	)	    // Codigo de imposto sobre servicos (ISS)
							
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CCUSTO'
							Aadd( aItem[nItemSD2], 	cCCusto 		)		// Centro de Custo
						
						Case ALLTRIM(aStruSD2[j][1]) == 'D2_CLVL'
							Aadd( aItem[nItemSD2], cCValor 			)		// Classe de Valor

						Case ALLTRIM(aStruSD2[j][1]) == 'D2_ITEMCC'
							Aadd( aItem[nItemSD2], cItemC 			)		// Item Contabil
							
					   	Otherwise
							Aadd( aItem[nItemSD2], CriaVar(aStruSD2[j][1]) ) // demais campo da estrutura da tabela SD2 necessarios na criacao da nota fiscal sem pedido de vendas*/
					EndCase
				Next j
			EndIf

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a FRK, com o nro do item de NF referente ao registroณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea('FRK')
			FRK->(dbGoTo(QRY080NF->RECFRK))
			RecLock('FRK',.F.)
			FRK->FRK_NFITEM := "01" //Replicate("0",2-len(alltrim(str(nItemSD2)))) + alltrim(str(nItemSD2))
			FRK->(msUnlock())		
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณMonta o cabecalho da NFณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If cPaisLoc == "MEX"
				For j := 1 to len(aStruSF2)
					Do Case
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_FILIAL'
							Aadd( aCabec,{'F2_FILIAL'	, xFilial("SF2") 	})			// Filial
						
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_SERIE'
							Aadd( aCabec,{'F2_SERIE'	, cSerie 			})			// Serie					
	
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_DOC'
							Aadd( aCabec,{'F2_DOC'		, cNumero 			})			// Numero					
	
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENTE'
							Aadd( aCabec,{'F2_CLIENTE'	, SA1->A1_COD   	})			// Cliente
	
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJA'
							Aadd( aCabec,{'F2_LOJA'		, SA1->A1_LOJA   	})			// Loja
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENT'
							Aadd( aCabec,{'F2_CLIENT'	, SA1->A1_COD    	})			// Cliente
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJENT'
							Aadd( aCabec,{'F2_LOJENT'	, SA1->A1_LOJA   	})			// Loja
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPO'
							Aadd( aCabec,{'F2_TIPO' 	, "N"        		})		    // Tipo (Normal)
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPOCLI'
							Aadd( aCabec,{'F2_TIPOCLI'	, SA1->A1_PESSOA 	})		    // Tipo de cliente (F=Pessoa Fisica; J=Pessoa Juridica)
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_EMISSAO'
							Aadd( aCabec,{'F2_EMISSAO'	, dDataBase     	})		    // Data de emissao
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_COND'
							Aadd( aCabec,{'F2_COND'		, cCond	    		})	     	// Condicao de pagamento
													
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_HORA'
							Aadd( aCabec,{'F2_HORA'		, SubStr(Time(),1,5)})			// Hora do processamento
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_EST'
							Aadd( aCabec,{'F2_EST'		, SA1->A1_EST   	}) 	        // Estado
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_NEXTDOC'
							Aadd( aCabec,{'F2_NEXTDOC'	, "      "      	})		    // Proximo docto
						 					
						Otherwise
							Aadd( aCabec,{aStruSF2[j][1], CriaVar(aStruSF2[j][1]) }) 	//Outros
					EndCase
				Next j
			Else // "BRA", "PTG", "COL"
				For j := 1 to len(aStruSF2)
					Do Case
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_FILIAL'
							Aadd( aCabec, xFilial("SF2") )			// Filial
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENTE'
							Aadd( aCabec, SA1->A1_COD    )			// Cliente
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJA'
							Aadd( aCabec, SA1->A1_LOJA   )			// Loja
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_CLIENT'
							Aadd( aCabec, SA1->A1_COD    )			// Cliente
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_LOJENT'
							Aadd( aCabec, SA1->A1_LOJA   )			// Loja
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPO'
							Aadd( aCabec,     "N"        )		    // Tipo (Normal)
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_TIPOCLI'
							Aadd( aCabec, SA1->A1_PESSOA )		    // Tipo de cliente (F=Pessoa Fisica; J=Pessoa Juridica)
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_EMISSAO'
							Aadd( aCabec,  dDataBase     )		    // Data de emissao
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_COND'
							Aadd( aCabec,    cCond	     )	     	// Condicao de pagamento
													
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_HORA'
							Aadd( aCabec, SubStr(Time(),1,5) )		// Hora do processamento
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_EST'
							Aadd( aCabec, SA1->A1_EST    ) 	        // Estado
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_NEXTDOC'
							Aadd( aCabec, "      "       )		    // Proximo docto
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_TPNFEXP'
							Aadd( aCabec, " "       )		    	// TEMPORARIO - REMOVER FUTURAMENTE
							
						Case ALLTRIM(aStruSF2[j][1]) == 'F2_DTLANC'
							Aadd( aCabec, CtoD("  /  /    " ))    	// Data do lancamento
							
						Otherwise
							Aadd( aCabec, CriaVar(aStruSF2[j][1]) ) 
							// Campos excedentes do cabecalho da nota fiscal, necessarios na rotina mata461 
							// para geracao de nota sem pedido de venda.
					EndCase
				Next j
			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPontos de Entrada para cliente alterar informacoes antes do ExecAutoณ
			//ณOu Adicionar campos de usuario.									   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If ExistBlock("Fi020Cabec")
				aCabec := ExecBlock("Fi020Cabec", .F., .F., {aCabec})
			Endif
			If ExistBlock("Fi020Itens")
				aItem := ExecBlock("Fi020Itens", .F., .F., {aItem})
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGera a NF   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SF2")
			If cPaisLoc == "MEX"
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณNOTA FISCAL MEXICOณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				Mata467n(aCabec,aItem,3)
				if lMsErroAuto
					If Aviso(STR0155,STR0156,{STR0157,STR0158}) == 1 //Ocorreram erros na execu็ใo da rotina automatica de gera็ใo de notas fiscais. Deseja visualizar o log de inconsistencias ?
						MostraErro()
					EndIf
				Else
					cNota := cNumero
					
					dbSelectArea('SF2')
					SF2->(dbSetOrder(1))
					If SF2->(dbSeek(xFilial('SF2') + cNumero + cSerie))
									
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณSe for uma fatura global, deve atualizar o campo F2_GLOBALณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
						If lGlobal
							RecLock('SF2',.F.)
							SF2->F2_GLOBAL := "S"
							SF2->(msUnLock())
						EndIf
					EndIf
				EndIf
			Else // "BRA", "PTG", "COL"
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณNOTA FISCAL BRASILณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                  
				cNota := MaNfs2Nfs(,,SA1->A1_COD,SA1->A1_LOJA,cSerie,,,,,,,,,,,,,{|| .T.},aSF2RecNo,aItem,aCabec,.F.,{|| .T.},,{|| .T.})
			EndIf		
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSe nota foi gerada com exito, entao atualiza variaveisณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if !empty(cNota)
				aTitulos := {}
				for i:=1 to len(aInRecFRK)				
					
					// Atualiza a FRK com o numero da NF gerada
					FRK->( dbGoTo(aInRecFRK[i]) )
					RecLock("FRK",.F.)
					FRK->FRK_SERIE 	:= cSerie
					FRK->FRK_NOTA 	:= cNota
					FRK->FRK_DTFAT 	:= dDataNf1
					FRK->( msUnlock() )
					
					//Armazena o numero do Titulo
					aAdd(aTitulos,{FRK->FRK_NUMTIT,cNumPro,cCdCli,cSerie,cNota})
					
					// Atualiza a SE1 com o numero da NF gerada
			 		cQuery1 := " UPDATE " + RetSQLName("SE1")
			   		cQuery1 += " SET E1_SERIE = '"+ cSerie +"', E1_NUMNOTA = '"+ cNota +"'"
					cQuery1 += " WHERE E1_FILIAL  = '"+xFilial("SE1")+"'"
					cQuery1 += "   AND E1_NUMPRO  = '"+cNumPro+"'"
					cQuery1 += "   AND E1_CLIENTE = '"+ cCdCli +"'"
					If cAgrup == "B"
						cQuery1 += " AND E1_IDBOLET = "+alltrim(str(FRK->FRK_IDBOLE))
					Elseif cAgrup == "S"
						cQuery1 += " AND E1_NUM = '"+FRK->FRK_NUMTIT+"'"
					Elseif cAgrup == "A"
						cQuery1 += " AND E1_NUMRA = '"+ cRaAluno +"'"
					Elseif cAgrup ==  "P"
						cQuery1 += " AND (E1_PRODUTO = '"+FRK->FRK_PRODUT+"' OR E1_PRODUTO = ' ')"
					Endif
					cQuery1 += "  AND D_E_L_E_T_ = ' '"
					if TcSqlExec(cQuery1) < 0
						MsgStop( TcSqlError() ) //Retornando erro caso ocorra
					else
						TCSQLExec("commit")
					EndIf
				next i
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณGuarda a nota gerada no array de notasณ		
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If cPaisLoc == "MEX"
					aAdd(aNotas,{cSerie,cNota})			
				EndIf
		    Endif		    
		    
    		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPonto de entrada executado apos a geracao da NF ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If ExistBlock("Fi020PosNf")
				aAreaSA1 := SA1->(getArea())
				aAreaSB1 := SB1->(getArea())
				aArea	 := getArea()
				ExecBlock("Fi020PosNf", .F., .F., {aTitulos} )
				RestArea(aAreaSA1)
				RestArea(aAreaSB1)
				RestArea(aArea)
			Endif	

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณReinicializa variaveis e pula para proximo cliente marcadoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aTitulos	:= {}
			aCabec		:= {}
			aItem		:= {}
			aSF2RecNo   := {}
		 	nItemSD2	:= 0
			aInRecFRK   := {}		
			//QRY080NF->( dbCloseArea() )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณProximo Itemณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤู
			QRY080NF->( dbSkip() )		
		EndDo
	EndIf
Next nInd

dDtEfet	:= dDataNf1
cHrEfet	:= Time()
cUsEfet	:= Subs( cUsuario, 7, TamSX3("FRJ_USGENF")[1] )

FRJ->(DbSetOrder( 1 ) ) //FRJ_FILIAL+FRJ_NUMPRO
If FRJ->(DbSeek(xfilial("FRJ")+ cNumPro))
	//Atualiza o Status do Processo para "Nota Gerada"
	RecLock("FRJ",.F.)
	FRJ->FRJ_STATUS	:= Iif(!lGlobal,"2","3") //2=Nota Gerada
	FRJ->FRJ_DTGENF	:= dDtEfet
	FRJ->FRJ_HRGENF	:= cHrEfet
	FRJ->FRJ_USGENF	:= cUsEfet
	FRJ->( msUnlock())
EndIf


//Atualiza os campos de impostos da SE1
If cPaisLoc == "MEX" .and. len(aNotas) > 0
	For i := 1 to len(aNotas)
		dbSelectarea("SF2")	
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(xFilial('SF2') + aNotas[i,2] + aNotas[i,1]))
			ClsUpdImp(aNotas[i,2],aNotas[i,1])
		Endif
	Next i
EndIf

//Exibe mensagem de alerta ao usuario 
If !Empty(cNota)
	MsgInfo(STR0061) 	//"Gerado com Sucesso."
Else
	MsgAlert(STR0138) 	//'Ocorreram erros durante a gera็ใo das notas fiscais'
EndIF

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn020ForBxบAutor  ณCesar A. Bianchi    บ Data ณ  29/03/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSe o tipo de filtro escolhido for "Competencia" entao forca บฑฑ
ฑฑบ          ณo Check "Titulos Baixados" como True e habilita ReadOnly    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn020ForBx(nTipFil,nOpc)
/*
If !lGlobal .and. nTipFil == 3
	lBaixado := .F.
	oChkTitBx:lVisible := .F.
	oChkTitBx:Refresh()
ElseIf !lGlobal .and. nTipFil != 3
	lBaixado := .F.
	oChkTitBx:lVisible := .T.
	oChkTitBx:Refresh()		
EndIf
*/
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020FatOkบAutor  ณCesar A. Bianchi    บ Data ณ  05/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna true caso todas as NFs de um lote ja tenham sido gerบฑฑ
ฑฑบ          ณadas                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020FatOk(cNumPro,cLote)
Local aArea := getArea()
Local lRet  := .F.
Local cQuery:= ""
Local cAlias := getNextAlias()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca itens na FRK com NF pendenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) TOTAL FROM " + RetSqlName('FRK') + " FRK "
cQuery += " WHERE FRK.FRK_FILIAL = '" + xFilial('FRK') + "'"
cQuery += " AND FRK.FRK_NUMPRO = '" + cNumPro + "'"
cQuery += " AND FRK.FRK_LOTE = '" + cLote + "'"
cQuery += " AND FRK.FRK_NOTA = ' ' "
cQuery += " AND FRK.FRK_SERIE = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F.)
If (cAlias)->TOTAL > 0
	lRet := .F.
Else
	lRet := .T.
EndIf
iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020NHeadบAutor  ณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader (Campos que serao exibidos na getDados.  บฑฑ
ฑฑบ          ณ de Alunos										          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020NHead()
Local aRet  := {}
Local aArea := GetArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3 - Campos da E1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek('E1_NUMRA'))
		aAdd( aRet,{ alltrim(SX3->X3_TITULO),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
EndIf	

SX3->(dbSetOrder(2))
if SX3->(dbSeek('E1_NOMCLI'))
		aAdd( aRet,{ "Nome Aluno",;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
EndIf

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020NLineบAutor  ณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o carregamento da 1 linha da aCols em branco.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020NLine()
Local aRet   := {}
Local aArea  := getArea()
Local nI	 := 0
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um linha do aLinhas em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aRet, Array( Len(aHeader)+1 ) )

For nI := 1 To Len(aHeader)
	aRet[Len(aRet),nI] := CriaVar(Alltrim(aHeader[nI,2]))
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui .F. para a coluna que determina se alinha do aLinhas esta deletada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet[Len(aRet)][Len(aHeader)+1] := .F.

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020TRB  บAutor  ณCesar A. Bianchi    บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o arquivo de trabalho TRB                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020TRB()
Local aCmpTRB   := {}                      //Array com a estrutura do arquivo de trabalho TRB

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor enquanto carrega o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a aCmpBrw do arquivo de Trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCmpBrw := {{ "TRB_OK"       ,,	 "X"       	, " " },;
			{ "TRB_CODIGO" 	 ,, STR0028	  	, PesqPict('SA1','A1_COD')  },;
			{ "TRB_NOME"     ,, STR0029    	, PesqPict('SA1','A1_NOME') }}	
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a estrutura do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd( aCmpTRB, {"TRB_OK"		,"C"    ,2            			,0    })
Aadd( aCmpTRB, {"TRB_CODIGO"	,"C"    ,TamSx3('A1_COD')[1]	,0    })
Aadd( aCmpTRB, {"TRB_NOME"		,"C"    ,TamSx3("A1_NOME")[1]	,0    })
Aadd( aCmpTRB, {"TRB_NUMRA"		,"C"    ,TamSx3("E1_NUMRA")[1]	,0    })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o indice 1 do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
cIndTRB1 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB1,"TRB_NUMRA",,,"...")
dbClearIndex()
dbSetIndex(cIndTRB1 + OrdBagExt())
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020LoadTRBบAutorณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAlimenta a area de trabalho TRB (MarkBrowse de Clientes) a  บฑฑ
ฑฑบ          ณpartir de um aluno passado como parametro                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020LoadTRB(cNumRa)
Local aArea 	:= getArea()
Default cNumra  := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1* Carrega os responsaveis financeiros do aluno passado como parametro ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cNumRa)
	cQuery := "SELECT DISTINCT E1_CLIENTE, E1_NOMCLI"
	cQuery += "  FROM "+RetSQLName("SE1")
	cQuery += " WHERE E1_NUMRA = '" + cNumRa + "'"		//Filtra apenas o RA informado
	cQuery += "   AND E1_NUMPRO  = ' '"					//Filtra apenas Clientes que possuem Titulos que ainda nao foram processados em nenhuma simulacao
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRYCLIALU')>0,QRYCLIALU->(dbCloseArea()),Nil)
	dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "QRYCLIALU", .F., .F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava os responsaveis no TRBณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While QRYCLIALU->( !EoF() )
		RecLock('TRB',.T.)
		TRB->TRB_OK			:= cMarca				
		TRB->TRB_CODIGO		:= QRYCLIALU->E1_CLIENTE 
		TRB->TRB_NOME		:= QRYCLIALU->E1_NOMCLI
		TRB->TRB_NUMRA		:= alltrim(cNumRa) 
		TRB->(msUnLock())
		QRYCLIALU->(dbSkip())
	EndDo
	QRYCLIALU->(dbCloseArea())
EndIf

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020ZapTRBบAutor ณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o ZAP (Delete) da tabela TRB                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020ZapTrb()
Local aArea := getArea()

dbSelectArea('TRB')
TRB->(dbGoTo(1))
TRB->(dbGoTop())

While TRB->(!Eof())
	RecLock('TRB',.F.)	
	TRB->(dbDelete())
	TRB->(msUnlock())
	TRB->(dbSkip())
EndDo

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINI020   บAutor  ณMicrosiga           บ Data ณ  04/27/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDestroi e recria o objeto MarkBrowse de clientes.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ReNewMark(cFuncFil)
Local cTop := cFuncFil
Local cBot := cFuncFil
Default cFuncFil := ""
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDestroi o objetoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oClientes := Nil
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria a TRB se ela nao existirณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Select('TRB') <= 0
		Fi020TRB()	
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria a MarkBrowseณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty(cFuncFil)
		oClientes := MsSelect():New("TRB","TRB_OK",,aCmpBrw,,cMarca,{125,225,230,415})
	Else
		oClientes := MsSelect():New("TRB","TRB_OK",,aCmpBrw,,cMarca,{125,225,230,415},cTop,cBot)
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020FilRespบAutorณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltra o responsavel financeiro exibido na MarkBrowse de    บฑฑ
ฑฑบ          ณacordo com o Aluno Selecionado. Funcao executada a cada mu- บฑฑ
ฑฑบ          ณdanca de linha da GetDados de Alunos						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fi020FilResp()
	If ValType(aCols) == "A" .and. len(aCols) > 0 .and. !Empty(aCols[1,1])
		ReNewMark("Fi020MFil()")
		oClientes:oBrowse:Refresh(.T.)		
	EndIF
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFi020MFil บAutor  ณMicrosiga           บ Data ณ  27/04/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de filtro cTop cBottom da MarkBrowse de Clientes     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Financeiro - NF-e Educacional com Integracao RM            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fi020MFil()
Local cRet := " "

If ValType(aCols) == "A" .and. len(aCols) > 0 .and. !Empty(aCols[1,1])
	cRet := alltrim(aCols[oAlunos:oBrowse:nAt,1])
EndIf

Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Fi020ExATU
Atualiza as simula็๕es geradas quando excluida uma nota fiscal
@param cNota numero da nota excluida
		cSerie serie da nota excluida

@author    Caio Quiqueto dos Santos
@version   P11
@since     21/11/2014
@return	   Descricao do servico
/*/
//------------------------------------------------------------------------------------- 
function Fi020ExATU (cNota,cSerie)
Local cQuery	:= ""
Local nCont	:= 1
Local aProc	:= {}
Local lRet		:= .T.

	//buscando os processos involvidos com estas notas
	cQuery := "SELECT DISTINCT FRK_NUMPRO,FRK_LOTE FROM " + retsqlname('FRK') + "  WHERE "
	cQuery += "FRK_NOTA = '" + cNota + "' AND "
	cQuery += "FRK_SERIE = '" + cSerie + "'"
	
	cQuery := ChangeQuery(cQuery)
	iif(Select('TQGF20')>0,TQGF20->(dbCloseArea()),Nil)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TQGF20", .F., .T.)
	if !TQGF20->(EOF())
		//armazenando para atualizar depois
		while !TQGF20->(EOF())
			AADD(aProc,{TQGF20->FRK_NUMPRO,TQGF20->FRK_LOTE})
			nCont++
			TQGF20->(dbskip())
		enddo 
		
		//Limpando as informa็๕es das notas nos item do NFe Educacional
		cQuery := "UPDATE " + retsqlname('FRK') + "  SET FRK_NOTA = '', FRK_SERIE = '', FRK_NFITEM ='',FRK_DTFAT='' WHERE "
		cQuery += "FRK_NOTA = '" + cNota + "' AND "
		cQuery += "FRK_SERIE = '" + cSerie + "'"
		
		If TCSqlExec(cQuery) < 0
			Conout(TcSqlError())
			lRet := .F.
		else
			TcSqlExec( "COMMIT" )
		endif
	Else
		lRet:=.F.
	EndIf
		
	if lRet	
		for nCont:= 1 to Len(aProc)
			//verifica se possui algum item ainda associado a nota para a legenda
			cQuery := "SELECT COUNT(FRK_NUMPRO) TOTAL FROM " + retsqlname('FRK') + "  WHERE "
			cQuery += "FRK_NUMPRO = '" +  aProc[nCont][1] + "' AND "
			cQuery += "FRK_LOTE = '" + aProc[nCont][2] + "' AND "
			cQuery += "FRK_NOTA != ''"
			cQuery := ChangeQuery(cQuery)
			iif(Select('TQGF20')>0,TQGF20->(dbCloseArea()),Nil)
	
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TQGF20", .F., .T.)
			
			//atualiza o status de acordo com os itens
			cQuery := "UPDATE " + retsqlname('FRJ') + "  SET "
			If TQGF20->TOTAL = 0
				cQuery += "FRJ_STATUS = 1," //nใo possui intens com NF
			Else
				cQuery += "FRJ_STATUS = 2," //parcial com NF
			endIf
			cQuery += "FRJ_DTGENF = '',FRJ_HRGENF = '',FRJ_USGENF ='' WHERE "
			cQuery += "FRJ_NUMPRO = '" + aProc[nCont][1] + "' and " 
			cQuery += "FRJ_LOTE = '" + aProc[nCont][2] + "'"
			
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
			else
				TcSqlExec( "COMMIT" )
			endif
			
		Next nCont
	EndIf

Return