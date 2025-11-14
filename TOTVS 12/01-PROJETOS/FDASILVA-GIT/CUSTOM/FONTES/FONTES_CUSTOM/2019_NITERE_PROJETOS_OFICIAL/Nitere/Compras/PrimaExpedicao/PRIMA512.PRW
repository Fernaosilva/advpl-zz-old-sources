#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATA512.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "TopConn.ch"
/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATA512   ³ Autor ³ Roberto Zaniboni      ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de Expedicao - Inclusao e/ou alteracao de Transporta-³±±
±±³          ³ra e Veiculo na Nota Fiscal de Saida                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


IMplementar Campos:
 CD5_TPIMP   C, 1- TIPO DOCUMENTO IMPORTAÇÃO   = 0=DECLARACAO DE IMPORTACAO;1=DECLARACAO SIMPLIFICADA DE IMPORTACAO
 CD5_INTERM  C, 1- FORMA IMPORTAÇAO       					=	1=IMPORTACAO POR CONTA PROPRIA;2=IMPORTACAO POR CONTA E ORDEM;3=IMPORTACAO POR EMCOMENDA
 CD5_LOCAL   C, 1-                             = 0=EXECUTADO NO PAIS;1=EXECUTADO NO EXTERIOR, CUJO RESULTADO SE VERIFIQUE NO PAIS

/*/
user Function PRIMA512()

// ORIGINAL user Function MATA512_. GERAMOS NOVA VERSÃO PARA PRESERVAR O MODELO ORIGINAL


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina	:= {	{ OemtoAnsi(STR0001) ,"AxPesqui"  , 0 , 1},;		//"Pesquisar"
						{ OemtoAnsi(STR0002) ,"AxVisual"  , 0 , 2},;      	//"Visualizar"
						{ OemtoAnsi(STR0003) ,"U_P512Manut" , 0 , 4} }   	//"Manutencao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= OemtoAnsi(STR0004)         //"Expedicao"
private cPerg		:= 'MTAEXPEX  '
private aPergs		:= {}

Aadd(aPergs,{"Nota Fiscal ?"			,"","","mv_ch1","N",1 ,0,0,"C","","MV_PAR01","Saida","","","","","Entrada","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1(cPerg,aPergs)	// rotina para criar a pergunta nos arquivo do microsiga

if !Pergunte(cPerg,.t.)
	return
endif

if mv_par01 == 1
	dbSelectArea("SF2")
	dbSetOrder(1)
	MsSeek(xFilial("SF2"))
	mBrowse(6,1,22,75,"SF2")
else
	dbSelectArea("SF1")
	dbSetOrder(1)
	MsSeek(xFilial("SF1"))
	mBrowse(6,1,22,75,"SF1")
endif

Return Nil

/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³P512Manut ³ Autor ³ Roberto Zaniboni      ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclusao e/ou alteracao de Transportadora e Veiculo         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function P512Manut()

Local aArea		:= GetArea()
Local aTitles	:= {} //{OemtoAnsi(STR0005),OemtoAnsi(STR0010),OemtoAnsi(STR0011)} //"Nota Fiscal",'Volume','Mensagens'
Local nCntFor	:= 0
Local nOpc		:= 0
Local nX        := 0
Local lVeiculo	:= .t.
Local cTransp	:= ""
Local cVeicul1	:= ""
Local cVeicul2	:= ""
Local cVeicul3	:= ""
local cMsgPad	:= ''
local cMsgNot	:= ''
local cHora		:= ''
Local oDlg
Local oFolder
Local oList
local oMsgPad
local oMsgNot	
Local oPanel2
local cNumDI		:= ''
local dDtDI			:= ctod('')
local cLocDes		:= ''
local cUfDes		:= ''
local dDtDes		:= ctod('')
local cUFEmb		:= ''
local cLocEmb		:= ''
local cLocDes		:= ''

local nCols			:= 0
local lOk			:= .f.
local aCpoEnch		:= {}
local aAltEnch		:= {}
local aAlter		:= {}
local aPos			:= {}
local nModelo		:= 3
local lF3			:= .f.
local lMemoria		:= .t.
local lColumn		:= .f.
local caTela		:= ''
local lNoFolder		:= .f.
local lProperty		:= .f.
local nTopEnch		:= 0
local nBotEnch		:= 0
local nTopGet		:= 0
local nBotGet		:= 0

local nMax			:= 999
local nFreeze		:= 0

local cLinOK		:= 'u_P512Lino'
local cTudoOK		:= 'u_P512TudO'
Local cFieldOk 		:= "AllwaysTrue"
Local cSuperDel 	:= ""
Local cDelOk 		:= "AllwaysFalse"

local aSize			:= MsAdvSize()
local aInfo			:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
local cAlias2		:= ''
LOCAL cCamposGet	:= ''
local cCampos		:= ''

local nPosItem		:= 0
local nPosProd		:= 0
local nPosBSP		:= 0
local nPosAlP		:= 0
local nPosVlP		:= 0
local nPosBCC		:= 0
local nPosAlC		:= 0
local nPosVlC		:= 0
local nPosBSI		:= 0
local nPosVlI		:= 0
local nPosFCI		:= 0
Local aTpImp	 	:= {}
Local cTpImp
Local aLocal	 	:= {}
Local cLocal
Local aInterm	 	:= {}
Local cInterm
Local aVTrans	 	:= {}
Local cVTrans
local cDocImp		:= ''
local cTexto		:= ''
local nPos			:= 0

local aProduto		:= {}
local lDtSai		:= .f.

Private oTransp
Private oVeicul1
Private oVeicul2
Private oVeicul3

Private oDtSai 
Private oVolume
Private oEspecie
Private oPesoLiq
Private oPesoBru

private aCpoGet		:= {}
private aAlterGet	:= {}
private aColsSF1	:= {}
private aHeaderSF1	:= {}
private aColsSF2	:= {}
private aHeaderSF2	:= {}
private aAlt		:= {}

Private aHeader	  := {}
Private aCols	  := {}

private lImportacao	:= .f.
private lExporta	:= .f.

If mv_par01 == 1
		
	cAlias2		:= 'SD2'	
	cCamposGet	:= 'D2_FCICOD'
	cCampos		:= 'D2_ITEM|D2_COD|D2_UM|D2_QUANT|D2_PRCVEN|D2_TOTAL|D2_VALIPI|D2_TES|D2_CF|D2_DESCZFR|D2_ICMSRET|D2_FCICOD|'
	
	RegToMemory("SF2",.F.)
	
	cTransp	:= Posicione("SA4",1,xFilial("SA4")+SF2->F2_TRANSP,"A4_NOME")
	cVeicul1:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL1,"DA3_DESC")
	cVeicul2:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL2,"DA3_DESC")	
	cVeicul3:= Posicione("DA3",1,xFilial("DA3")+SF2->F2_VEICUL3,"DA3_DESC")

	lExporta:=if(sf2->f2_est == 'EX',.t.,.f.)
	lDtSai	:=if(TYPE('SF2->F2_DTSAI')#'U',.t.,.f.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	If dbSeek("SF2")
		While ( !Eof() .And. (SX3->X3_ARQUIVO == "SF2") )
			If ( X3USO(SX3->X3_USADO) .And. ;
				AllTrim(SX3->X3_CAMPO) $ "F2_DOC|F2_SERIE|F2_CLIENTE|F2_LOJA|F2_EMISSAO" .And. ;
				cNivel >= SX3->X3_NIVEL )
				
				Aadd(aHeaderSF2,{ TRIM(X3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_ARQUIVO,;
					SX3->X3_CONTEXT } )
			EndIf
			dbSelectArea("SX3")
			dbSkip()
		EndDo
	EndIf                     
	
	if !lExporta
		aTitles	:= {OemtoAnsi(STR0005),OemtoAnsi(STR0010),OemtoAnsi(STR0011),OemtoAnsi(STR0014)} //"Nota Fiscal",'Volume','Mensagens','Produtos'
	else
		aTitles	:= {OemtoAnsi(STR0005),OemtoAnsi(STR0010),OemtoAnsi(STR0011),OemtoAnsi(STR0014),OemtoAnsi(STR0015)} //"Nota Fiscal",'Volume','Mensagens','Produtos','Exportacao'
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pocisiona no pedido de venda                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD2")
	dbSetOrder(3) // FILIAL + nota + serie
	If dbSeek(xfilial('SD2')+sf2->(f2_doc+f2_serie))
		dbSelectArea("SC5")
		dbSetOrder(1) // FILIAL + PEDIDO
		
		if dbseek(xfilial('SC5')+sd2->d2_pedido)

			cMsgPad	:= sc5->c5_menpad
			cMsgNot	:= sc5->c5_mennota
		
		endif

	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	AADD(aColsSF2,Array(Len(aHeaderSF2)))
	For nCntFor:=1 To Len(aHeaderSF2)
		If ( aHeaderSF2[nCntFor,10] <>  "V" )
			aColsSF2[Len(aColsSF2),nCntFor] := FieldGet(FieldPos(aHeaderSF2[nCntFor,2]))
		Else			
			aColsSF2[Len(aColsSF2),nCntFor] := CriaVar(aHeaderSF2[nCntFor,2])
		EndIf
	Next nCntFor	

	// cria as variaveis de m-> filho
	regtomemory(cAlias2,if(nOpc==3,.t.,.f.))
	
	nTopEnch	:= 014
	nBotEnch	:= round((aInfo[4]/5)*2,0)
	                                  
	nTopGet		:= (nBotEnch + 1)
	nBotGet		:= aInfo[4]// - nTopGet - 50
	//
	//  monta o aHeader
	//
	dbselectarea('SX3')
	dbsetorder(1)
	dbseek(cAlias2)
	
	while !eof() .and. sx3->x3_arquivo == cAlias2
		
		//if AllTrim(sx3->x3_campo) $ cCampos
		//	aadd(aCpoGet	,sx3->x3_campo)
		//endif
		
		if AllTrim(sx3->x3_campo) $ cCamposGet
			aadd(aAlterGet	,sx3->x3_campo)
		endif
		
		dbskip()
	enddo

	// 	campos de grid de importacão
	dbsetorder(2)
	//
	dbseek('D2_ITEM')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_COD')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_UM')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_QUANT')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_PRCVEN')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_TOTAL')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_VALIPI')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_TES')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_CF')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_DESCZFR')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_ICMSRET')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
	dbseek('D2_FCICOD')
	aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})

	nPosItem	:= Ascan( aHeader, { |x| Alltrim(x[2]) == 'D2_ITEM'		} )
	nPosProd	:= Ascan( aHeader, { |x| Alltrim(x[2]) == 'D2_COD'		} )
	nPosFCI		:= Ascan( aHeader, { |x| Alltrim(x[2]) == 'D2_FCICOD'	} )

	dbselectarea(cAlias2)
	dbsetorder(3)	// filial + documento + serie + cliente + loja + item
	dbseek(xfilial(cAlias2)+sf2->(f2_doc+f2_serie))
	nCols := 0		
	while !eof() .and. (cAlias2)->(D2_doc+D2_serie) == sf2->(f2_doc+f2_serie)
		aadd(aCols,array(len(aHeader)+1))
		nCols++
		for t:= 1 to len(aHeader)
			if trim(aHeader[t,10]) <> 'V'
				aCols[nCols,t]	:= fieldget(fieldpos(aHeader[t,2]))
			else
 				aCols[nCols,t]	:= criavar(aHeader[t,2])
 				/*
 				if alltrim(aHeader[t,2]) == 'CD5_DESCRI'
 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aProduto[nCols,1],'B1_DESC')
 				elseif alltrim(aHeader[t,2]) == 'CD5_PRODUT'
 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aProduto[nCols,1],'B1_COD')
 				endif
 				*/
		    endif
		    aCols[nCols,len(aHeader)+1]	:= .f.
		next
		//
		aadd(aAlt,recno())
		dbskip()
	enddo

	if lExporta

		dbselectarea(cAlias2)
		dbsetorder(3)	// filial + documento + serie + cliente + loja + item
		dbseek(xfilial(cAlias2)+sf2->(f2_doc+f2_serie))

		nCols		:= 0
		aProduto	:= {}
		
		while !eof() .and. (cAlias2)->(D2_doc+D2_serie) == sf2->(f2_doc+f2_serie)
			//aadd(aCols,array(len(aHeader)+1))
			
			dbselectarea('CDL')
			dbsetorder(2)	// filial + documento + serie + cliente + loja
			if !dbseek(xfilial('CDL')+(cAlias2)->(d2_doc+d2_serie+d2_cliente+d2_loja+D2_ITEM))
				reclock('CDL',.t.)
					cdl->cdl_filial		:= xfilial('CDL')
					cdl->cdl_doc		:= (cAlias2)->d2_doc
					cdl->cdl_serie		:= (cAlias2)->d2_serie
					cdl->cdl_espec		:= 'SPED'
					cdl->cdl_client		:= (cAlias2)->d2_cliente
					cdl->cdl_loja		:= (cAlias2)->d2_loja
					cdl->cdl_itemnf		:= (cAlias2)->d2_item
					cdl->cdl_prodnf		:= (cAlias2)->d2_cod
					cdl->cdl_ufemb		:= ''
					cdl->cdl_locemb		:= ''
					cdl->cdl_locdes		:= ''
				msunlock()
			endif
			
			dbselectarea(cAlias2)
			dbskip()
		enddo
		//
		dbselectarea('CDL')
		dbsetorder(2)	// filial + documento + serie + cliente + loja
		dbseek(xfilial('CDL')+(cAlias2)->(d2_doc+d2_serie+d2_cliente+d2_loja))
		//
		cUFEmb		:= cdl->cdl_ufemb
		cLocEmb		:= cdl->cdl_locemb
		cLocDes		:= cdl->cdl_locdes
		//
	endif

	nMax  	:= len(aCols)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a tela de exibicao dos dados           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) FROM 09,00 TO 40,100 //"Manutencao de Transportadoras e Veiculos"
	
		oFolder	:= TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,390,210)
		oList 	:= TWBrowse():New( 5, 1, 385, 140,,{aHeaderSF2[1,1],aHeaderSF2[2,1],aHeaderSF2[3,1],aHeaderSF2[4,1],aHeaderSF2[5,1]},{30,90,50,30,50},oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Cliente"###"Loja"###"DT Emissao"
		oList:SetArray(aColsSF2)
		oList:bLine	:= {|| {aColsSF2[oList:nAt,1],aColsSF2[oList:nAt,2],aColsSF2[oList:nAt,3],aColsSF2[oList:nAt,4],aColsSF2[oList:nAt,5]}}
		oList:lAutoEdit	:= .F.
			
		@ 148,005 SAY RetTitle("F2_TRANSP")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 158,005 SAY RetTitle("F2_VEICUL1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 168,005 SAY RetTitle("F2_VEICUL2")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		@ 178,005 SAY RetTitle("F2_VEICUL3")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		
		@ 148,050 MSGET M->F2_TRANSP	PICTURE PesqPict("SF2","F2_TRANSP")		F3 CpoRetF3("F2_TRANSP")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cTransp:="",.T.),.F.) .Or. (ExistCpo("SA4").And.A512Disp(@cTransp))
		@ 158,050 MSGET M->F2_VEICUL1	PICTURE PesqPict("SF2","F2_VEICUL1")	F3 CpoRetF3("F2_VEICUL1")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul1:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul1))
		@ 168,050 MSGET M->F2_VEICUL2	PICTURE PesqPict("SF2","F2_VEICUL2")	F3 CpoRetF3("F2_VEICUL2")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul2:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul2))	
		@ 178,050 MSGET M->F2_VEICUL3	PICTURE PesqPict("SF2","F2_VEICUL3")	F3 CpoRetF3("F2_VEICUL3")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cVeicul3:="",.T.),.F.) .Or. (ExistCpo("DA3").And.A512Disp(@cVeicul3))	
		
		@ 148,105 MSGET oTransp		VAR cTransp		PICTURE PesqPict("SF2","F2_TRANSP")		WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
		@ 158,105 MSGET oVeicul1	VAR cVeicul1	PICTURE PesqPict("SF2","F2_VEICUL1")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
		@ 168,105 MSGET oVeicul2	VAR cVeicul2	PICTURE PesqPict("SF2","F2_VEICUL2")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
		@ 178,105 MSGET oVeicul3	VAR cVeicul3	PICTURE PesqPict("SF2","F2_VEICUL3")	WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
	
		if lDtSai
			@ 036,005 SAY RetTitle("F2_DTSAI")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		endif
		@ 051,005 SAY RetTitle("F2_VOLUME1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		@ 066,005 SAY RetTitle("F2_ESPECI1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		@ 081,005 SAY RetTitle("F2_PLIQUI")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]	
		@ 095,005 SAY RetTitle("F2_PBRUTO")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]

		if lDtSai
			@ 036,105 MSGET oDtSai		VAR M->F2_DTSAI		PICTURE PesqPict("SF2","F2_DTSAI")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		endif
		@ 051,105 MSGET oVolume		VAR M->F2_VOLUME1	PICTURE PesqPict("SF2","F2_VOLUME1")	SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 066,105 MSGET oEspecie	VAR M->F2_ESPECI1	PICTURE PesqPict("SF2","F2_ESPECI1")	SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 081,105 MSGET oPesoLiq	VAR M->F2_PLIQUI	PICTURE PesqPict("SF2","F2_PLIQUI")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 095,105 MSGET oPesoBru	VAR M->F2_PBRUTO	PICTURE PesqPict("SF2","F2_PBRUTO")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		
		@ 036,005 SAY RetTitle("C5_MENPAD")			SIZE 40,10 PIXEL OF oFolder:aDialogs[3]	
		@ 051,005 SAY RetTitle("C5_MENNOTA")		SIZE 40,10 PIXEL OF oFolder:aDialogs[3]

		@ 036,105 MSGET oMsgPad		VAR cMsgPad			PICTURE PesqPict("SC5","C5_MENPAD")		f3 'SM4' 	SIZE  50,07 PIXEL OF oFolder:aDialogs[3]
		@ 051,105 MSGET oMsgNot		VAR cMsgNot			PICTURE PesqPict("SC5","C5_MENNOTA")				SIZE 150,07 PIXEL OF oFolder:aDialogs[3]
        /*
		oGet	:= MsNewGetDados():New(002,002,193,385,3,cLinOk,cTudoOk,,aAlterGet,nFreeze,nMax,,,,oFolder:aDialogs[4],aHeader,aCols)
		oGet:oBrowse:lhscroll	:= .f.
        */
		if lExporta

			@ 036,005 SAY RetTitle("CDL_UFEMB")		SIZE 40,10 PIXEL OF oFolder:aDialogs[5]
			@ 051,005 SAY RetTitle("CDL_LOCEMB")	SIZE 40,10 PIXEL OF oFolder:aDialogs[5]
			@ 066,005 SAY RetTitle("CDL_LOCDES")	SIZE 40,10 PIXEL OF oFolder:aDialogs[5]	

			@ 036,105 MSGET cUFEmb		PICTURE PesqPict("CDL","CDL_UFEMB")	F3 '13'		SIZE 150,07 PIXEL OF oFolder:aDialogs[5]
			@ 051,105 MSGET cLocEmb		PICTURE PesqPict("CDL","CDL_LOCEMB")			SIZE 150,07 PIXEL OF oFolder:aDialogs[5]
			@ 066,105 MSGET cLocDes		PICTURE PesqPict("CDL","CDL_LOCDES")			SIZE 150,07 PIXEL OF oFolder:aDialogs[5]
			
		endif
		
		@ 220,300 BUTTON OemToAnsi(STR0008)	SIZE 040,13 ACTION (nOpc:=1,oDlg:End())	OF oDlg PIXEL	//"Confirmar"
		@ 220,345 BUTTON OemToAnsi(STR0007)	SIZE 040,13 ACTION oDlg:End()			OF oDlg PIXEL	//"Cancelar"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpc == 1
		RecLock("SF2",.F.)
			SF2->F2_TRANSP	:= M->F2_TRANSP
			SF2->F2_VEICUL1	:= M->F2_VEICUL1
			SF2->F2_VEICUL2	:= M->F2_VEICUL2
			SF2->F2_VEICUL3	:= M->F2_VEICUL3
			//
			if lDtSai
				SF2->F2_DTSAI	:= M->F2_DTSAI
			endif
			SF2->F2_VOLUME1	:= M->F2_VOLUME1
			SF2->F2_ESPECI1	:= M->F2_ESPECI1
			SF2->F2_PLIQUI	:= M->F2_PLIQUI
			SF2->F2_PBRUTO	:= M->F2_PBRUTO
			//
		MsUnlock()
		//
		dbSelectArea("SD2")
		dbSetOrder(3) // FILIAL + nota + serie
		If dbSeek(xfilial('SD2')+sf2->(f2_doc+f2_serie))
			dbSelectArea("SC5")
			dbSetOrder(1) // FILIAL + PEDIDO
			if dbseek(xfilial('SC5')+sd2->d2_pedido)
				reclock('SC5',.f.)
					Sc5->c5_menpad	:= cMsgPad
					Sc5->c5_mennota	:= cMsgNot
					sc5->c5_pesol	:= M->F2_PLIQUI
					sc5->c5_pbruto	:= M->F2_Pbruto
					sc5->c5_volume1	:= M->F2_VOLUME1
					sc5->c5_ESPECI1	:= M->F2_ESPECI1
				msunlock()
			ENDIF
		ENDIF
        /*
		dbselectarea('SD2')
		dbsetorder(3)	// filial + documento + serie + fornecedor + loja + item
		FOR T:=1 TO LEN(aCols)
			if dbseek(xfilial('SD2')+sf2->(f2_doc + f2_serie + f2_cliente + f2_loja)+aCols[t,nPosProd]+aCols[t,nPosItem])
				reclock('SD2',.f.)
					sd2->d2_FCICOD		:= oGet:aCols[t,nPosFCI]
				msunlock()
			endif
		next
		*/
		if lExporta
		
			dbselectarea('CDL')
			dbsetorder(2)	// filial + documento + serie + cliente + loja
			if dbseek(xfilial('CDL')+(cAlias2)->(d2_doc+d2_serie+d2_cliente+d2_loja)) 
				while cdl->(cdl_doc+cdl_serie+cdl_client+cdl_loja) == (cAlias2)->(d2_doc+d2_serie+d2_cliente+d2_loja)

					reclock('CDL',.F.)
						cdl->cdl_ufemb		:= cUFEmb
						cdl->cdl_locemb		:= cLocEmb
						cdl->cdl_locdes		:= cLocDes
					msunlock()
					
					dbskip()
				enddo
			endif
		endif
	Endif

Else
	cAlias2		:= 'CD5'
	cCamposGet	:= 'CD5_BSPIS|CD5_ALPIS|CD5_VLPIS|CD5_BSCOF|CD5_ALCOF|CD5_VLCOF|CD5_BCIMP|CD5_VLRII'
	cCampos		:= 'CD5_ITEM|CD5_PRODUT|CD5_DESCRI|CD5_BSPIS|CD5_ALPIS|CD5_VLPIS|CD5_BSCOF|CD5_ALCOF|CD5_VLCOF|CD5_BCIMP|CD5_VLRII|CD5_NADIC|CD5_SQADIC|'
		
	RegToMemory("SF1",.F.)

	if m->f1_est == 'EX'
		aTitles	:= {OemtoAnsi(STR0005),OemtoAnsi(STR0010),OemtoAnsi(STR0011),OemtoAnsi(STR0012),OemtoAnsi(STR0013)} //"Nota Fiscal",'Volume','Mensagens','Dados DI','Dados Importação'
		lImportacao	:= .t.
	else
		aTitles	:= {OemtoAnsi(STR0005),OemtoAnsi(STR0010),OemtoAnsi(STR0011)} //"Nota Fiscal",'Volume','Mensagens'
		lImportacao	:= .F.
	endif
	
	cTransp	:= Posicione("SA4",1,xFilial("SA4")+SF1->F1_TRANSP,"A4_NOME")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	If dbSeek("SF1")
		While ( !Eof() .And. (SX3->X3_ARQUIVO == "SF1") )
			If ( X3USO(SX3->X3_USADO) .And. ;
				AllTrim(SX3->X3_CAMPO) $ "F1_DOC|F1_SERIE|F1_FORNECE|F1_LOJA|F1_EMISSAO" .And. ;
				cNivel >= SX3->X3_NIVEL )
				
				Aadd(aHeaderSF1,{ TRIM(X3Titulo()),;
					SX3->X3_CAMPO,;
					SX3->X3_PICTURE,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_TIPO,;
					SX3->X3_ARQUIVO,;
					SX3->X3_CONTEXT } )
			EndIf
			dbSelectArea("SX3")
			dbSkip()
		EndDo
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	AADD(aColsSF1,Array(Len(aHeaderSF1)))
	For nCntFor:=1 To Len(aHeaderSF1)
		If ( aHeaderSF1[nCntFor,10] <>  "V" )
			aColsSF1[Len(aColsSF1)][nCntFor] := FieldGet(FieldPos(aHeaderSF1[nCntFor,2]))
		Else
			aColsSF1[Len(aColsSF1)][nCntFor] := CriaVar(aHeaderSF1[nCntFor,2])
		EndIf
	Next nCntFor
	//
	//	tabela de importação
	//
	if lImportacao
		// cria as variaveis de m-> filho
		regtomemory(cAlias2,if(nOpc==3,.t.,.f.))
		
		nTopEnch	:= 014
		nBotEnch	:= round((aInfo[4]/5)*2,0)

		nTopGet		:= (nBotEnch + 1)
		nBotGet		:= aInfo[4]// - nTopGet - 50
		//
		//  monta o aHeader
		//
		dbselectarea('SX3')
		dbsetorder(1)
		dbseek(cAlias2)
		
		while !eof() .and. sx3->x3_arquivo == cAlias2
			
			if AllTrim(sx3->x3_campo) $ cCamposGet
				aadd(aCpoGet	,sx3->x3_campo)
			endif
			
			dbskip()
		enddo
		
		aAlterGet	:= aclone(aCpoGet)

		// 	campos de grid de importacão
		dbsetorder(2)
		//
		dbseek('CD5_ITEM')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		IF TYPE('CD5->CD5_PRODUT') # 'U'
			dbseek('CD5_PRODUT')
			aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		ENDIF
		IF TYPE('CD5->CD5_DESCRI') # 'U'
			dbseek('CD5_DESCRI')
			aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		ENDIF
		dbseek('CD5_BSPIS')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_ALPIS')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_VLPIS')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_BSCOF')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_ALCOF')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_VLCOF')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_BCIMP')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_VLRII')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_NADIC')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		dbseek('CD5_SQADIC')
		aadd(aHeader,{trim(x3titulo()),x3_campo,x3_picture,	x3_tamanho,x3_decimal,'AllWaysTrue()',x3_usado,x3_tipo,x3_arquivo, x3_context})
		//
		dbseek('CD5_TPIMP')
		cTexto	:= sx3->x3_cbox
		//aadd(aTpImp,'')
		While !Empty(cTexto)
			nPos	:= at(';',cTexto)
			if nPos # 0
				aadd(aTpImp,SubStr(ALLTRIM(cTEXTO),3,nPos-3))
				cTexto := alltrim(SubStr(cTexto,nPos+1))
				looP
			ELSE
				aadd(aTpImp,SubStr(ALLTRIM(cTEXTO),3,LEN(ALLTRIM(cTEXTO))))
				cTexto := alltrim(SubStr(cTexto,LEN(ALLTRIM(cTEXTO))+1))
			endif
		enddo
		//
		dbseek('CD5_LOCAL')
		cTexto	:= sx3->x3_cbox
		//aadd(aLocal,'')
		While !Empty(cTexto)
			nPos	:= at(';',cTexto)
			if nPos # 0
				aadd(aLocal,SubStr(ALLTRIM(cTEXTO),3,nPos-3))
				cTexto := alltrim(SubStr(cTexto,nPos+1))
				looP
			ELSE
				aadd(aLocal,SubStr(ALLTRIM(cTEXTO),3,LEN(ALLTRIM(cTEXTO))))
				cTexto := alltrim(SubStr(cTexto,LEN(ALLTRIM(cTEXTO))+1))
			endif
		enddo
		//
		dbseek('CD5_INTERM')
		cTexto	:= sx3->x3_cbox
		//aadd(aTpImp,'')
		While !Empty(cTexto)
			nPos	:= at(';',cTexto)
			if nPos # 0
				aadd(aInterm,SubStr(ALLTRIM(cTEXTO),3,nPos-3))
				cTexto := alltrim(SubStr(cTexto,nPos+1))
				looP
			ELSE
				aadd(aInterm,SubStr(ALLTRIM(cTEXTO),3,LEN(ALLTRIM(cTEXTO))))
				cTexto := alltrim(SubStr(cTexto,LEN(ALLTRIM(cTEXTO))+1))
			endif
		enddo
		//
		dbseek('CD5_VTRANS')
		cTexto	:= NOACENTO(cboxvtrans())
		//aadd(aTpImp,'')
		While !Empty(cTexto)
			nPos	:= at(';',cTexto)
			if nPos # 0
				aadd(aVTrans,SubStr(ALLTRIM(cTEXTO),4,nPos-4))
				cTexto := alltrim(SubStr(cTexto,nPos+1))
				looP
			ELSE
				aadd(aVTrans,SubStr(ALLTRIM(cTEXTO),3,LEN(ALLTRIM(cTEXTO))))
				cTexto := alltrim(SubStr(cTexto,LEN(ALLTRIM(cTEXTO))+1))
			endif
		enddo
		//		
		dbselectarea('SD1')
		dbsetorder(1)	// filial + 
		dbseek(xfilial('SD1')+sf1->(f1_doc+f1_serie+f1_fornece+f1_loja))
		nCols		:= 0
		aProduto	:= {}
		
		while !eof() .and. sd1->(d1_filial+d1_doc+d1_serie+d1_fornece+d1_loja) == sf1->(f1_filial+f1_doc+f1_serie+f1_fornece+f1_loja)
			aadd(aCols,array(len(aHeader)+1))
			
			dbselectarea(cAlias2)
			dbsetorder(4)	// filial + documento + serie + fornecedor + loja + item
			if !dbseek(xfilial(cAlias2)+sd1->(d1_doc+d1_serie+d1_fornece+d1_loja+d1_item))
				reclock(cAlias2,.t.)
					(cAlias2)->cd5_filial	:= xfilial(cAlias2)
					(cAlias2)->cd5_doc		:= sd1->d1_doc
					(cAlias2)->cd5_serie	:= sd1->d1_serie
					(cAlias2)->cd5_fornec	:= sd1->d1_fornece
					(cAlias2)->cd5_loja		:= sd1->d1_loja
					(cAlias2)->cd5_codfab	:= sd1->d1_fornece
					(cAlias2)->cd5_lojfab	:= sd1->d1_loja
					(cAlias2)->cd5_item		:= sd1->d1_item
					(cAlias2)->cd5_lojfab	:= sd1->d1_fornece
					(cAlias2)->cd5_lojexp	:= sd1->d1_loja
					(cAlias2)->cd5_nadic	:= '001'
					(cAlias2)->cd5_sqadic	:= strzero(len(aCols),3)
					(cAlias2)->cd5_codexp	:= sd1->d1_fornece
					(cAlias2)->cd5_bspis	:= sd1->d1_basimp6
					(cAlias2)->cd5_alpis	:= sd1->d1_alqimp6
					(cAlias2)->cd5_vlpis	:= sd1->d1_valimp6
					(cAlias2)->cd5_bscof	:= sd1->d1_basimp5
					(cAlias2)->cd5_alcof	:= sd1->d1_alqimp5
					(cAlias2)->cd5_vlcof	:= sd1->d1_valimp5
				msunlock()
			endif
			
			aadd(aProduto,{sd1->d1_cod, sd1->d1_item})
			
			dbselectarea('SD1')
			dbskip()
		enddo
		//
		dbselectarea(cAlias2)
		dbsetorder(4)	// filial + documento + serie + fornecedor + loja + item
		dbseek(xfilial(cAlias2)+sf1->(f1_doc+f1_serie+f1_fornece+f1_loja))
		nCols := 0		
		while !eof() .and. (cAlias2)->(cd5_doc+cd5_serie) == sf1->(f1_doc+f1_serie)
			//aadd(aCols,array(len(aHeader)+1))
			nCols++
			for t:= 1 to len(aHeader)
				if trim(aHeader[t,10]) # 'V'
					aCols[nCols,t]	:= fieldget(fieldpos(aHeader[t,2]))
				else
	 				aCols[nCols,t]	:= criavar(aHeader[t,2])
	 				
	 				IF TYPE('CD5->CD5_DESCRI') # 'U' .AND. TYPE('CD5->CD5_PRODUT') # 'U'
		 				if alltrim(aHeader[t,2]) == 'CD5_DESCRI'
		 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aProduto[nCols,1],'B1_DESC')
		 				elseif alltrim(aHeader[t,2]) == 'CD5_PRODUT'
		 					aCols[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aProduto[nCols,1],'B1_COD')
		 				endif
		 			ENDIF
			    endif
			    aCols[nCols,len(aHeader)+1]	:= .f.
			next
			//
			cNumDI		:= (cAlias2)->CD5_NDI
			dDtDI		:= (cAlias2)->CD5_DTDI
			cLocDes		:= (cAlias2)->CD5_LOCDES
			cUfDes		:= (cAlias2)->CD5_UFDES
			dDtDes		:= (cAlias2)->CD5_DTDES
			cLocal 	 	:= if((cAlias2)->CD5_local == '0',aLocal[1],if(alltrim((cAlias2)->CD5_local)== '','',aLocal[2]))
			cTpImp		:= if((cAlias2)->CD5_tpimp == '0',aTpImp[1],if(alltrim((cAlias2)->CD5_tpImp)== '','',aTpImp[2]))
			cDocImp		:= (cAlias2)->CD5_docimp
			cInterm		:= if(empty((cAlias2)->cd5_interm),'',aInterm[val((cAlias2)->cd5_interm)])
			cVTrans		:= if(empty((cAlias2)->cd5_vtrans),'',aVTrans[val((cAlias2)->cd5_vtrans)])
			//
			aadd(aAlt,recno())
			dbskip()
		enddo

		nMax	:= len(aCols)
		
		nPosItem	:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ITEM"	} )
		nPosBSP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BSPIS"	} )
		nPosAlP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ALPIS"	} )
		nPosVlP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLPIS"	} )
		nPosBCC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BSCOF"	} )
		nPosAlC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ALCOF"	} )
		nPosVlC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLCOF"	} )
		nPosBSI		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BCIMP"	} )
		nPosVlI		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLRII"	} )

	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a tela de exibicao dos dados           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) FROM 09,00 TO 40,100 //"Manutencao de Transportadoras e Veiculos"
		
		oFolder	:= TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,390,210)
		oList 	:= TWBrowse():New( 5, 1, 385, 140,,{aHeaderSF1[1,1],aHeaderSF1[2,1],aHeaderSF1[3,1],aHeaderSF1[4,1],aHeaderSF1[5,1]},{30,90,50,30,50},oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,, ) //"Numero"###"Serie"###"Cliente"###"Loja"###"DT Emissao"
		oList:SetArray(aColsSF1)
		oList:bLine	:= {|| {aColsSF1[oList:nAt][1],aColsSF1[oList:nAt][2],aColsSF1[oList:nAt][3],aColsSF1[oList:nAt][4],aColsSF1[oList:nAt][5]}}
		oList:lAutoEdit	:= .F.
		
		@ 165,005 SAY RetTitle("F1_TRANSP")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
		
		@ 165,050 MSGET M->F1_TRANSP	PICTURE PesqPict("SF1","F1_TRANSP")		F3 CpoRetF3("F1_TRANSP")	SIZE 50,07 PIXEL OF oFolder:aDialogs[1] VALID IIf(Vazio(),(cTransp:="",.T.),.F.) .Or. (ExistCpo("SA4").And.A512Disp(@cTransp))
		
		@ 165,105 MSGET oTransp		VAR cTransp		PICTURE PesqPict("SF1","F1_TRANSP")		WHEN .F. SIZE 150,07 PIXEL OF oFolder:aDialogs[1]
	
		@ 036,005 SAY RetTitle("F1_HORA")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		@ 051,005 SAY RetTitle("F1_VOLUME1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		@ 066,005 SAY RetTitle("F1_ESPECI1")	SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		@ 081,005 SAY RetTitle("F1_PLIQUI")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]	
		@ 095,005 SAY RetTitle("F1_PBRUTO")		SIZE 40,10 PIXEL OF oFolder:aDialogs[2]
		
		@ 036,105 MSGET M->F1_HORA						PICTURE PesqPict("SF1","F1_HORA")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 051,105 MSGET oVolume		VAR M->F1_VOLUME1	PICTURE PesqPict("SF1","F1_VOLUME1")	SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 066,105 MSGET oEspecie	VAR M->F1_ESPECI1	PICTURE PesqPict("SF1","F1_ESPECI1")	SIZE 150,07 PIXEL OF oFolder:aDialogs[2]
		@ 081,105 MSGET oPesoLiq	VAR M->F1_PLIQUI	PICTURE PesqPict("SF1","F1_PLIQUI")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]	
		@ 095,105 MSGET oPesoBru	VAR M->F1_PBRUTO	PICTURE PesqPict("SF1","F1_PBRUTO")		SIZE 150,07 PIXEL OF oFolder:aDialogs[2]		
		
		@ 036,005 SAY RetTitle("F1_MENPAD")		SIZE 40,10 PIXEL OF oFolder:aDialogs[3]
		@ 051,005 SAY RetTitle("F1_MENNOTA")	SIZE 40,10 PIXEL OF oFolder:aDialogs[3]

		@ 036,105 MSGET oMsgPad		VAR M->F1_menpad	PICTURE PesqPict("SF1","F1_MENPAD")	f3 'SM4' SIZE  50,07 PIXEL OF oFolder:aDialogs[3]
		@ 051,105 MSGET oMsgNot		VAR M->F1_mennota	PICTURE PesqPict("SF1","F1_MENNOTA")	SIZE 150,07 PIXEL OF oFolder:aDialogs[3]
		
		IF lImportacao
			@ 036,005 SAY RetTitle("CD5_NDI")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]
			@ 046,005 SAY RetTitle("CD5_DTDI")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]
			@ 056,005 SAY RetTitle("CD5_LOCDES")	SIZE 40,10 PIXEL OF oFolder:aDialogs[4]
			@ 066,005 SAY RetTitle("CD5_UFDES")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]	
			@ 076,005 SAY RetTitle("CD5_DTDES")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]

			@ 086,005 SAY RetTitle("CD5_TPIMP")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]				// Prima Tratamento - 			CD5_TPIMP   C, 1- TIPO DOCUMENTO IMPORTAÇÃO   = 0=DECLARACAO DE IMPORTACAO;1=DECLARACAO SIMPLIFICADA DE IMPORTACAO
			//@ 096,005 SAY RetTitle("CD5_DOCIMP")	SIZE 40,10 PIXEL OF oFolder:aDialogs[4]	
			@ 096,005 SAY RetTitle("CD5_LOCAL")		SIZE 40,10 PIXEL OF oFolder:aDialogs[4]				// Prima Tratamento -				CD5_LOCAL   C, 1-                             = 0=EXECUTADO NO PAIS;1=EXECUTADO NO EXTERIOR, CUJO RESULTADO SE VERIFIQUE NO PAIS
			@ 106,005 SAY RetTitle("CD5_INTERM")	SIZE 40,10 PIXEL OF oFolder:aDialogs[4]				// Prima Tratamento - 			CD5_INTERM  C, 1- FORMA IMPORTAÇAO       					=	1=IMPORTACAO POR CONTA PROPRIA;2=IMPORTACAO POR CONTA E ORDEM;3=IMPORTACAO POR EMCOMENDA

			@ 116,005 SAY RetTitle("CD5_VTRANS")	SIZE 40,10 PIXEL OF oFolder:aDialogs[4]
			@ 036,105 MSGET cNumDI		PICTURE PesqPict("CD5","CD5_NDI")			SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 046,105 MSGET dDtDI		PICTURE PesqPict("CD5","CD5_DTDI")			SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 056,105 MSGET cLocDes		PICTURE PesqPict("CD5","CD5_LOCDES")		SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 066,105 MSGET cUFDes		PICTURE PesqPict("CD5","CD5_UFDES")	f3 '12'	SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 076,105 MSGET dDtDes		PICTURE PesqPict("CD5","CD5_DTDES")			SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 086,105 ComboBox cTpImp   Items aTpImp 								Size 150,07 PIXEL OF oFolder:aDialogs[4]
			//@ 096,105 MSGET cDocImp		PICTURE PesqPict("CD5","CD5_DOCIMP")		SIZE 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 096,105 ComboBox cLocal   Items aLocal 								Size 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 106,105 ComboBox cInterm  Items aInterm 								Size 150,07 PIXEL OF oFolder:aDialogs[4]
			@ 116,105 ComboBox cVTrans  Items aVTrans 								Size 150,07 PIXEL OF oFolder:aDialogs[4]
			       
			oGet	:= MsNewGetDados():New(002,002,193,385,3,cLinOk,cTudoOk,,aAlterGet,nFreeze,nMax,,,,oFolder:aDialogs[5],aHeader,aCols)
			oGet:oBrowse:lhscroll	:= .f.
		endif
	
		//@ 118,005 TO 119,310 PIXEL OF oDlg
		@ 220,300 BUTTON OemToAnsi(STR0008)	SIZE 040,13 ACTION (nOpc:=1,oDlg:End())	OF oDlg PIXEL	//"Confirmar"
		@ 220,345 BUTTON OemToAnsi(STR0007)	SIZE 040,13 ACTION oDlg:End()			OF oDlg PIXEL	//"Cancelar"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpc == 1
		RecLock("SF1",.F.)
			SF1->F1_TRANSP	:= M->F1_TRANSP
			//
			SF1->F1_HORA	:= M->F1_HORA
			SF1->F1_VOLUME1	:= M->F1_VOLUME1
			SF1->F1_ESPECI1	:= M->F1_ESPECI1
			SF1->F1_PLIQUI	:= M->F1_PLIQUI
			SF1->F1_PBRUTO	:= M->F1_PBRUTO
			//
			sf1->f1_mennota	:= m->f1_mennota
			sf1->f1_menpad	:= m->f1_menpad
		MsUnlock()
		
		if lImportacao
			for t:=1 to len(aCols)
			
				dbselectarea('CD5')
		        dbsetorder(4)	// filial + nota + serie + fornecedor + loja + item
		        
		        dbseek(xfilial('CD5')+sf1->(f1_doc + f1_serie + f1_fornece + f1_loja)+oGet:aCols[t,nPosItem])

				reclock(cAlias2,.f.)
					(cAlias2)->CD5_NDI		:= cNumDI
					(cAlias2)->CD5_DTDI		:= dDtDI
					(cAlias2)->CD5_LOCDES	:= cLocDes
					(cAlias2)->CD5_UFDES	:= cUFDes
					(cAlias2)->CD5_DTDES	:= dDtDes
					
					// CD5_LOCAL    -  0=EXECUTADO NO PAIS;1=EXECUTADO NO EXTERIOR, CUJO RESULTADO SE VERIFIQUE NO PAIS
					if upper(alltrim(cLocal)) == 'EXECUTADO NO PAIS'
						(cAlias2)->CD5_local	:= '0'
					ELSE
						(cAlias2)->CD5_local	:= '1'
					ENDIF
					
					// CD5_TPIMP   C, 1- TIPO DOCUMENTO IMPORTAÇÃO   = 0=DECLARACAO DE IMPORTACAO;1=DECLARACAO SIMPLIFICADA DE IMPORTACAO
					if upper(alltrim(cTpImp)) $ "   DECLARACAO DE IMPORTACAO   "        //    PRIMA ORIGINAL if upper(alltrim(cTpImp)) == 'DECLARACAO DE IMPORTACAO'
						(cAlias2)->CD5_tpimp	:= '0'
					else
						(cAlias2)->CD5_tpimp	:= '1'
					endif
					
					// 1=IMPORTACAO POR CONTA PROPRIA;2=IMPORTACAO POR CONTA E ORDEM;3=IMPORTACAO POR EMCOMENDA
					do case
						case upper(alltrim(cInterm)) == 'IMPORTACAO POR CONTA PROPRIA'
							(cAlias2)->CD5_interm	:= '1'
						CASE upper(alltrim(cInterm)) == 'IMPORTACAO POR CONTA E ORDEM'
							(cAlias2)->CD5_interm	:= '2'
						CASE upper(alltrim(cInterm)) == 'IMPORTACAO POR EMCOMENDA'
							(cAlias2)->CD5_interm	:= '3'
					endcase
					
					// 1=Maritima;2=Fluvial;3=Lacustre;4=Aerea;5=Postal;6=Ferroviaria;7=Rodoviaria;8=Conduto;9=Meios proprios;10=Entrada/Saida ficta
					do case
						case upper(alltrim(cVTrans)) == 'MARITIMA'
							(cAlias2)->CD5_VTRANS	:= '1'
						CASE upper(alltrim(cVTrans)) == 'FLUVIAL'
							(cAlias2)->CD5_VTRANS	:= '2'
						CASE upper(alltrim(cVTrans)) == 'LACUSTRE'
							(cAlias2)->CD5_VTRANS	:= '3'
						CASE upper(alltrim(cVTrans)) == 'AEREA'
							(cAlias2)->CD5_VTRANS	:= '4'
						CASE upper(alltrim(cVTrans)) == 'POSTAL'
							(cAlias2)->CD5_VTRANS	:= '5'
						CASE upper(alltrim(cVTrans)) == 'FERROVIARIA'
							(cAlias2)->CD5_VTRANS	:= '6'
						CASE upper(alltrim(cVTrans)) == 'RODOVIARIA'
							(cAlias2)->CD5_VTRANS	:= '7'
						CASE upper(alltrim(cVTrans)) == 'CONDUTO'
							(cAlias2)->CD5_VTRANS	:= '8'
						CASE upper(alltrim(cVTrans)) == 'MEIOS PROPRIOS'
							(cAlias2)->CD5_VTRANS	:= '9'
						CASE upper(alltrim(cVTrans)) == 'ENTRADA/SAIDA FICTA'
							(cAlias2)->CD5_VTRANS	:= '10'
						CASE upper(alltrim(cVTrans)) == 'COURIER'
							(cAlias2)->CD5_VTRANS	:= '11'
						CASE upper(alltrim(cVTrans)) == 'HANDCARRY'
							(cAlias2)->CD5_VTRANS	:= '12'
					endcase					
					
					//(cAlias2)->CD5_docimp	:= cDocImp
					(cAlias2)->CD5_docimp	:= cNumDI
					
					(cAlias2)->cd5_espec	:= sf1->f1_especie
					(cAlias2)->cd5_fornec	:= sf1->f1_fornece
					(cAlias2)->cd5_loja		:= sf1->f1_loja
					(cAlias2)->cd5_codfab	:= sf1->f1_fornece
					(cAlias2)->cd5_lojfab	:= sf1->f1_loja
				
					(cAlias2)->CD5_BSPIS	:= oGet:aCols[t,nPosBSP]
					(cAlias2)->CD5_ALPIS	:= oGet:aCols[t,nPosAlP]
					(cAlias2)->CD5_VLPIS	:= oGet:aCols[t,nPosVlP]
					(cAlias2)->CD5_BSCOF	:= oGet:aCols[t,nPosBCC]
					(cAlias2)->CD5_ALCOF	:= oGet:aCols[t,nPosAlC]
					(cAlias2)->CD5_VLCOF	:= oGet:aCols[t,nPosVlC]
					(cAlias2)->CD5_BCIMP	:= oGet:aCols[t,nPosBSI]
					(cAlias2)->CD5_VLRII	:= oGet:aCols[t,nPosVlI]
				msunlock()

				dbselectarea('SD1')
				dbsetorder(1)	// filial + documento + serie + fornecedor + loja + item
				if dbseek(xfilial('SD1')+sf1->(f1_doc + f1_serie + f1_fornece + f1_loja)+aCols[t,nPosItem])
					reclock('SD1',.f.)
						sd1->d1_basimp6		:= (cAlias2)->cd5_bspis
						sd1->d1_alqimp6		:= (cAlias2)->cd5_alpis
						sd1->d1_valimp6		:= (cAlias2)->cd5_vlpis
						sd1->d1_basimp5		:= (cAlias2)->cd5_bscof
						sd1->d1_alqimp5		:= (cAlias2)->cd5_alcof
						sd1->d1_valimp5		:= (cAlias2)->cd5_vlcof
					msunlock()
				endif

	        next
	        
		endif	
	Endif
	
Endif

RestArea(aArea)

Return Nil

/*/                
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³A512Disp  ³ Autor ³ Roberto Zaniboni      ³ Data ³ 14.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Display do Campo                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A512Disp(cCampo)

Local aArea	:= GetArea()
Local cCpo	:= ReadVar()

IF MV_PAR01 == 1
	Do Case
		Case cCpo == "M->F2_TRANSP"
			cCampo := Posicione("SA4",1,xFilial("SA4")+M->F2_TRANSP,"A4_NOME")
			oTransp:Refresh()
		Case cCpo == "M->F2_VEICUL1"
			cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL1,"DA3_DESC")
			oVeicul1:Refresh()	
		Case cCpo == "M->F2_VEICUL2"
			cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL2,"DA3_DESC")
			oVeicul2:Refresh()	
		Otherwise
			cCampo	:= Posicione("DA3",1,xFilial("DA3")+M->F2_VEICUL3,"DA3_DESC")
			oVeicul3:Refresh()	
	EndCase
ELSE

	cCampo := Posicione("SA4",1,xFilial("SA4")+M->F1_TRANSP,"A4_NOME")
	oTransp:Refresh()

ENDIF
RestArea(aArea)

Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSx1    ³ Autor ³ Roberto Zaniboni     	³ Data ³ 13/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica/cria SX1 a partir de matriz para verificacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                    	  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ			:= 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ P512TudO º Autor ³ Roberto Zaniboni          ³ 05/03/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro solicitacao de transferencia de produto por       º±±
±±º          ³ armazem.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function P512TudO()
local lRet		:= .t.
local nDel		:= 0
local nCont		:= 0

for t := 1 to len(aCols)
	if aCols[t,len(aheader)+1]
		nDel++
	endif
next

if nDel == len(aCols)
	msginfo('Para excluir todos os itens, utilize a opcao EXCLUIR !',cCadastro)
	lRet	:= .f.
endif

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ P512Lino º Autor ³ Roberto Zaniboni          ³ 05/03/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro solicitacao de transferencia de produto por       º±±
±±º          ³ armazem.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user function P512Lino()
local lRet			:= .t.

local nPosItem		:= 0
local nPosBSP		:= 0
local nPosAlP		:= 0
local nPosVlP		:= 0
local nPosBCC		:= 0
local nPosAlC		:= 0
local nPosVlC		:= 0
local nPosBSI		:= 0
local nPosVlI		:= 0

if lImportacao
	/*
	nPosItem	:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ITEM"	} )
	nPosBSP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BSPIS"	} )
	nPosAlP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ALPIS"	} )
	nPosVlP		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLPIS"	} )
	nPosBCC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BSCOF"	} )
	nPosAlC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_ALCOF"	} )
	nPosVlC		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLCOF"	} )
	nPosBSI		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_BCIMP"	} )
	nPosVlI		:= Ascan( aHeader, { |x| Alltrim(x[2]) == "CD5_VLRII"	} )
	*/
endif

return lRet

static FUNCTION NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕ"
Local cCecid := "çÇ"
Local cMaior := "&lt;"
Local cMenor := "&gt;"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0          
			cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next

If cMaior$ cString 
	cString := strTran( cString, cMaior, "" ) 
EndIf
If cMenor$ cString 
	cString := strTran( cString, cMenor, "" )
EndIf

cString := StrTran( cString, CRLF, " " )

For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If (Asc(cChar) < 32 .Or. Asc(cChar) > 123) .and. !cChar $ '|' 
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX
Return cString