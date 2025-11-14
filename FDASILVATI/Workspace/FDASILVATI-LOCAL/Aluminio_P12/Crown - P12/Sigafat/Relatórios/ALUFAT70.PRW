#INCLUDE "rwmake.ch"                
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#include 'Ap5Mail.ch'
#include "TOTVS.CH"

#xtranslate _cTRACO_BOLD1  => _oPrn:Line( _nLinha - 1 , 0010  , _nLinha - 1 , 3500 ) ; //2340 
; _oPrn:Line( _nLinha     , 10 , _nLinha     , 3500 ) ;
; _oPrn:Line( _nLinha + 1 , 10 , _nLinha + 1 , 3500 )

#xtranslate _cTRACO_NORMAL  => _oPrn:Line( _nLinha     , 0010 , _nLinha     , 3500 )   

#xtranslate _cTRACO_QUADRAC => _oPrn:Line( _nLinha     , 1010 , _nLinha      ,1060)
#xtranslate _cTRACO_QUADRAD => _oPrn:Line( _nLinha     , 1060 , _nLinha + 50 ,1060)
#xtranslate _cTRACO_QUADRAE => _oPrn:Line( _nLinha     , 1010 , _nLinha + 50 ,1010)
#xtranslate _cTRACO_QUADRAB => _oPrn:Line( _nLinha + 50, 1010 , _nLinha + 50 ,1060)
                                                                           
#xtranslate _cTRACO_QUADRAC1 => _oPrn:Line( _nLinha     ,1300 , _nLinha      ,1350)
#xtranslate _cTRACO_QUADRAD1 => _oPrn:Line( _nLinha     ,1350 , _nLinha + 50 ,1350)
#xtranslate _cTRACO_QUADRAE1 => _oPrn:Line( _nLinha     ,1300 , _nLinha + 50 ,1300)
#xtranslate _cTRACO_QUADRAB1 => _oPrn:Line( _nLinha + 50,1300 , _nLinha + 50 ,1350)

#xtranslate _cTRACO_QUADRAC2 => _oPrn:Line( _nLinha         ,400  , _nLinha        ,2900)
#xtranslate _cTRACO_QUADRAD2 => _oPrn:Line( _nLinha         ,2900 , _nLinha + 1900 ,2900)
#xtranslate _cTRACO_QUADRAE2 => _oPrn:Line( _nLinha         ,400  , _nLinha + 1900 , 400)
#xtranslate _cTRACO_QUADRAB2 => _oPrn:Line( _nLinha + 1900  ,400  , _nLinha + 1900 ,2900)                                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT70  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio de Acerto Cambial Projeto Produtos Novos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFAT -Faturamento - Alumínio					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³   Materiais/Distribuicao/Logistica      	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³Chamado : 208014 Projeto A024/10              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³02/01/12³ Chamado 234851: Passa a linha correta que o  ³±±
±±³               ³        ³ usuario esta posicionado na funcao GravTel() ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³28/03/12³ Projeto A005/12 - Chamado: 240843            ³±±
±±³               ³        ³ Exporta Relatorio para para Excel            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³04/05/12³ Projeto A003/12 - Chamado: 243176            ³±±
±±³               ³        ³ Inclusao das colunas valor do frete e valor  ³±±
±±³               ³        ³ do produto									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³07/12/12³ Projeto A002/12 - Chamado: 258820            ³±±
±±³               ³        ³ Tratamento para recolhimentos dos impostos   ³±±
±±³               ³        ³ pis e cofins como rebate					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³21/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299	  ³±±
±±³               ³        ³Ajuste de dbseek apos compartilhamento do ca- ³±±
±±³               ³        ³dastro de clientes, fornecedores e transporta-³±±
±±³               ³        ³doras										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³01/05/13³ CHAMADO 269391							      ³±±
±±³               ³        ³Ajuste por empresa para cliente compartilhado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³20/08/13³ Projeto A016/13 - Chamado: 278198            ³±±
±±³               ³        ³ Alteracao da montagem da GetDados na funcao  ³±±
±±³               ³        ³ TELFAT70 que usava TCBrowse p/ MsNewGetDados ³±±
±±³               ³        ³ para incluir a opcao de consulta F3 no campo ³±±
±±³               ³        ³ tabela de preco							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane      ³06/12/13³ Chamado 283605 - Verifica se gera financeiro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³17/03/14³ Trata TES com CFOP de devolucao de vendas    ³±±
±±³               ³        ³ CHAMADO 291473                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³25/07/14³ Projeto A018/13 - Chamado: 268694            ³±±
±±³               ³        ³ Aumento do campo Codigo da Tabela de Precos  ³±±
±±³               ³        ³ para 6 posicoes                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³03/09/14³ RETIRADO O FILTRO PARA CFOP DA TES           ³±±
±±³               ³        ³ CHAMADO: 304218                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

USER FUNCTION ALUFAT70(_cNumx,_lImprime,_lCalcula,_lEmail)

SetPrvt("_cNumx,_cQuery,_nPag,_nPagAnt,_cNomeArq,_aCampos,_lImprime,_lCalcula,_lEmail")

Default _cNumx     := Space(06)
Default _lImprime  := .T.
Default _lCalcula  := .T.
Default _lEmail    := .T.
Private _oNum     
Private _cNum      := Space(06)
Private _aVetorFilial := {}
Private _aVetorEmp    := {}
Private _aQtdTam      := {}
Private _aTabGrupo    := {}   
Private _dVencCamb    := Ctod("00/00/00")
Private _nValPtax     := 0
Private _nValFre      := 0
Private _cCodCli      := Space(06)
Private _cLojaCli     := Space(02)        
Private _bQebra    := .T.
Private _bTcq      := .T.
Private _nAliqIcm  := 0
Private _nTotQL    := 0
Private _nTotQT    := 0
Private _nTotCIPL  := 0
Private _nTotSIPL  := 0
Private _nTotSIRL  := 0
Private _nTotACL   := 0
Private _nTotCIPT  := 0
Private _nTotSIPT  := 0
Private _nTotSIRT  := 0
Private _nTotACT   := 0
Private _nTotFrete := 0
Private _nTotGeral := 0
Private _cQuery   := ''
Private _cQueryw  := ''
Private _cQueryD1 := ''
Private _cQueryD1w:= ''
Private _cEmpaux  := ''
Private _cFilaux  := ''
Private _nL       := 0
Private _nW       := 0
Private _nSeq     := '0'
Private _cExpExc  := ""
Private _aExpExc  := {}
Private _aDadosXls:= {}
Private _lImpCodPr:= .T.
Public  _lCalc    := _lCalcula

_cNomeArq   := ""
_nLinha      := 0
_nPag       := 0
_nPagAnt    := 0
_cNum := _cNumx 

TELFAT70(_cNum,_lImprime,_lEmail)

If _bTcq
	MsAguarde({|| FAT70FIL(_lImprime,_lCalcula,_lEmail) },"Aguarde","Este processamento poderá levar alguns minutos...")
	If _bTcq
		DBSelectArea("TRBD2")
		Dbclosearea()
		DBSelectArea("TRBD1")
		Dbclosearea()
		DBSelectArea("ACECAM")
		Use
		Ferase(_cNomeArq+".DTC")         // Elimina arquivos de Trabalho
		Ferase(_cNomeArq+OrdBagExt())    // Elimina arquivos de Trabalho
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FAT70FIL ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Filtra as NF para geracao do relatorio                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Michele     ³17/08/11³Tratativa para que o total real s/ imp. não      ³±±
±±³            ³        ³saia zerado quando a NF for de Complemento.      ³±±
±±³            ³        ³Chamado 222982                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³02/04/12³Tratativa para que o total real s/ imp. não      ³±±
±±³            ³        ³saia zerado quando a NF de devoluçao da nota de  ³±±
±±³            ³        ³complemento. chamado 241117                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano     ³17/03/14³Trata TES com CFOP de devolucao de vendas        ³±±
±±³Guedes      ³        ³CHAMADO 291473                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FAT70FIL(_lImprime,_lCalcula,_lEmail)

Local _lCliExc := .T.

//Felipe (MRC) - 28/03/12 - Exporta para Excel
_aDadosXls := {}
_lImpCodPr := .T.

//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

For _nx := 1 to Len(_aVetorEmp)
	if !Empty(_aVetorEmp[_nx,5])
	   AADD(_aVetorFilial, { _aVetorEmp[_nx,1],_aVetorEmp[_nx,2],_aVetorEmp[_nx,5],NIL,NIL,NIL,NIL,NIL } )
	Endif   
Next _nx

For _nx := 1 to Len(_aVetorFilial)
	if !Empty(_aVetorFilial[_nx,1])
		_cQuery  := "SELECT * FROM SZR" + _aVetorFilial[_nx,1] + "0 WHERE ZR_FILIAL = '" + _aVetorFilial[_nx,2] + "' AND ZR_CODTAB = '" + _aVetorFilial[_nx,3] + "' AND D_E_L_E_T_ <> '*'"
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSZR", .F., .F. )
		DbSelectArea("TRBSZR")
		DbGoTop()
		If !EOF()
		   _aVetorFilial[_nx,4] := TRBSZR->ZR_CLIENTE
		   _aVetorFilial[_nx,5] := TRBSZR->ZR_LOJACLI
		   _aVetorFilial[_nx,6] := TRBSZR->ZR_DATADE
		   _aVetorFilial[_nx,7] := TRBSZR->ZR_DATAATE
		   _aVetorFilial[_nx,8] := TRBSZR->ZR_PTAX
		Else
			MsgStop("Tabela digitada nao encontrada em " + _aVetorFilial[_nx,3] + " verifique" )
			_bTcq := .F.
			Return
		Endif
	    DbCloseArea()
	Endif
Next _nx


For _ny := 1 to Len(_aVetorFilial)
	if !Empty(_aVetorFilial[_ny,1])
	
		//Felipe - 01/05/2013 - Ajuste por empresa para cliente compartilhado
		//Cristiane - 06/12/13 - Tratar notas que gera financeiro
		If Alltrim(_aVetorFilial[_ny,1]) == "03"
			_lCliExc := .F.
		Else
			_lCliExc := .T.
		EndIf
	
	    _cQueryD1 := "SELECT '" + _aVetorFilial[_ny,1] + "' AS EMP,BM_FILIAL,BM_GRUPO,BM_DESC,BM_A_TIPO,BM_A_TAM,PBS_A_PRUS,PBS_A_PRRL, "
	    _cQueryD1 += "D1_COD,D1_GRUPO,D1_FORNECE,D1_DOC,D1_DTDIGIT,D1_QUANT,D1_TOTAL,D1_VALICM,D1_VALIMP5,D1_VALIMP6,D1_PICM,BM_A_REIP,BM_A_RECOP "
	    _cQueryD1 += "FROM SBM" + _aVetorFilial[_ny,1] + "0 SBM "
	    _cQueryD1 += "INNER JOIN SD1" + _aVetorFilial[_ny,1] + "0 SD1 ON "
	    _cQueryD1 += "D1_FILIAL  = BM_FILIAL  AND "
	    _cQueryD1 += "D1_TIPO = 'D'           AND "
	    _cQueryD1 += "D1_GRUPO = BM_GRUPO     AND "
	    _cQueryD1 += "D1_DTDIGIT BETWEEN '" + _aVetorFilial[_ny,6] + "' AND '" + _aVetorFilial[_ny,7] + "' AND " 
	    _cQueryD1 += "D1_FORNECE = '" + _aVetorFilial[_ny,4] + "' AND "
	    _cQueryD1 += "D1_LOJA    = '" + _aVetorFilial[_ny,5] + "' "	    
	    _cQueryD1 += "INNER JOIN SF4" + _aVetorFilial[_ny,1] + "0 SF4 ON "
   	    _cQueryD1 += "D1_FILIAL  = F4_FILIAL  AND "
   	    _cQueryD1 += "D1_TES     = F4_CODIGO  AND "
   	    _cQueryD1 += "F4_DUPLIC  = 'S'  AND "
   	     // RICARDO LIMA - 03/09/14, RETIRADO FILTRO
   	   //--------------------------------------------------------------------------------------------------
		// Adriano Guedes chamado 291473 em 17/03/2014 INLUSO INNER COM A SF4, PARA FILTRAR CF DE DEVOLUCAO 
		// _cQueryD1 += "F4_CF NOT IN ('1201','1202','1203','1204','1205','1206','1207','1208','1209') AND "
		//--------------------------------------------------------------------------------------------------
	    _cQueryD1 += "SF4.D_E_L_E_T_ = ' ' "
	    _cQueryD1 += "INNER JOIN PBS" + _aVetorFilial[_ny,1] + "0 PBS ON "
	    _cQueryD1 += "D1_FILIAL  = PBS_FILIAL  AND "
	    _cQueryD1 += "PBS_A_CODT = '" + _aVetorFilial[_ny,3] + "' AND "
	    _cQueryD1 += "PBS_A_CODG = BM_GRUPO "
	    _cQueryD1 += "WHERE "
	    _cQueryD1 += "BM_FILIAL = '"+ _aVetorFilial[_ny,2] + "' AND "
	    _cQueryD1 += "BM_A_TIPO IN ('T','L')  AND "
	    _cQueryD1 += "SD1.D_E_L_E_T_ = ' '    AND "
	    _cQueryD1 += "PBS.D_E_L_E_T_ = ' '    AND "
	    _cQueryD1 += "SBM.D_E_L_E_T_ = ' ' "


		if Empty(_cQueryD1w)
			_cQueryD1w := _cQueryD1
		Else
			_cQueryD1w += " Union " + _cQueryD1
		Endif
	    
		_cQuery  := "SELECT '" + _aVetorFilial[_ny,1] + "' AS EMP,BM_FILIAL,BM_GRUPO,BM_DESC,BM_A_TIPO,BM_A_TAM,BM_A_REIP,BM_A_RECOP,A1_NREDUZ,ZH_ALIQICM,PBS_A_PVUS,PBS_A_PRUS,PBS_A_PRRL, SD2.* "
		_cQuery  += "FROM SBM" + _aVetorFilial[_ny,1] + "0 SBM "
		_cQuery  += "INNER JOIN SD2" + _aVetorFilial[_ny,1] + "0 SD2 ON "
		_cQuery  += "D2_FILIAL  = BM_FILIAL  AND "
		_cQuery  += "D2_GRUPO   = BM_GRUPO "		
		_cQuery  += "INNER JOIN SZS" + _aVetorFilial[_ny,1] + "0 SZS ON "
		_cQuery  += "ZS_FILIAL  = D2_FILIAL  AND "
		_cQuery  += "ZS_CODPRO  = D2_COD     AND "
		_cQuery  += "ZS_CODTAB  = '" + _aVetorFilial[_ny,3] + "' "
		_cQuery  += "INNER JOIN SZR" + _aVetorFilial[_ny,1] + "0 SZR ON "
		_cQuery  += "ZR_FILIAL  = ZS_FILIAL  AND "
		_cQuery  += "ZR_CODTAB  = ZS_CODTAB  AND "
		_cQuery  += "ZR_CLIENTE = D2_CLIENTE AND "
		_cQuery  += "ZR_LOJACLI = D2_LOJA    AND "
		_cQuery  += "D2_EMISSAO BETWEEN ZR_DATADE AND ZR_DATAATE "
		_cQuery  += "INNER JOIN SF4" + _aVetorFilial[_ny,1] + "0 SF4 ON "
		_cQuery  += "D2_FILIAL  = F4_FILIAL  AND "
		_cQuery  += "D2_TES     = F4_CODIGO  AND "
		_cQuery  += "F4_DUPLIC  = 'S' "
		// RICARDO LIMA - 03/09/14
		//--------------------------------------------------------------------------------------------------
		// Adriano Guedes chamado 291473 em 17/03/2014 INLUSO INNER COM A SF4, PARA FILTRAR CF DE DEVOLUCAO 
		// _cQuery  += "F4_CF NOT IN ('1201','1202','1203','1204','1205','1206','1207','1208','1209') "
		//--------------------------------------------------------------------------------------------------
		_cQuery  += "INNER JOIN SA1" + _aVetorFilial[_ny,1] + "0 SA1 ON "
		//Felipe - 21/03/13 - Ajuste do dbseek passando xFilial do SA1
		If _lCliExc
			_cQuery  += "D2_FILIAL  = A1_FILIAL  AND "
		EndIf
		_cQuery  += "D2_CLIENTE = A1_COD "
		_cQuery  += "INNER JOIN SZH" + _aVetorFilial[_ny,1] + "0 SZH ON "
		_cQuery  += "D2_FILIAL  = ZH_FILIAL  AND "
		_cQuery  += "D2_EST     = ZH_ESTDEST "
		_cQuery  += "INNER JOIN PBS" + _aVetorFilial[_ny,1] + "0 PBS ON "
		_cQuery  += "D2_FILIAL  = PBS_FILIAL AND "
		_cQuery  += "ZR_CODTAB  = PBS_A_CODT AND "
		_cQuery  += "BM_GRUPO   = PBS_A_CODG "
		_cQuery  += "WHERE "
		_cQuery  += "BM_FILIAL = '"+ _aVetorFilial[_ny,2] + "' AND "
		_cQuery  += "BM_A_TIPO IN ('T','L')  AND "
		_cQuery  += "SD2.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SZS.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SZR.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SBM.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SF4.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SA1.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "PBS.D_E_L_E_T_ = ' '    AND "
		_cQuery  += "SZH.D_E_L_E_T_ = ' ' "
		if Empty(_cQueryw)
			_cQueryw := _cQuery
		Else
			_cQueryw += " Union " + _cQuery
		Endif
	Endif
Next _ny
    
if Empty(_cQueryw) 
   MsgStop("Tabela Nao montada Verifique ")
   _bTcq := .F.
   Return Nil
Endif

_cQueryD1w += " ORDER BY 6"   
memowrit("\system\Query\alufat70"+cEmpant+"D1.sql",_cQueryD1w)//monta query de sql
_cQueryD1w  := ChangeQuery(_cQueryD1w)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryD1w), "TRBD1", .F., .F. )

_cQueryw += " ORDER BY 1,2,5"   
memowrit("\system\Query\alufat70"+cEmpant+"D2.sql",_cQueryw)//monta query de sql
_cQueryw  := ChangeQuery(_cQueryw)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryw), "TRBD2", .F., .F. )

_aCampos  := {}
AADD(_aCampos, { "EMPRESA" , "C",02,0})
AADD(_aCampos, { "FILIAL"  , "C",02,0})
AADD(_aCampos, { "TIPO"    , "C",01,0})    //L-LATA T-TAMPA
AADD(_aCampos, { "TAMPROD" , "C",04,0})
AADD(_aCampos, { "CODPRO"  , "C",15,0})
AADD(_aCampos, { "GRUPO"   , "C",04,0})
AADD(_aCampos, { "CODCLI"  , "C",06,0})
AADD(_aCampos, { "LOJACLI" , "C",03,0})
AADD(_aCampos, { "DESCLI"  , "C",30,0})
AADD(_aCampos, { "NUMNF"   , "C",09,0})
AADD(_aCampos, { "EMISSAO" , "C",08,0})
AADD(_aCampos, { "QUANT"   , "N",15,5})
AADD(_aCampos, { "TOTBRUTO", "N",15,5})
AADD(_aCampos, { "TOTLIQ"  , "N",15,5})
AADD(_aCampos, { "TOTREAL" , "N",15,5})
AADD(_aCampos, { "ACCAMBI" , "N",15,5})
AADD(_aCampos, { "PRECOVN" , "N",15,5})
AADD(_aCampos, { "PRECORL" , "N",15,5})
AADD(_aCampos, { "ALIQICM" , "N",05,2})
AADD(_aCampos, { "RECIPI"  , "C",01,0})
AADD(_aCampos, { "RECCOP"  , "C",01,0})
_cNomeArq := CriaTrab(_aCampos)
dbUseArea( .T.,,_cNomeArq, "ACECAM", .F. , .F. )

IndRegua("ACECAM",_cNomeArq,"TIPO+CODPRO+NUMNF",,,"Selecionando Registros...")


DBSelectArea("TRBD1")
DBGotop()
Do While !Eof()
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	ACECAM->EMPRESA  := TRBD1->EMP
	ACECAM->FILIAL   := TRBD1->BM_FILIAL
    ACECAM->TIPO     := TRBD1->BM_A_TIPO
    ACECAM->TAMPROD  := TRANSFORM(TRBD1->BM_A_TAM, "9999")
	ACECAM->CODPRO   := TRBD1->D1_COD
	ACECAM->GRUPO    := TRBD1->D1_GRUPO
	ACECAM->CODCLI   := TRBD1->D1_FORNECE
	ACECAM->NUMNF    := TRBD1->D1_DOC
    ACECAM->ALIQICM  := TRBD1->D1_PICM
    ACECAM->RECIPI   := TRBD1->BM_A_REIP
    ACECAM->RECCOP   := TRBD1->BM_A_RECOP
	ACECAM->EMISSAO  := TRBD1->D1_DTDIGIT
	ACECAM->QUANT    := TRBD1->D1_QUANT * -1
	ACECAM->TOTBRUTO := TRBD1->D1_TOTAL * -1
	ACECAM->TOTLIQ   := (TRBD1->D1_TOTAL  - TRBD1->D1_VALICM - TRBD1->D1_VALIMP5 - TRBD1->D1_VALIMP6) * -1 //TOTAL - ICMS - PIS - COFINS
    ACECAM->TOTREAL  :=  IF(ACECAM->QUANT <> 0, ((TRBD1->PBS_A_PRUS * _nValPtax) + TRBD1->PBS_A_PRRL )  * ACECAM->QUANT, ACECAM->TOTLIQ)  //Cristiane(02/04/12)
	_nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == ACECAM->TAMPROD .AND. Trim(x[4]) == ACECAM->TIPO}  ) 
    if _nX == 0
	   Aadd( _aQtdTam, { ACECAM->TAMPROD, ACECAM->QUANT , 0 , ACECAM->TIPO  }  )
	Else
	   _aQtdTam[_nX,2] := _aQtdTam[_nX,2] + ACECAM->QUANT
	Endif   
	_nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == ACECAM->TIPO+"999" .AND. Trim(x[4]) == ACECAM->TIPO}  ) 
    if _nX == 0
	   Aadd( _aQtdTam, { ACECAM->TIPO+"999", ACECAM->QUANT , 0 , ACECAM->TIPO  }  )
	Else
	   _aQtdTam[_nX,2] := _aQtdTam[_nX,2] + ACECAM->QUANT
	Endif   
	//Grava o acerto cambial
	ACECAM->ACCAMBI := ACECAM->TOTREAL -  ACECAM->TOTLIQ
	MsUnlock()
	DBSelectArea("TRBD1")
	DBSkip()
Enddo

DBSelectArea("TRBD2")
DBGotop()
Do While !Eof()
	DbSelectArea("ACECAM")
	Reclock("ACECAM",.T.)
	ACECAM->EMPRESA  := TRBD2->EMP
	ACECAM->FILIAL   := TRBD2->D2_FILIAL
    ACECAM->TIPO     := TRBD2->BM_A_TIPO
    ACECAM->TAMPROD  := TRANSFORM(TRBD2->BM_A_TAM, "9999")
	ACECAM->CODPRO   := TRBD2->D2_COD
	ACECAM->GRUPO    := TRBD2->D2_GRUPO
	ACECAM->CODCLI   := TRBD2->D2_CLIENTE
	ACECAM->DESCLI   := SUBSTR(TRBD2->A1_NREDUZ,1,15)
    ACECAM->ALIQICM  := TRBD2->ZH_ALIQICM
    ACECAM->RECIPI   := TRBD2->BM_A_REIP
    ACECAM->RECCOP   := TRBD2->BM_A_RECOP
    ACECAM->PRECOVN  := TRBD2->PBS_A_PVUS
    ACECAM->PRECORL  := TRBD2->PBS_A_PRUS
	ACECAM->NUMNF    := TRBD2->D2_DOC
	ACECAM->EMISSAO  := TRBD2->D2_EMISSAO
	ACECAM->QUANT    := TRBD2->D2_QUANT
	ACECAM->TOTBRUTO := TRBD2->D2_TOTAL  
	If TRBD2->D2_VALICM = 0
	    //Calcula ICMS na NF de fat. consignado onde o mesmo e zero
		ACECAM->TOTLIQ   := TRBD2->D2_TOTAL  - ( TRBD2->D2_TOTAL * (TRBD2->ZH_ALIQICM/100) )  - TRBD2->D2_VALIMP5 - TRBD2->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	Else
		ACECAM->TOTLIQ   := TRBD2->D2_TOTAL  - TRBD2->D2_VALICM                                - TRBD2->D2_VALIMP5 - TRBD2->D2_VALIMP6 //TOTAL - ICMS - PIS - COFINS
	EndIf
    ACECAM->TOTREAL := IF(ACECAM->QUANT <> 0, ((TRBD2->PBS_A_PRUS * _nValPtax) + TRBD2->PBS_A_PRRL)  * ACECAM->QUANT, ACECAM->TOTLIQ)       //Michele (17-08-11)
	_nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == ACECAM->TAMPROD .AND. Trim(x[4]) == ACECAM->TIPO}  ) 
    if _nX == 0
	   Aadd( _aQtdTam, { ACECAM->TAMPROD, ACECAM->QUANT , 0 , ACECAM->TIPO  }  )
	Else
	   _aQtdTam[_nX,2] := _aQtdTam[_nX,2] + QUANT
	Endif   
	_nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == ACECAM->TIPO+"999" .AND. Trim(x[4]) == ACECAM->TIPO}  ) 
    if _nX == 0
	   Aadd( _aQtdTam, { ACECAM->TIPO+"999", ACECAM->QUANT , 0 , ACECAM->TIPO  }  )
	Else
	   _aQtdTam[_nX,2] := _aQtdTam[_nX,2] + ACECAM->QUANT
	Endif   
	ACECAM->ACCAMBI := ACECAM->TOTREAL -  ACECAM->TOTLIQ
	MsUnlock()
	DBSelectArea("TRBD2")
	DBSkip()
Enddo

DBSelectArea("ACECAM")
DBGotop()
If  EOF()
	MSGSTOP("Nao ha dados a serem gerados com estes parametros.")
	Return nil
Endif

IndRegua("ACECAM",_cNomeArq,"TIPO+FILIAL+CODPRO+NUMNF",,,"Selecionando Registros...")


If _lImprime
   _oPrn:= TMSPrinter():New("Relatorio de Acerto Cambial")
   _oPrn:SetLandscape()      //SetPorTrait - SetLandscape()
   _oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
   _oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
   _oFont3    := TFont():New("Courier New",9,10,.F.,.T.,5,.F.,5,.T.,.F.)
   _oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
   _oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
   _oPrn :StartPage()
   FAT70CAB()
   _oPrn:Say( _nLinha ,0010 , ACECAM->CODPRO                                 , _oFont3 )
Endif

DBSelectArea("ACECAM")
DBGotop()
_cCabAnt := ACECAM->CODPRO
_nVlIPI  := 0
_nVlPCof := 0
Do While !EOF()
	If ACECAM->TIPO = 'L'
		_nTotQL   := _nTotQL   + ACECAM->QUANT
		_nTotCIPL := _nTotCIPL + ACECAM->TOTBRUTO
		_nTotSIPL := _nTotSIPL + ACECAM->TOTLIQ
		_nTotSIRL := _nTotSIRL + ACECAM->TOTREAL
		_nTotACL  := _nTotACL  + ACECAM->ACCAMBI
	Else
		_nTotQT   := _nTotQT   + ACECAM->QUANT
		_nTotCIPT := _nTotCIPT + ACECAM->TOTBRUTO
		_nTotSIPT := _nTotSIPT + ACECAM->TOTLIQ
		_nTotSIRT := _nTotSIRT + ACECAM->TOTREAL
		_nTotACT  := _nTotACT  + ACECAM->ACCAMBI
		If RECIPI == 'S'
			//Calcula valor da recuperacao do IPI
			_nAliqIcm   := ALIQICM
			_nIpiReal   := (PRECORL / _aVetorFilial[1,8])    * PBQ->PBQ_A_IPIP / 100
			_nVlRepasse := (_nIpiReal - PBQ->PBQ_A_IPID)     * PBQ->PBQ_A_REPP / 100
			_nVlIPI     += (_nVlRepasse * ACECAM->QUANT)
		Endif
		If RECCOP == 'S'
			//Calculo valor da recuperacao do Pis/Cofins
			_nAliqIcm   := ALIQICM
			_nPcofDev   := PRECOVN / (1-(ALIQICM/100)-(PBQ->PBQ_A_PCOF/100)) * (PBQ->PBQ_A_PCOF/100)
			_nPcofReal  := PRECOVN / (1-(ALIQICM/100)-(PBQ->PBQ_A_PCOC/100)) * (PBQ->PBQ_A_PCOC/100)
			_nVlRepasse := (_nPcofReal - _nPcofDev - PBQ->PBQ_A_PCOD) * PBQ->PBQ_A_REPP / 100
			_nVlPCof    += (_nVlRepasse * ACECAM->QUANT)
		Endif
	EndIf
	If _lImprime
		
		If _nPag = 0 .or. _nLinha > 2310 //2410
			FAT70CAB()
		Endif
		If ACECAM->CODPRO <> _cCabAnt
		
			//Felipe (MRC) - 28/03/12 - Exporta para Excel - Flag que vai Imprimir o codigo para gravar no array Excel
			_lImpCodPr := .T.
			
			If _nPag = _nPagAnt
				If _nPag = 0 .or. _nLinha > 2310  //2410
					FAT70CAB()
				Endif
				_nLinha += 70
			EndIf
			If ACECAM->TIPO = 'T' .AND. _bQebra
				
				If _nPag = 0 .or. _nLinha > 2410
					FAT70CAB()
				Endif
				_oPrn:Say( _nLinha , 0010 , "TOTAL LATA"                                   , _oFont2 )
				_oPrn:Say( _nLinha , 0750 , Transform(_nTotQL      , "@E 99,999,999.99999") , _oFont2 )
				_oPrn:Say( _nLinha , 1250 , Transform(_nTotCIPL    , "@E 99,999,999.99999") , _oFont2 )
				_oPrn:Say( _nLinha , 1750 , Transform(_nTotSIPL    , "@E 99,999,999.99999") , _oFont2 )
				_oPrn:Say( _nLinha , 2250 , Transform(_nTotSIRL    , "@E 99,999,999.99999") , _oFont2 )
				_oPrn:Say( _nLinha , 2750 , Transform(_nTotACL     , "@E 99,999,999.99999") , _oFont2 )
				_nLinha += 70
				_cTRACO_NORMAL
				_nLinha += 70
				_oPrn:Say( _nLinha ,0010  , "TAMPAS"                                       , _oFont2 )
				_bQebra := .F.
				_nLinha += 70
				_oPrn:Say( _nLinha ,0010  , ACECAM->CODPRO                                 , _oFont3 )
				
				//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
				Aadd(_aDadosXls , { "TOTAL LATA" ,; 
									" "          ,;
									" "          ,;
									Transform(_nTotQL   , "@E 99,999,999.99999") ,;
									Transform(_nTotCIPL , "@E 99,999,999.99999") ,;
									Transform(_nTotSIPL , "@E 99,999,999.99999") ,;
									Transform(_nTotSIRL , "@E 99,999,999.99999") ,;
									Transform(_nTotACL  , "@E 99,999,999.99999") })
				
			Else
				_oPrn:Say( _nLinha ,0010  , ACECAM->CODPRO                                 , _oFont3 )
			EndIf
			_cCabAnt := ACECAM->CODPRO
		Else
			_cCabAnt := ACECAM->CODPRO
		EndIf
		_oPrn:Say( _nLinha , 0205 , ACECAM->NUMNF                                     , _oFont3 )
		_oPrn:Say( _nLinha , 0500 , SUBSTR(ACECAM->EMISSAO,7,2)+"/"+SUBSTR(ACECAM->EMISSAO,5,2)+"/"+SUBSTR(ACECAM->EMISSAO,1,4) , _oFont3 )
		_oPrn:Say( _nLinha , 0800 , Transform(ACECAM->QUANT    , "@E 999,999.99999")   , _oFont3 )
		_oPrn:Say( _nLinha , 1250 , Transform(ACECAM->TOTBRUTO , "@E 9,999,999.99999") , _oFont3 )
		_oPrn:Say( _nLinha , 1750 , Transform(ACECAM->TOTLIQ   , "@E 9,999,999.99999") , _oFont3 )
		_oPrn:Say( _nLinha , 2250 , Transform(ACECAM->TOTREAL  , "@E 9,999,999.99999") , _oFont3 )
		_oPrn:Say( _nLinha , 2750 , Transform(ACECAM->ACCAMBI  , "@E 9,999,999.99999") , _oFont3 )
		_nPagAnt := _nPag
		_nLinha += 50
	Endif

	//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
	Aadd(_aDadosXls , { Iif(_lImpCodPr,ACECAM->CODPRO," ") ,; 
						ACECAM->NUMNF ,;
						SUBSTR(ACECAM->EMISSAO,7,2) + "/" + SUBSTR(ACECAM->EMISSAO,5,2) + "/" + SUBSTR(ACECAM->EMISSAO,1,4) ,;
						Transform(ACECAM->QUANT   , "@E 999,999.99999")   ,;
						Transform(ACECAM->TOTBRUTO, "@E 9,999,999.99999") ,;
						Transform(ACECAM->TOTLIQ  , "@E 9,999,999.99999") ,;
						Transform(ACECAM->TOTREAL , "@E 9,999,999.99999") ,;
						Transform(ACECAM->ACCAMBI , "@E 9,999,999.99999") })
  
		_lImpCodPr := .F.
	
	DbSkip()
Enddo
If _lImprime
	
	_nLinha += 70
	If _nPag = 0 .or. _nLinha > 2310 //2410
		FAT70CAB()
	Endif
	
	_oPrn:Say( _nLinha , 0010 , "TOTAL LATA"                                   , _oFont2 )
	_oPrn:Say( _nLinha , 0750 , Transform(_nTotQL      , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 1250 , Transform(_nTotCIPL    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 1750 , Transform(_nTotSIPL    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 2250 , Transform(_nTotSIRL    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 2750 , Transform(_nTotACL     , "@E 99,999,999.99999") , _oFont2 )
	_nLinha += 70
	
	//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
	Aadd(_aDadosXls , { "TOTAL LATA" ,; 
						" "          ,;
						" "          ,;
						Transform(_nTotQL   , "@E 99,999,999.99999") ,;
						Transform(_nTotCIPL , "@E 99,999,999.99999") ,;
						Transform(_nTotSIPL , "@E 99,999,999.99999") ,;
						Transform(_nTotSIRL , "@E 99,999,999.99999") ,;
						Transform(_nTotACL  , "@E 99,999,999.99999") })
	
	_oPrn:Say( _nLinha , 0010 , "TOTAL TAMPA"                                  , _oFont2 )
	_oPrn:Say( _nLinha , 0750 , Transform(_nTotQT      , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 1250 , Transform(_nTotCIPT    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 1750 , Transform(_nTotSIPT    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 2250 , Transform(_nTotSIRT    , "@E 99,999,999.99999") , _oFont2 )
	_oPrn:Say( _nLinha , 2750 , Transform(_nTotACT     , "@E 99,999,999.99999") , _oFont2 )
	_nLinha += 70


	//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
	Aadd(_aDadosXls , { "TOTAL TAMPA" ,; 
						" "           ,;
						" "           ,;
						Transform(_nTotQT   , "@E 99,999,999.99999") ,;
						Transform(_nTotCIPT , "@E 99,999,999.99999") ,;
						Transform(_nTotSIPT , "@E 99,999,999.99999") ,;
						Transform(_nTotSIRT , "@E 99,999,999.99999") ,;
						Transform(_nTotACT  , "@E 99,999,999.99999") })
	
	_cTRACO_NORMAL
	_nLinha += 70
	
	If _nPag = 0 .or. _nLinha > 2310 //2410
		FAT70CAB()
	Endif
Endif

_nTotFrete := _nTotQL * _nValFre
_nTotGeral := _nTotFrete + _nTotACT + _nTotACL

If _lImprime
	
	_oPrn:Say( _nLinha , 0010 , "TOTAL FRETE"                                     , _oFont2 )
	_oPrn:Say( _nLinha , 0750 , Transform(_nTotFrete   , "@E 9,999,999,999.99999") , _oFont2 )
	
	//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
	Aadd(_aDadosXls , { "TOTAL FRETE" ,; 
						" "           ,;
						" "           ,;
						Transform(_nTotFrete , "@E 9,999,999,999.99999") ,;
						" " ,;
						" " ,;
						" " ,;
						" " })

	_nLinha += 70
	If _nPag = 0 .or. _nLinha > 2310 //2410
		FAT70CAB()
	Endif
	
	_oPrn:Say( _nLinha , 0010 , "TOTAL GERAL"                                       , _oFont2 )
	_oPrn:Say( _nLinha , 0750 , Transform(_nTotGeral     , "@E 9,999,999,999.99999") , _oFont2 )
	
	//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
	Aadd(_aDadosXls , { "TOTAL GERAL" ,; 
						" "           ,;
						" "           ,;
						Transform(_nTotGeral , "@E 9,999,999,999.99999") ,;
						" " ,;
						" " ,;
						" " ,;
						" " })	
	
	ImpCapa()
	
	_oPrn:EndPage()
	
	//Felipe (MRC) - 28/03/12 - Exporta para Excel
	If _cExpExc == "Sim"
		MsAguarde({|| FAT70EXC(_aDadosXls) },"Aguarde","Exportando Dados para o Excel...")
	EndIf
	
	_oPrn:Preview()

	_oFont1:End()
	_oFont2:End()
	_oFont3:End()
	_oFont4:End()
	_oFont5:End()
	
    If _lEmail
	   ACSendMail()
	Endif   
	
Endif

If _lCalcula
	CRWRebate(_cNumx)
Endif
MS_FLUSH()

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCapa  ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime a capa do relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ImpCapa

_oPrn:EndPage() 	 		                                      

_nLinha := 10
_oPrn:SayBitmap(_nLinha,010, "LGRL99.BMP" , 250, 50)
_oPrn:Say( _nLinha , 1300 , "ACERTO CAMBIAL - " + Alltrim(SM0->M0_FILIAL)   , _oFont2 )
_oPrn:Say( _nLinha , 2950 , "PAG........:"                                   , _oFont1 )
_oPrn:Say( _nLinha , 3100 , STRZERO(_nPag,3)                                , _oFont1 )
_nLinha += 80
_oPrn:Say( _nLinha , 10   , "De: "+Dtoc(Stod(_aVetorFilial[1,6]))+" Ate: "+Dtoc(Stod(_aVetorFilial[1,7]))  , _oFont1 )
_oPrn:Say( _nLinha , 1200 , "CLIENTE: " + SUBSTR(SA1->A1_NREDUZ,1,15)                    , _oFont2 )
_oPrn:Say( _nLinha , 2950 , "Emissao: "+DTOC(dDataBase)                                  , _oFont1 )
_nLinha += 60
_cTRACO_BOLD1
_nLinha += 60

_cTRACO_QUADRAC2
_cTRACO_QUADRAE2
_cTRACO_QUADRAD2
_cTRACO_QUADRAB2

_nLinha += 10
_oPrn:Say( _nLinha , 710  , "      P A R A M E T R O S  U T I L I Z A D O S" , _oFont2)
_nLinha += 100
_oPrn:Say( _nLinha , 710 , "DESCRICAO                 UNIDADE      REAL $Us    REAL $R    PREV $US    PREV $R" , _oFont4)
_nLinha += 80

//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
Aadd(_aDadosXls , { " " , " " , " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { "- PARAMETROS UTILIZADOS -" , " " , " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { "DESCRICAO" , "UNIDADE" , "REAL $Us" ,  "REAL $R" , "PREV $US" , "PREV $R" , " " , " " })
Aadd(_aDadosXls , { " " , " " , " " , " " , " " , " " , " " , " " })

For x := 1 to Len(_aVetorFilial)
	if !Empty(_aVetorFilial[x,3])
	   _oPrn:Say( _nLinha , 710 , "Tabela Precos " + ;
	   Alltrim(Posicione("SM0",1, _aVetorFilial[x,1]+_aVetorFilial[x,2], "M0_FILIAL"));
	    + ": " + _aVetorFilial[x,3] , _oFont4)
	    
		//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
		Aadd(_aDadosXls , { "Tabela Precos " ,; 
		                     Alltrim(Posicione("SM0",1, _aVetorFilial[x,1]+_aVetorFilial[x,2], "M0_FILIAL")) + ": " ,;
		                     _aVetorFilial[x,3] ,;
		                     " " , " " , " " , " " , " " })
		_nLinha += 80
		_cQuery  := "SELECT * FROM PBS" + _aVetorFilial[x,1] + "0 PBS "
		_cQuery  += "INNER JOIN	SBM" + _aVetorFilial[x,1] + "0 SBM ON "	
		_cQuery  += "PBS_FILIAL = BM_FILIAL AND "		
		_cQuery  += "BM_GRUPO   = PBS_A_CODG AND "
		_cQuery  += "BM_A_TIPO IN ('T','L') "		
		_cQuery  += "WHERE PBS_FILIAL = '" + _aVetorFilial[x,2] + "' AND PBS_A_CODT = '" + _aVetorFilial[x,3] + "' AND PBS.D_E_L_E_T_ <> '*' AND SBM.D_E_L_E_T_ <> '*'"
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPBS", .F., .F. )
		DbSelectArea("TRBPBS")
 		DbGoTop()
		While !EOF()
              _oPrn:Say( _nLinha , 710 , TRBPBS->PBS_A_DESG + "US$/1000     " + ALLTRIM(Transform(TRBPBS->PBS_A_PRUS,"@E 9,999,999.99999")) ;
                                                                    + "   " + ALLTRIM(Transform(TRBPBS->PBS_A_PRRL,"@E 9,999,999.99999")) ;
                                                                    + "   " + ALLTRIM(Transform(TRBPBS->PBS_A_PVUS,"@E 9,999,999.99999")) ;
                                                                    + "   " + ALLTRIM(Transform(TRBPBS->PBS_A_PVRL,"@E 9,999,999.99999")), _oFont4)
              _nLinha += 60
              
			//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
			Aadd(_aDadosXls , { TRBPBS->PBS_A_DESG ,; 
		    	                 "US$/1000" ,;
		        	             ALLTRIM(Transform(TRBPBS->PBS_A_PRUS,"@E 9,999,999.99999")) ,;
		            	         ALLTRIM(Transform(TRBPBS->PBS_A_PRRL,"@E 9,999,999.99999")) ,;
		            	         ALLTRIM(Transform(TRBPBS->PBS_A_PVUS,"@E 9,999,999.99999")) ,;
		            	         ALLTRIM(Transform(TRBPBS->PBS_A_PVRL,"@E 9,999,999.99999")) ,;
		            	         " " , " " })
              
              DbSkip()
        Enddo
   	    DbCloseArea()
        _nLinha += 10
        _oPrn:Say( _nLinha , 710 , "PTAX:                        " + "R$          " + ALLTRIM(Transform(_nValPtax,"@E 9,999,999.99999")) + "               " + ALLTRIM(Transform(_aVetorFilial[x,8],"@E 9,999,999.99999")) , _oFont4)
        _nLinha += 80
        
		//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
		Aadd(_aDadosXls , { "PTAX:" ,; 
	    	                 "R$" ,;
	        	             ALLTRIM(Transform(_nValPtax,"@E 9,999,999.99999"))  ,;
	            	         " " ,;
	            	         ALLTRIM(Transform(_aVetorFilial[x,8],"@E 9,999,999.99999")) ,;
	            	         " " , " " , " " })
		Aadd(_aDadosXls , { " " , " " , " " , " " , " " , " " , " " , " " })	            	         
        
    Endif
Next x

_oPrn:Say( _nLinha , 710 , "Valor Frete:                 " + "R$/CARGA     " + ALLTRIM(Transform(_nValFre,"@E 9,999,999.99999")), _oFont4)
_nLinha += 250
_oPrn:Say( _nLinha , 1010 , "R E S U M O  V A L O R E S" , _oFont2)
_nLinha += 100
_oPrn:Say( _nLinha , 1010 , "Valor R$:                   " + ALLTRIM(Transform(_nTotGeral,"@E 9,999,999,999.99999")), _oFont4)
_nLinha += 60
_oPrn:Say( _nLinha , 1010 , "Valor US$:                  " + ALLTRIM(Transform(_nTotGeral/_nValPtax,"@E 9,999,999,999.99999")), _oFont4)
_nLinha += 200
_oPrn:Say( _nLinha , 1100 , "NCC"                , _oFont2)
_oPrn:Say( _nLinha , 1400 , "COMPLEMENTO PRECO"  , _oFont2)

//Felipe (MRC) - 28/03/12 - Exporta para Excel - Adiciona dados no array para exportar para Excel
Aadd(_aDadosXls , { "Valor Frete:" ,; 
   	                 "R$/CARGA" ,;
       	             ALLTRIM(Transform(_nValFre,"@E 9,999,999.99999")) ,;
           	         " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { " " , " " , " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { "- RESUMO DOS VALORES -" , " " , " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { "Valor R$:" ,; 
       	             ALLTRIM(Transform(_nTotGeral,"@E 9,999,999,999.99999")) ,;
           	         " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { "Valor US$:" ,; 
       	             ALLTRIM(Transform(_nTotGeral/_nValPtax,"@E 9,999,999,999.99999")) ,;
           	         " " , " " , " " , " " , " " , " " })
Aadd(_aDadosXls , { " " , " " , " " , " " , " " , " " , " " , " " })

If _nTotGeral < 0
	_oPrn:Say( _nLinha , 1020 , "X" , _oFont2)
	Aadd(_aDadosXls , { "|X| NCC" , "| | COMPLEMENTO PRECO" , " " , " " , " " , " " , " " , " " })
Else
	_oPrn:Say( _nLinha , 1310 , "X" , _oFont2)
	Aadd(_aDadosXls , { "| | NCC" , "|X| COMPLEMENTO PRECO" , " " , " " , " " , " " , " " , " " })	
EndIf

_cTRACO_QUADRAC
_cTRACO_QUADRAE
_cTRACO_QUADRAD
_cTRACO_QUADRAB

_cTRACO_QUADRAC1
_cTRACO_QUADRAE1
_cTRACO_QUADRAD1
_cTRACO_QUADRAB1

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FAT70CAB ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do relatorio                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FAT70CAB()

If _nLinha <> 0
    _oPrn:EndPage() 	 		
Endif
If _nPagAnt = 0
	_nPagAnt += 1
Else
	_nPagAnt := _nPag
Endif
_nPag    += 1
_nLinha   := 10
_oPrn:SayBitmap(_nLinha,010, "LGRL99.BMP" , 250, 50)
_oPrn:Say( _nLinha , 1300 , "ACERTO CAMBIAL - " + Alltrim(SM0->M0_FILIAL) , _oFont2 )
_oPrn:Say( _nLinha , 2950 , "PAG........:"                                 , _oFont1 )
_oPrn:Say( _nLinha , 3100 , STRZERO(_nPag,3)                                , _oFont1 )
_nLinha += 80
_oPrn:Say( _nLinha , 10   , "De: "+Dtoc(Stod(_aVetorFilial[1,6]))+" Ate: "+Dtoc(Stod(_aVetorFilial[1,7]))  , _oFont1 )
_oPrn:Say( _nLinha , 1200 , "CLIENTE: " + ACECAM->DESCLI                                 , _oFont2 )
_oPrn:Say( _nLinha , 2950 , "Emissao: "+DTOC(dDataBase)                                  , _oFont1 )
_nLinha += 60
FAT70QEB()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FAT70QEB ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime a quebra por produto                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FAT70QEB()
_nLinha += 30
_cTRACO_NORMAL
_nLinha += 20
_oPrn:Say( _nLinha , 0010 , "PRODUTO"                                      , _oFont2 )
_oPrn:Say( _nLinha , 0300 , "NF"                                           , _oFont2 )
_oPrn:Say( _nLinha , 0500 , "EMISSAO"                                      , _oFont2 )
_oPrn:Say( _nLinha , 0800 , "QUANTIDADE"                                   , _oFont2 )
_oPrn:Say( _nLinha , 1250 , "TOTAL C IMP P"                                , _oFont2 )
_oPrn:Say( _nLinha , 1750 , "TOTAL S IMP P"                                , _oFont2 )
_oPrn:Say( _nLinha , 2250 , "TOTAL S IMP R"                                , _oFont2 )
_oPrn:Say( _nLinha , 2750 , "ACERTO CAMBIAL"                               , _oFont2 )
_nLinha += 70
_cTRACO_NORMAL
_nLinha += 30

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ACSendMail³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia relatorio por e-mail                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ACSendMail()

Local _cServer   := "mail.crowncork.com.br"
Local _cAccount  := SPACE(20)
Local _cEnvia    := SPACE(100)
Local _cRecebe   := SPACE(100)
Local _cPassword := SPACE(20)
Local _lEnviado  := .f.
Local _cPath     := "\RELATO\CBV\COMERCIAL\ACAMBIAL\"
Local _nPag      := 1
Local _bTmp      := .T.
Local _catch     := {}
Local _cFiles    := ""
_cMensagem       := "Relatorio de Acerto Cambial, referente " + Dtoc(Stod(_aVetorFilial[1,6])) + " a " + Dtoc(Stod(_aVetorFilial[1,7]))

If MsgYesNo("Deseja Enviar o Relatorio Por E-Mail ?" ,"AVISO")
	
	@ 200,001 TO 380,380 DIALOG oACDlg TITLE OemToAnsi("Envio de Relatorio por E-mail" )
	@ 0.5,1 TO 6,23
	@ 1,2 Say "Destinatario: "   
	@ 1,7   Get _cRecebe Size 100,2
	@ 2,2 Say "Remetente:"
	@ 2,7 Get _cAccount Size 50,2
	@ 3,2 Say "Senha E-mail:"
	@ 3,7 Get _cPassword Size 50,2	
	@ 70,150 BMPBUTTON TYPE 01 ACTION Close(oACDlg)
	Activate Dialog oACDlg Centered          
	_cRecebe   := ALLTRIM(_cRecebe)
	_cAccount  := ALLTRIM(_cAccount)
	_cPassword := ALLTRIM(_cPassword)
	_cEnvia    := _cAccount + "@crowncork.com.br"
	
	If Empty(_cRecebe) .OR. Empty(_cAccount) .OR. Empty(_cPassword)
		MsgAlert("Nem todos os campos foram preenchidos. E-mail nao sera enviado.")
		Return
	Else
		MsgAlert("Sera enviado para " + _cRecebe)
	EndIf
	
	//DELETA TODOS ARQUIVOS EXISTENTES NO DIRETORIO
	While _bTmp
		If File (_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			FErase(_cPath+"ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End
	
	//GERA OS NOVOS ARQUIVOS
	_oPrn:SaveAllAsJpeg(_cPath+"ACAMBIAL",1700,1280,200)
	
	_nPag      := 1
	_bTmp      := .T.
    
   	//INSERE TODAS AS PAGINAS NO MESMO ARRAY
    While _bTmp
		If File (_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			AADD(_catch,_cPath + "ACAMBIAL_PAG" + ALLTRIM(Transform(_nPag,"99")) + ".JPG")
			_nPag := _nPag + 1
		Else
			_bTmp := .F.
		EndIf
	End

	If Empty(_catch)
		MsgAlert("Nao anexou nenhum arquivo. E-mail nao sera enviado.")
		Return
	EndIf

	CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassword Result _lConectou    

	If _lConectou
		MsgAlert("Conectado com servidor de E-Mail - " + _cServer)
	Endif   

	ConfirmMailRead( .T. )
    
    //O ANEXO NAO PODE SER UM ARRAY
    For nX:= 1 to Len(_catch) - 1
	     _cFiles := _cFiles + "," + _catch[nX] 
	Next
	 _cFiles := _catch[nX] + _cFiles 
	 
	SEND MAIL FROM _cEnvia;
		 TO _cRecebe;
	     SUBJECT "Relatorio de Acerto Cambial" ;
	     BODY _cMensagem ;
	     ATTACHMENT _cFiles;
		 RESULT _lEnviado  
	     
	If _lEnviado
		MsgAlert("Enviado E-Mail")
	Else
		_cMensagem := ""
		GET MAIL ERROR _cMensagem 
		Alert(_cMensagem)
	Endif

	DISCONNECT SMTP SERVER Result _lDisConectou

	If _lDisConectou
		MsgAlert("Desconectado com servidor de E-Mail - " + _cServer)
	Endif

	Return nil
Else
	Return nil
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CRWRebate ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava dados para o cadastro de Rebate (PBR)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CRWRebate(_cNum)

Local _nIpiReal   := 0
Local _nVlRepasse := 0
Local _nTLata   := 0
Local _nPcofDev := 0
Local _nTamReb1  := 0
Local _nVlReb3   := 0
Local _nVlReb4   := 0
Local _nTamReb2  := 0
Local _nPercLT2  := 0
Local _nPercTP2  := 0
Local _nTamReb3  := 0
Local _nPercLT3  := 0
Local _nPercTP3  := 0
Local _nTamReb4  := 0
Local _nPercLT4  := 0
Local _nPercTP4  := 0
Local _cDescrR1  := SPACE(15)
Local _cDescrR2  := SPACE(15)
Local _cDescrR3  := SPACE(15)
Local _cDescrR4  := SPACE(15)
Local _cProporc  := "N"
Local _nPropT12  := 100.00
Local _nPropT16  := 100.00
Local _cGeraAce  := 'S'
Local _nTotQtam  := 0
Local _cEmpXTab  := ''

For _nx := 1 to Len(_aVetorFilial)
    if !Empty(_aVetorFilial[_nx,1])
       _cEmpXTab += _aVetorFilial[_nx,1]+_aVetorFilial[_nx,2]+_aVetorFilial[_nx,3]
    Endif   
Next _nx

If MsgYesNo("Deseja Gravar dados para o Cadastro de Provisoes/Rebate ?" ,"AVISO")
	DbSelectArea("PBQ")
	DbSetOrder(1)
	If !DbSeek(xFilial("PBQ") + _cNum )
		MsgAlert("Processo de Rebate nao encontrado para este cliente.")
		Return
	Endif
	If RecLock("PBQ",.F.)
		PBQ->PBQ_A_STAT := "U"
		MsUnlock()
	Endif
	DbSelectArea("PBR")
	DbSetOrder(1)
	DbSeek(xFilial("PBR") + _cNum + StrZero(_nAno,4) + StrZero(_nMes,2) )
	While !EOF() .and. _cNum == PBR->PBR_A_NUM .and. (StrZero(_nAno,4) + StrZero(_nMes,2)) == STRZERO(PBR->PBR_A_AAMM,6)
		if !PBR->PBR_A_STAT $ 'F,T'
			If RecLock("PBR",.F.)
				PBR->PBR_A_PTAF := _aVetorFilial[1,8]
				PBR->PBR_A_VOLL := _nTotQL
				PBR->PBR_A_VOLT := _nTotQT
				PBR->PBR_A_PTAR := _nValPtax
				PBR->PBR_A_VFRE := _nValFre
				PBR->PBR_A_STAT := "C"
				if  Posicione("PBN",1, XFILIAL("PBN")+PBR->PBR_A_TIPO, "PBN_A_RECI") == 'S'
					PBR->PBR_A_VLIP := _nVlIpi  * -1
					PBR->PBR_A_VLCO := _nVlPCof * -1
					PBR->PBR_A_ALQI := _nAliqIcm
					PBR->PBR_A_CTRE := _cEmpXTab //Felipe (MRC) - 07/12/12 - Grava Campo
				Else
					PBR->PBR_A_VLIP := 0
					PBR->PBR_A_VLCO := 0
				Endif
				If PBR->PBR_A_SEQ == 'Z'
					PBR->PBR_A_VENR := _dVencCamb
					PBR->PBR_A_CTRE := _cEmpXTab
					PBR->PBR_A_TOTR := _nTotGeral * -1
					_cGeraAce := 'N'
				Else
					_nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) ==     TRANSFORM(PBR->PBR_A_TAMR, "9999") .AND. Trim(x[4]) == "L" } )
					If _nX == 0
					   _nX := ASCAN( _aQtdTam, { |x|  Trim(x[1]) ==     TRANSFORM(PBR->PBR_A_TAMR, "9999") .AND. Trim(x[4]) == "T" } )
                    Endif
					IF _nX > 0
						If PBR->PBR_A_PTAM == 0 .Or. PBR->PBR_A_PTAM == 100
							if _nX <> 0
								PBR->PBR_A_CTRE := _cEmpXTab
								_nT := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == "T"+"999" .AND. Trim(x[4]) == "T" } )
								_nL := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == "L"+"999" .AND. Trim(x[4]) == "L" } )
								_nTotQtam  := (_aQtdTam[_nX,2] / iif(_nL<>0,_aQtdTam[_nL,2],_aQtdTam[_nX,2]) ) * 100
								PBR->PBR_A_PTAM := _nTotQtam
								_nTotQtam  := ( iif(_nT<>0,_aQtdTam[_nT,2],0) * _nTotQtam) / 100
								PBR->PBR_A_TOTR := (_aQtdTam[_nX,2]*(PBR->PBR_A_VALR*PBR->PBR_A_PERL/100)) + (_nTotQtam*(PBR->PBR_A_VALR*PBR->PBR_A_PERT/100))
							Endif
						Else
							_nT := ASCAN( _aQtdTam, { |x|  Trim(x[1]) == "T"+"999" .AND. Trim(x[4]) == "T" } )
							_nTotQtam  := ( iif(_nT<>0,_aQtdTam[_nT,2],0) * PBR->PBR_A_PTAM) / 100
							PBR->PBR_A_TOTR := (_aQtdTam[_nX,2]*(PBR->PBR_A_VALR*PBR->PBR_A_PERL/100)) + (_nTotQtam*(PBR->PBR_A_VALR*PBR->PBR_A_PERT/100))
						Endif
					Endif
				Endif
				MsUnlock()
			Endif
		Endif
		DbSkip()
	Enddo
	If _cGeraAce == 'S'
		If RecLock("PBR",.T.)
			PBR->PBR_FILIAL := XFILIAL("PBR")
			PBR->PBR_A_SEQ  := 'Z'
			PBR->PBR_A_NUM  := PBQ->PBQ_A_NUM
			PBR->PBR_A_AAMM := val( StrZero(_nAno,4) + StrZero(_nMes,2) )
			PBR->PBR_A_PTAF := _aVetorFilial[1,8]
			PBR->PBR_A_TIPO := "AC"
			PBR->PBR_A_DEST := "ACERTO CAMBIAL"
			PBR->PBR_A_DESG := "ACERTO CAMBIAL"
			PBR->PBR_A_CTRE := _cEmpXTab
			PBR->PBR_A_VENR := _dVencCamb
			PBR->PBR_A_PTAR := _nValPtax
			PBR->PBR_A_VFRE := _nValFre
			PBR->PBR_A_VOLL := _nTotQL
			PBR->PBR_A_VOLT := _nTotQT
			If  Posicione("PBN",1, XFILIAL("PBN")+PBR->PBR_A_TIPO, "PBN_A_RECI") == 'S'
				PBR->PBR_A_VLIP := _nVlIpi  * -1
				PBR->PBR_A_VLCO := _nVlPCof * -1
			Endif
			PBR->PBR_A_TOTR := _nTotGeral * -1
			PBR->PBR_A_CDCL := PBQ->PBQ_A_CDCL
			PBR->PBR_A_LJCL := PBQ->PBQ_A_LJCL
			PBR->PBR_A_STAT := "C"
			MsUnlock()
		Endif
	Endif
Endif

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³TELFAT70    ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Informacoes iniciais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TELFAT70(_cNum,_lImprime,_lEmail)

Local _cTitulo  := "Selecionar Filiais X Tabela a Ser Utilizado No Calculo Rebate"
Local nX
Local aHeader1 := {}
Local aFields1  := {"PBP_A_EMP","PBP_A_FIL","PBP_A_NOME","PBP_A_TIPO","PBP_A_TAB"}
Local aAlterF1  := Iif(_lCalc,{"PBP_A_TAB"},{})

Public _nAno      := 0
Public _nMes      := 0
Public _nPatxReal := 0
Public _nFrete    := 0
Public _nRecno 
Public _oBrowse 
Public _oBro 
Public _oBrowPbs 
Public _oDlg
Public _oDl
Public _oBrow
Public _cFiltro 

//Felipe (MRC) - 28/03/12 - Exporta para Excel
aAdd( _aExpExc , "Nao" )
aAdd( _aExpExc , "Sim" )

DbSelectArea("PBR")
Dbgotop()
Dbseek(XFILIAL("PBR"))
Do While !EOF() .And. PBR->PBR_FILIAL = XFILIAL("PBR")
   If Empty(PBR->PBR_A_NUM) .And. Empty(PBR->PBR_A_SEQ) .And. PBR->PBR_A_AAMM = 0
	  IF Reclock("PBR",.F.)
	     DbDelete()
		 MsUnlock()
	  Endif	 
	Endif
	DbSkip()
Enddo 

//Felipe - 04/05/12 - Inclusao das colunas valor do frete e valor do produto
AADD(_aTabGrupo, {Nil,Nil,Nil,Nil,Nil,Nil})

VerEmp(_aVetorEmp)
if Len(_aVetorEmp) > 0

	//Felipe - 04/05/12 - Inclusao das colunas valor do frete e valor do produto
	DEFINE DIALOG _oDlg TITLE _cTitulo FROM 100,100 TO 680,800 PIXEL

	//Felipe - 20/08/13 - Alteracao da montagem da GetDados de TCBrowse p/ MsNewGetDados para inclusão do F3 no campo PBP_
	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	For nX := 1 to Len(aFields1)
		If SX3->(DbSeek(aFields1[nX]))
			Aadd(aHeader1, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
				             SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
		Endif
	Next nX

	_oBrowse := MsNewGetDados():New( 100, 006, 175, 305, GD_UPDATE , "AllwaysTrue", "AllwaysTrue", , aAlterF1, , 999, "AllwaysTrue","", "AllwaysTrue", _oDlg, aHeader1, _aVetorEmp)
	_oBrow := TCBrowse():New( 13 , 01, 300, 80,,;
	{"Codigo Grupo","Descr.Grupo","Valor Produto","Valor Frete","Preco Real U$","Preco Real R$"},{40,50,40,40},;
	_oDlg,,,,,{|| lEditCell ( @_aTabGrupo , _oBrow, "@E 9,999,999,999.99999", 3 ),;
	lEditCell ( @_aTabGrupo , _oBrow, "@E 9,999,999,999.99999", 4 ),;
	lEditCell ( @_aTabGrupo , _oBrow, "@E 9,999,999,999.99999", 6 ),;
	GravTel(_oBrowse:nAt,_oBrow:nRowPos,_oBrow:nColPos),;
	_bTcq := .F. },,,,,,,.F.,,.F.,,.F. ,,, )
	
	_oBrow:SetArray( _aTabGrupo )
	_oBrow:bLine := {|| { _aTabGrupo[_oBrow:nAt,1],;
	_aTabGrupo[_oBrow:nAt,2],;
	_aTabGrupo[_oBrow:nAt,3],;
	_aTabGrupo[_oBrow:nAt,4],;
	_aTabGrupo[_oBrow:nAt,5],;
	_aTabGrupo[_oBrow:nAt,6]}}	
	_oBrow:Refresh()	
	
	@ 001,001 Say "Numero      : "
	@ 011,049 MsGet _oNum Var _cNum F3 "PBQ" Size 030,2 COLOR CLR_BLACK PIXEL OF _oDlg Valid ValidNum(_cNum)
	@ 002,001 Say "Ano (AAAA)  : "
	@ 002,006 Get _nAno Picture "9999" Valid _nAno >= 2005 .and. _nAno <= 2020 Size 50,2
	@ 003,001 Say "Mes (MM)    : "
	@ 003,006 Get _nMes Picture "99" Valid _nMes >= 01 .and. _nMes <= 12 .And. ValidNum(_cNum) Size 50,2
	@ 004,001 Say "Ptax Real   : "
	@ 004,006 Get _nValPtax Picture "@E 9,999.99999" Size 40,02
	@ 005,001 Say "Frete       : "
	@ 005,006 Get _nValFre Picture "@E 9,999.99999" Size 40,02
	@ 006,001 Say "Venc Cambial: "
	@ 006,006 Get _dVencCamb Picture "@!" Valid !Empty(_dVencCamb) Size 50,2

	//Felipe (MRC) - 28/03/12 - Exporta para Excel
	If _lImprime .AND. !_lEmail
		@ 080,150 SAY "Exporta Excel: "  SIZE 90,8 PIXEL OF _oDlg
		@ 078,185 COMBOBOX _cExpExc ITEMS _aExpExc SIZE 30,9 PIXEL OF _oDlg
	EndIf
	
	TButton():New( 14, 150, "Manutencao Rebate", _oDlg,{|| (Rebate(_cNum,_nAno,_nMes)) },;
	060,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	
	DEFINE SBUTTON FROM 100,320 TYPE 01 ACTION (IIF(ValidTab(),_bTcq := .T.,_bTcq := .F.),_oDlg:End()) ENABLE OF _oDlg
	DEFINE SBUTTON FROM 120,320 TYPE 02 ACTION (_bTcq := .F.,_oDlg:End()) ENABLE OF _oDlg
	DEFINE SBUTTON FROM 200,320 TYPE 11 ACTION (TELFAT7(_oBrowse:nAt),_bTcq := .F.) ENABLE OF _oDlg
	
	ACTIVATE DIALOG _oDlg CENTERED VALID _bTcq
	
	_cNumx := _cNum
Else
	MsgAlert("Falta Tabela de Empresas do Rebate.")
	_bTcq := .F.
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Rebate    ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tela de manutencao de Rebate                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function Rebate(_cNum,_nAno,_nMes)
 
cCadastro := "Cadastro de Rebates "

if !empty(_cNum) .and. !empty(_nAno) .and. !empty(_nMes)
	
	_cFiltro := "PBR_A_NUM = '" + _cNum + "' .AND. PBR_FILIAL = '" + XFILIAL("PBR") + "' .AND. PBR_A_SEQ <> 'Z' .AND. PBR_A_AAMM = " + StrZero(_nAno,4) + StrZero(_nMes,2)
	
	DbSelectArea('PBR')
	Set Filter to &(_cFiltro)
	DbGotop()

	DEFINE DIALOG _oDl TITLE "Manutencao de Rebates" FROM 100,100 TO 550,700 PIXEL
	
	_nSeq := PBR->PBR_A_SEQ

	_oBro := TCBrowse():New( 1,1,285,185,,,,_oDl,,,,,,,,,,,'PBR',.T.,,,,,,,,,, )
	_oBro:AddColumn(TCColumn():New('Tipo'      ,{||PBR->PBR_A_TIPO},,,,'LEFT',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Tipo Desc.',{||PBR->PBR_A_DEST},,,,'LEFT',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Descricao' ,{||PBR->PBR_A_DESG},,,,'LEFT',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Data Venc' ,{||PBR->PBR_A_VENR},,,,'LEFT',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Vl.Rebate' ,{||PBR->PBR_A_VALR},"@E 9,999,999.99999",,,'Right',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Tamanho  ' ,{||PBR->PBR_A_TAMR},"@E 99999",,,'Right',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('%Reb.Lata' ,{||PBR->PBR_A_PERL},"@E 999.99999",,,'Right',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('%Reb.Tampa' ,{||PBR->PBR_A_PERT},"@E 999.99999",,,'Right',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('%Tampa Fatur.' ,{||PBR->PBR_A_PTAM},"@E 999.99999",,,'Right',,.F.,.F.,,,,,))
	_oBro:AddColumn(TCColumn():New('Registro' ,{||PBR->(Recno())},"@E 99999",,,'Right',,.F.,.F.,,,,,))
	TButton():New( 210, 20, "Incluir", _oDl ,{|| _nRet := AxInclui("PBR",PBR->(Recno()),3,,,,"U_FAT70VLD()",.F.,,,,,,.T.,,,,,),;
	                                                  IIf(_nRet = 1,PegaVar(_cNum,_nAno,_nMes,_cFiltro),),;
	                                                  _oBro:GoTop(),	_oBro:Refresh(), _oBro:setFocus() },;
	                                                  40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	                                                  
	TButton():New( 210, 80, "Alterar", _oDl ,{|| AxAltera("PBR",PBR->(Recno()),4,,,,,,,,,,,,.T.,,,,,),;
	                                                  _oBro:GoTop(),	_oBro:Refresh(), _oBro:setFocus() },;
	                                                  40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( 210, 140, "Excluir", _oDl ,{|| Iif(PBR->PBR_A_STAT = 'A',AxDeleta("PBR",PBR->(Recno()),5,,,,,,.T.,,,,,),Alert("Registro Nao Pode Ser Deletado")),;
	                                                  _oBro:GoTop(),	_oBro:Refresh(), _oBro:setFocus() },;
	                                                  40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	TButton():New( 210, 200, "Sair", _oDl ,{|| _oDl:End() },;
	                                                  40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
	
	ACTIVATE DIALOG _oDl CENTERED 
	DbSelectArea('PBR')
	Set Filter to &("")
	
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³PegaVar   ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Captura e Grava Rebate's                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function PegaVar(_cNum,_nAno,_nMes,_cFiltro)
_nRegs := PBR->(Recno())
_nSeq  := '0'

DbSelectArea("PBR")
Set Filter to &("")
Dbgotop()

DbSeek(xFilial("PBR") + _cNum + StrZero(_nAno,4) + StrZero(_nMes,2) )
Do While !EOF() .And. PBR->PBR_FILIAL = xFilial("PBR") .And. PBR->PBR_A_NUM = _cNum .And. (StrZero(_nAno,4) + StrZero(_nMes,2)) == STRZERO(PBR->PBR_A_AAMM,6)
	If PBR->PBR_A_SEQ = 'Z'
		DbSkip()
		Loop
	Endif
	_nSeq := PBR->PBR_A_SEQ
	DbSkip()
Enddo

_nSeq := Somastr(_nSeq,"1")
DbGoto(_nRegs)

IF Reclock("PBR",.F.)
	PBR->PBR_A_NUM  := _cNum
	PBR->PBR_A_AAMM := Val(StrZero(_nAno,4) + StrZero(_nMes,2))
	PBR->PBR_A_SEQ  := _nSeq
	PBR->PBR_A_CDCL := PBQ->PBQ_A_CDCL
	PBR->PBR_A_LJCL := PBQ->PBQ_A_LJCL
	PBR->PBR_A_STAT := 'A'
	MsUnlock()
Endif

DbSelectArea("PBR")
Set Filter to &(_cFiltro)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ValidNum    ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Informacoes iniciais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidNum(_cNum)

Local  _lRet := .T.
Local _nIni := 1
DbSelectArea("PBQ")
DbSetOrder(1)
If !DbSeek(xFilial("PBQ") + _cNum )
	MsgAlert("Rebate nao cadastrada, entre na rotina de cadastro de Rebate em Atualizacoes e informe valores necessarios ")
	_lRet := .F.
Endif
_nRecno := Recno()
if _lRet
    _aVetorEmp := aClone(_oBrowse:aCols)
    @ 003,019 Say "Cliente : " + Posicione("SA1",1, XFILIAL("SA1")+ PBQ->PBQ_A_CDCL+PBQ->PBQ_A_LJCL, "A1_NREDUZ")
	DbSelectArea("PBR")
	DbSetOrder(1)
	If DbSeek(xFilial("PBR") + _cNum + StrZero(_nAno,4) + StrZero(_nMes,2) + 'Z')
		If PBR->PBR_A_STAT $ "F,T" .And. _lCalc 
		   MsgAlert("Processo ja encerrado para este mes.")
		   _lRet := .F.
		Endif
		IF !EMPTY(PBR->PBR_A_CTRE)
			//Felipe - 25/07/14 - Aumento do campo Codigo da Tabela de Precos para 6 posicoes
			For _nX := 1 To ( Len(PBR->PBR_A_CTRE) / 10 )
				_nT := ASCAN( _aVetorEmp, { |x|  Trim(x[1]) == Substr(PBR->PBR_A_CTRE,_nIni,2) .AND. Trim(x[2]) == Substr(PBR->PBR_A_CTRE,_nIni+2,2) } )
				if _nT <> 0
					_aVetorEmp[_nT,5] := Substr(PBR->PBR_A_CTRE,_nIni+4,6)
				Endif
				_nIni += 10
			Next
		Endif
		_dVencCamb := PBR->PBR_A_VENR
		_nValPtax  := PBR->PBR_A_PTAR
		_nValFre   := PBR->PBR_A_VFRE
	Else
		For _nZ := 1 To Len(_aVetorEmp)
			_aVetorEmp[_nZ,5] := SPACE(06) //Felipe - 25/07/14 - Aumento do campo Codigo da Tabela de Precos para 6 posicoes
		Next
	Endif
Endif

_oBrowse:aCols:= Aclone( _aVetorEmp )
_oBrowse:oBrowse:Refresh()
_oBrowse:ForceRefresh()
_oDlg:Refresh()

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ValidTab    ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Informacoes iniciais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidTab()

Local _lRet := .T.
Local _nQtdEmp := Len(_oBrowse:aCols)
Local _nQtdTab := 0
_aVetorEmp := aClone(_oBrowse:aCols)
For _nx := 1 to Len(_oBrowse:aCols)
	if !Empty(_oBrowse:aCols[_nx,5])
		_cQuery  := "SELECT * FROM PBS" + _oBrowse:aCols[_nx,1] + "0 PBS "
		_cQuery  += "INNER JOIN SBM" + _oBrowse:aCols[_nx,1] + "0 SBM ON "
		_cQuery  += "BM_FILIAL = PBS_FILIAL AND "
		_cQuery  += "BM_GRUPO  = PBS_A_CODG AND "
		_cQuery  += "BM_TIPGRU = 'PA' AND "
		_cQuery  += "SBM.D_E_L_E_T_ <> '*' "
		_cQuery  += "WHERE PBS_FILIAL = '" + _oBrowse:aCols[_nx,2] + "' AND  ((PBS_A_PRUS = 0 AND PBS_A_PRRL = 0) OR (PBS_A_PVUS <> 0 AND PBS_A_PRUS = 0) OR ( PBS_A_PVRL <> 0 AND PBS_A_PRRL = 0)) AND PBS_A_CODT = '" + _oBrowse:aCols[_nx,5] + "' AND PBS.D_E_L_E_T_ <> '*'"
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPBS", .T., .F. )
        //memowrit(CurDir()+"Query\alufat70"+cEmpant+"a.sql",_cQuery)//monta query de sql
		DbSelectArea("TRBPBS")
		DbGoTop()
		If !EOF()
		   MsgStop("Tabela digitada sem valores, efetue a manutencao dos precos " + _oBrowse:aCols[_nx,3] + " verifique" )
		   _lRet := .F.
		Endif
	    DbCloseArea()
	Endif 
Next _nx

Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³VerEmp      ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Informacoes iniciais                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerEmp(_aVetorEmp)

DbSelectArea("PBP")
dbGotop()
DbSeek(xFilial("PBP"))
Do While !EOF() .AND. xFilial("PBP") == PBP->PBP_FILIAL
          //AADD(_aVetorEmp, {PBP->PBP_A_EMP,PBP->PBP_A_FIL,PBP->PBP_A_NOME,IIf(PBP->PBP_A_TIPO=='T','TAMPA','LATA'),PBP->PBP_A_TAB,.F.})
          AADD(_aVetorEmp, {PBP->PBP_A_EMP,PBP->PBP_A_FIL,PBP->PBP_A_NOME,PBP->PBP_A_TIPO,PBP->PBP_A_TAB,.F.})
	      dbSkip()
EndDo
DbSelectArea("PBP")

Return(_aVetorEmp)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³TELFAT7     ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Atualizacao de preco por grupo                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TELFAT7(_nL)

if Empty(_aTabGrupo)
	//Felipe - 04/05/12 - Inclusao das colunas valor do frete e valor do produto
	AADD(_aTabGrupo, {Nil,Nil,Nil,Nil,Nil,Nil})
Endif
if _nL <> 0
	_aVetorEmp := aClone(_oBrowse:aCols)
	if !Empty(_oBrowse:aCols[_nL,5])
		_aTabGrupo := {}
		_cQuery  := "SELECT * FROM PBS" + _aVetorEmp[_nL,1] + "0 WHERE PBS_FILIAL = '" + _aVetorEmp[_nL,2] + "' AND PBS_A_CODT = '" + _aVetorEmp[_nL,5] + "' AND D_E_L_E_T_ <> '*' AND PBS_A_TIPG = 'PA'"
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPBS", .T., .F. )
		DbSelectArea("TRBPBS")
		DbGoTop()
		Do While !EOF() 
		    DbSelectArea("TRBPBS")
		    //Felipe - 04/05/12 - Inclusao das colunas valor do frete e valor do produto
			AAdd(_aTabGrupo,{ PBS_A_CODG,PBS_A_DESG,PBS_A_VLPR,PBS_A_VLFR,PBS_A_PRUS,PBS_A_PRRL } )
			DbSkip()
		Enddo
		DbCloseArea()
	Endif
Endif

//Felipe - 04/05/12 - Inclusao das colunas valor do frete e valor do produto
if Empty(_aTabGrupo)
	AADD(_aTabGrupo, {Nil,Nil,Nil,Nil,Nil,Nil})
Endif
_oBrow:SetArray( _aTabGrupo )
_oBrow:bLine := {|| { _aTabGrupo[_oBrow:nAt,1],;
	                       _aTabGrupo[_oBrow:nAt,2],;
	                       _aTabGrupo[_oBrow:nAt,3],;
	                       _aTabGrupo[_oBrow:nAt,4],;
	                       _aTabGrupo[_oBrow:nAt,5],;
	                       _aTabGrupo[_oBrow:nAt,6]}}
_oBrow:GoTop()
_oBrow:Refresh()

Return(.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³GravTel     ³ Autor ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³Grava Alteracoes de precos                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GravTel(_nL,_nW,_nColPos)

Local _nPosObj := _oBrow:nAt
Local _nPosFre := aSCan( _oBrow:aHeaders , { |x|  Upper(Trim(x)) == "VALOR FRETE" })
Local _nPosVlP := aSCan( _oBrow:aHeaders , { |x|  Upper(Trim(x)) == "VALOR PRODUTO" })
Local _nPosVlR := aSCan( _oBrow:aHeaders , { |x|  Upper(Trim(x)) == "PRECO REAL U$" })
Local _nPosVlF := aSCan( _oBrow:aHeaders , { |x|  Upper(Trim(x)) == "PRECO REAL R$" })

//Felipe (MRC) 02/01/12 - Passa a linha correta que esta posicionado
If _nW <> _nPosObj
	_nW := _nPosObj
EndIf

//Felipe - 04/05/12 - Atualiza o valor da coluna Preco Real US$ automaticamente	
If (_nColPos = _nPosFre .OR. _nColPos = _nPosVlP) .AND. _nPosVlR > 0
	_aTabGrupo[_nPosObj,_nPosVlR] := _aTabGrupo[_nPosObj,_nPosFre] + _aTabGrupo[_nPosObj,_nPosVlP]
EndIf

if _nL <> 0
	_aVetorEmp := aClone(_oBrowse:aCols)
	if !Empty(_aVetorEmp[_nL,5]) .And. !Empty(_aTabGrupo[1,1])
		_cQuery := " UPDATE PBS" + _aVetorEmp[_nL,1] + "0 "
		_cQuery += " SET PBS_A_PRUS = " + STRTRAN(STRTRAN(Alltrim(Transform(_aTabGrupo[_nW,_nPosVlR],"@E 9999999999.99999")),'.',''),',','.') + " , PBS_A_PRRL = " + STRTRAN(STRTRAN(Alltrim(Transform(_aTabGrupo[_nW,_nPosVlF],"@E 9999999999.99999")),'.',''),',','.')
		_cQuery += " WHERE D_E_L_E_T_ = ' ' AND "
		_cQuery += " PBS_FILIAL = '" + _aVetorEmp[_nL,2] + "' AND"
		_cQuery += " PBS_A_CODT = '" + _aVetorEmp[_nL,5] + "' AND"
		_cQuery += " PBS_A_CODG = '" + _aTabGrupo[_nW,1] + "' "
		_nRet = TCSqlExec(_cQuery)
		If _nRet#0
			_cRet = TCSQLERROR()
			Do While !Empty(_cRet)
				APMsgAlert(AllTrim(_cRet),"Verificar Erro")
				_cRet = TCSQLERROR()
			EndDo
			Return
		EndIf
		TCSqlExec("COMMIT")
	Endif
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT70EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 25.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera relatorio em Excel  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT70EXC(_aDados)

Local _aCabec := {}

If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
_aCabec := { "PRODUTO" , "NF" , "EMISSÃO" , "QUANTIDADE" , "TOTAL C IMP P" , "TOTAL S IMP P" , "TOTAL C IMP R" , "ACERTO CAMBIAL" }
DlgToExcel({ { "ARRAY" , , _aCabec , _aDados } })

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT70VLD ³ Autor ³ Felipe Geraldo        ³ Data ³ 12.12.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Nao permite dois rebates tipo RI (retencao impostos) para  ³±±
±±³          ³ o memso cliente no mesmo periodo                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT70VLD()

Local _aAreaAnt := GetArea()
Local _aAreaPBR := PBR->(GetArea())
Local _lRet := .T.

If M->PBR_A_TIPO == "RI"

	dbSelectArea("PBR")
	dbSetOrder(1)
	If dbSeek( xFilial("PBR") + _cNum + StrZero(_nAno,4) + StrZero(_nMes,2) )
		While PBR->(!Eof()) .AND. PBR->PBR_FILIAL == xFilial("PBR") .AND. PBR->PBR_A_NUM == _cNum .AND. Alltrim(Str(PBR->PBR_A_AAMM)) = Alltrim(Str(_nAno)) + Alltrim(Str(_nMes))
			If PBR->PBR_A_TIPO == "RI"
				Aviso( "Já existe" , "Já existe um rebate para retenção de impostos cadastrado para esse período. Favor verificar !!!" , {"Ok"} )				
				_lRet := .F.
				Exit
			EndIf
			PBR->(dbSkip())
		End
	EndIf

EndIf

RestArea(_aAreaPBR)
RestArea(_aAreaAnt)

Return _lRet
