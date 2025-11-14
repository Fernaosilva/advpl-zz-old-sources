#include "PROTHEUS.CH"
#include "PLSMGER.CH"                    
#INCLUDE "PLSR454.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSR454  Ё Autor Ё Alexander Santos       Ё Data Ё 15.03.06 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao ЁMapa de Pagamento											  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR454                                                    Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Alteracoes desde sua construcao inicial                               Ё╠╠╠
╠╠цддддддддддбддддддбдддддддддддддбддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Data     Ё BOPS Ё Programador Ё Breve Descricao                       Ё╠╠╠
╠╠цддддддддддеддддддедддддддддддддеддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё			 Ё      Ё  			  Ё 						              Ё╠╠╠
╠╠юддддддддддаддддддадддддддддддддаддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR454()

LOCAL cOpeDe
LOCAL cOpeAte
LOCAL cFornecDe
LOCAL cFornecAte
LOCAL cRDADe
LOCAL cRDAAte
LOCAL cEspeDe
LOCAL cEspeAte
LOCAL cLocalDe
LOCAL cLocalAte
LOCAL cEmpDe
LOCAL cEmpAte
LOCAL cContDe
LOCAL cContAte
LOCAL cSubCDe
LOCAL cSubCAte
LOCAL cProcDe
LOCAL cProcAte
LOCAL cMesBase
LOCAL cAnoBase
LOCAL dDataDe
LOCAL dDataAte
LOCAL lRet

PRIVATE aResumo		:= {}
PRIVATE pMoeda      := "@E 99999"
PRIVATE pMoeda1     := "@E 99,999.99"
PRIVATE pMoeda2     := "@E 9,999,999.99"
PRIVATE nQtdLin     := 64     
PRIVATE nLimite     := 132     
PRIVATE cTamanho    := "M"     
PRIVATE cDesc1      := ""
PRIVATE cDesc2      := "" 
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BA1"
PRIVATE nLi         := 1   
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .T. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {} 
PRIVATE lAbortPrint := .F.
PRIVATE nColuna     := 01 	
PRIVATE aLinha      := {}
PRIVATE cPerg       := "PLR454"
PRIVATE cRel        := "PLSR454"
PRIVATE cTitulo     := FunDesc() //"Mapa de PrevisЦo de Pagamentos"
PRIVATE cCabec1     := ""
PRIVATE cCabec2 	:= ""
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
PRIVATE aCabClass   := {}
PRIVATE nTipo
PRIVATE nForma
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca os parametros...  Sai se o usuario clicar no X                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Pergunte(cPerg,.F.)   
   Return 
Endif             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel  := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Alimenta variaveis conforme parametros									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cOpeDe		:= Mv_Par01
cOpeAte		:= Mv_Par02
cFornecDe	:= Mv_Par03	
cFornecAte	:= Mv_Par04
cRDADe		:= Mv_Par05
cRDAAte		:= Mv_Par06
cEspeDe		:= Mv_Par07
cEspeAte	:= Mv_Par08	
cLocalDe	:= Mv_Par09	
cLocalAte	:= Mv_Par10
cEmpDe		:= Mv_Par11
cEmpAte		:= Mv_Par12
cContDe		:= Mv_Par13
cContAte	:= Mv_Par14
cSubCDe		:= Mv_Par15
cSubCAte	:= Mv_Par16	
cProcDe		:= Mv_Par17
cProcAte	:= Mv_Par18
dDataDe		:= Mv_Par19
dDataAte	:= Mv_Par20
cAnoBase	:= Mv_Par21
cMesBase	:= Mv_Par22
nForma		:= Mv_par23
nTipo    	:= Mv_Par24
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica ano e mes quando for por valor mensalidade						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cAnoBase) .Or. Empty(cMesBase)
   MsgAlert(STR0015)
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica Analitico e Sintetico											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nForma == 1 .And. nTipo == 1
   MsgAlert(STR0022)
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Descricao do Tipo											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
Do Case
   Case nTipo == 2
        cTitulo += STR0016 + STR0010
   Case nTipo == 3
        cTitulo += STR0016 + STR0011
   Case nTipo == 4
        cTitulo += STR0016 + STR0025
   Case nTipo == 5
        cTitulo += STR0016 + STR0026
EndCase   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa Dados															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| lRet := RTRBPro(cOpeDe,cOpeAte,cFornecDe,cFornecAte,cRDADe,cRDAAte,cEspeDe,cEspeAte,cLocalDe,cLocalAte,cEmpDe,cEmpAte,cContDe,;
		   					   cContAte,cSubCDe,cSubCAte,cProcDe,cProcAte,cMesBase,cAnoBase,dDataDe,dDataAte) },cTitulo, STR0006, .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica qual o tamanho do relatorio									 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet                  
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Caso exista muitas classes e nao da para exibir todas no maior tamanho   Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If Len(aCabClass) > 14
      MsgAlert(STR0012)
      Return
   EndIf    
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Maior que 5 classes coloca no tamanho g									Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   If Len(aCabClass) > 11 
      nLimite  := 220     
      cTamanho := "G"     
   EndIf
Else
   MsgInfo(STR0008)
   Return
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cabecalho																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCabec1 := 	STR0002 +STR0003 +DtoC(dDataDe)	+STR0004+DtoC(dDataAte)	+STR0013+; //Data
					 STR0003 +cFornecDe		+STR0004+cFornecAte		+STR0013+; //Fornecedor
					 STR0003 +cLocalDe		+STR0004+cLocalAte		+STR0013+; //Local
					 STR0003 +cContDe		+STR0004+cContAte		+STR0013   //Contrato
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gerando																	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsAguarde({|| RTRBImp() },cTitulo, STR0005, .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBPro	 Ё Autor Ё Alexander Santos      Ё Data Ё 18.04.06 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Processa Query											   Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Function RTRBPro(cOpeDe,cOpeAte,cFornecDe,cFornecAte,cRDADe,cRDAAte,cEspeDe,cEspeAte,cLocalDe,cLocalAte,cEmpDe,cEmpAte,cContDe,;
				 	    cContAte,cSubCDe,cSubCAte,cProcDe,cProcAte,cMesBase,cAnoBase,dDataDe,dDataAte)
LOCAL nI
LOCAL cSQL
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(STR0006)                                                                           
ProcessMessage()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё For																		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nI := 1 To 2
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Classe																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nI == 1           
		cSQL := " SELECT DISTINCT BR8.BR8_CLASSE "
	Else 
		cSQL := " SELECT BD6.BD6_CODOPE,BD6.BD6_CODRDA,BD6.BD6_CODESP,BD6.BD6_LOCAL,BD6.BD6_CODEMP,BD6.BD6_CONEMP,BD6.BD6_SUBCON,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BD6.BD6_DATPRO,BD6.BD6_VLRPAG, "
		cSQL += "        BD6.BD6_CODLDP,BD6.BD6_CODPEG,BD6.BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN,BD6.BD6_INTERC, "
		cSQL += "        BAU.BAU_CODSA2,BAU.BAU_LOJSA2, " 
		cSQL += "        BR8.BR8_CLASSE "
	EndIf
	cSQL += " FROM "+RetSQLName("BD6")+" BD6, "+RetSQLName("BDH")+" BDH, "+RetSQLName("BAU")+" BAU, "+RetSQLName("BR8")+" BR8 "
	cSQL += " WHERE BD6.BD6_FILIAL = '"+xFilial("BD6")+"' "
	
	cSQL += " AND BD6.BD6_CODOPE BETWEEN '"+cOpeDe+"' AND '"+cOpeAte+"' "
	cSQL += " AND BD6.BD6_CODRDA BETWEEN '"+cRDADe+"' AND '"+cRDAAte+"' "
	cSQL += " AND BD6.BD6_CODESP BETWEEN '"+cEspeDe+"' AND '"+cEspeAte+"' "
	cSQL += " AND BD6.BD6_LOCAL BETWEEN '"+cLocalDe+"' AND '"+cLocalAte+"' "
	cSQL += " AND BD6.BD6_CODEMP BETWEEN '"+cEmpDe+"' AND '"+cEmpAte+"' "
	cSQL += " AND BD6.BD6_CONEMP BETWEEN '"+cContDe+"' AND '"+cContAte+"' "
	cSQL += " AND BD6.BD6_SUBCON BETWEEN '"+cSubCDe+"' AND '"+cSubCAte+"' "
	cSQL += " AND BD6.BD6_CODPRO BETWEEN '"+cProcDe+"' AND '"+cProcAte+"' "
	cSQL += " AND BD6.BD6_DATPRO BETWEEN '"+DToS(dDataDe)+"' AND '"+DToS(dDataAte)+"' "
	cSQL += " AND BD6.BD6_MESPAG = '"+cMesBase+"' "
	cSQL += " AND BD6.BD6_ANOPAG = '"+cAnoBase+"' "
	cSQL += " AND BD6.D_E_L_E_T_ = ' ' "
	          
	cSQL += " AND BDH.BDH_FILIAL = '"+xFilial("BDH")+"' "
	cSQL += " AND BDH.BDH_CODINT = BD6.BD6_CODOPE "
	cSQL += " AND BDH.BDH_CODEMP = BD6.BD6_CODEMP "
	cSQL += " AND BDH.BDH_MATRIC = BD6.BD6_MATRIC "
	cSQL += " AND BDH.BDH_TIPREG = BD6.BD6_TIPREG "
	cSQL += " AND BDH.BDH_MESFT  = '"+cMesBase+"' "
	cSQL += " AND BDH.BDH_ANOFT  = '"+cAnoBase+"' "
	cSQL += " AND BDH.BDH_STATUS = '0' "
	cSQL += " AND BDH.D_E_L_E_T_ = ' ' "
	          
	cSQL += " AND BAU.BAU_FILIAL = '"+xFilial("BAU")+"' "
	cSQL += " AND BAU.BAU_CODIGO = BD6.BD6_CODRDA "
	cSQL += " AND BAU.BAU_CODSA2 BETWEEN '"+cFornecDe+"' AND '"+cFornecAte+"' "
	cSQL += " AND BAU.D_E_L_E_T_ = ' ' "
	          
	cSQL += " AND BR8.BR8_FILIAL = '"+xFilial("BR8")+"' "
	cSQL += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSQL += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSQL += " AND BR8.BR8_CLASSE <> '      ' "
	cSQL += " AND BR8.D_E_L_E_T_ = ' ' "
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Classe																	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nI == 1
		cSQL += " ORDER BY BR8.BR8_CLASSE "
	Else	
	    Do Case
	       Case nTipo == 1
		        cSQL += " ORDER BY BAU.BAU_CODSA2,BR8.BR8_CLASSE,BD6.BD6_DATPRO "
	       Case nTipo == 2 .And. nForma == 1
		        cSQL += " ORDER BY BAU.BAU_CODSA2,BR8.BR8_CLASSE,BD6.BD6_LOCAL,BD6.BD6_DATPRO "
	       Case nTipo == 3 .And. nForma == 1
		        cSQL += " ORDER BY BAU.BAU_CODSA2,BR8.BR8_CLASSE,BD6.BD6_INTERC,BD6.BD6_CODEMP,BD6.BD6_DATPRO "
	       Case nTipo == 4 .And. nForma == 1
		        cSQL += " ORDER BY BAU.BAU_CODSA2,BR8.BR8_CLASSE,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BD6.BD6_DATPRO "
	       Case nTipo == 5 .And. nForma == 1
		        cSQL += " ORDER BY BAU.BAU_CODSA2,BR8.BR8_CLASSE,BD6.BD6_CODESP,BD6.BD6_DATPRO "
	       Case nTipo == 2 .And. nForma == 2
		        cSQL += " ORDER BY BD6.BD6_LOCAL,BR8.BR8_CLASSE,BD6.BD6_DATPRO "
	       Case nTipo == 3 .And. nForma == 2
		        cSQL += " ORDER BY BD6.BD6_CODEMP,BD6.BD6_INTERC,BR8.BR8_CLASSE,BD6.BD6_DATPRO "
	       Case nTipo == 4 .And. nForma == 2
		        cSQL += " ORDER BY BD6.BD6_CODPAD,BD6.BD6_CODPRO,BR8.BR8_CLASSE,BD6.BD6_DATPRO "
	       Case nTipo == 5 .And. nForma == 2
		        cSQL += " ORDER BY BD6.BD6_CODESP,BR8.BR8_CLASSE,BD6.BD6_DATPRO "
		EndCase        
	EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PLSQuery(cSQL,"TRB")   
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa se tem registro													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If TRB->( Eof() )
	   TRB->(DbCloseArea())
	   Return(.F.)
	EndIf                              
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Primeiro																 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TRB->( DbGotop() )                                                          
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Matriz cabecalho x classe												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nI == 1
		AaDd(aCabClass,{"------",STR0019,0,0,0} )
		While !TRB->( Eof() ) 
		   AaDd(aCabClass,{TRB->BR8_CLASSE,Left(Posicione("BJE",1,xFilial("BJE")+TRB->BR8_CLASSE,"BJE_DESCRI"),5),0,0,0} )
		TRB->( DbSkip() )
		EndDo
		AaDd(aCabClass,{"------",STR0017,0,0,0} )
		AaDd(aCabClass,{"------",STR0020,0,0,0} )
		TRB->( DbCloseArea() )
	EndIf	
Next	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(.T.)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBImp	 Ё Autor Ё Alexander Santos      Ё Data Ё 18.04.06 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBImp()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nI                     
LOCAL cSql
LOCAL cCodFor  	:= TRB->(BAU_CODSA2+BAU_LOJSA2)
LOCAL cLocal  	:= TRB->BD6_LOCAL
LOCAL cCodOpe  	:= TRB->BD6_CODOPE                        
LOCAL cCodEmp  	:= Iif(TRB->BD6_INTERC == '1',TRB->BD6_CODEMP,'9999999999') 
LOCAL cCodPro  	:= TRB->(BD6_CODPAD+BD6_CODPRO)
LOCAL cCodEsp  	:= TRB->BD6_CODESP
LOCAL nVlrFil  	:= 0           
LOCAL cValores 	:= ""  
LOCAL lPrimeira	:= .T.
LOCAL lEntra	:= .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While !TRB->( Eof() ) 
 	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprimir														   Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    MsProcTXT(STR0007+" "+STR0009+" "+TRB->BAU_CODSA2)
    ProcessMessage()
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Imprime cabecalho...                                                     Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If nLi > nQtdLin .Or. nLi == 1
       RTRBCabec(nTipo,nForma)
    Endif                                                     
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Para fornecedor (analitico e sintetico outros tipos)					 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Do Case
       Case nForma == 1 .And. nTipo <> 1                    
            lEntra := .T.
       Case nForma == 2 .And. nTipo == 1                    
            lEntra := .T.
       Case nForma == 2 .And. nTipo <> 1                    
            lEntra := .F.
    EndCase
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se e fornecedor mudar	  											     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ( cCodFor <> TRB->(BAU_CODSA2+BAU_LOJSA2) .And. lEntra) .Or.;
	   ( cLocal <> TRB->BD6_LOCAL .And. nTipo == 2) .Or.;
	   ( cCodEmp <> TRB->BD6_CODEMP .And. nTipo == 3) .Or.;
	   ( cCodPro <> TRB->(BD6_CODPAD+BD6_CODPRO) .And. nTipo == 4) .Or.;
	   ( cCodEsp <> TRB->BD6_CODESP .And. nTipo == 5) 
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Mostra novo fornecedor										   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
		If nTipo <> 1 .And. lPrimeira .And. nForma == 1
		   @ ++nLi,nColuna	 pSay Posicione("SA2",1,xFilial("SA2")+cCodFor,"A2_NOME")
		   nLi++
		   lPrimeira := .F.
		EndIf
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Imprime cabecalho...                                                     Ё
	    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If nLi > nQtdLin .Or. nLi == 1
	       RTRBCabec(nTipo,nForma)
	    Endif                                                     
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime														   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	    ImpVal(nTipo,cCodFor,cCodOpe,cLocal,cCodEmp,cCodPro,cCodEsp)
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Imprime cabecalho...                                                     Ё
	    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If nLi > nQtdLin .Or. nLi == 1
	       RTRBCabec(nTipo,nForma)
	    Endif                                                     
  	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime	Total												   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
		If cCodFor <> TRB->(BAU_CODSA2+BAU_LOJSA2) .And. nTipo <> 1 .And. nForma == 1
		   ImpForTot(.T.,TRB->(BAU_CODSA2+BAU_LOJSA2),4)
		EndIf   
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Imprime cabecalho...                                                     Ё
	    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If nLi > nQtdLin .Or. nLi == 1
	       RTRBCabec(nTipo,nForma)
	    Endif                                                     
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   	//Ё Atuliza variaveis											   Ё
	    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
		cCodFor := TRB->(BAU_CODSA2+BAU_LOJSA2)
		cLocal := TRB->BD6_LOCAL
		cCodOpe := TRB->BD6_CODOPE                        
		cCodEmp := Iif(TRB->BD6_INTERC == '1',TRB->BD6_CODEMP,'9999999999') 
		cCodPro := TRB->(BD6_CODPAD+BD6_CODPRO) 
		cCodEsp := TRB->BD6_CODESP
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    nPos := aScan( aCabClass,{|x|x[1] == TRB->BR8_CLASSE} )                 
    If nPos >= 1
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Vai no BD7 correspondente e pega o valor do filme						Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
       If BD7->( MsSeek(xFilial('BD7')+TRB->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+STR0018) ) )
		  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё Pega valor do filme													   Ё
		  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          nVlrFil := BD7->BD7_VLRPAG                 
		  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		  //Ё Alimenta o valor do filme												   Ё
		  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
          aCabClass[Len(aCabClass)-1,3] += nVlrFil
       Else 
          nVlrFil := 0   
       EndIf
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Valor da Guia											      Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	   aCabClass[Len(aCabClass),3] += TRB->BD6_VLRPAG
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Qtd Atendimento												  Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	   aCabClass[1,3]++
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Atualiza matriz															Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       aCabClass[nPos,3] += TRB->BD6_VLRPAG - nVlrFil
    Else
       MsgStop(STR0014)
       Return
    EndIf

	TRB->( DbSkip() )
EndDo          
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
ImpVal(nTipo,cCodFor,cCodOpe,cLocal,cCodEmp,cCodPro,cCodEsp)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime	Total												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
ImpForTot(.F.,cCodFor,4)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime	Total Geral	somente para o analitico    			   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
If nForma == 1
	ImpForTot(.F.,cCodFor,5)
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRB->( DbCloseArea() )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera															   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If aReturn[5] == 1 
   Set Printer To
   Ourspool(cRel)
End                      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё ImpVal    Ё Autor Ё Alexander Santos     Ё Data Ё 18.04.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Valores                                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function ImpVal(nTipo,cCodFor,cCodOpe,cLocal,cCodEmp,cCodPro,cCodEsp)

LOCAL cDescri
LOCAL cValores := "  "
LOCAL nI                
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Descricao do Tipo											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
Do Case
   Case nTipo == 1
   		cDescri := Left(Posicione("SA2",1,xFilial("SA2")+cCodFor,"A2_NOME"),30)
   Case nTipo == 2
   		cDescri := Left(Posicione("BD1",1,xFilial("BD1")+cCodOpe+cLocal,"BD1_DESLOC"),30)
   Case nTipo == 3                              
        If cCodEmp == '9999999999'
   		   cDescri := AllTrim(FWFilialName(FWGrpCompany(),FWCodFil(),2))
	   	Else 
   		   cDescri := Posicione("BG9",1,xFilial("BG9")+cCodOpe+cCodEmp,"BG9_NREDUZ")+Space(10)
	   	EndIf	
   Case nTipo == 4
   		cDescri := Left(Posicione("BR8",1,xFilial("BR8")+cCodPro,"BR8_DESCRI"),30)
   Case nTipo == 5
   		cDescri := Left(Posicione("BAQ",1,xFilial("BAQ")+cCodOpe+cCodEsp,"BAQ_DESCRI"),30)
EndCase   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valores														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
For nI := 1 To Len(aCabClass)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Totais																     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aCabClass[nI,4] += aCabClass[nI,3]
	aCabClass[nI,5] += aCabClass[nI,4]
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valor a ser mostrado										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
    cValores += Iif(nI==1,StrZero(aCabClass[nI,3],6),TransForm( aCabClass[nI,3],pMoeda1 ) ) + Iif(nI==1,Space(6),Space(3))
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Zera Valor da matriz										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
    aCabClass[nI,3] := 0
Next			        	  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra Valores												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
@ ++nLi,nColuna	 pSay cDescri + Space(3) + cValores
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da Funcao											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё ImpForTot Ё Autor Ё Alexander Santos     Ё Data Ё 18.04.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function ImpForTot(lMosFor,cCodFor,nPosi)      

LOCAL nI
LOCAL cValores := "  "
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valores														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
For nI := 1 To Len(aCabClass)
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Valor a ser mostrado										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
    cValores += Iif(nI==1,StrZero(aCabClass[nI,nPosi],6),TransForm( aCabClass[nI,nPosi],pMoeda1 ) ) + Iif(nI==1,Space(6),Space(3))
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Zera Valor da matriz										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
    aCabClass[nI,nPosi] := 0
Next			        	                                      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Proxima Linha												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra totais												   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nPosi == 4
	@ ++nLi,nColuna	 pSay STR0021 + Space(30-Len(STR0021) ) + Space(3) + cValores
Else 
	@ ++nLi,nColuna	 pSay STR0024 + Space(30-Len(STR0024) ) + Space(3) + cValores
EndIf	     
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Somente para totais parciais								   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nPosi == 4
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Proxima Linha												   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nLi++
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё --------------															 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ ++nLi,0 pSay Replicate('_',nLimite)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mostra novo fornecedor										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды        
	If lMosFor .And. nForma == 1
	   @ ++nLi,nColuna	 pSay Posicione("SA2",1,xFilial("SA2")+cCodFor,"A2_NOME")
	   nLi++
	EndIf
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da Funcao											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё RTRBCabec Ё Autor Ё Alexander Santos     Ё Data Ё 18.04.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function RTRBCabec(nTipo,nForma)      

LOCAL cDescri := ""
LOCAL cClasse := ""
LOCAL nI
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi := Cabec(Iif(nForma==1,cTitulo,cTitulo+STR0023),cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta linha cabecalho 1													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTipo <> 1 .And. nForma <> 2 
   @ ++nLi,1 pSay  STR0009
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Descricao do Tipo											   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
Do Case
   Case nTipo == 1
        cDescri := STR0009	
   Case nTipo == 2
        cDescri := STR0010	
   Case nTipo == 3
        cDescri := STR0011	 
   Case nTipo == 4
        cDescri := STR0025	 
   Case nTipo == 5
        cDescri := STR0026	 
EndCase   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Classes														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
For nI := 1 To Len(aCabClass)
    cClasse += aCabClass[nI,2] + Space(7)
Next			        	  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime														   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды      
@ ++nLi,1 pSay	cDescri + Space(30-Len(cDescri) ) + Space(2) + cClasse
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё --------------															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
@ ++nLi,0 pSay Replicate('_',nLimite)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incremento																 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi++
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return                                                                       
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Alexander Santos      Ё Data Ё 18.04.06 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function CriaSX1(cPerg)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Iniciliza variaveis                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL aRegs	:=	{}
//Verifica versao e corrige o pergunte
If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"01"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+"24"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif
SX1->(DbSetOrder(1))
If ! SX1->(MsSeek(cPerg+"24"))
   SX1->(MsSeek(cPerg))
   Do While ! SX1->(Eof()) .And. SX1->X1_GRUPO == cPerg
       RecLock("SX1", .F.)
       SX1->(DbDelete())
       SX1->(MsUnlock())
       SX1->(DbSkip())
   EndDo
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Insere no Array															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AaDd(aRegs,{cPerg,"01","Operadora De			","","","mv_ch1","C",04,0,0	,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
AaDd(aRegs,{cPerg,"02","Operadora Ate			","","","mv_ch2","C",04,0,0	,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
AaDd(aRegs,{cPerg,"03","Fornecedor De			","","","mv_ch3","C",06,0,0	,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA2"	,""})
AaDd(aRegs,{cPerg,"04","Fornecedor Ate			","","","mv_ch4","C",06,0,0	,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA2"	,""})
AaDd(aRegs,{cPerg,"05","RDA De					","","","mv_ch5","C",06,0,0	,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BMCPLS","BMC"),""})
AaDd(aRegs,{cPerg,"06","RDA Ate					","","","mv_ch6","C",06,0,0	,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BMCPLS","BMC"),""})
AaDd(aRegs,{cPerg,"07","Especialidade De		","","","mv_ch7","C",03,0,0	,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2HPLS","B2H"),""})
AaDd(aRegs,{cPerg,"08","Especialidade Ate		","","","mv_ch8","C",03,0,0	,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B2HPLS","B2H"),""})
AaDd(aRegs,{cPerg,"09","Local Atendimento De	","","","mv_ch9","C",03,0,0	,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGTPLS","BGT"),""})
AaDd(aRegs,{cPerg,"10","Local Atendimento Ate	","","","mv_cha","C",03,0,0	,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGTPLS","BGT"),""})
Aadd(aRegs,{cPerg,"11","Grupo/Empresa De  		","","","mv_chb","C",04,0,0	,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BJLPLS","BJL"),""})
Aadd(aRegs,{cPerg,"12","Grupo/Empresa Ate  		","","","mv_chc","C",04,0,0	,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BJLPLS","BJL"),""})
Aadd(aRegs,{cPerg,"13","Contrato De	   			","","","mv_chd","C",12,0,0	,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B"),""})
Aadd(aRegs,{cPerg,"14","Contrato Ate			","","","mv_che","C",12,0,0	,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7BPLS","B7B"),""})
Aadd(aRegs,{cPerg,"15","Sub-Contrato De			","","","mv_chf","C",09,0,0	,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C"),""})
Aadd(aRegs,{cPerg,"16","Sub-Contrato Ate		","","","mv_chg","C",09,0,0	,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"B7CPLS","B7C"),""})
Aadd(aRegs,{cPerg,"17","Procedimento De			","","","mv_chh","C",08,0,0	,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGHPLS","BGH"),""})
Aadd(aRegs,{cPerg,"18","Procedimento Ate		","","","mv_chi","C",08,0,0	,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","",IIf(PlsGetVersao() >= 8,"BGHPLS","BGH"),""})
AaDd(aRegs,{cPerg,"19","Data Movimentacao De	","","","mv_chj","D",08,0,0	,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AaDd(aRegs,{cPerg,"20","Data Movimentacao Ate	","","","mv_chk","D",08,0,0	,"G","","mv_par20","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AaDd(aRegs,{cPerg,"21","Ano Base				","","","mv_chl","C",04,0,0	,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AaDd(aRegs,{cPerg,"22","Mes Base				","","","mv_chm","C",02,0,0	,"G","","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AaDd(aRegs,{cPerg,"23","Tipo do Relatorio	    ","","","mv_chn","N",01,0,0,"C","","mv_par23","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","",""})
AaDd(aRegs,{cPerg,"24","Relatorio Por		    ","","","mv_cho","N",01,0,0,"C","","mv_par24","Fornecedor","","","","","Local de Atendimento","","","","","Empresa","","","","","Procedimento","","","","","Especialidade","","","","",""})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PlsVldPerg(aRegs)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return