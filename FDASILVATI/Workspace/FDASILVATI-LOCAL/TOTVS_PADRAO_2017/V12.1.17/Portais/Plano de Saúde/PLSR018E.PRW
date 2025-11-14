#include "PROTHEUS.CH"
#include "PLSMGER.CH"

#define __aCdCri049 {"020","O valor contratato e diferente do valor informado/apresentado."} 

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR018EЁ Autor Ё Alexander       		Ё Data Ё 09.05.06 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Extrato de Pagamento da RDA na WEB 	                      Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PPSR018()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSR018E(cRda,cAnoP,cMesP)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin
PRIVATE nRel
PRIVATE cNomeProg   := "PLSR018E"  
PRIVATE cPerg   	:= "PL018E"
PRIVATE nCaracter   := 15
PRIVATE nLimite     := 132
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := "Extrato da RDA"
PRIVATE cDesc1      := "Emite o extrato de servicos prestados pela RDA"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BD7"
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := {"Zebrado", 1,"Administracao", 1, 1, 1, "",1}
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""
PRIVATE nColuna     := 00
PRIVATE nLi         := 0
PRIVATE nLinPag     := 68
PRIVATE pMoeda1     := "@E 999,999.99"
PRIVATE pMoeda2     := "@E 999,999,999.99"
PRIVATE nTamDes     := 35
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Parametros do relatorio (SX1)...                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cCodRda		:= cRda
PRIVATE cAno		:= cAnoP
PRIVATE cMes		:= cMesP
PRIVATE aRet 		:= {.F.,""}
PRIVATE cPegDe    	:= '        '
PRIVATE cPegAte   	:= 'ZZZZZZZZ'
PRIVATE cLocDe	  	:= '   '
PRIVATE cLocAte	  	:= 'ZZZ'
PRIVATE cEspDe    	:= '       '
PRIVATE cEspAte   	:= 'ZZZZZZZ'
PRIVATE cLdpDe    	:= '    '
PRIVATE cLdpAte   	:= 'ZZZZ'
PRIVATE cEmpDe	  	:= '    '
PRIVATE cEmpAte   	:= 'ZZZZ'
PRIVATE cConDe    	:= '            '
PRIVATE cConAte   	:= 'ZZZZZZZZZZZZ'
PRIVATE cSubDe    	:= '         '
PRIVATE cSubAte   	:= 'ZZZZZZZZZ'
PRIVATE cPlaDe    	:= '    '
PRIVATE cPlaAte   	:= 'ZZZZ'
PRIVATE cProDe    	:= '        '
PRIVATE cProAte   	:= 'ZZZZZZZZ'
PRIVATE cGuiDe    	:= "        "
PRIVATE cGuiAte   	:= "ZZZZZZZZ"
PRIVATE dDatDe	  	:= StoD("")
PRIVATE dDatAte	  	:= dDataBase
PRIVATE dDatDiD	 	:= StoD("")
PRIVATE dDatDiA	 	:= dDataBase
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza variavel														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRel := "PLSR018E"+AllTrim(cRda)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica campo															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If BD6->(FieldPos("BD6_PAGRDA")) == 0
	aRet := {.F.,"SIGAPLS - Campo BD6_PAGRDA nao criado, por favor entrar em contato com o Suporte."}
	Return(aRet)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRel := SetPrint(cAlias,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Para caso de nao existir moviemntacao									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRet := {.F.,"NЦo existe movimentaГЦo"}
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Paramentros																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCodOpe   	:= PLSINTPAD()
lAnalitico 	:= .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetPrintFile(nrel)
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
R018Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Flush																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Ms_Flush()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R018Imp  Ё Autor Ё Angelo Sperandio      Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime o extrato mensal dos servicos prestados            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R018Imp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL   nI			:= 0
LOCAL   I			:= 0
LOCAL   nPos        := 0
LOCAL   nFor		:= 0
LOCAL   nPosLot     := 0
LOCAL 	cUsuAnt     := ""
LOCAL 	dDatPro     := StoD("")
LOCAL 	cNumGui     := ""
LOCAL   cSQL        := ""          
LOCAL 	cJusti		:= ""
LOCAL   lLin		:= .F.
LOCAL   lP			:= .F.
LOCAL   nCont		:= 0   
LOCAL   aNumLot 	:= {}         
LOCAL 	lFlag 		:= .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Privadas																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nTotGlo    	:= 0
PRIVATE cTipGui 	:= ""
PRIVATE NBINSSJF    := 0
PRIVATE NINSSJF		:= 0
PRIVATE nBINSSPJ    := 0
PRIVATE nINSSPJ    	:= 0
PRIVATE nBIss    	:= 0
PRIVATE nIss    	:= 0
PRIVATE nBPis    	:= 0
PRIVATE nPis    	:= 0
PRIVATE nBCofins    := 0
PRIVATE nCofins    	:= 0
PRIVATE nBCSLL    	:= 0
PRIVATE nCSLL    	:= 0
PRIVATE nBINSSPF    := 0
PRIVATE nINSSPF     := 0
PRIVATE nBIR    	:= 0
PRIVATE nIR    		:= 0
PRIVATE nPINSSPJ    := 0
PRIVATE nPINSSPF    := 0
PRIVATE nCrPINSS    := 0
PRIVATE nVlrRef     := 0
PRIVATE nVlrItem    := 0
PRIVATE nVlrGloIt   := 0
PRIVATE cLotBD7 	:= ""
PRIVATE cLotBMR 	:= ""
PRIVATE cDepIr      := ""
PRIVATE lInssUnic   := .F.
PRIVATE cEspecia    := ""
PRIVATE cOpeLot     := ""
PRIVATE aLotes      := {}
PRIVATE cLotes      := ""
PRIVATE cIni 		:= ""
PRIVATE cLinha 		:= ""
PRIVATE nQtdSer		:= 0
PRIVATE nQtd        := 0
PRIVATE nDebApo     := 0
PRIVATE nVlrTot     := 0
PRIVATE nVlrIRF     := 0
PRIVATE lFirst      := .T.
PRIVATE lLotImp     := .F.
PRIVATE lLisFor     := .T.
PRIVATE lLisRes     := .T.
PRIVATE lLisTit     := .T.
PRIVATE cLotImp     := ""
PRIVATE aTrbBD7		:= {}

PRIVATE aResProdT := {0,0,0,0,0,0,0}
PRIVATE aTabResT  := {}
PRIVATE ntBIss    := 0
PRIVATE ntIss     := 0
PRIVATE ntBPis    := 0
PRIVATE ntPis     := 0
PRIVATE ntBCofins := 0
PRIVATE ntCofins  := 0
PRIVATE ntBIR     := 0
PRIVATE ntIR      := 0
PRIVATE ntBCSLL   := 0
PRIVATE ntCSLL    := 0
PRIVATE ntBINSSPF := 0
PRIVATE ntINSSPF  := 0
PRIVATE ntBINSSPJ := 0
PRIVATE ntINSSPJ  := 0
PRIVATE ntBINSSJF := 0
PRIVATE ntINSSJF  := 0
PRIVATE ntPINSSPJ := 0
PRIVATE ntPINSSPF := 0
PRIVATE ntCrPINSS := 0
PRIVATE ntDebFix  := 0
PRIVATE ntCreFix  := 0
PRIVATE ntDebVar  := 0
PRIVATE ntCreVar  := 0
PRIVATE ntDebApo  := 0
PRIVATE ntCreApo  := 0

PRIVATE aResProd := {0,0,0,0,0,0,0}
PRIVATE aTabRes  := {}
PRIVATE nVlrPag  := 0
PRIVATE nVlrPagT := 0
PRIVATE nVlrCh   := 0
PRIVATE nVlrGlo  := 0
PRIVATE nDebFix  := 0
PRIVATE nCreFix  := 0
PRIVATE nDebVar  := 0
PRIVATE nCreVar  := 0
PRIVATE nCreApo  := 0
PRIVATE nDebTot  := 0
PRIVATE nCreTot  := 0
PRIVATE nTotal   := 0
PRIVATE nTotLi   := 0
PRIVATE aGlosas  := {}          
PRIVATE alog  	 := {}          
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta novo nome do titulo do relatorio mostrando mes/ano                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := AllTrim(cTitulo) + " - " + PLRETMES(Val(cMes)) + "/" + cAno
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(dbSetOrder(2))
BD6->(DbSetOrder(1))
BDX->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta Query																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql := " SELECT BD6_NOMUSR,"+RetSQLName("BD7")+".* "
cSql += " FROM " + RetSQLName("BD7") + ", " + RetSQLName("BD6")
cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faturada																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD7_CODOPE = '"+ cCodOpe + "' "
cSql += " AND BD7_OPELOT = '" + cCodOpe + "' "
cSql += " AND BD7_NUMLOT LIKE '" + cAno+cMes + "%' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Rda/Peg/Guia															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD7_CODRDA = '" + cCodRda + "' "
cSql += " AND ( BD7_CODPEG >= '" + cPegDe    + "' And BD7_CODPEG <= '" + cPegAte    + "' )"
cSql += " AND ( BD7_NUMERO >= '" + cGuiDe    + "' And BD7_NUMERO <= '" + cGuiAte    + "' )"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Case																	 Ё
//Ё 1     = Imprimir guias bloqueadas pelo sistema							 Ё
//Ё 2     = Imprimir guias bloqueadas por auto-gerado						 Ё
//Ё 3     = Imprimir todas guias bloqueadas                                  Ё
//Ё outra = nao imprimir guias bloqueadas                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD7_BLOPAG <> '1' And BD7_SITUAC = '1' "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faturada																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD7_FASE = '4' "
cSql += " AND BD7_VLRPAG > 0 "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Outros																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD7_DATPRO >= '" + DTOS(dDatDe) + "' AND BD7_DATPRO <= '" + DTOS(dDatAte) + "' "
cSql += " AND BD7_CODESP >= '" + cEspDe + "' AND BD7_CODESP <= '" + cEspAte + "' "
cSql += " AND BD7_CODEMP >= '" + cEmpDe + "' AND BD7_CODEMP <= '" + cEmpAte + "' "
cSql += " AND BD7_CODPLA >= '" + cPlaDe + "' AND BD7_CODPLA <= '" + cPlaAte + "' "
cSql += " AND BD7_CODPRO >= '" + cProDe + "' AND BD7_CODPRO <= '" + cProAte + "' "
cSql += " AND BD7_CODLDP >= '" + cLdpDe + "' AND BD7_CODLDP <= '" + cLdpAte + "' "
cSql += " AND "+RetSQLName("BD7")+".D_E_L_E_T_ = ' '"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё BD7 COM BD6                                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSql += " AND BD6_FILIAL = BD7_FILIAL "
cSql += " AND BD6_CODOPE = BD7_CODOPE "
cSql += " AND BD6_CODLDP = BD7_CODLDP "
cSql += " AND BD6_CODPEG = BD7_CODPEG "
cSql += " AND BD6_NUMERO = BD7_NUMERO "
cSql += " AND BD6_ORIMOV = BD7_ORIMOV "
cSql += " AND BD6_SEQUEN = BD7_SEQUEN "
cSql += " AND BD6_CODPAD = BD7_CODPAD "
cSql += " AND BD6_CODPRO = BD7_CODPRO "
cSql += " AND "+RetSQLName("BD6")+".D_E_L_E_T_ = ' '"
cSql += " ORDER BY BD7_FILIAL,BD7_TIPGUI,BD7_DATPRO,BD6_NOMUSR,BD7_CODRDA,BD7_CODPAD "
PLSQuery(cSql,"TrbBD7")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montado Matriz															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TrbBD7->( Eof() )                            
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Achou movimento															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aRet := {.T.,""}
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Lote																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If At(TrbBD7->BD7_NUMLOT,cLotBD7) == 0
		cLotBD7 +=  IIf(Empty(cLotBD7), "", ",") + "'" + TrbBD7->BD7_NUMLOT + "'"
		cLotBMR +=  IIf(Empty(cLotBMR), "", ",") + "'" + SubStr(TrbBD7->BD7_NUMLOT, 7, 4) + "'"
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Matriz																	Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AaDd(aTrbBD7,  {xFilial("BD7"),;		//01 - Filial
					TrbBD7->BD6_NOMUSR,;	//02 - Nome Usuario
					TrbBD7->BD7_CODRDA,;	//03 - Codigo Rda
					TrbBD7->BD7_NUMLOT,;	//04 - Numero Lote
					TrbBD7->BD7_CODOPE,;	//05 - Operadora
					TrbBD7->BD7_CODLDP,;	//06 - LOCAL Digitacao
					TrbBD7->BD7_CODPEG,;	//07 - Peg
					TrbBD7->BD7_NUMERO,;	//08 - Guia
					TrbBD7->BD7_ORIMOV,;	//09 - Origem Movimento
					TrbBD7->BD7_SEQUEN,;	//10 - Sequencia
					TrbBD7->BD7_CODEMP,;	//11 - Empresa
					TrbBD7->BD7_MATRIC,;	//12 - Matricula
					TrbBD7->BD7_TIPREG,;	//13 - Tipo Usuarios
					TrbBD7->BD7_CODPAD,;	//14 - Cd Tp Tabela
					TrbBD7->BD7_CODPRO,;	//15 - Codigo Procedimento
					TrbBD7->BD7_NUMIMP,;	//16 - Numero do Impresso
					TrbBD7->BD7_REFTDE,;	//17 - Referencia
					TrbBD7->BD7_VLRPAG,;	//18 - Valor Pagamento
					TrbBD7->BD7_VLRGLO,;	//19 - Valor Glosa
					TrbBD7->BD7_BLOPAG,;	//20 - Bloqueia Pagamento
					TrbBD7->BD7_SITUAC,;	//21 - Situacao
					TrbBD7->BD7_BLQAUG,;	//22 - Bloqueado pelo AG
					TrbBD7->BD7_DESBLO,;	//23 - Descricao do Bloqueio
					Iif(TrbBD7->( FieldPos("BD7_CLAINS") ) > 0,Iif(TrbBD7->BD7_CLAINS == "1" ,"F" ,"J" )," "),;//24 -
					TrbBD7->BD7_CODUNM,;	//25 - Unidade
					TrbBD7->BD7_UNITDE,;	//26 - Unidade
					TrbBD7->BD7_DATPRO,;	//27 - Data do Procedimento
					TrbBD7->BD7_MODCOB,;	//28 - Modalidade Cobranca
					TrbBD7->BD7_TIPUSR,;	//29 - Tipo de Usuario
					TrbBD7->BD7_INTERC,;	//30 - Intercambio Sim ou Nao
					TrbBD7->R_E_C_N_O_,;	//31 - Recno do campo
					TrbBD7->BD7_TIPGUI} )	//32 - Tipo de Guia
TrbBD7->( DbSkip() )
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha area de trabalho													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TrbBD7->( DbCloseArea() )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(dbSetOrder(2))
BD5->(DbSetOrder(1))
BE4->(DbSetOrder(1))
BD6->(DbSetOrder(1))
BR8->(DbSetOrder(1))
BDX->(DbSetOrder(1))
BAF->(dbSetOrder(1))
BB8->(dbSetOrder(1))
SA2->(dbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Filtra BAU-Rede de Atendimento                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := " SELECT R_E_C_N_O_ BAU_RECNO FROM " + RetSQLName("BAU")
cSQL += " WHERE BAU_FILIAL = '" + xFilial("BAU") + "' "
cSQL += "   AND BAU_CODIGO = '" + cCodRda   + "' "
cSQL += "   AND D_E_L_E_T_ = '' "
PLSQUERY(cSQL,"TrbBAU")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cada RDA                                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! TrbBAU->(Eof())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona BAU-Rede de Atendimento                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BAU->(dbGoTo(TrbBAU->BAU_RECNO))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona SA2-Fornecedores                                               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lLisFor
		SA2->(msSeek(xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se a RDA existe para a operadora desejada                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BAW->(DbSetOrder(1))
	If  ! BAW->(msSeek(xFilial("BAW")+BAU->BAU_CODIGO+cCodOpe))
		TrbBAU->(DbSkip())
		Loop
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se existe movimento de producao medica para a rda               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lTemMov := .F.
	If aScan( aTrbBD7 , { |x| x[1]+x[3] == xFilial("BD7")+BAU->BAU_CODIGO } ) > 0
		lTemMov := .T.
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se faturas geradas                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
	cSQL := " SELECT DISTINCT BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT FROM " + RetSQLName("BMR")  
	cSQL += " WHERE BMR_FILIAL = '" + xFilial("BMR") + "' "
	cSQL += "   AND BMR_CODRDA =  '" + BAU->BAU_CODIGO + "' "
	cSQL += "   AND BMR_ANOLOT =  '" + cAno            + "' "
	cSQL += "   AND BMR_MESLOT =  '" + cMes            + "' "     
	cSQL += "   AND D_E_L_E_T_ = ' ' " 
	PLSQUERY(cSQL,"TrbBMR")
	While !TrbBMR->( Eof() )  
	    Aadd(aNumLot,{TrbBMR->BMR_ANOLOT+TrbBMR->BMR_MESLOT+TrbBMR->BMR_NUMLOT}) 
	    TrbBMR->(DbSkip())
	EndDo  
	TrbBMR->(DbCloseArea())
  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se tem debito/credito                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := " SELECT COUNT(*) QTD FROM " + RetSQLName("BGQ")
	cSQL += " WHERE BGQ_FILIAL =  '" + xFilial("BGQ") + "' "
	cSQL += "   AND BGQ_CODIGO =  '" + BAU->BAU_CODIGO + "' "
	cSQL += "   AND BGQ_ANO    =  '" + cAno            + "' "
	cSQL += "   AND (BGQ_MES   =  '" + cMes            + "' "  
    If Len(aNumLot)>0
        //Verifica lotes ja processados
        cSQL += "   OR BGQ_NUMLOT IN ( "  
        For nCont := 1 to Len(aNumLot)
           cSQL += "'" + aNumLot[nCont][1] + "', "
        Next
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui a ultima Virgula																Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        cSQL := SUBSTR(cSQL,1,LEN(cSQL)-2) + " ) ) "
    Else
        cSQL += " ) "
    EndIf
         
	cSQL += "   AND BGQ_NUMLOT <> '" + space(10)       + "' AND "
	If ! Empty(dDatAte) .And. ! Empty(cLotBD7)
		cSQL += " BGQ_NUMLOT IN (" + cLotBD7 + ") AND "
	EndIf
	cSQL += " D_E_L_E_T_ = '' "
	PLSQUERY(cSQL,"TrbBGQ")
	If  TrbBGQ->QTD > 0
		aRet 	:= {.T.,""}
		lTemMov := .T.
	Endif
	TrbBGQ->(DbCloseArea()) 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se tem apontamento de producao                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := " SELECT COUNT(*) QTD FROM " + RetSQLName("BCE")
	cSQL += " WHERE BCE_FILIAL =  '" + xFilial("BCE") + "' AND "
	cSQL += "       BCE_CODIGO =  '" + BAU->BAU_CODIGO + "' AND "
	cSQL += "       BCE_ANOPAG =  '" + cAno            + "' AND "
	cSQL += "       BCE_MESPAG =  '" + cMes            + "' AND "
    cSQL += "   BCE_NUMLOT <> '" + space(10)       + "' AND "
    If ! Empty(dDatAte) .And. ! Empty(cLotBD7)
       cSQL += "   BCE_NUMLOT IN (" + cLotBD7 + ") AND "
    EndIf
	cSQL += "D_E_L_E_T_ = ''"
	PLSQUERY(cSQL,"TrbBCE")
	If TrbBCE->QTD > 0
	   lTemMov := .T.
	Endif
	TrbBCE->(DbCloseArea())	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se a RDA teve alguma movimentacao                               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  ! lTemMov
		TrbBAU->(DbSkip())
		Loop
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis relativas a RDA                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  BAU->BAU_CALIMP $ "1,3"
		cDepIr := " Dependentes IR: " + PLSDEPIR(BAU->BAU_CODIGO,cAno,cMes)
	Else
		cDepIr := ""
	Endif
	cEspecia  := PLSLISESP(BAU->BAU_CODIGO)
	aLotes    := {}
	lInssUnic := .F.
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta query                                                         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := " SELECT BMR_FILIAL, BMR_OPERDA, BMR_CODRDA, BMR_OPELOT, BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT "
	cSQL += "  FROM " + RetSQLName("BMR")
	cSQL += "  WHERE BMR_FILIAL = '" + xFilial("BMR") + "' "
	cSQL += "    AND BMR_CODRDA = '" + BAU->BAU_CODIGO + "' "
	cSQL += "    AND BMR_ANOLOT = '" + cAno    + "' "
	cSQL += "    AND BMR_MESLOT = '" + cMes    + "' "
	If ! Empty(dDatAte) .And. ! Empty(cLotBMR)
		cSQL += "    AND BMR_NUMLOT IN (" + cLotBMR + ") "
	EndIf
	cSQL += "    AND D_E_L_E_T_ = ' ' "
	cSQL += " GROUP BY BMR_FILIAL, BMR_OPERDA, BMR_CODRDA, BMR_OPELOT, BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT "
	cSQL += " ORDER BY BMR_FILIAL, BMR_OPERDA, BMR_CODRDA, BMR_OPELOT, BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT "
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa query                                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSQUERY(cSQL,"Trb")
	BMR->(DbSetOrder(1))
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa arquivo de trabalho                                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cLotes := ""
	While ! Trb->(eof())
		cLotes += "'" + Trb->(BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) + "',"
		BMR->(msSeek(Trb->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT)))
		If  BMR->BMR_CODLAN < "170" // nao eh um lote apenas de impostos
			aadd(aLotes,{cCodOpe,Trb->BMR_ANOLOT+Trb->BMR_MESLOT+Trb->BMR_NUMLOT})
		Else
			aadd(aLotes,{cCodOpe,Trb->BMR_ANOLOT+Trb->BMR_MESLOT+Trb->BMR_NUMLOT})
			lLotImp := .T.
			cLotImp := Trb->BMR_ANOLOT+Trb->BMR_MESLOT+Trb->BMR_NUMLOT
		Endif
		Trb->(dbSkip())
	Enddo
	Trb->(dbCloseArea())
	cLotes := alltrim(cLotes)
	If  right(cLotes,1) == ","
		clotes := "(" + substr(cLotes,1,len(cLotes)-1) + ")"
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Inicializa variaveis                                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aResProdT := {0,0,0,0,0,0,0}
	aTabResT  := {}
	ntBIss    := 0
	ntIss     := 0
	ntBPis    := 0
	ntPis     := 0
	ntBCofins := 0
	ntCofins  := 0
	ntBIR     := 0
	ntIR      := 0
	ntBCSLL   := 0
	ntCSLL    := 0
	ntBINSSPF := 0
	ntINSSPF  := 0
	ntBINSSPJ := 0
	ntINSSPJ  := 0
	ntBINSSJF := 0
	ntINSSJF  := 0
	ntPINSSPJ := 0
	ntPINSSPF := 0
	ntCrPINSS := 0
	lFirst    := .T.
	ntDebFix  := 0
	ntCreFix  := 0
	ntDebVar  := 0
	ntCreVar  := 0
	ntDebApo  := 0
	ntCreApo  := 0
	cRdaAnt   := BAU->BAU_CODIGO
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa todos os lotes da RDA                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nPosLot := 1 to len(aLotes)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta cabecalho                                                          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  lAnalitico
			cCabec1 := "Nota     Data     Matricula             Nome Usuario                   T.S Servico Qr.Serv   Qt.Ch.    Vl.Pgto    Tot.Nota"
			cCabec2 := ""
		Else          
			cCabec1 := Space( (132-Len("R E S U M O"))/2 ) + "R E S U M O"
			cCabec2 := "Tipo Debito/Credito           Descricao                                   Credito         Debito"
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicializa variaveis relativas ao lote                                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cOpeLot := aLotes[nPosLot,1]
		cNumLot := aLotes[nPosLot,2]
		BAF->(msSeek(xFilial("BAF") + cOpeLot + cNumLot))
		cDesLot := BAF->BAF_HISTIT
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicializa variaveis                                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aResProd := {0,0,0,0,0,0,0}
		aTabRes  := {}
		nVlrPag  := 0
		nVlrPagT  := 0
		nVlrGlo  := 0
		nDebFix  := 0
		nCreFix  := 0
		nDebVar  := 0
		nCreVar  := 0
		nCreApo  := 0
		nDebTot  := 0
		nCreTot  := 0
		nTotal   := 0
		nTotLi	 := 0
		aGlosas  := {}
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Producao medica                                                          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  lAnalitico
			cLinha := "Producao"
			R018Linha(cLinha,1,0)
		Endif
		lTem    := .F.
		lTemLot := .F.
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inicializa variaveis                                                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cProAnt := "" //BD7->(BD7_CODPAD+BD7_CODPRO)
		cUsuAnt := "" //BD7->(BD7_CODOPE+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)
		cImpAnt := "" //BD7->(BD7_NUMIMP+BD7_CODOPE+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)
		lFirst    := .T.
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Processa todas as guias deste lote                                       Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPos := aScan( aTrbBD7 , { |x| x[1]+x[3]+x[4] == xFilial("BD7")+BAU->BAU_CODIGO+cNumLot } )
		If nPos > 0
			For nI := nPos To Len(aTrbBD7)
				
				If aTrbBD7[nI,3] <> BAU->BAU_CODIGO .Or. aTrbBD7[nI,4] <> cNumLot
					Exit
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona BD6-Item da Guia                                         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  aTrbBD7[nI,1]+aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8]+aTrbBD7[nI,9]+aTrbBD7[nI,10] <>;
					BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
					BD6->( msSeek( xFilial("BD6")+aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8]+aTrbBD7[nI,9]+aTrbBD7[nI,10] ) )
				Endif               
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё BOPS 103585 - Verifica "Data Digitacao" para cada procedimento.    Ё
				//Ё               Esta verificacao era feita no cabecalho (BD5/BE4),   Ё
				//Ё               porem pode ocorrer de haver procedimentos com data   Ё
				//Ё               de digitacao diferente da informada no cabecalho.    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !(BD6->BD6_DTDIGI  >= dDatDiD .And. BD6->BD6_DTDIGI <= dDatDiA) .And. !Empty(dDatDiA)
					Loop
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona BD5,BE4-Capa da Guia                                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If aTrbBD7[nI,9] == '2' .And. aTrbBD7[nI,1]+aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8] <> ;
					BE4->(BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
					BE4->( MsSeek( xFilial("BE4")+aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8] ) )
					cDesLoc := Posicione("BB8",1,xFilial("BB8")+BE4->(BE4_CODRDA+BE4_OPERDA+BE4_CODLOC+BE4_LOCAL),"BB8_DESLOC")
					If !(BE4->BE4_LOCAL  >= cLocDe .And. BE4->BE4_LOCAL <= cLocAte) .And. !Empty(cLocAte)
						Loop
					Endif
					If !(BE4->BE4_CONEMP  >= cConDe .And. BE4->BE4_CONEMP <= cConAte) .And. !Empty(cConAte)
						Loop
					Endif
					If !(BE4->BE4_SUBCON  >= cSubDe .And. BE4->BE4_SUBCON <= cSubAte) .And. !Empty(cSubAte)
						Loop
					Endif
				Else
					BD5->( MsSeek( xFilial("BD5")+aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8] ) )
					cDesLoc := Posicione("BB8",1,xFilial("BB8")+BD5->(BD5_CODRDA+BD5_OPERDA+BD5_CODLOC+BD5_LOCAL),"BB8_DESLOC")
					If !(BD5->BD5_LOCAL >= cLocDe .And. BD5->BD5_LOCAL <= cLocAte) .and. !Empty(cLocAte)
						Loop
					Endif
					If !(BD5->BD5_CONEMP  >= cConDe .And. BD5->BD5_CONEMP <= cConAte) .and. !Empty(cConAte)
						Loop
					Endif
					If !(BD5->BD5_SUBCON  >= cSubDe .And. BD5->BD5_SUBCON <= cSubAte) .and. !Empty(cSubAte)
						Loop
					Endif
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona BA1-Usuarios                                                   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG) <> aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13]
					If !BA1->( MsSeek( xFilial("BA1")+aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13] ) )
						Loop
					EndIf
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona BR8-Tabela Padrao                                              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  BR8->(BR8_CODPAD+BR8_CODPSA) <> aTrbBD7[nI,14]+aTrbBD7[nI,15]
					BR8->( MsSeek( xFilial("BR8")+aTrbBD7[nI,14]+aTrbBD7[nI,15] ) )
				Endif
				
				If  lAnalitico
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Tipo Guia Diferente Imprime Totais										 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If cTipGui <> aTrbBD7[nI,32] .Or. lFirst
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se vai imprimir o valor													 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                        If !lFirst
							cLinha := 	Space(76) + "Totais:" +Space(1)+ StrZero(nQtdSer,4)+ Space(1) +;
										TransForm(nVlrCh,pMoeda1)	+ Space(12) +;
										TransForm(nVlrPagT,pMoeda2)
							R018Linha(cLinha,1,0,.T.)
                        EndIf
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se mudou a tpguia 														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cLinha :=  Replicate('-',nLimite)
						R018Linha(cLinha,1,0)
						Do Case
							Case aTrbBD7[nI,32] == '01'
								cLinha := 'C O N S U L T A'
							Case aTrbBD7[nI,32] == '02'
								cLinha := 'S E R V I C O'
							Case aTrbBD7[nI,32] == '03'
								cLinha := 'I N T E R N A C A O'
						EndCase
						R018Linha(cLinha,1,0)
						cLinha :=  Replicate('-',nLimite)
						R018Linha(cLinha,1,0)
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Zera QTD																 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						nQtdSer  := 0
						nVlrCh   := 0
						nVlrPagT := 0
					EndIf
				Endif
				lFirst := .F.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Inicializa variaveis                                               Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cMovime   := aTrbBD7[nI,8]
				nVlrRef   := aTrbBD7[nI,17] * BD6->BD6_QTDPRO // ??? ags
				nVlrItem  := If(BAU->BAU_PAGPRO $ "1, ",Round(aTrbBD7[nI,18],2),0)
				nVlrGloIt := If(BAU->BAU_PAGPRO $ "1, " .And. BD6->BD6_PAGRDA <> "1",Round(aTrbBD7[nI,19],2),0)
				If  BAU->BAU_PAGPRO $ "1, " .and. (aTrbBD7[nI,20] == "1" .OR. aTrbBD7[nI,21] == "3") .And. BD6->BD6_PAGRDA <> "1"
					nVlrGloIt := nVlrItem
					nVlrItem  := 0
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se existe bloqueio                                        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cGlosa  := " "
				cBloq   := " "
				cBloq1  := " "
				cDesBlo := ""
				If     aTrbBD7[nI,20] = '1' // bloqueado pelo BD7
					cBloq   := "B"
					If  aTrbBD7[nI,22] $ "1,2"
						cBloq1  := "A"
						cDesBlo := "BLOQUEADO PELA ROTINA DE AUTO-GERADO"
					Else
						cBloq1  := "S"
						cDesBlo := aTrbBD7[nI,23]
					Endif
				ElseIf aTrbBD7[nI,21] = '3' // bloqueado pelo menu
					cBloq   := "B"
					cBloq1  := "S"
					cDesBlo := aTrbBD7[nI,23]
				Else
					cGlosa := IF(nVlrGloIt > 0,"G"," ")
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime linha de detalhe                                                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  lAnalitico                                      
				
					cLinha :=	cMovime			 			   		+ Space(1) + ;
								DtoC(aTrbBD7[nI,27])	   			+ Space(1) + ;
								TransForm(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") + Space(1) + ;
								Left(BA1->BA1_NOMUSR,30)			+ Space(1) + ;
								aTrbBD7[nI,25]						+ Space(1) + ;
					            Left(aTrbBD7[nI,15],8)				+ Space(1) + ;
								StrZero(BD6->BD6_QTDPRO,4)     		+ Space(1) + ;
								TransForm(nVlrRef,pMoeda1)     		+ Space(1) + ; 
					            TransForm(nVlrItem,pMoeda1)         + Space(1)
					
					If  cUsuAnt <> aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13] .Or.;
						dDatPro <> aTrbBD7[nI,27] .Or. cNumGui <> aTrbBD7[nI,08] .Or. cTipGui <> aTrbBD7[nI,32]

						cUsuAnt := aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13]
						dDatPro := aTrbBD7[nI,27]
						cNumGui := aTrbBD7[nI,08]
						cTipGui := aTrbBD7[nI,32]                                      
						 
					ElseIf  cUsuAnt == aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13] .And.;
							dDatPro == aTrbBD7[nI,27] .And. cNumGui == aTrbBD7[nI,8]
						cLinha := Space(71)+SubStr(cLinha,72,200)
					Endif
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Total da Linha															 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nTotLi += nVlrItem
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Para imprimir o total na mesma linha									 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nI++
					If nI <= Len(aTrbBD7)
						If  cUsuAnt <> aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13] .Or.;
							dDatPro <> aTrbBD7[nI,27] .Or. cNumGui <> aTrbBD7[nI,08] .Or. cTipGui <> aTrbBD7[nI,32]
							
						   cLinha += Transform(nTotLi,pMoeda2)
						   nTotLi := 0
					   EndIf	   
					Else
					   cLinha += Transform(nTotLi,pMoeda2)
					   nTotLi := 0
					EndIf
					nI--
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Imprime																	 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			        R018Linha(cLinha,1,0)
				EndIf	
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula Totais															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nQtdSer += BD6->BD6_QTDPRO
				nVlrCh  += nVlrRef
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Controle sobre glosas...                                           Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If  ! empty(cGlosa) .or. ! empty(cBloq)
					If     cBloq1 == "S"
						cTipGlo := "Bl. Manual"
					ElseIf cBloq1 == "A"
						cTipGlo := "Bl.Aut-Ger"
					Else
						cTipGlo := "Glosa     "
					Endif
					aadd(aGlosas,{aTrbBD7[nI,31],;
					aTrbBD7[nI,5]+aTrbBD7[nI,6]+aTrbBD7[nI,7]+aTrbBD7[nI,8]+aTrbBD7[nI,9]+aTrbBD7[nI,14]+aTrbBD7[nI,15]+aTrbBD7[nI,10],;
					nVlrGloIt,;
					cMovime,;
					aTrbBD7[nI,25],;
					cTipGlo,;
					cDesBlo})
				Endif
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Salva campos de quebra                                                   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cProAnt := aTrbBD7[nI,14]+aTrbBD7[nI,15]
				cUsuAnt := aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13]
				cImpAnt := aTrbBD7[nI,16]+aTrbBD7[nI,5]+aTrbBD7[nI,11]+aTrbBD7[nI,12]+aTrbBD7[nI,13]
				lTem := .T.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula valores                                                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nTotal   += nVlrItem
				nVlrPag  += nVlrItem
				nVlrPagT += nVlrItem
				Do Case
					Case aTrbBD7[nI,28] <> '1' .And. aTrbBD7[nI,29] = '1' .And. aTrbBD7[nI,30] <> '1'
						aResProd[1]  += nVlrItem   //Custo Operacional PF
						aResProdT[1] += nVlrItem   //Custo Operacional PF
					Case aTrbBD7[nI,28] <> '1' .And. aTrbBD7[nI,29] = '2' .And. aTrbBD7[nI,30] <> '1'
						aResProd[2]  += nVlrItem   //Custo Operacional PJ
						aResProdT[2] += nVlrItem   //Custo Operacional PJ
					Case aTrbBD7[nI,28] = '1' .And. aTrbBD7[nI,29] = '1' .And. aTrbBD7[nI,30] <> '1'
						aResProd[3]  += nVlrItem   //Pre Pagamento PF
						aResProdT[3] += nVlrItem   //Pre Pagamento PF
					Case aTrbBD7[nI,28] = '1' .And. aTrbBD7[nI,29] = '2' .And. aTrbBD7[nI,30] <> '1'
						aResProd[4]  += nVlrItem   //Pre Pagamento PJ
						aResProdT[4] += nVlrItem   //Pre Pagamento PJ
					Case aTrbBD7[nI,30] = '1'
						aResProd[5]  += nVlrItem   //Intercambio
						aResProdT[5] += nVlrItem   //Intercambio
					OtherWise
						aResProd[6]  += nVlrItem   //Outros
						aResProdT[6] += nVlrItem   //Outros
						aadd(aLog,{aTrbBD7[nI,5]+"."+aTrbBD7[nI,6]+"."+aTrbBD7[nI,7]+"."+aTrbBD7[nI,8]+"."+aTrbBD7[nI,9]+"."+aTrbBD7[nI,10],aTrbBD7[nI,29],aTrbBD7[nI,28],aTrbBD7[nI,30] } )
				EndCase
			Next
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime total da producao medica do lote                                 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  lAnalitico
			If  ! lTem .and. lLisRes
				cLinha := "Nenhum lanГamento ref produГЦo"
				R018Linha(cLinha,2,1)
			Else
				cLinha := 	Space(76) + "Totais:" +Space(1)+ StrZero(nQtdSer,4)+ Space(1) +;
							TransForm(nVlrCh,pMoeda1)	+ Space(12) +;
							TransForm(nVlrPagT,pMoeda2)
				R018Linha(cLinha,1,0,.T.)
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Lista glosas                                                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  Len(aGlosas) > 0
				cLinha := "Glosa/Bloqueio  Movimento            Par      Valor Motivo Glosa/Bloqueio"
				R018Linha(cLinha,1,0)
				cLinha := "--------------- -------------------- --- ---------- --------------------------------------------------------------------------------"
				R018Linha(cLinha,1,0)
				nTotal := 0
				nTotLi := 0
				For I := 1 To Len(aGlosas)
					
					lFlag := .F.
					
					BD7->( DbGoTo(aGlosas[I,1]) )
					
					If !Empty(cJusti) .And. cBdxCodP <> BD7->BD7_CODPRO
						R018Linha(Space(52)+cJusti,1,0)
						cJusti := ""
					EndIf
					
					nTotal += aGlosas[i,3]
					
					cGlosa := SubStr(alltrim(aGlosas[i,4])+Space(20),1,20) + Space(1) + ;
					aGlosas[i,5] + Space(1) + ;
					TransForm(aGlosas[i,3],pMoeda1)
					
					If  !Empty(aGlosas[i,7])
						cLinha := aGlosas[i,6] + Space(6) + cGlosa + Space(1) + aGlosas[i,7]
						R018Linha(cLinha,1,0)
					Else
						If BDX->(msSeek(xFilial("BDX")+aGlosas[i,2]))
							While ! BDX->(Eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == ;
								xFilial("BDX")+aGlosas[i,2]

								If BDX->BDX_TIPREG == "1"
									cAcao   := AllTrim( X3COMBO("BDX_ACAO",BDX->BDX_ACAO) )
									If aGlosas[i,6] <> "Glosa     "
										cLinha  := Left(cAcao,5) + "/" + aGlosas[i,6] + cGlosa + Space(1) + BDX->BDX_DESGLO
									Else
										cLinha  := cAcao + Space(16-Len(cAcao)) + cGlosa + Space(1) + BDX->BDX_DESGLO
									EndIf
									R018Linha(cLinha,1,0)
									If !Empty(BDX->BDX_RESPAL)
										cJusti   := 'Justificativa.: ' + BDX->BDX_RESPAL
										cBdxCodP := BDX->BDX_CODPRO
									EndIf
								ElseIf BDX->BDX_TIPREG <> "1" .And. BDX->BDX_CODGLO == __aCdCri049[1] .And. !lFlag
									lFlag := .T.
									cLinha  := PadR("Glosar",16)+ cGlosa + Space(1) + BDX->BDX_DESGLO
									R018Linha(cLinha,1,0)    
								Endif              
								
								cGlosa := Space(35)      
								
								BDX->(DbSkip())
							Enddo
						Endif
						
						If  !Empty(cGlosa)
							R018Linha(aGlosas[I,6] + Space(6) + cGlosa,1,0)
						Endif
					Endif
				Next
				
				If !Empty(cJusti)
					R018Linha(Space(52)+cJusti,1,0)
					cJusti := ""
				EndIf
				
				cLinha := "Total" + Space(36) + TransForm(nTotal,pMoeda1)
				R018Linha(cLinha,1,0)
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Lista cabecalho                                                          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  lLisRes                           
				cLinha := Replicate('-',nLimite)
				R018Linha(cLinha,1,0)
				cLinha := Space( (132-Len("R E S U M O"))/2 ) + "R E S U M O"
				R018Linha(cLinha,1,0)
				cLinha := Replicate('-',nLimite)
				R018Linha(cLinha,1,0)
				cLinha := "Outros Debitos/Creditos       Descricao                                   Credito         Debito"
				R018Linha(cLinha,1,0)
				cLinha := "-----------------------       ------------------------------------        -------         ------"
				R018Linha(cLinha,1,0)
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Lista outros debitos/creditos                                            Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			R018DC(cOpeLot,cNumLot,.T.,lLisRes,aNumLot)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Total debitos/creditos                                                   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nDebTot := nDebFix + nDebVar + nDebApo
			nCreTot := nCreFix + nCreVar + nCreApo
			
			If  lLisRes
				cLinha := Padr("Total Outros Debitos/Creditos",65,".") + ": " + TransForm(nCreTot,pMoeda2) + " "  + TransForm(nDebTot,pMoeda2)
				R018Linha(cLinha,2,0)
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta resumo                                                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For I := 1 to len(aGlosas)
				nTotGlo += aGlosas[i,3]
			Next
			
			cValor  := TransForm(nTotGlo,pMoeda2)
			aadd(aTabRes,{"Total Glosa",cValor,Space(Len(cValor)),Space(Len(cValor)),""})
			
			aTabRes := {}
			nVlrTot := nVlrPag + nCreFix + nCreVar + nCreApo - nDebFix - nDebVar - nDebApo
			cValor  := TransForm(nVlrTot,pMoeda2)
			If  nVlrTot >= 0
				cValor  := TransForm(nVlrTot,pMoeda2)
				aadd(aTabRes,{"Total Bruto",cValor,Space(Len(cValor)),Space(Len(cValor)),""})
			Else
				cValor  := TransForm(nVlrTot * -1,pMoeda2)
				aadd(aTabRes,{"Total Bruto",Space(Len(cValor)),cValor,Space(Len(cValor)),""})
			Endif
			nBIss     := 0
			nIss      := 0
			nBPis     := 0
			nPis      := 0
			nBCofins  := 0
			nCofins   := 0
			nBIR      := 0
			nIR       := 0
			nBCSLL    := 0
			nCSLL     := 0
			nBINSSPF  := 0
			nINSSPF   := 0
			nBINSSPJ  := 0
			nINSSPJ   := 0
			nBINSSJF  := 0
			nINSSJF   := 0
			nPINSSPJ  := 0
			nPINSSPF  := 0
			nCrPINSS  := 0
			//Buscar imposto PIS, Cofins, CSLL, IR e INSS PF, INSSPJ
			BMR->(DbSetOrder(3))
			If  BMR->(msSeek(xFilial("BMR")+cCodOpe+BAU->BAU_CODIGO+cOpeLot+cNumLot))
				While ! BMR->(Eof()) .And. BMR->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOTE+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) == ;
					xFilial("BMR")+cCodOpe+BAU->BAU_CODIGO+cOpeLot+cNumLot
					Do Case
						Case BMR->BMR_CODLAN == "182"
							nBINSSPJ  += BMR->BMR_VLRPAG
							ntBINSSPJ += BMR->BMR_VLRPAG
							lInssUnic := .T.
						Case BMR->BMR_CODLAN == "183"
							nINSSPJ   += BMR->BMR_VLRPAG
							ntINSSPJ  += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "184"
							nBIss     += BMR->BMR_VLRPAG
							ntBIss    += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "185"
							nIss      += BMR->BMR_VLRPAG
							ntIss     += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "186"
							nBPis     += BMR->BMR_VLRPAG
							ntBPis    += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "187"
							nPis      += BMR->BMR_VLRPAG
							ntPis     += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "188"
							nBCofins  += BMR->BMR_VLRPAG
							ntBCofins += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "189"
							nCofins   += BMR->BMR_VLRPAG
							ntCofins  += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "190"
							nBCSLL    += BMR->BMR_VLRPAG
							ntBCSLL   += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "191"
							nCSLL     += BMR->BMR_VLRPAG
							ntCSLL    += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "192"
							nBINSSPF  += BMR->BMR_VLRPAG
							ntBINSSPF += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "193"
							nINSSPF   += BMR->BMR_VLRPAG
							ntINSSPF  += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "194"
							nBINSSPJ  += BMR->BMR_VLRPAG
							ntBINSSPJ += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "195"
							nINSSPJ   += BMR->BMR_VLRPAG
							ntINSSPJ  += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "196"
							nBINSSPF  += BMR->BMR_VLRPAG
							ntBINSSPF += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "197"
							nINSSPF   += BMR->BMR_VLRPAG
							ntINSSPF  += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "198"
							nBIR      += BMR->BMR_VLRPAG
							ntBIR     += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "199"
							nIR       += BMR->BMR_VLRPAG
							ntIR      += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "179"
							nPINSSPJ  += BMR->BMR_VLRPAG
							ntPINSSPJ += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "180"
							nPINSSPF  += BMR->BMR_VLRPAG
							ntPINSSPF += BMR->BMR_VLRPAG
						Case BMR->BMR_CODLAN == "181"
							nCrPINSS  += BMR->BMR_VLRPAG
							ntCrPINSS += BMR->BMR_VLRPAG
					EndCase
					BMR->(DbSkip())
				Enddo
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Busca impostos calculados                                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  Len(aLotes) == 1 .and. lLotImp
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Monta query                                                         Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cSQL := " SELECT BMR_ANOLOT, BMR_MESLOT, BMR_CODLAN, BMR_VLRPAG, R_E_C_N_O_ AS BMR_RECNO"
				cSQL += "  FROM " + RetSQLName("BMR")
				cSQL += "  WHERE BMR_FILIAL = '" + xFilial("BMR") + "' "
				cSQL += "    AND BMR_CODRDA = '" + BAU->BAU_CODIGO + "' "
				cSQL += "    AND BMR_ANOLOT = '" + cAno    + "' "
				cSQL += "    AND BMR_MESLOT = '" + cMes    + "' "
				If ! Empty(dDatAte) .And. ! Empty(cLotBMR)
					cSQL += "    AND BMR_NUMLOT IN (" + cLotBMR + ") "
				EndIf
				cSQL += "    AND BMR_CODLAN IN ('183','193','195','197','199') "
				cSQL += "    AND D_E_L_E_T_ = ' ' "
				cSQL += " ORDER BY BMR_ANOLOT, BMR_MESLOT ,R_E_C_N_O_ "
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Executa query                                                       Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				PLSQUERY(cSQL,"Trb")
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Processa arquivo de trabalho                                        Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				While ! Trb->(Eof())
					Do Case
						Case TRB->BMR_CODLAN == "183" ; nINSSPJ  += Trb->BMR_VLRPAG ; lInssUnic := .T.  // inss PF
						Case TRB->BMR_CODLAN == "193" ; nINSSPF  += Trb->BMR_VLRPAG  // inss PF
						Case TRB->BMR_CODLAN == "195" ; nINSSPJ  += Trb->BMR_VLRPAG  // inss PJ
						Case TRB->BMR_CODLAN == "197" ; nINSSPF  += Trb->BMR_VLRPAG  // inss PJ filantropico
						Case TRB->BMR_CODLAN == "199" ; nIR      += Trb->BMR_VLRPAG  // ir
						Case TRB->BMR_CODLAN == "179" ; nPINSSPJ += TRB->BMR_VLRPAG  // Prov INSS PJ
						Case TRB->BMR_CODLAN == "180" ; nPINSSPF += TRB->BMR_VLRPAG  // Prov INSS PF
						Case TRB->BMR_CODLAN == "181" ; nCrPINSS += TRB->BMR_VLRPAG  // Cred Prov INSS
					EndCase
					Trb->(DbSkip())
				Enddo
				Trb->(dbCloseArea())
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta resumo                                                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cValor := TransForm(0,pMoeda2) // apenas para pegar o tamanho deste campo
			If  nIss > 0 .or. nBIss > 0
				aadd(aTabRes,{"ISS"    ,Space(Len(cValor)),TransForm(nIss   ,pMoeda2),TransForm(nBIss   ,pMoeda2),""})
			Endif
			If  nPis > 0 .or. nBPis > 0
				aadd(aTabRes,{"PIS"    ,Space(Len(cValor)),TransForm(nPis   ,pMoeda2),TransForm(nBPis   ,pMoeda2),""})
			Endif
			If  nCofins > 0 .or. nBCofins > 0
				aadd(aTabRes,{"COFINS" ,Space(Len(cValor)),TransForm(nCofins,pMoeda2),TransForm(nBCofins,pMoeda2),""})
			Endif
			If  nCSLL   > 0 .or. nBCSLL > 0
				aadd(aTabRes,{"CSLL"   ,Space(Len(cValor)),TransForm(nCSLL  ,pMoeda2),TransForm(nBCSLL  ,pMoeda2),""})
			Endif
			If  nPINSSPF > 0
				aadd(aTabRes,{"Prov INSS PF",Space(Len(cValor)),TransForm(nPINSSPF,pMoeda2),TransForm(nBINSSPF,pMoeda2),""})
			Endif
			If  nPINSSPJ > 0
				aadd(aTabRes,{"Prov INSS PJ",Space(Len(cValor)),TransForm(nPINSSPJ,pMoeda2),TransForm(nBINSSPJ,pMoeda2),""})
			Endif
			If  nINSSPF > 0 .or. nBINSSPF > 0
				aadd(aTabRes,{"INSS PF",Space(Len(cValor)),TransForm(nINSSPF,pMoeda2),TransForm(nBINSSPF,pMoeda2),""})
			Endif
			If  nINSSPJ > 0 .or. nBINSSPJ > 0
				If  lInssUnic
					aadd(aTabRes,{"INSS"   ,Space(Len(cValor)),TransForm(nINSSPJ,pMoeda2),TransForm(nBINSSPJ,pMoeda2),""})
				Else
					aadd(aTabRes,{"INSS PJ",Space(Len(cValor)),TransForm(nINSSPJ,pMoeda2),TransForm(nBINSSPJ,pMoeda2),""})
				Endif
			Endif
			If  nINSSJF > 0 .or. nBINSSJF > 0
				aadd(aTabRes,{"INSS JF",Space(Len(cValor)),TransForm(nINSSJF,pMoeda2),TransForm(nBINSSJF,pMoeda2),""})
			Endif
			If  nIR > 0 .or. nBIR > 0
				aadd(aTabRes,{"I.R"    ,Space(Len(cValor)),TransForm(nIR    ,pMoeda2),TransForm(nBIR    ,pMoeda2),cDepIr})
			Endif
			If  nCrPINSS > 0
				aadd(aTabRes,{"Cred Prov INSS",TransForm(nCrPINSS,pMoeda2),space(len(cValor)),space(len(cValor)),""})
			Endif
			nVlrTot := nVlrPag + nCreTot - nDebTot - nIss - nPis - nCofins - nCSLL - nINSSPF - nINSSPJ - nINSSJF - nIR - nPINSSPF - nPINSSPJ + nCrPINSS
			If  nVlrTot > 0
				cValor := TransForm(nVlrTot,pMoeda2)
				aadd(aTabRes,{"Total Liquido",cValor,Space(Len(cValor)),Space(Len(cValor)),""})
			Else
				cValor := TransForm(nVlrTot * -1,pMoeda2)
				aadd(aTabRes,{"Total Liquido",Space(Len(cValor)),cValor,Space(Len(cValor)),""})
			Endif
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta cabecalho                                                          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cCabec1 := "Tipo Debito/Credito           Descricao                                   Credito         Debito"
			cCabec2 := ""
			R018Res_Prod(aResProd)
			R018DC(cOpeLot,cNumLot,.F.,!lLisRes,aNumLot)
			nDebTot := nDebFix + nDebVar + nDebApo
			nCreTot := nVlrPag + nCreFix + nCreVar + nCreApo
			cLinha := Padr("Total Debitos/Creditos",65,".") + ": " + TransForm(nCreTot,pMoeda2) + " "  + TransForm(nDebTot,pMoeda2)
			R018Linha(cLinha,2,0)
			R018Res()
		Endif
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime resumo da RDA                                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  len(aLotes) > 1 .or. ! lAnalitico
		If Empty(dDatAte)
			cTitulo := AllTrim(cTitulo) + " - RESUMO MENSAL"
		EndIf
		R018Linha("",1,0)
		R018Res_Prod(aResProdT)
		If  lAnalitico
			R018DC("","",.F.,.T.,aNumLot)
		Else
			R018DC("","",.T.,.T.,aNumLot)
		Endif
		nVlrPag := aResProdT[1] + aResProdT[2] + aResProdT[3] + aResProdT[4] + aResProdT[5] + aResProdT[6] + aResProdT[7]
		nDebTot := ntDebFix + ntDebVar + ntDebApo
		nCreTot := nVlrPag + ntCreFix + ntCreVar + ntCreApo
		cLinha := Padr("Total Debitos/Creditos",65,".") + ": " + TransForm(nCreTot,pMoeda2) + " "  + TransForm(nDebTot,pMoeda2)
		R018Linha(cLinha,2,0)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca impostos calculados                                                Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If (! GetNewPar("MV_PLPGUNI","1") $ "1,3" .and. BAU->BAU_CALIMP == "3") .or. ;
			! lAnalitico
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Inicializa variaveis                                                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			ntBIss    := 0
			ntIss     := 0
			ntBPis    := 0
			ntPis     := 0
			ntBCofins := 0
			ntCofins  := 0
			ntBCSLL   := 0
			ntCSLL    := 0
			ntBINSSPF := 0
			ntINSSPF  := 0
			ntBINSSPJ := 0
			ntINSSPJ  := 0
			ntBINSSPF := 0
			ntINSSPF  := 0
			ntPINSSPJ := 0
			ntPINSSPF := 0
			ntCrPINSS := 0
			ntBIR     := 0
			ntIR      := 0
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta query                                                         Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cSQL := " SELECT BMR_ANOLOT, BMR_MESLOT, BMR_CODLAN, BMR_VLRPAG, R_E_C_N_O_ AS BMR_RECNO"
			cSQL += "  FROM " + RetSQLName("BMR")
			cSQL += "  WHERE BMR_FILIAL = '" + xFilial("BMR") + "' "
			cSQL += "    AND BMR_CODRDA = '" + BAU->BAU_CODIGO + "' "
			cSQL += "    AND BMR_ANOLOT = '" + cAno    + "' "
			cSQL += "    AND BMR_MESLOT = '" + cMes    + "' "
			If ! Empty(dDatAte) .And. ! Empty(cLotBMR)
				cSQL += "    AND BMR_NUMLOT IN (" + cLotBMR + ")
			EndIf
			cSQL += "    AND D_E_L_E_T_ = ' ' "
			cSQL += " ORDER BY BMR_ANOLOT, BMR_MESLOT ,R_E_C_N_O_ "
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Executa query                                                       Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSQUERY(cSQL,"Trb")
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Processa arquivo de trabalho                                        Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			While ! Trb->(eof())
				Do Case
					Case TRB->BMR_CODLAN == "182" ; ntBINSSPJ += TRB->BMR_VLRPAG ; lInssUnic := .T.
					Case TRB->BMR_CODLAN == "183" ; ntINSSPJ  += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "184" ; ntBIss    += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "185" ; ntIss     += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "186" ; ntBPis    += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "187" ; ntPis     += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "188" ; ntBCofins += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "189" ; ntCofins  += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "190" ; ntBCSLL   += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "191" ; ntCSLL    += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "192" ; ntBINSSPF += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "193" ; ntINSSPF  += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "194" ; ntBINSSPJ += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "195" ; ntINSSPJ  += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "196" ; ntBINSSPF += TRB->BMR_VLRPAG //nBINSSJF += BMR->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "197" ; ntINSSPF  += TRB->BMR_VLRPAG //nINSSJF  += BMR->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "198" ; ntBIR     += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "199" ; ntIR      += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "179" ; ntPINSSPJ += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "180" ; ntPINSSPF += TRB->BMR_VLRPAG
					Case TRB->BMR_CODLAN == "181" ; ntCrPINSS += TRB->BMR_VLRPAG
				EndCase
				Trb->(dbSkip())
			Enddo
			Trb->(dbCloseArea())
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta resumo                                                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For I := 1 to len(aGlosas)
			nTotGlo += aGlosas[i,3]
		Next
		
		cValor  := TransForm(nTotGlo,pMoeda2)
		aadd(aTabRes,{"Total Glosa",space(len(cValor)),cValor,space(len(cValor)),""})
		
		aTabRes := {}
		nVlrTot := nVlrPag + ntCreFix + ntCreVar + ntCreApo - ntDebFix - ntDebVar - ntDebApo
		cValor  := TransForm(nVlrTot,pMoeda2)
		If  nVlrTot >= 0
			cValor  := TransForm(nVlrTot,pMoeda2)
			aadd(aTabRes,{"Total Bruto",cValor,space(len(cValor)),space(len(cValor)),""})
		Else
			cValor  := TransForm(nVlrTot * -1,pMoeda2)
			aadd(aTabRes,{"Total Bruto",space(len(cValor)),cValor,space(len(cValor)),""})
		Endif
		
		cValor := TransForm(0,pMoeda2) // apenas para pegar o tamanho deste campo
		If  ntIss > 0 .or. ntBIss > 0
			aadd(aTabRes,{"ISS"    ,space(len(cValor)),TransForm(ntIss   ,pMoeda2),TransForm(ntBIss   ,pMoeda2),""})
		Endif
		If  ntPis > 0 .or. ntBPis > 0
			aadd(aTabRes,{"PIS"    ,space(len(cValor)),TransForm(ntPis   ,pMoeda2),TransForm(ntBPis   ,pMoeda2),""})
		Endif
		If  ntCofins > 0 .or. ntBCofins > 0
			aadd(aTabRes,{"COFINS" ,space(len(cValor)),TransForm(ntCofins,pMoeda2),TransForm(ntBCofins,pMoeda2),""})
		Endif
		If  ntCSLL   > 0 .or. ntBCSLL > 0
			aadd(aTabRes,{"CSLL"   ,space(len(cValor)),TransForm(ntCSLL  ,pMoeda2),TransForm(ntBCSLL  ,pMoeda2),""})
		Endif
		If  ntPINSSPF > 0 .or. ntBINSSPF > 0
			aadd(aTabRes,{"Prov INSS PF",space(len(cValor)),TransForm(ntPINSSPF,pMoeda2),TransForm(ntBINSSPF,pMoeda2),""})
		Endif
		If  ntPINSSPJ > 0 .or. ntBINSSPJ > 0
			aadd(aTabRes,{"Prov INSS PJ",space(len(cValor)),TransForm(ntPINSSPJ,pMoeda2),TransForm(ntBINSSPJ,pMoeda2),""})
		Endif
		If  ntINSSPF > 0 .or. ntBINSSPF > 0
			aadd(aTabRes,{"INSS PF",space(len(cValor)),TransForm(ntINSSPF,pMoeda2),TransForm(ntBINSSPF,pMoeda2),""})
		Endif
		If  ntINSSPJ > 0 .or. ntBINSSPJ > 0
			If  lInssUnic
				aadd(aTabRes,{"INSS"   ,space(len(cValor)),TransForm(ntINSSPJ,pMoeda2),TransForm(ntBINSSPJ,pMoeda2),""})
			Else
				aadd(aTabRes,{"INSS PJ",space(len(cValor)),TransForm(ntINSSPJ,pMoeda2),TransForm(ntBINSSPJ,pMoeda2),""})
			Endif
		Endif
		If  ntINSSJF > 0 .or. ntBINSSJF > 0
			aadd(aTabRes,{"INSS JF",space(len(cValor)),TransForm(ntINSSJF,pMoeda2),TransForm(ntBINSSJF,pMoeda2),""})
		Endif
		If  ntIR > 0 .or. ntBIR > 0
			aadd(aTabRes,{"I.R"    ,space(len(cValor)),TransForm(ntIR    ,pMoeda2),TransForm(ntBIR    ,pMoeda2),cDepIr})
		Endif
		If  ntCrPINSS > 0
			aadd(aTabRes,{"Cred Prov INSS",TransForm(ntCrPINSS,pMoeda2),space(len(cValor)),space(len(cValor)),""})
		Endif
		nVlrTot := nCreTot - nDebTot - ntIss - ntPis - ntCofins - ntCSLL - ntINSSPF - ntINSSPJ - ntINSSJF - ntIR - ntPINSSPJ - ntPINSSPF + ntCrPINSS
		If  nVlrTot > 0
			cValor := TransForm(nVlrTot,pMoeda2)
			aadd(aTabRes,{"Total Liquido",cValor,space(len(cValor)),space(len(cValor)),""})
		Else
			cValor := TransForm(nVlrTot * -1,pMoeda2)
			aadd(aTabRes,{"Total Liquido",space(len(cValor)),cValor,space(len(cValor)),""})
		Endif
		R018Res()
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime os titulos gerados                                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lLisTit
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta query                                                         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  empty(cLotes)
			cLotes := "('')"
		Endif
		cSQL := " SELECT R_E_C_N_O_  AS E2_RECNO "
		cSQL += "  FROM " + RetSQLName("SE2")
		cSQL += "  WHERE E2_FILIAL = '" + xFilial("SE2") + "' "
		cSQL += "    AND E2_CODRDA = '" + BAU->BAU_CODIGO + "' "
		cSQL += "    AND E2_PLLOTE IN " + cLotes
		cSQL += "    AND D_E_L_E_T_ = ' ' "
		cSQL += " ORDER BY E2_VENCTO "
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Executa query                                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		PLSQUERY(cSQL,"Trb")
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Processa arquivo de trabalho                                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aTitulos := {}
		While ! Trb->(eof())
			SE2->(dbGoTo(Trb->E2_RECNO))
			If (SE2->E2_TIPO == MVINSS .And. ;
				IIf(GetNewPar("MV_PLPGUNI","1") == "3", IIf(SE2->(FieldPos("E2_FORORI")) > 0, Empty(SE2->E2_FORORI), .T.), .T.)) .Or. ;
				SE2->E2_TIPO == MVTAXA
				Trb->(dbSkip())
				Loop
			Endif
			nPos := aScan(aTitulos,{|x| x[1]+x[2] == SE2->E2_PREFIXO+SE2->E2_NUM})
			If  nPos == 0
				//             1-prefixo,       2-numero,   3-tipo, 4-emissao, 5-vencto, 6-valor, 7-ir, 8-inss
				aadd(aTitulos,{SE2->E2_PREFIXO,SE2->E2_NUM,""     ,ctod("")  ,ctod("") ,0       ,0    ,0})
				nPos := len(aTitulos)
			Endif
			nValor := SE2->E2_VALOR //+ SE2->E2_INSS + SE2->E2_COFINS + SE2->E2_PIS + SE2->E2_IRRF + SE2->E2_CSLL + SE2->E2_ISS
			If  empty(SE2->E2_PARCELA) // indica que eh o titulo principal
				If  SE2->E2_TIPO == "NDF"
					nValor := nValor * -1
				Endif
				aTitulos[nPos,3] := SE2->E2_TIPO
				aTitulos[nPos,4] := SE2->E2_EMISSAO
				aTitulos[nPos,5] := SE2->E2_VENCTO
				aTitulos[nPos,6] := nValor + IIf(BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1", SE2->E2_IRRF + SE2->E2_INSS, 0)
				aTitulos[nPos,7] := SE2->E2_IRRF
				aTitulos[nPos,8] := IIf(SE2->E2_TIPO == MVINSS, nValor, SE2->E2_INSS)
			Else
				If  SE2->E2_PARCELA == "1"
					aTitulos[nPos,8] := nValor
				Else
					aTitulos[nPos,7] := nValor
				Endif
			Endif
			Trb->(dbSkip())
		Enddo
		Trb->(dbCloseArea())
		
		nTotVlr := 0
		nTotIns := 0
		nTotIrf := 0
		If  Len(aTitulos) > 1
			If  BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1"
				cLinha := "Titulos Gerados               Pfx  Numero  Tp   Emissao   Vencto         Valor        IRRF        INSS     Liquido"
			Else
				cLinha := "Titulos Gerados               Pfx  Numero  Tp   Emissao   Vencto         Valor"
			Endif
			R018Linha(cLinha,1,0)
			If  BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1"
				cLinha := "                              ---  ------  ---  --------  --------  ----------  ----------  ----------  ----------"
			Else
				cLinha := "                              ---  ------  ---  --------  --------  ----------"
			Endif
			R018Linha(cLinha,1,0)
		EndIf	
		For nPos := 1 to len(aTitulos)
			nLiq   := aTitulos[nPos,6] - aTitulos[nPos,7] - aTitulos[nPos,8]
			cLinha := space(30) + ;
			aTitulos[nPos,1] + space(1) + ;
			aTitulos[nPos,2] + space(1) + ;
			aTitulos[nPos,3] + space(1) + ;
			dtoc(aTitulos[nPos,4]) + space(2) + ;
			dtoc(aTitulos[nPos,5]) + space(1) + ;
			TransForm(aTitulos[nPos,6],pMoeda2)  + space(2)
			If  BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1"
				cLinha += TransForm(aTitulos[nPos,7],pMoeda1)  + space(2) + ;
				TransForm(aTitulos[nPos,8],pMoeda1)  + space(2) + ;
				TransForm(nLiq             ,pMoeda1)  + space(2)
			Endif
			R018Linha(cLinha,1,0)
			nTotVlr += aTitulos[nPos,6]
			nTotIrf += aTitulos[nPos,7]
			nTotIns += aTitulos[nPos,8]
		Next
		If  Len(aTitulos) > 1
			If  BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1"
				cLinha := "                                                                    ----------  ----------  ----------  ----------"
			Else
				cLinha := "                                                                    ----------"
			Endif
			R018Linha(cLinha,1,0)
			nLiq := nTotVlr - nTotIrf - nTotIns
			cLinha :=	space(30) + "Total"         + ;
				   		space(6)  + space(2) + ;
						space(3)  + space(2) + ;
						space(8)  + space(2) + ;
						space(8)  + space(2) + ;
						TransForm(nTotVlr,pMoeda1)  + space(2)
						
			If  BAU->BAU_CALIMP <> "2" .and. GetNewPar("MV_PLPGUNI","1") <> "1"
				cLinha += 	TransForm(nTotIrf,pMoeda1)  + space(2) + ;
							TransForm(nTotIns,pMoeda1)  + space(2) + ;
							TransForm(nLiq   ,pMoeda1)  + space(2)
			Endif
			R018Linha(cLinha,1,0)
		Endif
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime as mensagens de extrato prestador (BN4)...                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aMsgExt := PLSEXTPRE(BAU->BAU_CODIGO,cCodOpe,cAno,cMes,BAU->BAU_COPCRE)
	If  Len(aMsgExt) > 0
		cLinha := PadC("MENSAGENS DE EXTRATO", 132, "-")
		R018Linha(cLinha,1,2)
	Endif
	For nFor := 1 To Len(aMsgExt)
		cLinha := PadC(&(AllTrim(aMsgExt[nFor])), 132)
		R018Linha(cLinha,1,0)
	Next
	If  Len(aMsgExt) > 0
		cLinha := PadC("", 132, "-")
		R018Linha(cLinha,1,1)
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TrbBAU->(DbSkip())
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TrbBAU->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Set Printer To
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(aRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R018DC    Ё Autor Ё Angelo Sperandio     Ё Data Ё 28.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime outros debitos/creditos                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R018DC(cOpeLot,cNumLot,lSoma,lLisRes,aNumLot)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL   cTit  := ""  
LOCAL   nCont := 0
Default cOpeLot := ""
Default cNumLot := ""
Default lSoma   := .T. 
Default aNumLot := {}
nDebFix := 0
nCreFix := 0
nCreVar := 0
nDebVar := 0
nCreApo := 0
nDebApo := 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista debitos/creditos fixos                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTit := "Debitos/Creditos Fixos:       "
lTem := .F.
BGQ->(DbSetOrder(2))
If  BGQ->(msSeek(xFilial("BGQ")+BAU->BAU_CODIGO+cAno+cMes+cCodOpe))

	While ! BGQ->(Eof()) .And. BGQ->(BGQ_FILIAL+BGQ_CODIGO+BGQ_ANO+BGQ_MES+BGQ_CODOPE) == xFilial("BGQ")+cRdaAnt+cAno+cMes+cCodOpe
	
		If  ! Empty(cOpeLot+cNumLot) .And. BGQ->(BGQ_OPELOT+BGQ_NUMLOT) <> cOpeLot+cNumLot
			BGQ->(DbSkip())
			Loop
		Endif
		
		If  alltrim(BGQ->BGQ_NUMLAU) <> "BBC"
			BGQ->(DbSkip())
			Loop
		Endif
		
		BBB->(DbSetOrder(1))
		BBB->(msSeek(xFilial("BBB")+BGQ->BGQ_CODLAN))

		If  lLisRes // lAnalitico
			cValor := TransForm(BGQ->BGQ_VALOR,pMoeda2)
						
			If  lLisRes
				cLinha := cTit + Padr(BGQ->BGQ_CODLAN + "-" + alltrim(BBB->BBB_DESCRI),nTamDes,".") + ": " + space(len(cValor)) + " " + cValor + " " + If(alltrim(BGQ->BGQ_NUMLAU) <> "BBC",substr(BGQ->BGQ_OBS,1,35),"")
				R018Linha(cLinha,1,0)
			Else
				If  BGQ->BGQ_TIPO == "2"
					If  lLisRes
						cLinha := cTit + Padr(BGQ->BGQ_CODLAN + "-" + alltrim(BBB->BBB_DESCRI),nTamDes,".") + ": " + cValor + " " + space(len(cValor)) + " " + If(alltrim(BGQ->BGQ_NUMLAU) <> "BBC",substr(BGQ->BGQ_OBS,1,35),"")
						R018Linha(cLinha,1,0)
					Endif
				Endif
				cTit := space(30)
			EndIf
			If  BGQ->BGQ_TIPO == "1"
				nDebFix += BGQ->BGQ_VALOR
			Else
				If  BGQ->BGQ_TIPO == "2"
					nCreFix += BGQ->BGQ_VALOR
				Endif
			Endif
			lTem := .T.
		EndIf
		
	BGQ->(DbSkip())
	EndDo
	
EndIf

If  lLisRes
	cLinha := cTit + Padr("Total Debitos/Creditos Fixos",nTamDes,".") + ": " + ;
			  TransForm(nCreFix,pMoeda2) + " " + ;
			  TransForm(nDebFix,pMoeda2)
	R018Linha(cLinha,1,0)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista debitos/creditos variaveis                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLisRes // lAnalitico
	cLinha := Replicate(' ',nLimite)
	R018Linha(cLinha,1,0)
Endif

cTit := "Debitos/Creditos Variaveis:   "
lTem := .F.

cSQL := " SELECT BGQ_FILIAL, BGQ_OPELOT, BGQ_NUMLOT, BGQ_CODIGO, BGQ_ANO, BGQ_MES, BGQ_CODOPE, BGQ_VALOR, "
cSQL += " BGQ_CODLAN, BGQ_NUMLAU, BGQ_OBS, BGQ_TIPO FROM " + RetSQLName("BGQ")
cSQL += " WHERE BGQ_FILIAL =  '" + xFilial("BGQ") + "' "
cSQL += "   AND BGQ_CODIGO =  '" + BAU->BAU_CODIGO + "' "
cSQL += "   AND ( (BGQ_ANO =  '" + cAno          + "' "
cSQL += "   AND   BGQ_MES  =  '" + cMes          + "') "  
If Len (aNumLot) > 0 
    cSQL += "   OR BGQ_NUMLOT IN ( "
    //Verifica lotes ja processados
    For nCont := 1 to Len(aNumLot)
        cSQL += "'" + aNumLot[nCont][1] + "', "
    Next
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exclui a ultima Virgula				 												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    cSQL := SUBSTR(cSQL,1,LEN(cSQL)-2) + " ) ) "
Else
    cSQL += " ) " 
EndIf    
cSQL += " AND D_E_L_E_T_ = ' ' "    

PLSQUERY(cSQL,"DebCre")
While !DebCre->( Eof() )  
        
        If  ! empty(cOpeLot+cNumLot) .And. DebCre->(BGQ_OPELOT+BGQ_NUMLOT) <> cOpeLot+cNumLot
			DebCre->(DbSkip())
			Loop
		Endif
		
		If  alltrim(DebCre->BGQ_NUMLAU) == "BBC"
			DebCre->(DbSkip())
			Loop
		Endif
		
		If  Empty(DebCre->BGQ_NUMLOT)
			DebCre->(DbSkip())
			Loop
		Endif
		
		BBB->(DbSetOrder(1))
		BBB->(msSeek(xFilial("BBB")+DebCre->BGQ_CODLAN))
		
		If  lLisRes // lAnalitico

			cValor := TransForm(DebCre->BGQ_VALOR,pMoeda2)
			If  DebCre->BGQ_TIPO == "1"
				If  lLisRes
					cLinha := cTit + Padr(DebCre->BGQ_CODLAN + "-" + alltrim(BBB->BBB_DESCRI),nTamDes,".") + ": " + space(len(cValor)) + " " + cValor + " " + If(alltrim(DebCre->BGQ_NUMLAU) <> "BBC",substr(DebCre->BGQ_OBS,1,35),"")
					R018Linha(cLinha,1,0)
				Endif
			Else
				If  DebCre->BGQ_TIPO == "2"
					If  lLisRes
						cLinha := cTit + Padr(DebCre->BGQ_CODLAN + "-" + alltrim(BBB->BBB_DESCRI),nTamDes,".") + ": " + ;
								  cValor + " " + space(len(cValor)) + " " + If(alltrim(DebCre->BGQ_NUMLAU) <> "BBC",substr(DebCre->BGQ_OBS,1,35),"")
						R018Linha(cLinha,1,0)
					Endif
				Endif
			Endif
			cTit := space(30)
		EndIf
		
		If  DebCre->BGQ_TIPO == "1"
			nDebVar += DebCre->BGQ_VALOR
		Else
			If  DebCre->BGQ_TIPO == "2"
				nCreVar += DebCre->BGQ_VALOR
			Endif
		Endif
		lTem := .T.
		
	DebCre->(DbSkip())
Enddo
DebCre->( DbCloseArea() )  

If  lLisRes
	cLinha := cTit + Padr("Total Debitos/Creditos variaveis",nTamDes,".") + ": " + ;
	TransForm(nCreVar,pMoeda2) + " " + ;
	TransForm(nDebVar,pMoeda2)
	R018Linha(cLinha,1,0)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista apontamentos                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  lLisRes // lAnalitico
	cLinha := Replicate(' ',nLimite)
	R018Linha(cLinha,1,0)
Endif
cTit := "Apontamentos da Producao:     "
lTem := .F.
BCE->(DbSetOrder(2))
If  BCE->(msSeek(xFilial("BGQ")+cRdaAnt+cCodOpe+cAno+cMes))
	While ! BCE->(Eof()) .And. BCE->(BCE_FILIAL+BCE_CODIGO+BCE_CODINT+BCE_ANOPAG+BCE_MESPAG) == xFilial("BGQ")+cRdaAnt+cCodOpe+cAno+cMes
	
	    If ! Empty(cOpeLot+cNumLot) .And. BCE->(BCE_OPELOT+BCE_NUMLOT) <> cOpeLot+cNumLot
	        BCE->(DbSkip())
	        Loop
	    EndIf
	
		If  lLisRes // lAnalitico
			BBB->(DbSetOrder(1))
			BBB->(msSeek(xFilial("BBB")+BCE->BCE_CODPAG))
			cValor := TransForm(BCE->BCE_VLRAPT,pMoeda2)
			If  lLisRes
				cLinha := cTit + Padr(BCE->BCE_CODPAG + "-" + alltrim(BBB->BBB_DESCRI),nTamDes,".") + ": " + TransForm(BCE->BCE_VLRAPT,pMoeda2)
				R018Linha(cLinha,1,0)
			Endif
			cTit := space(30)
		EndIf
		nCreApo += BCE->BCE_VLRAPT
		lTem := .T.
	BCE->(DbSkip())
	Enddo
Endif

If  lLisRes
	cLinha := cTit + Padr("Total Apontamentos da Producao",nTamDes,".") + ": " + ;
			  TransForm(nCreApo,pMoeda2) + " " + ;
			  TransForm(nDebApo,pMoeda2)
	R018Linha(cLinha,1,0)
Endif

If  lSoma
	ntDebFix += nDebFix
	ntCreFix += nCreFix
	ntCreVar += nCreVar
	ntDebVar += nDebVar
	ntCreApo += nCreApo
	ntDebApo += nDebApo
Endif

Return()
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R018Res     Ё Autor Ё Angelo Sperandio   Ё Data Ё 28.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime resumo dos totais                                  Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R018Res()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cTit
LOCAL i
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista cabecalho                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinha := Replicate('-',nLimite)
R018Linha(cLinha,1,0)
cLinha := "Resumo do Pagamento           Descricao                                   Credito         Debito           Base"
R018Linha(cLinha,1,0)
cLinha := "                              ------------------------------------        -------         ------           ----"
R018Linha(cLinha,1,0)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime resumo                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTit := "                              "
If  len(aTabRes) > 0
	For i := 1 to len(aTabRes)
		cLinha := cTit + Padr(aTabRes[i,1],nTamDes,".") + ": " + aTabRes[i,2] + " " + aTabRes[i,3] + " " + aTabRes[i,4] + " " + aTabRes[i,5]
		R018Linha(cLinha,1,0)
		cTit := space(30)
	Next
Endif
cLinha := Replicate('-',nLimite)
R018Linha(cLinha,1,0)

Return()
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R018Res_ProdЁ Autor Ё Angelo Sperandio   Ё Data Ё 28.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime resumo da producao medica                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R018Res_Prod(aRes)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nX := 0
LOCAL aTitulo := {  "Custo Operacional Pessoa Fisica",;
"Custo Operacional Pessoa Juridica",;
"Pre-Pagamento Pessoa Fisica",;
"Pre-Pagamento Pessoa Juridica",;
"Intercambio",;
"Outros",;
"Glosas" }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Lista cabecalho                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTit := "Resumo da Producao:    "

nTotal := 0
For nX := 1 TO Len(aRes)
	If  aRes[nX] > 0
		cLinha := cTit + Padr(aTitulo[nX],nTamDes,".") + ": " + Transform(aRes[nX],pMoeda2)
		R018Linha(cLinha,1,0)
		cTit := space(30)
		If  nX < 7
			nTotal += aRes[nX]
		EndIf
	EndIf
Next

cLinha := cTit + Padr("Total da Producao",nTamDes,".") + ": " + Transform(nTotal,pMoeda2)
R018Linha(cLinha,1,1)
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R018Linha Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime linha de detalhe                                   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R018Linha(cLinha,nAntes,nApos)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declara variaveis                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL I
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas antes                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lTemLot := .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas antes                                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nAntes
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nli == 1
	@ nli,0 PSAY Replicate('-',nLimite)
	nli++
	@ nLi,0 PSAY Space( (132-Len(cTitulo))/2 ) + cTitulo
	nli++
	@ nli,0 PSAY Replicate('-',nLimite)
	nli++
	@ nLi, 0 PSAY 	"R.D.A.: " + cCodRda + "-" + alltrim(BAU->BAU_NOME) + ;
					"   Classe: " + AllTrim(posicione("BAG",1,xFilial("BAG")+BAU->BAU_TIPPRE,"BAG_DESCRI"))
	nli++
	@ nLi, 0 PSAY	"Especialidade: " + Left(Alltrim(cEspecia),115)
	
	If !Empty(cCabec1)
		nli++        
		@nli,0 PSAY Replicate('-',nLimite)
		nli++
		@ nLi,0 PSAY cCabec1
		nli++
		@ nli,0 PSAY Replicate('-',nLimite)
		nli++                              
		If !Empty(cCabec2)
			@ nLi,0 PSAY cCabec2
			nli++
			@ nli,0 PSAY Replicate('-',nLimite)
		EndIf	
	EndIf	
	
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime linha de detalhe                                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(cLinha)
	@ nLi, 0 pSay cLinha
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salta linhas apos                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For i := 1 to nApos
    nli++
Next    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()
