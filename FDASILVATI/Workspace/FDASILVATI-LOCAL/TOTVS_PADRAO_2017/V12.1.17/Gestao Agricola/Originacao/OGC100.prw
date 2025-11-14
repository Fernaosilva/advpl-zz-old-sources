#include 'protheus.ch'
#include 'parmtype.ch'
#Include 'FWBrowse.ch'
#Include 'OGC100.ch'

#DEFINE CRLF CHR(13)+CHR(10)
Static __cTabRom	:= "" //Tabela Temporária de Romaneios

/*{Protheus.doc} OGC100VROM
Função para selecionar os romaeios
@author 	Jonisson Henckel
@since 		29/09/2017
@version 	1.0
@PARAM		(_cTabPen)->CONTRATO, (_cTabPen)->NOMFOR, (_cTabPen)->LJCOR, (_cTabPen)->TPCOM
*/
Function OGC100VROM(cFilCrt, cCodCtr, cCodCor, cLojCor, cTipoCal)
	Local aCoors      := FWGetDialogSize( oMainWnd )
	Local oSize       := {}
	Local oFWL        := ""
	Local oDlg		  := Nil
	Local aFilBrowRom := {}
	Local aFilBrowFar := {}
	Local nCont       := 0
	Local nOpcX       := 0
	Local aButtons    := {}
	Local nAltura 	  := aCoors[3] * 0.90
	Local nLargura 	  := aCoors[4] * 0.90
	Local lRetorno	  := .T.

	Private aRotina   := {}
	Private _cCodCtr  := cCodCtr
	Private _cFilCrt  := cFilCrt
	Private _cCodCor  := cCodCor
	Private _cLojCor  := cLojCor
	Private _cTipoCal := cTipoCal


	If !OGC100EXROM()
		Return
	EndIf

	//campos Romaneio
	aBrowRom := {   {STR0002 , "MARK"    	  , "C" ,  1, , "@!"},; //control utilização
					{STR0003, "NJR_FILIAL"	  , TamSX3( "NJR_FILIAL" )[3]	, TamSX3( "NJR_FILIAL" )[1]	, TamSX3( "NJR_FILIAL" )[2]	, PesqPict("NJR","NJR_FILIAL") 	},; //"FILIAL DO CONTRATO"
					{STR0004, "NJM_DOCNUM"    , TamSX3( "NJM_DOCNUM" )[3]	, TamSX3( "NJM_DOCNUM" )[1]	, TamSX3( "NJM_DOCNUM" )[2]	, PesqPict("NJM","NJM_DOCNUM") 	},; //"Nota fiscal"
					{STR0005, "NJM_DOCSER"    , TamSX3( "NJM_DOCSER" )[3]	, TamSX3( "NJM_DOCSER" )[1]	, TamSX3( "NJM_DOCSER" )[2]	, PesqPict("NJM","NJM_DOCSER") 	},; //"Série Nota fiscal"
					{STR0006, "NJJ_CODROM"    , TamSX3( "NJJ_CODROM" )[3]	, TamSX3( "NJJ_CODROM" )[1]	, TamSX3( "NJJ_CODROM" )[2]	, PesqPict("NJJ","NJJ_CODROM") 	},; //"Romaneio"
					{STR0007, "NJJ_FILIAL"    , TamSX3( "NJJ_FILIAL" )[3]	, TamSX3( "NJJ_FILIAL" )[1]	, TamSX3( "NJJ_FILIAL" )[2]	, PesqPict("NJJ","NJJ_FILIAL") 	},; //"Filial do Romaneio"
					{STR0008, "NJJ_DATA"      , TamSX3( "NJJ_DATA" )[3]		, TamSX3( "NJJ_DATA" )[1]	, TamSX3( "NJJ_DATA" )[2]	, PesqPict("NJJ","NJJ_DATA") 	},; //"Data "
					{STR0009, "NJJ_CODSAF"    , TamSX3( "NJJ_CODSAF" )[3]	, TamSX3( "NJJ_CODSAF" )[1]	, TamSX3( "NJJ_CODSAF" )[2]	, PesqPict("NJJ","NJJ_CODSAF") 	},; //"Safra"
					{STR0010, "NJJ_PESO1"     , TamSX3( "NJJ_PESO1" )[3]	, TamSX3( "NJJ_PESO1" )[1]	, TamSX3( "NJJ_PESO1" )[2]	, PesqPict("NJJ","NJJ_PESO1") 	},; //"PESO1"
					{STR0011, "NJJ_PESO2"     , TamSX3( "NJJ_PESO2" )[3]	, TamSX3( "NJJ_PESO2" )[1]	, TamSX3( "NJJ_PESO2" )[2]	, PesqPict("NJJ","NJJ_PESO2") 	},; //"PESO2"
					{STR0012, "NJJ_PSSUBT"    , TamSX3( "NJJ_PSSUBT" )[3]	, TamSX3( "NJJ_PSSUBT" )[1]	, TamSX3( "NJJ_PSSUBT" )[2]	, PesqPict("NJJ","NJJ_PSSUBT") 	},; //"Peso Subtotal"
					{STR0013, "NJJ_PSLIQU"    , TamSX3( "NJJ_PSLIQU" )[3]	, TamSX3( "NJJ_PSLIQU" )[1]	, TamSX3( "NJJ_PSLIQU" )[2]	, PesqPict("NJJ","NJJ_PSLIQU") 	},; //"Peso líquido"
					{STR0014, "NJM_QTDFCO"    , TamSX3( "NJM_QTDFCO" )[3]	, TamSX3( "NJM_QTDFCO" )[1]	, TamSX3( "NJM_QTDFCO" )[2]	, PesqPict("NJM","NJM_QTDFCO") 	},; //"QUANTIDADE FISICA"
					{STR0015, "NJM_QTDFIS"    , TamSX3( "NJM_QTDFIS" )[3]	, TamSX3( "NJM_QTDFIS" )[1]	, TamSX3( "NJM_QTDFIS" )[2]	, PesqPict("NJM","NJM_QTDFIS") 	},; //"Romaneio"
					{STR0016, "NJM_VLRUNI"    , TamSX3( "NJM_VLRUNI" )[3]	, TamSX3( "NJM_VLRUNI" )[1]	, TamSX3( "NJM_VLRUNI" )[2]	, PesqPict("NJM","NJM_VLRUNI") 	},; //"vALOR UNITARIO"
					{STR0017, "NJM_VLRTOT"    , TamSX3( "NJM_VLRTOT" )[3]	, TamSX3( "NJM_VLRTOT" )[1]	, TamSX3( "NJM_VLRTOT" )[2]	, PesqPict("NJM","NJM_VLRTOT") 	}} //"VALOR TOTAL"

	Processa({|| __cTabRom := MontaTabel(aBrowRom, {{"", "NJJ_FILIAL+NJJ_CODROM"}})},STR0018) //"consultando"

	Processa({|| lRetorno := fGetDados()},STR0019) //"Processando"
 
	If lRetorno
	aCoors[3] := nAltura
	aCoors[4] := nLargura


	//tamanho da tela principal
	oSize := FWDefSize():New(.t.) //considerar o enchoice
	oSize:AddObject('DLG',100,100,.T.,.T.)
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.
	oSize:aMargins := {0,0,0,0}
	oSize:Process()

	oDlg := TDialog():New(  oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0020, , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Romaneios"

	oPnl1:= tPanel():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],,oDlg,,,,,,oSize:aPosObj[1,4],oSize:aPosObj[1,3] - 30 /*enchoice bar*/)

	// Instancia o layer
	oFWL := FWLayer():New()

	// Inicia o Layer
	oFWL:init( oPnl1, .F. )

	// Cria as divisões horizontais
	oFWL:addLine( 'MASTER'   , 100 , .F.)
	oFWL:addCollumn( 'LEFT' ,100,.F., 'MASTER' )


	//cria as janelas
	oFWL:addWindow( 'LEFT' , 'Wnd1', ,  100 /*tamanho*/, .F., .T.,, 'MASTER' ) //"romaneios a considerar"

	// Recupera os Paineis das divisões do Layer
	oPnlWnd1:= oFWL:getWinPanel( 'LEFT' , 'Wnd1', 'MASTER' )


	//adicionando os widgets de tela
	oBrowse1 := FWMBrowse():New()
    oBrowse1:SetAlias(__cTabRom)
    oBrowse1:DisableDetails()
    oBrowse1:SetMenuDef( "OGC100" )
    oBrowse1:SetDescription(STR0021)
    oBrowse1:DisableReport(.T.)
    oBrowse1:DisableSeek(.T.)
    oBrowse1:SetProfileID("OGC0090ROM")

    oBrowse1:AddMarkColumns( { ||Iif( !Empty( (__cTabRom)->MARK = "1" ),"LBOK","LBNO" ) },{ || OGC100DB(oBrowse1),OGC100UP(oBrowse1,.F.), oBrowse1:SetFocus(), oBrowse1:GoColumn(1)  }, { || OGC100HD(oBrowse1, "B") ,OGC100UP(oBrowse1), oBrowse1:SetFocus()  } )

    For nCont := 2  to Len(aBrowRom) //desconsiderar MARK
        oBrowse1:AddColumn( {aBrowRom[nCont][1]  , &("{||"+IIF(aBrowRom[nCont][3] == 'N',aBrowRom[nCont][2],alltrim(aBrowRom[nCont][2]))+"}") ,aBrowRom[nCont][3],aBrowRom[nCont][6],OGC100ALIN(aBrowRom[nCont][3]),aBrowRom[nCont][4],aBrowRom[nCont][5],.f.} )
        aADD(aFilBrowRom,  {aBrowRom[nCont][2], aBrowRom[nCont][1], aBrowRom[nCont][3], aBrowRom[nCont][4], aBrowRom[nCont][5], aBrowRom[nCont][6] } )
    Next nCont

    oBrowse1:SetFieldFilter(aFilBrowRom)
    oBrowse1:Activate(oPnlWnd1)

    //cria os botões adicionais
    oDlg:Activate( , , , .t., OGC100LOAD(oBrowse1), , EnchoiceBar(oDlg,{|| Processa({|| OGC100CROM()},"Aguarde Processando...") ,oDlg:End()}, {||   oDlg:End() } /*Fechar*/,,@aButtons) )
  
    EndIf 
Return

/*{Protheus.doc} OGC100DB
Marcação de itens por Double Click
@author Daniel Maniglia
@since 03/10/2017
@version undefined
@param oBrwObj
@type function
*/
static function OGC100DB(oBrwObj)
	Local cOperDat := ""

		if RecLock((__cTabRom),.F.)	.and. !empty((__cTabRom)->NJJ_CODROM)
			(__cTabRom)->MARK = IIF((__cTabRom)->MARK  == "1", "", "1")
			MsUnlock()
		endif

return

/*{Protheus.doc} OGC100HD
Marcação de itens no Header do Browse
@author Daniel Maniglia
@since 11/08/2017
@version undefined
@param objBrowser
@type function
*/
Static Function OGC100HD(objBrowser)
	Local cOperDat := 0

		DbSelectArea((__cTabRom))
		DbGoTop()
		If DbSeek((__cTabRom)->NJJ_FILIAL+(__cTabRom)->NJJ_CODROM)
			cOperDat := IIF((__cTabRom)->MARK  == "1", "", "1")
			While !(__cTabRom)->(Eof())
				If RecLock((__cTabRom),.f.)
					(__cTabRom)->MARK = cOperDat
					MsUnlock()
				EndIf
				(__cTabRom)->( dbSkip() )
			enddo
		endif
return

/*{Protheus.doc} fGetDados
Popula romaeios na temporária
@author Daniel Maniglia
@since 03/10/2017
@version 1
@type function
*/
Static Function fGetDados()
	Local cTMP01	:= GetNextAlias()
	Local cTMP02    := GetNextAlias()
	
	Local cQuery	:= ''
	Local cQuery2	:= ''
	
	Local lRetorno   := .F.

		
	//--Deleta tudo da temporaria para realizar nova busca de romaneios
	DbSelectArea((__cTabRom))
	DbGoTop()
	If DbSeek((__cTabRom)->NJJ_FILIAL)
		While !(__cTabRom)->(Eof())

			If RecLock((__cTabRom),.f.)
				(__cTabRom)->(DbDelete())
				(__cTabRom)->(MsUnlock())
			EndIf
			(__cTabRom)->( dbSkip() )
		EndDo
	EndIF
	
	//--SELECAO DOS ROMANEIOS CONFIRMADOS E REFERENTE AO TIPO DE COMISSAO
	cQuery := " SELECT DISTINCT"
	cQuery +=         " NJJ_FILIAL, NJJ_CODROM, NJJ_DATA, NJJ_CODSAF, NJJ_PESO1, NJJ_PESO2, NJJ_PSSUBT, NJJ_PSLIQU, "
	cQuery +=         " NJM_DOCNUM, NJM_DOCSER, NJM_QTDFCO, NJM_QTDFIS, NJM_VLRUNI, NJM_VLRTOT "
	
	//--CABECALHO ROMANEIOS
	cQuery +=  " FROM "+ RetSqlName('NJJ')+" NJJ"							
	
	//--ITENS ROMANEIOS
	cQuery += " INNER JOIN "+ RetSqlName('NJM')+" NJM "						
	cQuery +=         " ON NJM.NJM_FILIAL = '"+FWxFilial("NJM")+"'"
	cQuery +=        " AND NJM.NJM_CODROM = NJJ.NJJ_CODROM"
	
	cQuery +=  " WHERE NJJ.D_E_L_E_T_ = '' "
	cQuery +=    " AND NJJ.NJJ_FILIAL = '"+FWxFilial("NJJ")+"'"
	cQuery +=    " AND NJJ.NJJ_STATUS = '3'" //--CONFIRMADO 
	If .NOT. Empty(_cCodCtr)	//Tratamento caso ocorra falha
		cQuery +=" AND NJJ.NJJ_CODCTR = '"+_cCodCtr+"'"
	EndIf
	
	//--SOMENTE ROMANEIOS QUE POSSUEM FIXAÇÕES
	cQuery +=    " AND EXISTS (SELECT * FROM "+ RetSqlName('NNC')+" NNC "
	cQuery +=                        " WHERE NNC.D_E_L_E_T_ = '' "
	cQuery +=                          " AND NNC.NNC_FILIAL = '"+FWxFilial("NNC")+"'"
	cQuery +=                          " AND NNC.NNC_CODCTR = NJJ.NJJ_CODCTR" 
	cQuery +=                          " AND NNC.NNC_CODROM = NJJ.NJJ_CODROM "
	cQuery +=                          " )"

	cQuery +=   "ORDER BY NJJ_CODROM "
	cQuery := ChangeQuery( cQuery )
	
	//--Identifica se tabela esta aberta e fecha
	If Select(cTMP01) <> 0
		(cTMP01)->(dbCloseArea())
	EndIf
				
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cTMP01,.T.,.T.)
	If Select(cTMP01) <> 0
		//-- para cada romaneio 
		While (cTMP01)->( !Eof() )
			lRetorno   := .T.	
					
			//-- Verifica corretores
			DbSelectArea("NNF")
			DbSetOrder(1)
			If DbSeek(FWxFilial('NNF')+_cCodCtr)
				While NNF->( !Eof() ) .And. NNF->NNF_FILIAL + NNF->NNF_CODCTR == FWxFilial('NNF') + _cCodCtr		
					
					If NNF->NNF_CODENT == _cCodCor .AND. NNF->NNF_LOJENT == _cLojCor
					
						cTipCtr := Posicione('NJR',1,xFilial('NJR')+_cCodCtr,'NJR_TIPO')
									
						//Tipo 1=Compra - Titulos a Pagar
						If cTipCtr == '1'				
							cQuery2 := " SELECT E2_NUM "
							cQuery2 +=   " FROM "+ RetSqlName('SE2')+" SE2"
							cQuery2 +=  " WHERE SE2.D_E_L_E_T_ 	= '' "
							cQuery2 +=    " AND E2_FILIAL 		= '"+FWxFilial("SE2")+"'"
							cQuery2 +=    " AND E2_CTROG 		= '"+_cCodCtr+"'"
							cQuery2 +=    " AND E2_PREFIXO		= '"+ (cTMP01)->NJM_DOCSER +"'"
							cQuery2 +=    " AND E2_NUM			= '"+ (cTMP01)->NJM_DOCNUM +"'"					
							cQuery2 +=    " AND E2_TIPO 			= 'NF'"
							
							//--Considera Titulos Baixados
							If NNF->NNF_TITROM == '2'
								cQuery2 +=    " AND E2_SALDO = 0 "
							Else 
								cQuery2 +=    " AND E2_SALDO > 0 "
							EndIf
							
						//Tipo 2=Venda - Titulos a Receber	
						ElseIf cTipCtr == '2'
							cQuery2 := " SELECT E1_NUM "
							cQuery2 +=   " FROM "+ RetSqlName('SE1')+" SE1"
							cQuery2 +=  " WHERE SE1.D_E_L_E_T_ 	= '' "
							cQuery2 +=    " AND E1_FILIAL 		= '"+ FWxFilial("SE1") +"'"
							cQuery2 +=    " AND E1_CTROG 		= '"+ _cCodCtr +"'"
							cQuery2 +=    " AND E1_PREFIXO		= '"+ (cTMP01)->NJM_DOCSER +"'"
							cQuery2 +=    " AND E1_NUM			= '"+ (cTMP01)->NJM_DOCNUM +"'"
							cQuery2 +=    " AND E1_TIPO 			= 'NF'"
							
							//--Considera Titulos Baixados
							If NNF->NNF_TITROM == '2'
								cQuery2 +=    " AND E1_SALDO = 0 "
							Else 
								cQuery2 +=    " AND E1_SALDO > 0 "
							EndIf
						EndIf 
						 				 
						cQuery2 := ChangeQuery( cQuery2 )
					 	//--Identifica se tabela esta aberta e fecha
						If Select(cTMP02) <> 0
							(cTMP02)->(dbCloseArea())
						EndIf
						
						dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery2),cTMP02,.T.,.T.)
						If Select(cTMP02) <> 0
							
							While (cTMP02)->( !Eof() )
								
								If (__cTabRom)->NJJ_CODROM <> (cTMP01)->NJJ_CODROM
								
									RecLock((__cTabRom),.T.)				
										(__cTabRom)->NJR_FILIAL	:= _cFilCrt
										(__cTabRom)->NJM_DOCNUM	:= (cTMP01)->NJM_DOCNUM
										(__cTabRom)->NJM_DOCSER	:= (cTMP01)->NJM_DOCSER
										(__cTabRom)->NJJ_CODROM := (cTMP01)->NJJ_CODROM
										(__cTabRom)->NJJ_FILIAL	:= (cTMP01)->NJJ_FILIAL
										(__cTabRom)->NJJ_DATA	:= StoD((cTMP01)->NJJ_DATA)
										(__cTabRom)->NJJ_CODSAF	:= (cTMP01)->NJJ_CODSAF
										(__cTabRom)->NJJ_PESO1	:= (cTMP01)->NJJ_PESO1
										(__cTabRom)->NJJ_PESO2	:= (cTMP01)->NJJ_PESO2
										(__cTabRom)->NJJ_PSSUBT	:= (cTMP01)->NJJ_PSSUBT
										(__cTabRom)->NJJ_PSLIQU	:= (cTMP01)->NJJ_PSLIQU
										(__cTabRom)->NJM_QTDFCO	:= (cTMP01)->NJM_QTDFCO
										(__cTabRom)->NJM_QTDFIS	:= (cTMP01)->NJM_QTDFIS
										(__cTabRom)->NJM_VLRUNI	:= (cTMP01)->NJM_VLRUNI
										(__cTabRom)->NJM_VLRTOT	:= (cTMP01)->NJM_VLRTOT
									MsUnlock()	
								
								EndIf
								
								//--proximo registro 
								(cTMP02)->(dbSkip())
							EndDo
						EndIF
					
					EndIf
					//--proximo registro tabela NNF
					NNF->(dbSkip())
				EndDo
			EndIf
			
			
			//--proximo registro tabela principal
			(cTMP01)->(dbSkip())
		EndDo 
		
	EndIf
	
	If .NOT. lRetorno
		MSGINFO(STR0025)	//"Não existem romaneios para serem simulados."
	EndIf 
	
	//--Fecha tabela temporaria principal
	(cTMP01)->(dbCloseArea())
	
Return lRetorno


/*
Função que monta as Temp-Tables da Rotina
@param:     Nil
@return:    cTabela
@author:    Daniel Maniglia
@since:    03/10/2017
@Uso:       OGC090 - Painel de comissão
*/
Static Function MontaTabel(aCpsBrow, aIdxTab)
    Local nCont 	:= 0
    Local cTabela	:= ''
	Local aStrTab 	:= {}	//Estrutura da tabela
	Local oArqTemp	:= Nil	//Objeto retorno da tabela

    //-- Busca no aCpsBrow as propriedades para criar as colunas
    For nCont := 1 to Len(aCpsBrow)
        aADD(aStrTab,{aCpsBrow[nCont][2], aCpsBrow[nCont][3], aCpsBrow[nCont][4], aCpsBrow[nCont][5] })
    Next nCont
   	//-- Tabela temporaria de pendencias
   	cTabela  := GetNextAlias()
   	//-- A função AGRCRTPTB está no fonte AGRUTIL01 - Funções Genericas
    oArqTemp := AGRCRTPTB(cTabela, {aStrTab, aIdxTab})

Return cTabela

/*
{Protheus.doc} OGC100CROM
Função de Update do Browse
@author Daniel Maniglia
@since 11/08/2017
@version undefined
@param Nil
@type function
*/
Function OGC100CROM()
	Local lRetorno := .T.
	Local aRetorno := {}
	Local cSeqCal  := '000'
	Local nSaveSx8 := GetSx8Len()
	Local cCodCom  := ''			//GETSXENUM('N89','N89_CODCOM')	
	Local aAreaAtu := GetArea()
	Local cSavFil  := ''
	Local nVlrCom  := 0
	Local lSoma	   := .T.
	
	cSavFil  := N89->( dbfilter() )
	N89->(DBClearFilter())

	//--Romaneios selecionados - para calculo.
	DbSelectArea((__cTabRom))
	DbGoTop()
	If DbSeek((__cTabRom)->NJJ_FILIAL+(__cTabRom)->NJJ_CODROM)
		While .NOT. (__cTabRom)->(Eof())
			//Apaga a N89 para o contrato selecionado
			DbSelectArea("N89")
			DbGoTop()
			DbSetOrder(1) 
			If N89->( DbSeek(FwxFilial("N89") + _cCodCtr + (__cTabRom)->NJJ_FILIAL + (__cTabRom)->NJJ_CODROM) )
			
				While N89->( !Eof() )
					
					If N89->N89_CODCOR == _cCodCor .AND. N89->N89_LOJCOR == _cLojCor
						Reclock('N89',.F.)
							N89->( DbDelete() )
						MsUnlock()
					EndIf
					
					N89->( dbSkip() )
				EndDo
			EndIf
			
		(__cTabRom)->( dbSkip() )
		EndDo
	EndIf
	//-- Retira o filtro da tabela N89 retornando o filtro inicial
	N89->(DBClearFilter())
	IF !Empty(cSavFil)		
		//-- Retorna o filtro Inicial
		N89->( DBSetFilter ( {|| &cSavFil}, cSavFil) )  // Retorna o filtro Inicial
	EndIF	
	
	//--Romaneios selecionados - para calculo.
	DbSelectArea((__cTabRom))
	DbGoTop()
	If DbSeek((__cTabRom)->NJJ_FILIAL+(__cTabRom)->NJJ_CODROM)
		
		cCodCom  := GETSXENUM('N89','N89_CODCOM')	
		ProcRegua(RecCount())
		
		While .NOT. (__cTabRom)->(Eof())
			If (__cTabRom)->MARK == "1"
				
				cSeqCal := '000'
				IncProc()
				nVlrCom := 0
				
				//--Corretores - do contrato
				DbSelectArea('NNF')
				DbSetOrder(1)
				If DbSeek(FWxFilial('NNF')+_cCodCtr)
					While  .Not. NNF->( Eof() ) .And. NNF->NNF_FILIAL == FWxFilial('NNF') .AND. NNF->NNF_CODCTR == _cCodCtr 
					
					nVlrCom := 0
					If NNF->NNF_CODENT == _cCodCor .AND. NNF->NNF_LOJENT == _cLojCor
						
						//Tipo de Comissao [1= % Valor Contrato ]
						If NNF->NNF_MODCOM == "1"
							
							DbSelectArea('NNC')
							DbSetOrder(2)
							If DbSeek(FWxFilial('NNC') + _cCodCtr + (__cTabRom)->NJJ_CODROM)							
								If NNC->NNC_VLFIXB <> (__cTabRom)->NJM_VLRTOT
								
									cTipCtr := Posicione('NJR',1,xFilial('NJR')+_cCodCtr,'NJR_TIPO')
												
									//Tipo 1=Compra - Titulos a Pagar
									If cTipCtr == '1'								
										
										//--Verifica Se calcula com titulo baixado ou NF
										DbSelectArea("SE2")
										DbSetOrder(1) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA   
										If DbSeek(FWxFilial('SE2')+ (__cTabRom)->NJM_DOCSER + (__cTabRom)->NJM_DOCNUM )		

											If SE2->E2_ACRESC  > 0
												nVlrCom	:= SE2->E2_ACRESC
											ElseIf SE2->E2_DECRESC  > 0
												nVlrCom	:= -SE2->E2_DECRESC
											EndIf

											//--Verifica se possui NF de complemento - Entrada
											DbSelectArea('SD1')
											DbSetOrder(10) 
											If DbSeek(FWxFilial('SD1')+ (__cTabRom)->NJM_DOCNUM + (__cTabRom)->NJM_DOCSER)							
												//--SE NF é de complemento
												If SD1->D1_TIPO = 'C'
													//nVlrCom += SD1->D1_VUNIT
													dbSelectArea("NKC")
													dbSetOrder(3) //NKC_FILIAL+NKC_DOCTO+NKC_SERIE
													If dbSeek(FWxFilial("NKC")+(__cTabRom)->NJM_DOCNUM + (__cTabRom)->NJM_DOCSER)
														
														nVlrCom += NKC->NKC_VRUN
													
													EndIf
												EndIf
											EndIf

											aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
											cSeqCal 	:= Soma1(cSeqCal)

										Else 
											aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
											cSeqCal 	:= Soma1(cSeqCal)
										EndIF
									
									//Tipo 2=Venda - Titulos a Receber
									ElseIf cTipCtr == '2'

										DbSelectArea("SE1")
										DbSetOrder(1)	//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
										If DbSeek(FWxFilial('SE1') + (__cTabRom)->NJM_DOCSER + (__cTabRom)->NJM_DOCNUM )		
											
											If SE1->E1_ACRESC  > 0
												nVlrCom	:= SE1->E1_ACRESC
											ElseIf SE1->E1_DECRESC  > 0
												nVlrCom	:= -SE1->E1_DECRESC
											EndIf
										
											//--Verifica se possui NF de complemento - Saída
											DbSelectArea('SD2')
											DbSetOrder(10)
											If DbSeek(FWxFilial('SD2')+ (__cTabRom)->NJM_DOCNUM + (__cTabRom)->NJM_DOCSER)							
												//--SE NF é de complemento
												If SD2->D2_TIPO = 'C'
													//nVlrCom += SD2->D2_PRCVEN
													dbSelectArea("NKC")
													dbSetOrder(3) //NKC_FILIAL+NKC_DOCTO+NKC_SERIE
													If dbSeek(FWxFilial("NKC")+ SD2->D2_DOC + SD2->D2_SERIE )
														
														nVlrCom += NKC->NKC_VRUN
													
													EndIf 
												EndIf										
											EndIf 
										
											aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
											cSeqCal 	:= Soma1(cSeqCal)
										Else 
											aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
											cSeqCal 	:= Soma1(cSeqCal)
										EndIF									
									EndIf
									
								//ELSE If NNC->NNC_VLFIXB <> (__cTabRom)->NJM_VLRTOT
								Else 
									aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
									cSeqCal 	:= Soma1(cSeqCal)
								EndIf
								
							//dbselectarea('NNC')
							Else 
								aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
								cSeqCal 	:= Soma1(cSeqCal)								
							EndIf
							
						//NNF->NNF_MODCOM == 1
						Else
							aRetorno 	:= OGX030((__cTabRom)->NJJ_FILIAL, _cCodCtr, (__cTabRom)->NJJ_CODROM , NNF->NNF_CODENT, NNF->NNF_LOJENT, NNF->NNF_MODCOM, nVlrCom )
							cSeqCal 	:= Soma1(cSeqCal)
						EndIf 
											
						DbSelectArea("N89")
						N89->(DbGoTop())
						N89->( dbSetOrder(1) ) //N89_FILIAL+N89_CODCTR+N89_FILROM+N89_CODROM+N89_CODCOR+N89_LOJCOR+N89_ITEM
						If .NOT. N89->(DbSeek(FWxFilial("N89") + _cCodCtr + (__cTabRom)->NJJ_FILIAL + (__cTabRom)->NJJ_CODROM + cSeqCal )) 	
						
							cTipMer	:= Posicione('NJR',1,xFilial('NJR')+_cCodCtr,'NJR_TIPMER')
							nMoeCtr	:= Posicione('NJR',1,xFilial('NJR')+_cCodCtr,'NJR_MOEDA')
							
							
							RecLock("N89",.T.)
							N89->N89_FILIAL := FwxFilial("N89")
							N89->N89_CODCOM := cCodCom 						//Código Comissão
							N89->N89_ITEM   := cSeqCal						//Sequencia
							
							N89->N89_CODCTR := _cCodCtr						//Código do Contrato
							N89->N89_FILROM	:= (__cTabRom)->NJJ_FILIAL      //Filial do Romaneio
							N89->N89_CODROM	:= (__cTabRom)->NJJ_CODROM		//Código do Romaneio
							
							N89->N89_CODCOR := NNF->NNF_CODENT              //Código do corretor
							N89->N89_LOJCOR := NNF->NNF_LOJENT	   			//Loja do corretor
							N89->N89_TPOPER := '1'      					//Tipo Operação		1=Calculo Comissão
							
							N89->N89_RUMROM	:= aRetorno[7][2]				//Unidade de Medida Romaneio
							N89->N89_RVRUNI	:= aRetorno[10][2]				//Valor Unitario		+ Complemento
							N89->N89_RPSFCO	:= (__cTabRom)->NJM_QTDFCO		//Peso Fisico
							N89->N89_RPSFCL	:= (__cTabRom)->NJM_QTDFIS		//Peso Fiscal
							N89->N89_RVRTOT	:= aRetorno[14][2]	 			//Valor Total Romaneio 	+ Complemento 
							
							N89->N89_TPCOMS	:= NNF->NNF_MODCOM				//Tipo Comissão
							N89->N89_UMCOMS	:= aRetorno[8][2]				//Unidade de Medida Comissão
							N89->N89_VRCOMS	:= aRetorno[11][2]				//Valor da Comissão -- PODE SER NEGATIVO
							N89->N89_CMOEDA	:= nMoeCtr						//Moeda Base Contrato

							N89->N89_VRCALC	:= aRetorno[12][2]				//Valor Calculada da Comissão
							N89->N89_DTCALC	:= dDataBase					//Data Calculada da Comissão
							N89->N89_USER	:= UsrRetName(RetCodUsr())		//Usuário
							N89->N89_CTPMER	:= cTipMer						//Tipo de Mercado Contrato							
							N89->N89_STATUS	:= '1'							//Status			1=Simulado
							
							MsUnlock()
						EndIf
					EndIf
						
						aRetorno := {}
						NNF->(DbSkip())
					EndDo

				EndIf 
			EndIf
			
			(__cTabRom)->( dbSkip() )
		EndDo

		While (GetSX8Len() > nSaveSx8)
			ConfirmSx8()
		End
	Else
		RollbackSx8()
	EndIf 			
	
	If lRetorno 
		OGC100UP(oBrowse1)
		MsgInfo( STR0022, STR0023 ) //"Romaneios relacionados com sucesso." - "Relação de Romaneios ao contrato"
	Else
		MsgInfo( STR0027, STR0026 )	//"AJUDA" - "Não foi possivel realizar a comissao!"
	EndIf

	//-- Restaura Area
	RestArea(aAreaAtu)

return .T.

/*
{Protheus.doc} OGC100LOAD
Marca os romaneios antes selecionados
@author Daniel Maniglia
@since 03/10/2017
@version undefined
@param objBrowser
@type function
*/
Function OGC100LOAD(oBrowse1)
	Local cCtr  := ''

	//Atualiza a temporária com os valores da N89 ()anteriormente selecionados)
	DbSelectArea((__cTabRom))
	DbGoTop()
	If DbSeek((__cTabRom)->NJJ_FILIAL)
		While !(__cTabRom)->(Eof())
			cCtr := GetDataSql("SELECT N89_CODCTR FROM " + RetSqlName("N89") +" N89 WHERE N89_FILIAL = '" + xFilial("N89")  + "'" +  " AND N89_CODCTR = '" + _cCodCtr + "' AND N89_CODROM = '" + (__cTabRom)->NJJ_CODROM + "' AND N89_CODCOR = '" + _cCodCor + "' AND N89_LOJCOR = '" + _cLojCor + "' AND D_E_L_E_T_ <> '*' ") 
			If !Empty(cCtr)
				RecLock("N89",.F.)

				(__cTabRom)->MARK := "1"
				MsUnlock()
			EndIf
			cCtr  := ''
			(__cTabRom)->( dbSkip() )		
		enddo
	endif
    OGC100UP(oBrowse1)
return

/*{Protheus.doc} OGC100UP
Função de Update do Browse
@author Daniel Maniglia
@since 03/10/2017
@version undefined
@param objBrowser lUpdAll
@type function
*/
Function OGC100UP(objBrowser, lUpdAll)

	Default lUpdAll := .T.

	if lUpdAll
		objBrowser:UpdateBrowse() //reconstroi tudo
	else
		objBrowser:LineRefresh() //só refaz a linha
	endif
	objBrowser:GoColumn(1)
return .T.

/*{Protheus.doc} OGC100ALIN
Função retorna o alinhamento do campo do browse
@author Daniel Maniglia
@since 03/10/2017
@version undefined
@param NIL
@return: 1 (direita) ou 2 (esquerda)
@type function
*/
Function OGC100ALIN(ntipo)

	Local nAlinha

	If ntipo == 'C' //char
		nAlinha := 0 //Centralizado
	Else
		nAlinha := 2 //Alinhado a direita
	EndIf

Return nAlinha


static function OGC100EXROM()
	Local cAliasNJJ	 := GetNextAlias()
	Local cFiltro    := ""
	Local aDadosCtr  := {}
	Local aRomaneio     := {} //dados do Romaneio
	Local lExisteRom 	:= .F.

	If !empty(_cCodCtr)
		cFiltro += "AND NJJ.NJJ_CODCTR = '"+_cCodCtr+" ' AND NJJ_STATUS = '3' "
	Endif

	cFiltro := "%" + cFiltro + "%"

	BeginSql Alias cAliasNJJ

	SELECT NJJ_STATUS
     FROM %Table:NJJ% NJJ inner join %Table:NJM% NJM on NJJ.NJJ_FILIAL = NJM.NJM_FILIAL
     										        AND NJJ.NJJ_CODROM = NJM.NJM_CODROM
     										        AND NJM.%notDel%
    WHERE NJJ.%notDel%
		      %exp:cFiltro%
	EndSQL

	DbselectArea( cAliasNJJ )
	DbGoTop()
	if !Empty((cAliasNJJ)->NJJ_STATUS)
		lExisteRom 	:= .T.
	EndiF

	(cAliasNJJ)->(dbCloseArea())

	If !lExisteRom
		Alert(STR0024)
	EndIf

return lExisteRom