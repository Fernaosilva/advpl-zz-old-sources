#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "FWMVCDEF.CH"

/** {Protheus.doc} OGX008PAR
Rotina para geração do remito de Saída

@param:     Nil
@return:    lRet - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     15/05/2017
@Uso:       SIGAAGR - Originação de Grãos
*/

Function OGX008PAR()   
	Local aCab	 := {}
	Local aItens := {}
	Local aLinha := {}
	Local nMoeda := 1, nTxMoeda := 1, nItens := 1
	Local cCliEntr := '', cLojEntr := '', cCliente := '', cLoja := ''
	Local lRet := .T.
	Local nQtdRegA := 0, nQtdRegD := 0
	Local cDoc := '0000000000001'
	Local nTam := TamSx3("NJJ_DOCNUM")[1]   
	Local lFiscal := .F.

	Private lMsErroAuto := .T.

	/*--- Cabeçalho ---*/
	cSerie := SUPERGETMV("MV_OGASERS", .F., "")

	If Empty(cSerie)
		cSerie := ("R" + Space(TamSx3("F2_SERIE")[1] - 1))
	EndIf 

	SF2->(DbSelectArea("SF2"))
	nQtdRegA := Reccount()		

	SF2->(DbSetOrder(4))
	SF2->(DbSeek(fWxFilial("SF2") + cSerie,.T.))
	IF SF2->( Eof() )
		cDoc := STRZERO(0,nTam)
	Else
		while AllTRIM(SF2->(F2_Filial) + SF2->(f2_SERIE)) == fWxFilial("SF2") + cSerie .AND. !SF2->(Eof())	
			cDoc := SF2->(F2_DOC)
			SF2->(dbSkip())
		End
		cDoc := Soma1(cDoc)
	Endif	

	//Retorna o Cliente ou Fornecedor, conforme o tipo do movimento do romaneio
	aRetClFr    := OGA250ClFr( NJM->NJM_CODENT,NJM->NJM_LOJENT,NJM->NJM_TES,NJM->NJM_TIPO,NJM->NJM_QTDFIS )
	cCliente    := aRetClFr[ 2 ]
	cLoja       := aRetClFr[ 3 ]

	dbSelectArea( "NJR" )
	NJR->( dbSetOrder( 1 ) )
	If NJR->(dbSeek( FWxFilial( "NJR" ) + NJM->( NJM_CODCTR ) ))
		nMoeda   := IIf(NJR->NJR_MOEDA <> 0, NJR->NJR_MOEDA, '1')
		nTxMoeda := IIf(NJR->NJR_TXMOED <> 0, NJR->NJR_TXMOED, '1')
		lFiscal := IIf(NJR->NJR_CLASSP == '2',.T.,.F.)
	EndIf

	If NJM->( NJM_TIPMOV ) = '1'
		//Retorna o Cliente ou Fornecedor de Entrega, conforme o tipo do movimento do romaneio
		aRetClFr    := OGA250ClFr( NJJ->NJJ_ENTENT, NJJ->NJJ_ENTLOJ, NJM->NJM_TES, NJM->NJM_TIPO, NJM->NJM_QTDFIS )
		cCliEntr    := aRetClFr[ 2 ]
		cLojEntr    := aRetClFr[ 3 ]
	EndIf

	If .Not. Empty( cCliEntr ) .And. .Not. Empty( cLojEntr )
		aAdd( aCab, {"F2_CLIENT"  , cCliEntr , Nil } )
		aAdd( aCab, {"F2_LOJAENT" , cLojEntr , Nil } )
	Else
		aAdd( aCab, {"F2_CLIENT"  , cCliente , Nil } )
		aAdd( aCab, {"F2_LOJAENT" , cLoja    , Nil } )
	EndIf

	If !Empty(cDoc)
		AAdd(aCab,{ "F2_DOC"   , cDoc , Nil } )
	EndIF

	aAdd(aCab,{"F2_CLIENTE",cCliente  ,Nil})
	aAdd(aCab,{"F2_LOJA"   ,cLoja     ,Nil})
	AADD(aCab,{"F2_SERIE"  ,cSerie    ,NIL})
	AADD(aCab,{"F2_EMISSAO",dDataBase ,NIL})
	AADD(aCab,{"F2_TXMOEDA",1  ,NIL}) 
	AADD(aCab,{"F2_MOEDA"  ,1    ,NIL})  
	AADD(aCab,{"F2_TIPODOC","50"      ,NIL}) 
	AADD(aCab,{"F2_TIPO"   ,"N"       ,NIL}) 
	AADD(aCab,{"F2_ESPECIE","RFN"+Space(TamSx3("F2_ESPECIE")[1] - 3)  ,NIL})
	AADD(aCab,{"F2_FORMUL" ,IIf( NJM->( NJM_TPFORM ) = "1", "S", "N" ),NIL})

	/*--- Itens ---*/
	nPSLiq      := (NJJ->NJJ_PSLIQU * NJM->NJM_PERDIV / 100)

	AADD(aLinha,{"D2_ITEM"    ,StrZero( nItens, TamSX3( "D2_ITEM" )[1] ) ,NIL})
	AADD(aLinha,{"D2_COD"     ,NJM->NJM_CODPRO,NIL})
	/* Alterado 25/05 - Será considerado sempre a qtd física

	If lFiscal //Controle Fiscal
	AADD(aLinha,{"D2_QUANT"   ,NJM->NJM_QTDFIS,NIL})
	Else //Controle Físico
	AADD(aLinha,{"D2_QUANT"   ,NJM->NJM_QTDFCO,NIL})
	EndIf*/

	AADD(aLinha,{"D2_QUANT"   ,NJM->NJM_QTDFCO,NIL})

	If NJM->NJM_VLRUNI <> 0 .And. NJM->NJM_VLRTOT <> 0 
		AADD(aLinha,{"D2_PRCVEN"  ,NJM->NJM_VLRUNI ,NIL})
		AADD(aLinha,{"D2_TOTAL"   ,NJM->NJM_VLRTOT ,NIL})
	EndIf
	AADD(aLinha,{"D2_TES"     ,NJM->NJM_TES   ,NIL})
	AAdd(aLinha,{"D2_ESPECIE" ,"RFN  "  	  ,Nil})
	AADD(aLinha,{"D2_LOCAL"   ,NJM->NJM_LOCAL ,NIL})
	AADD(aLinha,{"D2_PESO"    ,nPSLiq         ,NIL})
	AAdd(aLinha,{"D2_UM"      ,NJJ->NJJ_UM1PRO,Nil})
	AAdd(aLinha,{"D2_CTROG"   ,NJM->NJM_CODCTR,Nil})
	AAdd(aLinha,{"D2_CODROM"  ,NJM->NJM_CODROM,Nil})
	AAdd(aLinha,{"D2_ITEROM"  ,NJM->NJM_ITEROM,Nil})

	AAdd( aItens, aLinha)

	MSExecAuto( { |x,y,z| Mata462n(x,y,z) }, aCab, aItens, 3 ) 

	DbSelectArea("SF2")
	nQtdRegD := Reccount()
	SF2->( DbGoBottom() )

	If lMsErroAuto .And. nQtdRegA == nQtdRegD		
		MostraErro()
		lRet := .F.
	Else
		If Reclock("NJJ",.F.)
			NJJ->NJJ_DOCSER := SF2->F2_SERIE
			NJJ->NJJ_DOCNUM := SF2->F2_DOC
			NJJ->NJJ_DOCEMI := SF2->F2_EMISSAO
			NJJ->NJJ_DOCESP := SF2->F2_ESPECIE
			NJJ->NJJ_STAFIS := "2"
			NJJ->(MsUnLock()) 
		EndIf

		If Reclock("NJM",.F.)
			NJM->NJM_DOCSER := SF2->F2_SERIE
			NJM->NJM_DOCNUM := SF2->F2_DOC
			NJM->NJM_DOCEMI := SF2->F2_EMISSAO
			NJM->NJM_DOCESP := SF2->F2_ESPECIE
			NJM->NJM_CHVNFE := SF2->F2_CHVNFE
			NJM->NJM_STAFIS := "2"
			NJM->NJM_DTRANS := dDatabase
			NJM->(MsUnLock()) 
		EndIf
	EndIf

Return lRet

/** {Protheus.doc} OGX8DELPAR
Rotina para reabertura do romaneio na eliminação do remito de Saída

@param:     Nil
@return:    lRet - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     15/05/2017
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGX8DELPAR()   

	Local cAliasQry
	Local cQuery

	cQuery := "SELECT NJM_CODROM, R_E_C_N_O_ AS NJM_RECNO "
	cQuery += "FROM "+RetSqlName("NJM")+" NJM "
	cQuery += "WHERE NJM.NJM_DOCNUM = '" + SF2->F2_DOC + "' "
	cQuery += "AND NJM.NJM_DOCSER = '" + SF2->F2_SERIE + "' "
	cQuery += "AND NJM.NJM_DOCESP = '" + SF2->F2_ESPECIE + "' "
	cQuery += "AND NJM.NJM_DOCEMI = '" + DToS(SF2->F2_EMISSAO) + "' "
	cQuery += "AND NJM.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)

	cAliasQry := GetNextAlias()

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	DbSelectArea(cAliasQry)
	(cAliasQry)->(DbGoTop())
	While (cAliasQry)->(!Eof())
		OGX165Reabre( xFilial("NJM"), (cAliasQry)->NJM_CODROM , (cAliasQry)->NJM_RECNO,)
		AGRDBSELSKIP(cAliasQry)
	EndDo
	(cAliasQry)->(dbCloseArea())

Return .T.

/** {Protheus.doc} OGX8DRCPAR
Rotina para reabertura do romaneio na eliminação do remito de Entrada

@param:     Nil
@return:    lRet - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     15/05/2017
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGX8DRCPAR()   

	Local cAliasQry
	Local cQuery

	cQuery := "SELECT NJM_CODROM, NJM_DOCSER, NJM_DOCNUM "
	cQuery += "FROM "+RetSqlName("NJM")+" NJM "
	cQuery += "WHERE NJM.NJM_DOCNUM = '" + SF1->F1_DOC + "' "
	cQuery += "AND NJM.NJM_DOCSER = '" + SF1->F1_SERIE + "' "
	cQuery += "AND NJM.NJM_DOCESP = '" + SF1->F1_ESPECIE + "' "
	cQuery += "AND NJM.NJM_DOCEMI = '" + DToS(SF1->F1_EMISSAO) + "' "
	cQuery += "AND NJM.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)

	cAliasQry := GetNextAlias()

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	DbSelectArea(cAliasQry)
	(cAliasQry)->(DbGoTop())
	While (cAliasQry)->(!Eof())
		OGX145Reabre( xFilial("NJM"), (cAliasQry)->NJM_CODROM, (cAliasQry)->NJM_DOCSER, (cAliasQry)->NJM_DOCNUM )
		AGRDBSELSKIP(cAliasQry)
	EndDo
	(cAliasQry)->(dbCloseArea())

Return .T.


/** {Protheus.doc} OGX8DPVPAR
Rotina executada na eliminação do pedido de venda - Paraguai

@param:     Nil
@return:    lRet - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     29/05/2017
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGX8DPVPAR()   

	dbSelectArea( "NN5" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NN5" ) + SC5->C5_CODOPG ) .AND. !IsIncallStack("OGA430")

		dbSelectArea( "NN8" )
		NN8->(dbSetOrder(1))
		IF NN8->(dbSeek(xFilial('NN8') + NN5->(NN5_CODCTR+NN5_CODFIX) ))
			RecLock('NN8', .F.)
			NN8->NN8_QTDFIN		-= NN5->NN5_QTDFIN
			NN8->NN8_VLRFIN		-= NN5->NN5_VRFIXT
			NN8->NN8_FREFIN		-= NN5->NN5_FRETE
			NN8->NN8_SEGFIN		-= NN5->NN5_SEGURO
			NN8->NN8_DSPFIN		-= NN5->NN5_DESPES
			NN8->( MsUnlock() )
		EndIf

		dbSelectArea( "NN5" )
		If RecLock( "NN5", .f. )
			NN5->(dbDelete())
			NN5->(MsUnLock())
		Endif
	EndIf


Return .T.

/** {Protheus.doc} OGX8DCVPAR
Rotina executada na eliminação do pedido de compra - Paraguai

@param:     Nil
@return:    lRet - .t. - verdadeiro / .f. - falso
@author:    Equipe Agroindustria
@since:     29/05/2017
@Uso:       SIGAAGR - Originação de Grãos
*/
Function OGX8DPCPAR()   

	dbSelectArea( "NN5" )
	dbSetOrder( 1 )
	If dbSeek( xFilial( "NN5" ) + SC7->C7_CODOPG ) .AND. !IsIncallStack("OGA430")

		dbSelectArea( "NN8" )
		NN8->(dbSetOrder(1))
		IF NN8->(dbSeek(xFilial('NN8') + NN5->(NN5_CODCTR+NN5_CODFIX) ))
			RecLock('NN8', .F.)
			NN8->NN8_QTDFIN		-= NN5->NN5_QTDFIN
			NN8->NN8_VLRFIN		-= NN5->NN5_VRFIXT
			NN8->NN8_FREFIN		-= NN5->NN5_FRETE
			NN8->NN8_SEGFIN		-= NN5->NN5_SEGURO
			NN8->NN8_DSPFIN		-= NN5->NN5_DESPES
			NN8->( MsUnlock() )
		EndIf

		dbSelectArea( "NN5" )
		If RecLock( "NN5", .f. )
			NN5->(dbDelete())
			NN5->(MsUnLock())
		Endif
	EndIf

Return .T.
