#INCLUDE 'PROTHEUS.CH'  
#INCLUDE 'WMSR390.CH'
#DEFINE MARCA		 1

// Vetor aMapLbx
#DEFINE	LXMAPSEP	 2
#DEFINE	LXTIPO	 3
#DEFINE	LXQTDEIT	 4
#DEFINE	LXARMZ	 5
#DEFINE	LXENDER	 6
#DEFINE	LXPRDTS	 7
// Vetor aMapa
#DEFINE	MPPRODUTO 2
#DEFINE	MPDESPRO	 3
#DEFINE	MPCODBAR	 4
#DEFINE	MPQUANT	 5
#DEFINE	MPUM		 6
#DEFINE	MPARMZ	 7
#DEFINE	MPENDER	 8
#DEFINE	MPMAPSEP	 9
#DEFINE	MPREGSDB	 10
#DEFINE	MPPRIORI	 11
#DEFINE	MPMAPCON	 12
#DEFINE	MPCAIXA	 13
//----------------------------------------------------------
/*/{Protheus.doc} WMSR390
Geração e impressão do mapa de separação consolidado                               

@author  Alex Egydio
@since   23/10/06 
/*/
//----------------------------------------------------------
Function WMSR390()
Local oReport
Local lRet        := .T.
Local aMapa       := {}
Local aMapLbx     := {}
Local cDscEnd     := ''
Local cDscEnd1    := ''
Private cCadastro := STR0001 // Mapa de Separação Consolidado
Private lUsaRegra := .F.
	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSR391()
	EndIf
	AjustaSX1()
	// Verifica os parâmetros selecionados via Pergunte
	If Pergunte('WMR390',.T.)
		MsgRun(STR0002,,{|| lRet:=WmsR390Ini(aMapLbx,aMapa,@cDscEnd,@cDscEnd1) })
		If	mv_par01==1 .And. lRet
			lRet := WmsR390Sel(aMapLbx,aMapa,cDscEnd)
		EndIf
		If lRet
			// Interface de impressão
			oReport:= ReportDef(aMapa,cDscEnd1)
			oReport:PrintDialog()
		EndIf
	EndIf
Return Nil
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef(aMapa,cDscEnd1)
Local oReport 
Local oSection1
Local cAliasNew := GetNextAlias()
Local cTitle    := OemToAnsi(STR0001) // Mapa de Separação Consolidado
	// Criacao do componente de impressão
	oReport := TReport():New("WMSR390",cTitle,Nil,{|oReport|ReportPrint(oReport,cAliasNew,aMapa,cDscEnd1)},STR0001)	
	// Criação da seção utilizada pelo relatório
	oSection1:= TRSection():New(oReport,STR0004,{"SDB"},/*aOrdem*/,,,,,.T.)
	TRCell():New(oSection1,"DB_PRODUTO", "SDB")
	TRCell():New(oSection1,"B1_DESC"   , "SB1")
	TRCell():New(oSection1,"B1_CODBAR" , "SB1")
	TRCell():New(oSection1,"DB_QUANT"  , "SDB","Qtde")
	TRCell():New(oSection1,"B1_UM"     , "SB1","UM")
	TRCell():New(oSection1,"DB_LOCAL"  , "SDB","ARM")
	TRCell():New(oSection1,"DB_LOCALIZ", "SDB")
	TRCell():New(oSection1,"DB_MAPSEP" , "SDB")
	TRCell():New(oSection1,"B1_SEGUM"  , "SB1","CX",/*Picture*/,5)

Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport,cAliasNew,aMapa,cDscEnd1)
Local oSection1 := oReport:Section(1)
Local aInfCxa	:= {}
Local aMapAux	:= {}
Local cMapa		:= ''
Local lGeraMp	:= .T.
Local nCntFor	:= 0
Local n1Cnt		:= 0
Local nSeek		:= 0
	//--------------------------------------------------------------------------
	// Variaveis utilizadas como parametro
	//--------------------------------------------------------------------------
	// mv_par01 //  Mapa                ?  Gera e Imprime / Imprime / Automatico
	// mv_par02 //  Carga               ?
	// mv_par04 //  Tipo Consolidacao   ?	O.S.WMS  /  O.S.WMS Exp/Emb  /  Ambos
	// mv_par05 //  Qtde de Itens       ?
	// mv_par06 //  Mapa            De  ?
	// mv_par07 //                  Ate ?
	// mv_par08 //  Qtde de Mapas       ?
	// mv_par09 //  Alterar             ? Sim/Nao
	//--------------------------------------------------------------------------
	// Determina a ordem do mapa consolidado
	If	lUsaRegra
		// Mantem a ordem definida pela regra de convocacao
		aSort( aMapa,,,{|x,y| x[ MPPRIORI ] < y[ MPPRIORI ] })
	Else
		// Ordena por endereco
		aSort( aMapa,,,{|x,y| x[ MPENDER ] < y[ MPENDER ] })
	EndIf
	
	mv_par08 := Iif(mv_par08<=0,1,mv_par08)
	
	oReport:SetMeter(SDB->(RecCount()))
	dbSelectArea('SDB')
	oSection1:Init()
	For nCntFor := 1 To Len(aMapa)
		oReport:IncMeter()
		If	oReport:Cancel()
			Exit
		EndIf
		If	aMapa[nCntFor,MARCA]
			If	mv_par01==1 .Or. mv_par01==3
				// Geracao automatica
				If	mv_par01==3 .And. !Empty(aMapAux)
					If	AScan(aMapAux,aMapa[nCntFor,MPMAPSEP])==0
						AAdd(aMapAux,aMapa[nCntFor,MPMAPSEP])
					EndIf
					// a quantidade de mapas de separacao listados no mapa consolidado sera limitada ao parametro mv_par08
					lGeraMp := (Len(aMapAux) > mv_par08)
				EndIf
	
				If	lGeraMp
					If	mv_par01==3
						aMapAux := {}
						AAdd(aMapAux,aMapa[nCntFor,MPMAPSEP])
					EndIf
					aInfCxa := {}
					WmsR390Cxa(aMapa,aInfCxa)
					cMapa := GetMV('MV_WMSMPSP')
					cMapa := Soma1(cMapa)
					PUTMV("MV_WMSMPSP",cMapa)
					// Geracao manual
					If	mv_par01==1
						lGeraMp:=.F.
					EndIf
				EndIf
			Else
				// Posiciona o SDB
				SDB->(MsGoTo(aMapa[nCntFor,MPREGSDB,1]))
				cMapa := SDB->DB_MAPCON
				If	AScan(aMapAux,cMapa)==0
					lGeraMp := .T.
					AAdd(aMapAux,cMapa)
					aInfCxa := {}
					WmsR390Cxa(aMapa,aInfCxa,cMapa)
				EndIf
			EndIf
			nSeek:=ASCan(aInfCxa,{|x|x[1]==aMapa[nCntFor,MPMAPSEP]})
			oReport:SetTitle(STR0001+'  Nr.: '+cMapa+Iif(WmsCarga(mv_par02),'      '+STR0005+mv_par02,'      '+STR0006+mv_par03)+'      '+STR0007) // Mapa de Separação Consolidado  Nr.: XXXXXX       Carga: XXXXXX/Pedido: XXXXXX       End. Serviço: __________
			oSection1:Cell("DB_LOCALIZ"):SetTitle(PadR(cDscEnd1,37))
			oSection1:Cell("DB_PRODUTO"):SetValue(aMapa[nCntFor,MPPRODUTO])
			oSection1:Cell("B1_DESC"):SetValue(aMapa[nCntFor,MPDESPRO])
			oSection1:Cell("B1_CODBAR"):SetValue(aMapa[nCntFor,MPCODBAR])
			oSection1:Cell("DB_QUANT"):SetValue(aMapa[nCntFor,MPQUANT])
			oSection1:Cell("B1_UM"):SetValue(aMapa[nCntFor,MPUM])
			oSection1:Cell("DB_LOCAL"):SetValue(aMapa[nCntFor,MPARMZ])
			oSection1:Cell("DB_LOCALIZ"):SetValue(aMapa[nCntFor,MPENDER])
			oSection1:Cell("DB_MAPSEP"):SetValue(aMapa[nCntFor,MPMAPSEP])
			oSection1:Cell("B1_SEGUM"):SetValue(Iif(nSeek>0,aInfCxa[nSeek,2],''))
			If (mv_par01!=2 .And. lGeraMp)
				oReport:EndPage()
			EndIf
			oSection1:PrintLine()
			If	mv_par01==1 .Or. mv_par01==3
				For n1Cnt := 1 To Len(aMapa[nCntFor,MPREGSDB])
					SDB->(MsGoTo(aMapa[nCntFor,MPREGSDB,n1Cnt]))
					RecLock('SDB',.F.)
					SDB->DB_MAPCON := cMapa
					MsUnLock()
				Next
			EndIf
			aMapa[nCntFor,MARCA]:=.F.
		EndIf
	Next
	oSection1:Finish()
Return NIL
//----------------------------------------------------------
// WmsR390Ini
// Preeche vetores para geração e impressão do mapa consolidado                     
// aMapLbx     Vetor utilizado no listbox de seleção de mapas  
// aMapa       Vetor utilizado na impressão do mapa consolidado
// cDscEnd     Descrição do endereço utilizado no listbox             
// cDscEnd1    Descrição do endereço utilizado na impressão do mapa   
//----------------------------------------------------------
Static Function WmsR390Ini(aMapLbx,aMapa,cDscEnd,cDscEnd1)
Local aAreaSDB	:= SDB->(GetArea())
Local aMapAux	:= {}
Local cAliasNew:= GetNextAlias()
Local cQuery	:= ''
Local cSemCarga:= Space(Len(DCF->DCF_CARGA))
Local cSemMpSep:= Space(Len(SDB->DB_MAPSEP))
Local cSemMpCon:= Space(Len(SDB->DB_MAPCON))
Local cStatAExe:= SuperGetMV('MV_RFSTAEX', .F., '4') // DB_STATUS indincando Atividade A Executar
Local cTipo		:= ''
Local nSeek		:= 0
Local nCntFor	:= 0
Local n1Cnt		:= 0
Local nRegSDB	:= 0
Local aAtiv    := {}
	cQuery := "SELECT SDB.DB_CARGA, SDB.DB_DOC, SDB.DB_PRODUTO, SDB.DB_MAPSEP, SDB.DB_MAPCON,"
	cQuery +=       " SDB.DB_SERVIC, SDB.DB_LOCAL, SDB.DB_LOCALIZ, SDB.DB_QUANT, SDB.DB_QTSEGUM,"
	cQuery +=       " SDB.DB_CLIFOR, SDB.DB_LOJA, SDB.DB_PRIORI, SDB.DB_TIPO, SDB.DB_IDMOVTO, SDB.R_E_C_N_O_ RECSDB"
	cQuery +=  " FROM "+RetSqlName('SDB')+" SDB, "+RetSqlName('DC5')+" DC5"
	cQuery += " WHERE SDB.DB_FILIAL  = '"+xFilial('SDB')+"'"
	cQuery +=   " AND DC5.DC5_FILIAL = '"+xFilial('DC5')+"'" 
	If WmsCarga(mv_par02)
		cQuery +=   " AND SDB.DB_CARGA   = '"+mv_par02+"'"
	Else
		cQuery +=   " AND SDB.DB_DOC     = '"+mv_par03+"'"
	EndIf
	If	mv_par01 == 1 .Or. mv_par01 == 3
		cQuery += " AND SDB.DB_STATUS = '"+cStatAExe+"'"
		If	mv_par09 == 1
			cQuery += " AND SDB.DB_MAPCON BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
		Else
			cQuery += " AND SDB.DB_MAPCON = ' '"
		EndIf
	ElseIf	mv_par01 == 2
		cQuery += " AND SDB.DB_MAPCON <> ' '"
		cQuery += " AND SDB.DB_MAPCON BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
	EndIf
	If mv_par04 == 1
		cQuery := " AND DB_TIPO = 'E'"
	ElseIf mv_par04 == 2
		cQuery := " AND DB_TIPO = 'B'"
	EndIf
	cQuery +=   " AND SDB.DB_SERVIC  = DC5.DC5_SERVIC"
	cQuery +=   " AND SDB.DB_ESTORNO = ' '"
	cQuery +=   " AND SDB.DB_ATUEST  = 'N'"
	cQuery +=   " AND SDB.DB_TM      > '500'"
	cQuery +=   " AND SDB.DB_MAPSEP <> ' '"
	cQuery +=   " AND DC5.DC5_TIPO  <> '3'"
	cQuery +=   " AND DC5.D_E_L_E_T_ = ' '"
	cQuery +=   " AND SDB.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY SDB.DB_FILIAL,SDB.DB_CARGA,SDB.DB_SEQCAR,SDB.DB_CLIFOR,SDB.DB_LOJA,SDB.DB_DOC,SDB.DB_SERIE,SDB.DB_ENDDES,SDB.DB_UNITIZ,SDB.DB_LOCALIZ"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	
	If (cAliasNew)->(Eof())
	   WMSMessage(STR0003) // Não foi possível encontrar nenhum mapa de separação com base nos parâmetros selecionados!
	   (cAliasNew)->(DbCloseArea())
	   Return .F.
	EndIf
	
	lUsaRegra := !(cAliasNew)->DB_PRIORI $ 'XXúZZ'
	
	// Considera mapas de separacao com itens( entenda itens como produtos ) ate a quantidade determinada no parametro mv_par05
	While (cAliasNew)->(!Eof())
		cTipo := Iif((cAliasNew)->DB_TIPO == 'B',STR0008,STR0009) // Fracionado // Embalado
		nRegSDB := (cAliasNew)->RECSDB
		nSeek := AScan(aMapLbx,{|x|x[LXMAPSEP]==(cAliasNew)->DB_MAPSEP})
		If	nSeek == 0
			AAdd(aMapLbx,{.T.,(cAliasNew)->DB_MAPSEP,cTipo,0,(cAliasNew)->DB_LOCAL,'',{}})
			nSeek := Len(aMapLbx)
		EndIf
		If	aMapLbx[nSeek,MARCA]
			If	AScan(aMapLbx[nSeek,LXPRDTS],(cAliasNew)->DB_PRODUTO)==0
				AAdd(aMapLbx[nSeek,LXPRDTS],(cAliasNew)->DB_PRODUTO)
				aMapLbx[nSeek,LXQTDEIT]:=Len(aMapLbx[nSeek,LXPRDTS])
			EndIf
			
			If	mv_par01==1 .And. aMapLbx[nSeek,LXQTDEIT] > mv_par05
				aMapLbx[nSeek,MARCA]:=.F.
				aMapAux := AClone(aMapa)
				aMapa := {}
				For nCntFor := 1 To Len(aMapAux)
					If	aMapAux[nCntFor,MPMAPSEP] != aMapLbx[nSeek,LXMAPSEP]
						AAdd(aMapa,AClone(aMapAux[nCntFor]))
					EndIf
				Next
			Else
				WmsR390DC7('1',aMapLbx,,(cAliasNew)->DB_LOCAL,(cAliasNew)->DB_LOCALIZ,nSeek,@cDscEnd)
				SB1->(DbSetOrder(1))
				SB1->(MsSeek(xFilial('SB1')+(cAliasNew)->DB_PRODUTO))
	
				nSeek := AScan(aAtiv,{|x| x == (cAliasNew)->DB_IDMOVTO}) // Controle para não imprimir duas atividades de um mesmo movimento
				
				If	nSeek <= 0
					AAdd(aAtiv, (cAliasNew)->DB_IDMOVTO)
					AAdd(aMapa,{ mv_par01==2,            ;	// 01 Marca/Desmarca
									 (cAliasNew)->DB_PRODUTO,;	// 02 Produto
									 SB1->B1_DESC,           ;	// 03 Descr.Produto
									 SB1->B1_CODBAR,         ;	// 04 Codigo de Barras
									 (cAliasNew)->DB_QUANT,  ;	// 05 Quantidade
									 SB1->B1_UM,             ;	// 06 Unidade de Medida do Produto
									 (cAliasNew)->DB_LOCAL,  ;	// 07 Armazem
									 (cAliasNew)->DB_LOCALIZ,;	// 08 Endereco
									 (cAliasNew)->DB_MAPSEP, ;	// 09 Mapa de Separacao
									 {nRegSDB},              ;	// 10 Nr. do registro do SDB
									 (cAliasNew)->DB_PRIORI, ;	// 11 Prioridade
									 (cAliasNew)->DB_MAPCON, ;	// 12 Mapa Consolidado
									 ''})								// 13 Numero da caixa (somente informativo)
				Else
					// Quando tem mais de uma atividade "movto horizontal e movto vertical" guardo o registro do SDB pois 
					// preciso gravar o numero do mapa nos dois registros.
					AAdd(aMapa[nSeek,MPREGSDB],nRegSDB)
				EndIf
				WmsR390DC7('2',,aMapa,(cAliasNew)->DB_LOCAL,(cAliasNew)->DB_LOCALIZ,Len(aMapa),,@cDscEnd1)
			EndIf
		EndIf
		(cAliasNew)->(DbSkip())
	EndDo
	// Este for ira preencher o aMapLbx desprezando os itens igual a .F.
	aMapAux := AClone(aMapLbx)
	aMapLbx := {}
	For nCntFor := 1 To Len(aMapAux)
		If	aMapAux[nCntFor,MARCA]
			// Geracao automatica 
			If	mv_par01==3
				// 1) considera somente qtde item maior que mv_par05
				If aMapAux[nCntFor,LXQTDEIT] <= mv_par05
					AAdd(aMapLbx,AClone(aMapAux[nCntFor]))
					// Geracao automatica nao apresenta listbox para marcar itens, entao marco o vetor amapa utilizado na impressao
					For n1Cnt := 1 To Len(aMapa)
						If	aMapa[n1Cnt,MPMAPSEP]==aMapLbx[Len(aMapLbx),LXMAPSEP]
							aMapa[n1Cnt,MARCA]:=.T.
						EndIf
					Next
				EndIf
			Else
				AAdd(aMapLbx,AClone(aMapAux[nCntFor]))
				aMapLbx[Len(aMapLbx),MARCA]:=(mv_par01==2)
			EndIf
		EndIf
	Next	
	// Ordena por quantidade de item
	ASort( aMapLbx,,,{|x,y| x[ LXQTDEIT ] < y[ LXQTDEIT ] })	
	(cAliasNew)->(DbCloseArea())	
	RestArea(aAreaSDB)
Return(!Empty(aMapLbx))
//----------------------------------------------------------
// WmsR390DC7
// Formata o código do endereço conforme a configuração do código
// do endereço (tabela DC7)                                           
// cAcao       1 - Formata endereço conforme DC7 p/ listbox  
//             2 - Formata endereço conforme DC7 p/ impressão
// aMapLbx     Vetor utilizado no listbox
// aMapa       Vetor utilizado na impressão 
// cArmazem    Armazém
// cEndereco   Endereço
// nSeek       Item do aMapLbx ou aMapa
// cDscEnd     Descrição do endereço utilizado no listbox 
// cDscEnd1    Descrição do endereço utilizado na impressão
//----------------------------------------------------------
Static Function WmsR390DC7(cAcao,aMapLbx,aMapa,cArmazem,cEndereco,nSeek,cDscEnd,cDscEnd1)
Local cSeekDC7 := ''
Local cEndAux	:= ''
Local nPosic	:= 1
Local lDscEnd1	:= Empty(cDscEnd1)
	SBE->(DbSetOrder(1))
	If SBE->(MsSeek(xFilial('SBE')+cArmazem+cEndereco)) .And. !Empty(SBE->BE_CODCFG)
		DC7->(DbSetOrder(1))
		If	DC7->(MsSeek(cSeekDC7:=xFilial('DC7')+SBE->BE_CODCFG))
			While DC7->(!Eof() .And. DC7->DC7_FILIAL+DC7->DC7_CODCFG==cSeekDC7)
				If	cAcao=='1'
					If	Empty(cDscEnd)
						cDscEnd:=AllTrim(DC7->DC7_DESEND)
					EndIf
					cEndAux := AllTrim(Substr(cEndereco,1,DC7->DC7_POSIC))
					If	!(cEndAux$aMapLbx[nSeek,LXENDER])
						aMapLbx[nSeek,LXENDER]+=Iif(Empty(aMapLbx[nSeek,LXENDER]),cEndAux,"."+cEndAux)
					EndIf
					Exit			
				ElseIf cAcao=='2'	
					If	lDscEnd1
						cDscEnd1+= AllTrim(DC7->DC7_DESEND)+'.'
					EndIf
					cEndAux += AllTrim(Substr(cEndereco,nPosic,DC7->DC7_POSIC))+'.'
					nPosic  += DC7->DC7_POSIC
				EndIf
				DC7->(DbSkip())
			EndDo
			If	cAcao=='2'
				If	lDscEnd1
					cDscEnd1 := Left(cDscEnd1,Len(cDscEnd1)-1)
				EndIf
				aMapa[nSeek,MPENDER] := Left(cEndAux,Len(cEndAux)-1)
			EndIf
		EndIf
	EndIf
Return Nil
//----------------------------------------------------------
// WmsR390Sel
// Tela para seleção dos mapas de separação para consolidação                   
// 
// aMapLbx     Vetor utilizado no listbox de seleção de mapas
// aMapa       Vetor utilizado na impressão do mapa consolidado
// cDscEnd     Título da célula de descrição de endereço formatado 
//             conforme o código de configuração de endereço
//----------------------------------------------------------
Static Function WmsR390Sel(aMapLbx,aMapa,cDscEnd)
// Controle de dimensoes de objetos
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
// MsDialog
Local aButtons	:= {}
Local nOpca		:= 0
Local oDlgEsp
// ListBox
Local aHdMapa	:= {}
Local cLbx		:= ''
Local oLbx
Local oNoMarked:= LoadBitmap(GetResources(),'LBNO')
Local oMarked	:= LoadBitmap(GetResources(),'LBOK')
// Checkbox
Local oAllMark
Local lAllMark
	AAdd(aHdMapa,' ')
	AAdd(aHdMapa,Posicione('SX3',2,'DB_MAPSEP'	,'X3Titulo()'))
	AAdd(aHdMapa,PadR('Tipo',20))
	AAdd(aHdMapa,'Qtde Itens')
	AAdd(aHdMapa,Posicione('SX3',2,'DB_LOCAL'		,'X3Titulo()'))
	AAdd(aHdMapa,cDscEnd)
	
	// Calcula as dimensoes dos objetos
	aSize  := MsAdvSize( .T. )
		
	AAdd( aObjects, { 100,100,.T.,.T. } )
	
	aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
	aPosObj:= MsObjSize( aInfo, aObjects, .T. )
	
	DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	@ aPosObj[1,1]+12, aPosObj[1,2] LISTBOX oLbx VAR cLbx FIELDS HEADER ;
												aHdMapa[MARCA]		,;
												aHdMapa[LXMAPSEP]		,;
												aHdMapa[LXTIPO]		,;
												aHdMapa[LXQTDEIT]		,;
												aHdMapa[LXARMZ]		,;
												aHdMapa[LXENDER]		 ;
												SIZE	aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1]-20 OF oDlgEsp PIXEL ON DBLCLICK (WmsR390Mrk('1',oLbx,aMapLbx,aMapa))
	oLbx:SetArray(aMapLbx)
	oLbx:bLine	:= { || {	Iif(aMapLbx[oLbx:nAT,MARCA],oMarked,oNoMarked)	,;
									aMapLbx[oLbx:nAT, LXMAPSEP]	,;
									aMapLbx[oLbx:nAT, LXTIPO  ]	,;
									Transform(aMapLbx[oLbx:nAT, LXQTDEIT], PesqPictQt('DB_QUANT') )	,;
									aMapLbx[oLbx:nAT, LXARMZ  ]	,;
									aMapLbx[oLbx:nAT, LXENDER]	} }
	// Marca/desmarca documentos
	@ aPosObj[1,1]+3, aPosObj[1,2]+1 CHECKBOX oAllMark VAR lAllMark PROMPT STR0010 SIZE 68, 09;
	ON CLICK( WmsR390Mrk('2',oLbx,aMapLbx,aMapa,lAllMark) ) OF oDlgEsp PIXEL
	
	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| nOpca:= 1,oDlgEsp:End() },{||oDlgEsp:End()},, aButtons )
Return(nOpca==1)
//----------------------------------------------------------
// WmsR390Mrk
// Marca/Desmarca os vetores aMapLbx e aMapa                          
// 
// cAcao       1 - Marca/Desmarca um único item do grid, 
//             2 - Marca/Desmarca todos os itens do grid
// oLbx        Objeto listbox de selecao dos mapas              
// aMapLbx     Vetor utilizado pelo listbox de selecao dos mapas
// aMapa       Vetor utilizado na impressao do mapa consolidado 
// lAllMark    Variável que indica se marca ou desmarca todos (utilizada pela ação 2)
//----------------------------------------------------------
Static Function WmsR390Mrk(cAcao,oLbx,aMapLbx,aMapa,lAllMark)
Local n1Cnt := 0	
	If	cAcao=='1'
		aMapLbx[ oLbx:nAT, MARCA ]:=!aMapLbx[ oLbx:nAT, MARCA ]
		For n1Cnt := 1 To Len(aMapa)
			If	aMapa[n1Cnt,MPMAPSEP]==aMapLbx[oLbx:nAT,LXMAPSEP]
				aMapa[n1Cnt,MARCA]:=!aMapa[n1Cnt,MARCA]
				EndIf
		Next
	Else
		For n1Cnt := 1 To Len(aMapLbx)
			aMapLbx[ n1Cnt, MARCA ]:=lAllMark
		Next
		For n1Cnt := 1 To Len(aMapa)
			aMapa[ n1Cnt, MARCA ]:=lAllMark
		Next
	EndIf
	oLbx:Refresh()
Return Nil
//----------------------------------------------------------
// WmsR390Cxa
// Efetua controle de numeracao de caixas (Somente informativo)                              
//----------------------------------------------------------
Static Function WmsR390Cxa(aMapa,aInfCxa,cMapa)
Local nCntFor	:= 0
Default cMapa	:= ''
	For nCntFor := 1 To Len(aMapa)
		If	aMapa[nCntFor,MARCA] .And. !Empty(cMapa)
			// Posiciona o SDB
			SDB->(MsGoTo(aMapa[nCntFor,MPREGSDB,1]))
		EndIf
		If	aMapa[nCntFor,MARCA] .And. Iif(Empty(cMapa),.T.,SDB->DB_MAPCON==cMapa)
			If	ASCan(aInfCxa,{|x|x[1]==aMapa[nCntFor,MPMAPSEP]})==0
				AAdd(aInfCxa,{aMapa[nCntFor,MPMAPSEP],''})
				// Quando a consolidacao for automatica a quantidade de mapas de separacao listados no mapa consolidado
				// sera limitada ao parametro mv_par07.
				If	mv_par01==3 .And. (Len(aInfCxa)==mv_par07)
					Exit
				EndIf
			EndIf
		EndIf
	Next
	// Compoe a informacao referente a caixas
	// Menor numero de mapa de separacao eh igual a menor numero de caixa. (Somente informativo para o separador)
	ASort(aInfCxa,,,{|x,y|x[1] < y[1]})
	For nCntFor := 1 To Len(aInfCxa)
		aInfCxa[nCntFor,2]:='CX:'+StrZero(nCntFor,2)
	Next
Return NIL
//-----------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------
Static Function AjustaSX1()
Local cPerg    := 'WMR390'
Local cKey     := ''
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
	cPerg := PadR(cPerg,Len(SX1->X1_GRUPO),'')
	
	SX1->(DbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	If !SX1->(MsSeek(cPerg+'09'))
		If SX1->(MsSeek(cPerg))
			// Se não possuir as nove perguntas, porém possuir pelo menos uma deste grupo cadastrada, 
			// deleta todos os registros para incluir os novos
			While SX1->(!Eof()) .And. SX1->X1_GRUPO == cPerg
				RecLock('SX1')
				SX1->(DbDelete())
				SX1->(MsUnlock())
				SX1->(DbSkip())
			EndDo
		EndIf
		
		PutSx1(cPerg,'01','Mapa                   ?','¿Mapa                  ?','Map                   ?','mv_ch1','N', 1, 0, 0,'C','',''   ,'','','mv_par01','Gera e Imprime','Genera e Imprim','Generate &Print','','Imprime','Imprime','Print','Automático','Automatico','Automatic','','','','','','',,,)
		PutSx1(cPerg,'02','Carga                  ?','¿Carga                 ?','Cargo                 ?','mv_ch2','C', 6, 0, 0,'G','','DAK','','','mv_par02','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'03','Pedido                 ?','¿Pedido                ?','Order                 ?','mv_ch3','C', 6, 0, 0,'G','','SC5','','','mv_par03','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'04','Tipo Consolidação      ?','¿Tipo de Consolidacion ?','Consolidation Type    ?','mv_ch4','N', 1, 0, 0,'C','',''   ,'','','mv_par04','Mapa Embalado','Mapa Embalado','Packaged Map','','Mapa Fracionado','Mapa Fraccional','Fractional Map','Ambos','Tanto','Both','','','','','','',,,)
		PutSx1(cPerg,'05','Quantidade de Itens    ?','¿Cantidad de Items     ?','Number of Items       ?','mv_ch5','N', 3, 0, 0,'G','',''   ,'','','mv_par05','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'06','Mapa Consolidado De    ?','¿De Mapa Consolidado   ?','From Consolidated Map ?','mv_ch6','C', 6, 0, 0,'G','',''   ,'','','mv_par06','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'07','Mapa Consolidado Ate   ?','¿A Mapa Consolidado    ?','To Consolidated Map   ?','mv_ch7','C', 6, 0, 0,'G','',''   ,'','','mv_par07','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'08','Quantidade de Mapas    ?','¿Cantidad de Mapas     ?','Number of Maps        ?','mv_ch8','N', 3, 0, 0,'G','',''   ,'','','mv_par08','','','','','','','','','','','','','','','','',,,)
		PutSx1(cPerg,'09','Alterar                ?','¿Modificar             ?','Modify                ?','mv_ch9','N', 1, 0, 2,'C','',''   ,'','','mv_par09','Sim','Si','Yes','','Nao','No','No','','','','','','','','','',,,)
		
		cKey     := 'P.WMR38001.'
		aHelpPor := {'Defina se um novo mapa será gerado e '  ,'impresso, se um mapa já existente será ' ,'apenas impresso ou se o mapa deve ser ','gerado automaticamente.' }
		aHelpSpa := {'Defina si se generara e imprimira un '  ,'nuevo mapa, si se imprimira un mapa ya ' ,'existente o si el mapa debe generarse ','automaticamente.   '     }
		aHelpEng := {'Define if a new map will be generated, ','and printed, if an existing map will be ','only printed or if the map must be '   ,'automatically generated.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	
		cKey     := 'P.WMR39002.'
		aHelpPor := {'Número da carga a ser considerada na '   ,'impressão.'}
		aHelpSpa := {'Numero de la carga a considerarse en la ','impresion.'}
		aHelpEng := {'Number of cargo to be considered when '  ,'printing.' }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39003.'
		aHelpPor := {'Número do pedido a ser considerado na ','impressão.'}
		aHelpSpa := {'Número de pedido a considerarse en la ','impresion.'}
		aHelpEng := {'Number of order to be considered when ','printing.' }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39004.'
		aHelpPor := {'Tipo de consolidação: ' ,'Somente Mapa Embalagem / '              ,'Mapa Fracionado / Ambos'}
		aHelpSpa := {'Tipo de consolidacion: ','Solo Mapa Embalaje / Mapa Fraccional / ','Tanto'                  }
		aHelpEng := {'Consolidation type: '   ,'Only Packaging Map / Fractional Map / ' ,'Both'                   }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39005.'
		aHelpPor := {'Considera mapas de separação com itens ' ,'até a quantidade aqui definida.' }
		aHelpSpa := {'Considera mapas de separacion con items ','hasta la cantidad aqui definida.'}
		aHelpEng := {'It considers separation maps with items ','up to the quantity defined here.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39006.'
		aHelpPor := {'Código do mapa de separação consolidado ','inicial a ser considerado no intervalo ' ,'de impressão.'             }
		aHelpSpa := {'Codigo del mapa de separacion'           ,'consolidado inicial a considerarse en '  ,'el intervalo de impresion.'}
		aHelpEng := {'Code of initial consolidated separation ','map to be considered in the print range.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39007.'
		aHelpPor := {'Código do mapa de separação consolidado ','final a ser considerado no intervalo de ','impressao.'             }
		aHelpSpa := {'Codigo del mapa de separacion'           ,'consolidado final a considerarse en el ' ,'intervalo de impresion.'}
		aHelpEng := {'Code of final consolidated separation '  ,'map to be considered in the print range.'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39008.'
		aHelpPor := {'Quantidade de mapas a serem impressos.' }
		aHelpSpa := {'Cantidad de mapas a imprimirse.'        }
		aHelpEng := {'Number of maps to be printed.'          }
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
		
		cKey     := 'P.WMR39009.'
		aHelpPor := {'Permite alteração do mapa?'            }
		aHelpSpa := {'¿Permite modificacion del mapa?'       }
		aHelpEng := {'Does it allow modification of the map?'}
		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)		
	EndIf
Return Nil