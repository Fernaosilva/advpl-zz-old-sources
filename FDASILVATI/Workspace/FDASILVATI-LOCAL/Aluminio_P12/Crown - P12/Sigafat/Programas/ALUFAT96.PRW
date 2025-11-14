#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.CH"

#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 999

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT96 ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Calculos dos Precos			 					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 Tabela Precos Compartilhada - Chamado 268694 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³04/11/15³303631 ³ PROJETO A002/14 - COMPARTILHAMENTO CADASTRO ³±±
±±³Geraldo   ³        ³       ³ Busca dados no ZZG e nao mais no SA1        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT96()

//Variaveis Locais
Local aCores := {}

//Variaveis Privadas
Private aRotina   := FAT96MNU() //Menu de opcoes
Private cCadastro := "Pré Tabela de Preços"

//Posiona no primeiro registro da filial
dbSelectArea("PC9")
dbSetOrder(1)
dbSeek(xFilial("PC9"))

//Endereca para a funcao MBrowse
mBrowse(06,01,22,75,"PC9")

//Restaura a Integridade da Rotina
dbSelectArea("PC9")
dbSetOrder(1)
dbClearFilter()

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT96NEX ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o proximo codigo disponivel no SZR                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Empresa		                                        ³±±
±±³          ³ExpC2: Filial													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Codigo da tabela a ser gravado no SZR                	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT96NEX(_cEmpresa,_cFilial)

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _cQuery   := ""
Local _cRet     := ""

//Valida se ja existe o alias
If Select("TRBSZR") > 0
	TRBSZR->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT MAX(ZR_CODTAB) CODTAB "
_cQuery	+= " FROM  SZR" + _cEmpresa + "0 SZR "
_cQuery	+= " WHERE SZR.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND ZR_FILIAL = '" + _cFilial + "' "
_cQuery	+= " AND LENGTH(Trim(ZR_CODTAB)) = 6 "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSZR",.T.,.T.)

//Busca o maior valor do campo SZR_CODTAB na filial atual com 6 digitos
dbSelectArea("TRBSZR")
TRBSZR->(dbGoTop())

//Incrementa o maior CODTAB
_cRet := Soma1(TRBSZR->CODTAB)

//Fecha os Alias
TRBSZR->(dbCloseArea())

//Restaura Areas
RestArea(_aAreaAtu)

Return (_cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT96FRE ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a tabela de fretes ativa na filial					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Empresa		                                        ³±±
±±³          ³ExpC2: Filial													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Codigo da tabela de fretes ativa			 					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT96FRE(_cEmpresa,_cFilial,_cCodCli,_cLojaCli)

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _cQuery   := ""
Local _cRet     := ""

//Valida se ja existe o alias
If Select("TRBPC8") > 0
	TRBPC8->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT PC8_CODTAB CODTAB  "
_cQuery	+= " FROM  PC8" + _cEmpresa + "0 PC8 "
_cQuery	+= " WHERE PC8.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND PC8_FILIAL = '" + _cFilial + "' "
_cQuery	+= " AND PC8_CODCLI = '" + _cCodCli + "' "
_cQuery	+= " AND PC8_LOJA = '" + _cLojaCli + "' "
_cQuery	+= " AND PC8_APROVA = 'S' "
_cQuery	+= " AND PC8_ATIVA = 'S' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBPC8",.T.,.T.)

//Busca a tabela de fretes ativa na filial
dbSelectArea("TRBPC8")
TRBPC8->(dbGoTop())

//Grava o codigo da tabela de fretes ativa
_cRet := TRBPC8->CODTAB

//Fecha os Alias
TRBPC8->(dbCloseArea())

//Restaura Areas
RestArea(_aAreaAtu)

Return (_cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT96VLR ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/05/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula e retorna o preco conforme parametros enviados		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Tipo (1=Frete Exp/2=Frete Int /3=Preco final Produto) ³±±
±±³          ³ ExpC1: Tabela de Fretes										³±±
±±³          ³ ExpC2: Tabela de Precos										³±±
±±³          ³ ExpC3: Empresa												³±±
±±³          ³ ExpC4: Filial												³±±
±±³          ³ ExpC5: Grupo do Produto										³±±
±±³          ³ ExpC6: Codigo Cliente										³±±
±±³          ³ ExpC7: Loja Cliente											³±±
±±³          ³ ExpC8: Codigo Produto										³±±
±±³          ³ ExpC9: Codigo da tabela de Preco								³±±
±±³          ³ ExpC10: Alias da tabela SBM									³±±
±±³          ³ ExpC11: Alias da tabela PBS									³±±
±±³          ³ ExpC12: Alias da tabela SB1									³±±
±±³          ³ ExpC13: Alias da tabela SA1									³±±
±±³          ³ ExpC14: TES Aliquota											³±±
±±³          ³ ExpC15: TES Pauta											³±±
±±³          ³ ExpC16: TES Isento											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Retorna o valor do frete ou produto conforme parametro enviado³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT96VLR(_nTipo,_cTabFre,_cTabPre,_cEmpresa,_cFilial,_cGrupoPrd,_cCliente,_cLoja,_cProduto,_cCodSZR,_cAlsSBM,_cAlsPBS,_cAlsSB1,_cAlsSA1,_cTesA,_cTesP,_cTesI)

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _cAlsSF4  := Iif(Alltrim(_cEmpresa)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SF4")
Local _aAreaSF4 := Iif(Alltrim(_cEmpresa)==Alltrim(SM0->M0_CODIGO),(_cAlsSF4)->(GetArea()),{})
Local _aAreaPBS := (_cAlsPBS)->(GetArea())
Local _aAreaSBM := (_cAlsSBM)->(GetArea())
Local _cQuery   := ""
Local _cModo    := "" //"C"
Local _cModal   := ""
Local _cCodPro  := ""
Local _cGrupo   := ""
Local _cPauta   := ""
Local _cCodTes  := ""
Local _cCodRejA := ""
Local _cCodRejP := ""
Local _cCodRejI := ""
Local _cRejPISP := ""
Local _cRejCOFP := ""
Local _cRejPISA := ""
Local _cRejCOFA := ""
Local _cRejPISI := ""
Local _cRejCOFI := ""
Local _cPisPSX6 := ""
Local _cCofPSX6 := ""
Local _cPisISX6 := ""
Local _cCofISX6 := ""
Local _cPisASX6 := ""
Local _cCofASX6 := ""
Local _cIndex   := CriaTrab(nil,.f.)
Local _cChave   := "X6_FIL+X6_VAR"
Local _nAliqPis := 0
Local _nAliqCof := 0
Local _nQtCarga := 0
Local _nPtax    := PC9->PC9_PTAX
Local _nRet     := 0

//Abre as tabelas de outra empresa
If Alltrim(_cEmpresa) <> Alltrim(SM0->M0_CODIGO)

	If !EmpOpenFile(_cAlsSF4,"SF4",1,.T.,_cEmpresa,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de TES da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSF4 := (_cAlsSF4)->(GetArea())
	EndIf

EndIf

If _nTipo = 1 //Retorna o valor do frete para exportacao

	//Valida se ja existe o alias
	If Select("TRBPC8") > 0
		TRBPC8->(dbCloseArea())
	EndIf
	
	//Executa a selecao dos registros
	_cQuery	:= " SELECT *  "
	_cQuery	+= " FROM  PC8" + _cEmpresa + "0 PC8 "
	_cQuery	+= " WHERE PC8.D_E_L_E_T_ <> '*' "
	_cQuery	+= " AND PC8_FILIAL = '" + _cFilial + "' "
	_cQuery	+= " AND PC8_CODCLI = '" + _cCliente + "' "
	_cQuery	+= " AND PC8_LOJA = '" + _cLoja + "' "
	_cQuery	+= " AND PC8_APROVA = 'S' "
	_cQuery	+= " AND PC8_ATIVA = 'S' "
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBPC8",.T.,.T.)
	
	//Busca a tabela de fretes ativa na filial
	dbSelectArea("TRBPC8")
	TRBPC8->(dbGoTop())
	If TRBPC8->(!Eof())
		_nRet := TRBPC8->PC8_VALOR / _nPtax
	EndIf
	
ElseIf _nTipo = 2 //Retorna o valor do frete para mercado interno

	//Posiciona SBM
	dbSelectArea(_cAlsSBM)
	dbSetOrder(1)
	dbSeek( _cFilial + _cGrupoPrd )
	
	//Busca o modal e q qtde da carga no grupo do produto
	_cModal   := (_cAlsSBM)->(BM_A_MODAL)
	_nQtCarga := (_cAlsSBM)->(BM_A_QTCAR)
	
	//Valida se ja existe o alias
	If Select("TRBPC8") > 0
		TRBPC8->(dbCloseArea())
	EndIf
	
	//Executa a selecao dos registros
	_cQuery	:= " SELECT *  "
	_cQuery	+= " FROM  PC8" + _cEmpresa + "0 PC8 "
	_cQuery	+= " WHERE PC8.D_E_L_E_T_ <> '*' "
	_cQuery	+= " AND PC8_FILIAL = '" + _cFilial + "' "
	_cQuery	+= " AND PC8_CODCLI = '" + _cCliente + "' "
	_cQuery	+= " AND PC8_LOJA = '" + _cLoja + "' "
	_cQuery	+= " AND PC8_APROVA = 'S' "
	_cQuery	+= " AND PC8_ATIVA = 'S' "
	_cQuery	+= " AND PC8_TIPO = '" + _cModal + "' "
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBPC8",.T.,.T.)
	
	//Busca a tabela de fretes ativa na filial
	dbSelectArea("TRBPC8")
	TRBPC8->(dbGoTop())
	If TRBPC8->(!Eof())
		If _nQtCarga > 1
			_nRet := ( TRBPC8->PC8_VALOR / _nQtCarga ) / _nPtax
		Else
			_nRet := 0
		EndIf
	EndIf	

ElseIf _nTipo = 3//Retorna o preco final impostos

	//Valida se ja existe o alias
	If Select("TMPSX6") > 0
		TMPSX6->(dbCloseArea())
	EndIf

	//Abre e indexa o SX6 da empresa
	dbUseArea(.T.,__LocalDriver,"\SYSTEM\SX6" + _cEmpresa + "0.DTC","TMPSX6")
	IndRegua("TMPSX6",_cIndex,_cChave,,,"Selecionando Registros...") 

	//Busca conteudo do parametro CE_CSTPISP
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTPISP"))
		_cPisPSX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTPISP"))
		_cPisPSX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf
	
	//Busca conteudo do parametro CE_CSTCOFP
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTCOFP"))
		_cCofPSX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTCOFP"))
		_cCofPSX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf

	//Busca conteudo do parametro CE_CSTPISI
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTPISI"))
		_cPisISX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTPISI"))
		_cPisISX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf

	//Busca conteudo do parametro CE_CSTCOFI
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTCOFI"))
		_cCofISX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTCOFI"))
		_cCofISX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf

	//Busca conteudo do parametro CE_CSTPISA
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTPISA"))
		_cPisASX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTPISA"))
		_cPisASX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf
	
	//Busca conteudo do parametro CE_CSTCOFA
	If TMPSX6->(dbSeek(_cFilial + "CE_CSTCOFA"))
		_cCofASX6 := Alltrim(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  CE_CSTCOFA"))
		_cCofASX6 := Alltrim(TMPSX6->X6_CONTEUD)
	EndIf

	//Busca conteudo do parametro MV_TXPIS
	If TMPSX6->(dbSeek(_cFilial + "MV_TXPIS"))
		_nAliqPis := Val(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  MV_TXPIS"))
		_nAliqPis := TMPSX6->X6_CONTEUD
	EndIf
	
	//Busca conteudo do parametro MV_TXCOFIN
	If TMPSX6->(dbSeek(_cFilial + "MV_TXCOFIN"))
		_nAliqCof := Val(TMPSX6->X6_CONTEUD)
	ElseIf TMPSX6->(dbSeek("  MV_TXCOFIN"))
		_nAliqCof := Val(TMPSX6->X6_CONTEUD)
	EndIf

	//Fecha o Alias
	TMPSX6->(dbCloseArea())

	//Atualiza variaveis
	_cCodPro := _cProduto
	_cGrupo  := _cGrupoPrd

	//Posiciona SBM
	dbSelectArea(_cAlsSBM)
	dbSetOrder(1)
	dbSeek( _cFilial + _cGrupo )
	
	//Busca o modal no grupo do produto
	_cPauta := (_cAlsSBM)->(BM_A_PCPTA)
	
	If !Alltrim((_cAlsSB1)->B1_TIPO) $ "ME/AF"
	
		If _cPauta == 'S'
		
			//Felipe - 04/11/15 - Chamado 303631 - TES Pauta vindo do cadastro auxiliar de cliente
			//_cCodTes := (_cAlsSA1)->(A1_A_TES2)
			_cCodTes := _cTesP //TES com PIS/COFINS por pauta
			
			If Empty(_cCodTES)
				_cCodRejP+=ALLTRIM(_cCodPro)+","
			Endif
		
			//Posiciona SF4
			dbSelectArea(_cAlsSF4)
			dbSetOrder(1)
			dbSeek( _cFilial + _cCodTES )
		
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS := (_cAlsSF4)->(F4_CSTPIS) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF := (_cAlsSF4)->(F4_CSTCOF) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
		
			If !_cCstPIS $ _cPisPSX6
				_cRejPISP:= _cCstPIS
			Endif
		
			If !_cCstCOF $ _cCofPSX6
				_cRejCOFP:= _cCstCOF
			Endif
			
		ElseIf _cPauta == 'I'
		
			//Felipe - 04/11/15 - Chamado 303631 - TES Isento vindo do cadastro auxiliar de cliente
			//_cCodTes := (_cAlsSA1)->(A1_A_TES3)
			_cCodTes := _cTesI //TES com Isencao de PIS/COFINS
			
			If empty(_cCodTES)
				_cCodRejI+=ALLTRIM(_cCodPro)+","
			Endif

			//Posiciona SF4
			dbSelectArea(_cAlsSF4)
			dbSetOrder(1)
			dbSeek( _cFilial + _cCodTES )
		
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS := (_cAlsSF4)->(F4_CSTPIS) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF := (_cAlsSF4)->(F4_CSTCOF) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
		
			If !_cCstPIS $ _cPisISX6
				_cRejPISI:= _cCstPIS
			Endif
		
			If !_cCstCOF $ _cCofPSX6
				_cRejCOFI:= _cCstCOF
			Endif
			
		Else
		
			//Felipe - 04/11/15 - Chamado 303631 - TES por Aliquota vindo do cadastro auxiliar de cliente		
			//_cCodTes := (_cAlsSA1)->(A1_A_TES1)
			_cCodTes := _cTesA //TES com PIS/COFINS por aliquota
			If empty(_cCodTES)
				_cCodRejA+=ALLTRIM(_cCodPro)+","
			Endif
	  
			//Posiciona SF4
			dbSelectArea(_cAlsSF4)
			dbSetOrder(1)
			dbSeek( _cFilial + _cCodTES )
		
			//Verifica se o campo de situacao tribuaria  eh valido
			_cCstPIS := (_cAlsSF4)->(F4_CSTPIS) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTPIS")
			_cCstCOF := (_cAlsSF4)->(F4_CSTCOF) //Posicione("SF4",1,xFilial("SF4")+_cCodTES, "F4_CSTCOF")
		
			If !_cCstPIS $ _cPisASX6
				_cRejPISA:= _cCstPIS
			Endif
		
			If !_cCstCOF $ _cCofASX6
				_cRejCOFA:= _cCstCOF
			Endif
		
		Endif
		
	Endif
	
	If !empty(_cCodRejP)
		MsgAlert("Os produtos "+_cCodRejP+" utilizam calculo do PIS/COFINS por pauta e o campo TES Pauta nao esta preenchido. !")
	Endif
	
	If !empty(_cCodRejA)
		MsgAlert("Os produtos "+_cCodRejA+" utilizam calculo do PIS/COFINS por aliquota e o campo TES Aliquota nao esta preenchido. !")
	Endif
	
	If !empty(_cCodRejI)
		MsgAlert("O(s) grupo(s) do(s) produto(s) "+_cCodRejI+" são isentos do calculo do PIS/COFINS e o campo TES Isento não está preenchido. !")
	Endif
	
	If !empty(_cRejPISP)
		MsgAlert("TES de Pauta utilizado invalido.Codigo de situacao tributaria do PIS("+_cRejPISP+") nao esta correto. ")
	Endif
	
	If !empty(_cRejCOFP)
		MsgAlert("TES de Pauta utilizado invalido.Codigo de situacao tributaria do COFINS("+_cRejCOFP+") nao esta correto")
	Endif
	
	If !empty(_cRejPISA)
		MsgAlert("TES de aliquota utilizado invalido.Codigo de situacao tributaria do PIS("+_cRejPISA+") nao esta correto")
	Endif
	
	If !empty(_cRejCOFA)
		MsgAlert("TES de aliquota utilizado invalido.Codigo de situacao tributaria do COFINS("+_cRejCOFA+") nao esta correto")
	Endif
	
	If !empty(_cRejPISI)
		MsgAlert("TES Isento utilizado inválido. Código de situação tributária do PIS("+_cRejPISI+") não está correto")
	Endif
	
	If !empty(_cRejCOFI)
		MsgAlert("TES Isento utilizado inválido. Código de situação tributária do COFINS("+_cRejCOFI+") nã está correto")
	Endif
	
	If !empty(_cCodTes) .and. empty(_cRejPISP) .and. empty(_cRejCOFP) .and. empty(_cRejPISA) .and. empty(_cRejCOFA) .and. empty(_cRejPISI) .and. empty(_cRejCOFI)
		_nRet := FAT96PRC(_cCodPro,_cCodTes,_cCodSZR,_cGrupoPrd,_cFilial,_cCliente,_cLoja,_cAlsSBM,_cAlsPBS,_cAlsSB1,_cAlsSA1,_cAlsSF4,_cEmpresa,_nAliqPis,_nAliqCof)
	Else
		_nRet := 0
	Endif

EndIf

//Fecha o Alias
If Select("TRBPC8") > 0
	TRBPC8->(dbCloseArea())
EndIf

//Restaura Areas
RestArea(_aAreaPBS)
RestArea(_aAreaSF4)
RestArea(_aAreaSBM)
RestArea(_aAreaAtu)

Return (_nRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT96PRC ³ Autor ³ Felipe Geraldo        ³ Data ³ 05/06/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o valor do produto com  impostos(Projeto Pricelist)	³±±
±±³          ³ Baseado no programa CRWFAT04                               	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01: Codigo do Produto									³±±
±±³          ³ ExpC02: Tes													³±±
±±³          ³ ExpC03: Codigo ta Tabela de Precos							³±±
±±³          ³ ExpC04: Grupo do Produto										³±±
±±³          ³ ExpC05: Filial de gravacao da Tabela							³±±
±±³          ³ ExpC06: Codigo cliente										³±±
±±³          ³ ExpC07: Loja cliente											³±±
±±³          ³ ExpC08: Alias da tabela SBM									³±±
±±³          ³ ExpC09: Alias da tabela PBS									³±±
±±³          ³ ExpC10: Alias da tabela SB1									³±±
±±³          ³ ExpC11: Alias da tabela SA1									³±±
±±³          ³ ExpC12: Alias da tabela SF4									³±±
±±³          ³ ExpC13: Empresa de gravacao da Tabela						³±±
±±³          ³ ExpN01: Aliquota do PIS da filial no SX6						³±±
±±³          ³ ExpN02: Aliquota do COFINS da filial no SX6					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna o Preco calculado com impostos						³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT96PRC(_cCodPro,_cCodTes,_cCodSZR,_cGrupoPrd,_cFilial,_cCliente,_cLoja,_cAlsSBM,_cAlsPBS,_cAlsSB1,_cAlsSA1,_cAlsSF4,_cEmpresa,_nAliqPis,_nAliqCof)

Local _aAlias     := GetArea()
Local _cAlsSZH    := Iif(Alltrim(_cEmpresa)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SZH")
Local _aAliasSZH  := Iif(Alltrim(_cEmpresa)==Alltrim(SM0->M0_CODIGO),(_cAlsSZH)->(GetArea()),{})
Local _nValImp    := (_nAliqPis + _nAliqCof) / 100
Local _nPrcVen    := 0
Local _nPrcPreco  := 0
Local _nPiCfPauta := 0
Local _nPiCfAliq  := 0
Local _nValIcm    := 0
Local _nAliqIcm   := 0
Local _nPtax      := PC9->PC9_PTAX
Local _cPauta     := ""
Local _cEstCli    := ""
Local _cModo      := "" //"C"

//Abre as tabelas de outra empresa
If Alltrim(_cEmpresa) <> Alltrim(SM0->M0_CODIGO)

	If !EmpOpenFile(_cAlsSZH,"SZH",1,.T.,_cEmpresa,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de Aliquota de ICMS da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAliasSZH := (_cAlsSZH)->(GetArea())
	EndIf

EndIf

dbSelectArea(_cAlsPBS)
dbSetOrder(1) 
If dbSeek( _cFilial + _cCodSZR + _cGrupoPrd )
    
	//Atualiza variaveis
	_nPrcPreco := ((_cAlsPBS)->(PBS_A_PVUS) * _nPtax) + (_cAlsPBS)->(PBS_A_PVRL)
	_cEstCli   := (_cAlsSA1)->(A1_EST)

   	//Posiciona SBM
	dbSelectArea(_cAlsSBM)
	dbSetOrder(1)
	dbSeek( _cFilial + _cGrupoPrd )
	
	//Busca o modal no grupo do produto
	_cPauta := (_cAlsSBM)->(BM_A_PCPTA)

	If _cPauta == 'S'
		_nPiCfPauta := ((_cAlsSB1)->(B1_VLR_PIS) + (_cAlsSB1)->(B1_VLR_COF))
	ElseIf _cPauta == 'I'
		_nPiCfPauta := 0
		_nPiCfAliq  := 0
	Else	   
		_nPiCfAliq  := _nValImp
	EndIf    
	 
	dbSelectArea(_cAlsSZH)
	dbSetOrder(1)
	If dbSeek( _cFilial + _cEstCli )
		_nAliqIcm := (_cAlsSZH)->(ZH_ALIQICM)
	Else
		_nAliqIcm := 0
	EndIf
	
	If !Empty(_cCodTes)
		dbSelectArea(_cAlsSF4)
		dbSetOrder(1)
		If dbSeek( _cFilial + _cCodTes ) .And. (_cAlsSF4)->(F4_ICMSDIF) == '3'
			_nValIcm  := Iif((_cAlsSF4)->(F4_PICMDIF)<>0,Round((( _nAliqIcm * (100 - (_cAlsSF4)->(F4_PICMDIF))) / 10000) ,2),_nAliqIcm / 100)
		Else   	
			_nValIcm  := _nAliqIcm / 100
		EndIf
	Else
		_nValIcm  := _nAliqIcm / 100	
	EndIf   
	
	_nPrcVen := Round(((_nPrcPreco + _nPiCfPauta) / (1 - (_nValIcm + _nPiCfAliq))),4) 
	
EndIf 

RestArea(_aAliasSZH)
RestArea(_aAlias)

Return (_nPrcVen)