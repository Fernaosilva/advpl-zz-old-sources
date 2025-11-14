#INCLUDE "PLSR595.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR595 Ё Autor ЁGeraldo Felix Junior.   Ё Data Ё 19.09.03 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Emissao do resumo de cobranca (Padrao / Intercambio)       Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR595                                                    Ё╠╠╠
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
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define nome da funcao                                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function PLSR595(cmv_par01, cmv_par02, cmv_par03, cmv_par04, cmv_par05)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE nQtdLin     := 60
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := FunDesc() //"ConferЙncia de Lote de CobranГa"
PRIVATE cDesc1      := STR0002 //"Este Relatorio tem como objetivo emitir resumo demonstrando a composicao de"
PRIVATE cDesc2      := STR0003  //"um lote de cobranca."
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BDC"
PRIVATE cPerg       := "PLR595"
PRIVATE cRel        := "PLSR595"
PRIVATE nli         := 132
PRIVATE m_pag       := 1    
PRIVATE lCompres    := .F. 
PRIVATE lDicion     := .F. 
PRIVATE lFiltro     := .F. 
PRIVATE lCrystal    := .F. 
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "", 1,"", 1, 1, 1, "",1 } 
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := '' 
PRIVATE cCabec2     := '' 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa ambiente do relatorio somente top...                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! PLSRelTop()
   Return
Endif    

//здддддддддддддддддддд©
//Ё Ajusta SX1 e SXB   Ё
//юдддддддддддддддддддды
AjustaSXB()
AjustaSX1()


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         				Ё
//Ё mv_par01 // Operadora Inicial                          						Ё
//Ё mv_par02 // Operado Final                                    				Ё
//Ё mv_par03 // Numero Cobranca incial                    						Ё
//Ё mv_par04 // Numero Cobranca Final                            				Ё
//Ё mv_par05 // Empresa de                                       				Ё
//Ё mv_par06 // Empresa ate                                      				Ё
//Ё mv_par07 // Contrato de                                      				Ё
//Ё mv_par08 // Contrato ate                                     				Ё
//Ё mv_par09 // Sub Contrato de                                  				Ё
//Ё mv_par10 // Sub Contrato ate                                 				Ё
//Ё mv_par11 // Matricula de                                     				Ё
//Ё mv_par12 // Matricula ate                                    				Ё
//Ё mv_par13 // Detalha usuarios cobrados                        				Ё
//Ё mv_par14 // Demonstra criticas ?                             				Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
If cMv_par01 # Nil
	mv_par01 := cMv_par01
	mv_par02 := cMv_par02
	mv_par03 := cMv_par03
	mv_par04 := cMv_par04                                                    	
	mv_par05 := cMv_par05
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint (padrao)                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRel := SetPrint(cAlias,cRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao (padrao)                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nLastKey  == 27 
   Return
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora (padrao)                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias) 
If mv_par14 == 1           
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Emite relat╒rio Analitico...                                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	MsAguarde({|| R595ImpAn() }, cTitulo, "", .T.)
			
Elseif mv_par14 = 2                                
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Emite relat╒rio sintetico...                                             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MsAguarde({|| R595ImpSi() }, cTitulo, "", .T.)

Endif	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R595ImpSiЁ Autor Ё Geraldo Felix Junior. Ё Data Ё 14.03.04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio sintetico...                  Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R595ImpSi()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cLinha	:= ''
LOCAL cQuebra   := ''
LOCAL cSQL  	:= ''
LOCAL cFiltro	:= ''
LOCAL nTotGrp 	:= 0
LOCAL nCol		:= 05
LOCAL nTotCre	:= 0
LOCAL nTotDeb	:= 0
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis com os alias utilizados nas querys...                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cBDCName 	:= BDC->(RetSQLName("BDC"))
LOCAL cBD0Name 	:= BD0->(RetSQLName("BD0"))
LOCAL cBM1Name 	:= BM1->(RetSQLName("BM1"))
LOCAL cBDGName 	:= BDG->(RetSQLName("BDG"))
LOCAL cBDFName 	:= BDF->(RetSQLName("BDF"))
LOCAL cBG9Name 	:= BG9->(RetSQLName("BG9"))
LOCAL cStatus	:= ""
LOCAL Primeiro 	:= ""
LOCAL lTraco := .F.
LOCAL cNivel	:= ""
LOCAL a595Usu	:= {}
LOCAL nCo		:= 0
LOCAL aColunas	:= {{1,000},{2,41},{3,076}}
LOCAL a595Usu1  := {}
LOCAL a595Usu2  := {}
LOCAL nMax		:= 0,nCnt
Local lTemFat	:= .T.
PRIVATE _cChave := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Redefine o cabecalho...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCabec1     := STR0015+"                                               "+STR0016+"        "+STR0017+"  "+STR0018+"  "+STR0017+"  " //"GRUPO"###"CONTRATO"###"VERSAO"###"SUB CONTRATO"###"VERSAO"
cCabec2     := STR0019+"                                         "+STR0020+"  "+STR0021+"   "+STR0022+"           "+STR0023+"               "+STR0024 //"CLIENTE"###"PRF"###"NUMERO"###"DATA VENCIMENTO"###"COMPETENCIA"###"VALOR TOTAL"

BM1->(DbSetOrder(3))
BDC->(DbSetOrder(1))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta query...                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If mv_par13 = 1		// InterCambio
	cSQL := "SELECT * FROM "+cBD0Name+" WHERE "
	cSQL += "BD0_FILIAL = '"+xFilial("BD0")+"' AND "
	cSQL += "BD0_CODOPE >= '"+mv_par01+"' AND "
	cSQL += "BD0_NUMERO >= '"+mv_par03+"' AND "
	cSQL += "BD0_CODOPE <= '"+mv_par02+"' AND "
	cSQL += "BD0_NUMERO <= '"+mv_par04+"' AND "
	cSQL += cBD0Name+".D_E_L_E_T_ = '' "
	cSQL += "ORDER BY " + BD0->(IndexKey())
	cStatus	:= "1"
Else
	cSQL := "SELECT * FROM "+cBDCName+" WHERE "
	cSQL += "BDC_FILIAL = '"+xFilial("BDC")+"' AND "
	cSQL += "BDC_CODOPE >= '"+mv_par01+"' AND "
	cSQL += "BDC_NUMERO >= '"+mv_par03+"' AND "
	cSQL += "BDC_CODOPE <= '"+mv_par02+"' AND "
	cSQL += "BDC_NUMERO <= '"+mv_par04+"' AND "
	cSQL += cBDCName+".D_E_L_E_T_ = '' "
	cSQL += "ORDER BY " + BDC->(IndexKey())
	cStatus	:= "0"
Endif

PLSQuery(cSQL,"R595Imp")

If R595Imp->(Eof())
   R595Imp->(DbCloseArea())
   Help("",1,"RECNO")
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BG9->(DbSetOrder(1))
nLi := 80

While ! r595Imp->(Eof())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime o cabecalho do relatorio...                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              
	VldPag()
	If lTemFat
		nLi += 2
	EndIf
	lTemFat := .F.
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Arquivos diferente para pre-pagamento e intercambio...                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              
	If mv_par13 = 1		// InterCambio
		cCodOpe := R595Imp->BDO_CODOPE
		cNumero := R595Imp->BDO_NUMERO
	Else
		cCodOpe := R595Imp->BDC_CODOPE
		cNumero := R595Imp->BDC_NUMERO
	Endif				
		                                                      
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Obtem dados das faturas geradas para o lote de cobranca...               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              		
	cFiltro := "SELECT * FROM "+cBDFName+","+cBG9Name+" WHERE "
	cFiltro += cBDFName+".D_E_L_E_T_ = '' AND "
	cFiltro += cBG9Name+".D_E_L_E_T_ = '' AND "
	cFiltro += "BDF_CODOPE = BG9_CODINT AND BDF_CODEMP = BG9_CODIGO AND "
	cFiltro += "BDF_CODOPE = '"+cCodOpe+"' AND BDF_NUMERO = '"+cNumero+"' "
	cFiltro += "AND BDF_CODEMP >= '"+mv_par05+"' AND BDF_CODEMP <= '"+mv_par06+"' "
	cFiltro += "AND BDF_NUMCON >= '"+mv_par07+"' AND BDF_NUMCON <= '"+mv_par08+"' "
	cFiltro += "AND BDF_SUBCON >= '"+mv_par09+"' AND BDF_SUBCON <= '"+mv_par10+"' "
	cFiltro += "ORDER BY BDF_CODOPE, BDF_CODEMP, BDF_NUMERO,  BDF_PREFIX, BDF_NUMTIT  "	
	PLSQUERY(cFiltro,"TRB1")
	
	While !TRB1->( Eof() )
		nLi += 1
		lTemFat := .T.
	
		@ nLi, 000 Psay TRB1->BDF_CODEMP+Space(02)+" - "+Alltrim(Left(TRB1->BG9_DESCRI,30))
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime e posiciona o contrato caso seja pessoa juridica...              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              		
		If !Empty(TRB1->BDF_NUMCON)
			BT5->( dbSeek(xFilial("BT5")+TRB1->BDF_CODOPE+TRB1->BDF_CODEMP+TRB1->BDF_NUMCON+TRB1->BDF_VERCON) )
			@ nLi, 052 Psay TRB1->BDF_NUMCON
			@ nLi, 070 Psay TRB1->BDF_VERCON
		Else
			@ nLi, 052 Psay STR0025+"..." //"TODOS"
		Endif                          
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime e posiciona o sub contrato caso seja pessoa juridica...          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              		
		If !Empty(TRB1->BDF_SUBCON)
			BQC->( dbSeek(xFilial("BQC")+TRB1->BDF_CODOPE+TRB1->BDF_CODEMP+TRB1->BDF_NUMCON+;
										  TRB1->BDF_VERCON+TRB1->BDF_SUBCON+TRB1->BDF_VERSUB) )
			@ nLi, 076 Psay TRB1->BDF_SUBCON
			@ nLi, 084 Psay TRB1->BDF_VERSUB
			@ nLi, 093 Psay Alltrim(Left(BQC->BQC_DESCRI,30))
		Else
			@ nLi, 076 Psay STR0025+"..." //"TODOS"
		Endif                          			
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime os dados da fatura...                                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	              								  		
        SE1->(DbSeek(xFilial("SE1")+TRB1->BDF_PREFIX+TRB1->BDF_NUMTIT+TRB1->BDF_PARCEL+TRB1->BDF_TIPTIT))
		nLi++
		
		@ nLi, 000 Psay SE1->E1_CLIENTE+" - "
		@ nLi, 009 Psay Alltrim(Left(SE1->E1_NOMCLI,30))
		@ nLi, 048 Psay SE1->E1_PREFIXO
		@ nLi, 053 Psay SE1->E1_NUM
		@ nLi, 066 Psay dToc(SE1->E1_VENCTO)
		@ nLi, 090 Psay SE1->E1_ANOBASE+"/"+SE1->E1_MESBASE
		@ nLi, 107 Psay Transform(SE1->E1_VALOR,"@E 99,999,999,999.99")
		nTotGrp += SE1->E1_VALOR
                  
		cSQL := "SELECT BM1_VALOR, BM1_CODTIP, BM1_DESTIP,BM1_TIPO, BM1_LTOTAL FROM "+cBM1Name+" WHERE "
		cSQL += "BM1_FILIAL = '"+xFilial("BM1")+"' 		AND "
		cSQL += "BM1_PREFIX	= '"+TRB1->BDF_PREFIX+"' 	AND "
		cSQL += "BM1_NUMTIT	= '"+TRB1->BDF_NUMTIT+"' 	AND "
		cSQL += "BM1_PARCEL	= '"+TRB1->BDF_PARCEL+"' 	AND "
		cSQL += "BM1_TIPTIT	= '"+TRB1->BDF_TIPTIT+"' 	AND "
		cSQL += "BM1_INTERC	= '"+TRB1->BDF_INTERC+"' 	AND "
		cSQL += "BM1_MES 	= '"+TRB1->BDF_MESTIT+"' 	AND "
		cSQL += "BM1_ANO 	= '"+TRB1->BDF_ANOTIT+"' 	AND "
		cSQL += "BM1_NIVCOB	= '"+TRB1->BDF_NIVEL+"' 	AND "
		cSQL += cBM1Name+".D_E_L_E_T_ = '' "
		cSQL += "ORDER BY " + BM1->(IndexKey())

		PLSQuery(cSQL,"R595Usu")
		lPrimeiro := .F.                            
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acumula os tipo de lancamentos num array para imprimi-lo...        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		       
		a595Usu1 := {}
		a595Usu2 := {}
		While !R595Usu->( Eof() )
			If R595Usu->BM1_TIPO == '1'
				nPos  := Ascan(a595Usu1, {|x| x[2] == R595Usu->BM1_CODTIP .AND. x[4] == R595Usu->BM1_TIPO} )
				If nPos == 0
					Aadd(a595Usu1, {R595Usu->BM1_VALOR, R595Usu->BM1_CODTIP, R595Usu->BM1_DESTIP,;
									  R595Usu->BM1_TIPO,R595Usu->BM1_LTOTAL})
				Else
					a595Usu1[nPos][1] += R595Usu->BM1_VALOR
				Endif                      
				
			Elseif R595Usu->BM1_TIPO == '2'
				nPos  := Ascan(a595Usu2, {|x| x[2] == R595Usu->BM1_CODTIP .AND. x[4] == R595Usu->BM1_TIPO} )
				If nPos == 0
					Aadd(a595Usu2, {R595Usu->BM1_VALOR, R595Usu->BM1_CODTIP, R595Usu->BM1_DESTIP,;
									  R595Usu->BM1_TIPO,R595Usu->BM1_LTOTAL})
				Else
					a595Usu2[nPos][1] += R595Usu->BM1_VALOR
				Endif
			Endif			
			R595Usu->( dbSkip() )
		Enddo    
		R595Usu->(dbClosearea())
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Ordena o array por tipo de lancamento...                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		                     
		aSort(a595Usu,,,{|x, y| x[2] < y[2]})
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime o resumo dos debitos da fatura...                          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nCo := 4
		nLi += 2            
		@ nLi, 010 Psay STR0026		 //"Debitos:"
		@ nLi, 075 Psay STR0027 //"Creditos:"

		nMax := Iif(Len(a595Usu1) >= Len(a595Usu2), Len(a595Usu1), Len(a595Usu2))
		                   
		nLi++
		For nCnt := 1 To nMax

			VldPag()		
			If nCnt <= Len(a595Usu1)
				@ nLi, 010 Psay Alltrim(Left(a595Usu1[nCnt][3],28))+": "
				@ nLi, 044 Psay Transform(a595Usu1[nCnt][1],"@E 99,999,999,999.99")
				nTotDeb += a595Usu1[nCnt][1]
			Endif
										
			If nCnt <= Len(a595Usu2)
				@ nLi, 075 Psay Alltrim(Left(a595Usu2[nCnt][3],28))+": "
				@ nLi, 109 Psay Transform(a595Usu2[nCnt][1],"@E 99,999,999,999.99")
				nTotCre += a595Usu2[nCnt][1]
			Endif
						
			nLi++
		Next
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime o total dos debitos da fatura...                           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		If (nTotDeb+nTotCre) <> 0
			nLi++   
		Endif
		
		If nTotDeb <> 0
			VldPag()          
			@ nLi, 010 Psay STR0028 //"Total dos Debitos:"
			@ nLi, 044 Psay Transform(nTotDeb,"@E 99,999,999,999.99")
			nTotDeb := 0
		Endif
		    	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime o total dos creditos da fatura...                          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		If nTotCre <> 0
			VldPag()
			@ nLi, 075 Psay STR0029 //"Total dos Creditos:"
			@ nLi, 109 Psay Transform(nTotCre,"@E 99,999,999,999.99")
			nTotCre := 0
		Endif		
		
		nLi++
		@ nLi, 000 Psay Replicate("=",132)	
		
		TRB1->( dbSkip() )
	Enddo
	
 	R595Imp->(DbSkip())
	TRB1->( dbClosearea() )
Enddo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
R595Imp->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 
    Set Printer To
    Ourspool(cRel)
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BDC")

Return
      
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё R595ImpAnЁ Autor Ё Geraldo Felix Junior. Ё Data Ё 14.03.04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio analitico...                  Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R595ImpAn()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cLinha	:= ''
LOCAL cQuebra   := ''
LOCAL cSQL  	:= ''
LOCAL cFiltro	:= ''
LOCAL nTotGrp 	:= 0
LOCAL nCol		:= 05
LOCAL nTotCre	:= 0
LOCAL nTotDeb	:= 0
LOCAL cKey		:= ''
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis com os alias utilizados nas querys...                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL cBDCName 	:= BDC->(RetSQLName("BDC"))
LOCAL cBD0Name 	:= BD0->(RetSQLName("BD0"))
LOCAL cBM1Name 	:= BM1->(RetSQLName("BM1"))
LOCAL cBDGName 	:= BDG->(RetSQLName("BDG"))
LOCAL cBDFName 	:= BDF->(RetSQLName("BDF"))
LOCAL cBG9Name 	:= BG9->(RetSQLName("BG9"))
LOCAL cBDDName  := BDD->(RetSQLName("BDD"))
LOCAL cStatus	:= ""
LOCAL Primeiro 	:= ""
LOCAL lTraco := .F.
LOCAL cNivel	:= ""
LOCAL a595Usu	:= {}
LOCAL nCo		:= 0
LOCAL aColunas	:= {{1,000},{2,41},{3,076}}
LOCAL a595Usu1  := {}
LOCAL a595Usu2  := {}
LOCAL nMax		:= 0
LOCAL nGroup1 := 0
LOCAL nGroup2 := 0 ,nCnt
Local lTemFat := .T.
PRIVATE _cChave := ""

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Redefine o cabecalho...                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCabec1     := STR0015+"                                                                                   "+STR0030+" " //"GRUPO"###"NUMERO DO LOTE"
cCabec2     := STR0019+"                                         "+STR0020+"  "+STR0021+"   "+STR0022+"           "+STR0023+"               "+STR0024 //"CLIENTE"###"PRF"###"NUMERO"###"DATA VENCIMENTO"###"COMPETENCIA"###"VALOR TOTAL"

BM1->(DbSetOrder(3))
BDC->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta query...                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cSQL := "SELECT * FROM "+cBDCName+" WHERE "
cSQL += "BDC_FILIAL = '"+xFilial("BDC")+"' AND "
cSQL += "BDC_CODOPE >= '"+mv_par01+"' AND "
cSQL += "BDC_NUMERO >= '"+mv_par03+"' AND "
cSQL += "BDC_CODOPE <= '"+mv_par02+"' AND "
cSQL += "BDC_NUMERO <= '"+mv_par04+"' AND "
If mv_par13 = 1
	cSql += "BDC_INTERC = '1' AND "
Else
	cSql += "BDC_INTERC = '0' AND "
Endif
cSQL += cBDCName+".D_E_L_E_T_ = '' "
cSQL += "ORDER BY " + BDC->(IndexKey())
cStatus	:= "0"

PLSQuery(cSQL,"R595Imp")


If R595Imp->(Eof())
   R595Imp->(DbCloseArea())
   Help("",1,"RECNO")
   Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTxt(PLSTR0001) 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicio da impressao dos detalhes...                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BG9->(DbSetOrder(1))
nLi := 80

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime todos os lotes selecionados no parametros...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
While ! r595Imp->(Eof())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime o cabecalho do relatorio...                                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	VldPag()
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Arquivos diferente para pre-pagamento e intercambio...                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
/*
	If mv_par13 = 1		// InterCambio
		cCodOpe := R595Imp->BDO_CODOPE
		cNumero := R595Imp->BDO_NUMERO
	Else
*/	
		cCodOpe := R595Imp->BDC_CODOPE
		cNumero := R595Imp->BDC_NUMERO
//	Endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Obtem dados das faturas geradas para o lote de cobranca...               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFiltro := "SELECT * FROM "+cBDFName+","+cBG9Name+","+cBDDName+" WHERE "
	cFiltro += cBDFName+".D_E_L_E_T_ = '' AND "
	cFiltro += cBG9Name+".D_E_L_E_T_ = '' AND " 
	cFiltro += cBDDName+".D_E_L_E_T_ = '' AND " 
	cFiltro += "BDF_CODOPE = BG9_CODINT AND BDF_CODEMP = BG9_CODIGO AND "
	cFiltro += "BDF_CODOPE = BDD_CODOPE AND BDF_NUMERO = BDD_NUMERO AND "
	cFiltro += "BDF_NIVEL  = BDD_NIVEL  AND BDD_VLREXT = 0          AND "
	
	cFiltro += "BDF_CODOPE = '"+cCodOpe+"' AND BDF_NUMERO = '"+cNumero+"' AND "
	// contempla novos paremetros...
	cFiltro += "BDF_CODEMP >= '"+mv_par05+"' AND BDF_CODEMP <= '"+mv_par06+"' AND "
	cFiltro += "BDF_NUMCON >= '"+mv_par07+"' AND BDF_NUMCON <= '"+mv_par08+"' AND "
	cFiltro += "BDF_SUBCON >= '"+mv_par09+"' AND BDF_SUBCON <= '"+mv_par10+"' AND "
	cFiltro += "BDF_MATRIC >= '"+mv_par11+"' AND BDF_MATRIC <= '"+mv_par12+"' "
	cFiltro += "ORDER BY BDF_CODOPE, BDF_CODEMP, BDF_NUMERO,  BDF_PREFIX, BDF_NUMTIT  "	
	PLSQUERY(cFiltro,"TRB1")
	If lTemFat
		nLi++
	EndIf
	lTemFat := .F.
	
	While !TRB1->( Eof() )                                        
		cKey := TRB1->BDF_CODOPE+TRB1->BDF_CODEMP+TRB1->BDF_NUMERO
		While !TRB1->( Eof() ) .AND. TRB1->(BDF_CODOPE+BDF_CODEMP+BDF_NUMERO) == cKey
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona o titulo da linha gerada...                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If SE1->(DbSeek(xFilial("SE1")+TRB1->BDF_PREFIX+TRB1->BDF_NUMTIT+TRB1->BDF_PARCEL+TRB1->BDF_TIPTIT))
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Primeira quebra, empresa...                                              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				BG9->( dbSetorder(01) )
				BG9->( dbSeek(xFilial("BG9")+TRB1->(BDF_CODOPE+BDF_CODEMP)) )
				
				@ nLi, 002 Psay TRB1->BDF_CODEMP+" - "+Left(Posicione("BG9",1,xFilial("BG9")+TRB1->BDF_CODOPE+TRB1->BDF_CODEMP,"BG9_DESCRI"),35)+;
				 									   Iif(!Empty(BG9->BG9_EMPANT) .and. !BG9->( Eof() ), "( "+Alltrim(BG9->BG9_EMPANT)+" )", '')
				@ nLi, 090 Psay Substr(SE1->E1_PLNUCOB,5,8)
				nLi++
		
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime os dados do titulo...                                            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nLi++
				@ nLi, 000 Psay SE1->E1_CLIENTE+" - "+Alltrim(Left(SE1->E1_NOMCLI,30))
				@ nLi, 048 Psay SE1->E1_PREFIXO
				@ nLi, 053 Psay SE1->E1_NUM
				@ nLi, 066 Psay dToc(SE1->E1_VENCTO)
				@ nLi, 090 Psay SE1->E1_ANOBASE+"/"+SE1->E1_MESBASE				
				@ nLi, 112 Psay Transform(SE1->E1_VALOR,"@E 99,999,999,999.99")
				nLi++
				@ nLi, 000 Psay Replicate('-',132)
				nLi++
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Obtem a quantidade de usuarios por faixa x produto x sub contrato...     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cFiltro := "SELECT * FROM "+cBM1Name+" WHERE "
				cFiltro += "BM1_NUMTIT = '"+SE1->E1_NUM+"' 		AND "
				cFiltro += "BM1_PREFIX = '"+SE1->E1_PREFIXO+"' 	AND "
				cFiltro += "D_E_L_E_T_ <> '*' "
				cFiltro += "Order by BM1_CODEMP, BM1_CONEMP, BM1_VERCON, BM1_SUBCON, BM1_VERSUB,BM1_CODEVE, BM1_IDAINI, BM1_IDAFIN "
				PlsQuery(cFiltro, "TRB2")
				                                  
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Processa o resultado obtido...                                           Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				While !TRB2->( Eof() ) 
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Somente processa mensalidade e opcionais...                              Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды				
					If TRB2->BM1_CODTIP <> '101' .AND. TRB2->BM1_CODTIP <> '102' .AND. TRB2->BM1_CODTIP <> '103'
						TRB2->( dbSkip() )
						Loop
					Endif
					
					aAcumula 	:= {}
					cNumCon		:= TRB2->BM1_CONEMP
					cVerCon		:= TRB2->BM1_VERCON
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Alimenta array com as faixas etarias...                                  Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды					
					If !Empty(TRB2->BM1_CONEMP)
						BT5->( dbSetorder(01) )
						BT5->( dbSeek(xFilial("BT5")+TRB2->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON)) )
						
						@ nLi, 009 Psay STR0016+" -> "+TRB2->BM1_CONEMP+" / "+STR0017+" -> "+TRB2->BM1_VERCON+; //"Contrato"###"Versao"
										Iif((!Empty(BT5->BT5_ANTCON) .and. !BT5->(Eof())), " ( "+Alltrim(BT5->BT5_ANTCON)+" )", '')
						nLi++
					Endif
					While !TRB2->( Eof() ) .and. TRB2->BM1_CONEMP == cNumCon .and. TRB2->BM1_VERCON == cVerCon
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Quebra do sub contrato...                                                Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If !Empty(TRB2->BM1_SUBCON)
							BQC->( dbSetorder(01) )
							BQC->( dbSeek(xFilial("BQC")+TRB2->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB)) )
							
							@ nLi, 005 Psay "Sub Contrato"+" ->    "+TRB2->BM1_SUBCON+" / "+STR0017+" -> "+TRB2->BM1_VERSUB+; //"Versao"
							" - "+Left(Posicione("BQC",1,xFilial("BQC")+;
							TRB2->BM1_CODINT+TRB2->BM1_CODEMP+;
							TRB2->BM1_CONEMP+TRB2->BM1_VERCON+;
							TRB2->BM1_SUBCON+TRB2->BM1_VERSUB,;
							"BQC_DESCRI"),45)+Iif(!Empty(BQC->BQC_ANTCON) .and. !BQC->(Eof())," ( "+Alltrim(BQC->BQC_ANTCON)+" )",'')
							nLi+=2
						Endif
						
						cSubCon		:= TRB2->BM1_SUBCON
						cVerSub		:= TRB2->BM1_VERSUB
						While !TRB2->( Eof() ) .and. TRB2->BM1_CONEMP == cNumCon .and. TRB2->BM1_VERCON == cVerCon .and. ;
							TRB2->BM1_SUBCON == cSubCon .and. TRB2->BM1_VERSUB == cVerSub
							    
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Somente processa mensalidade e opcionais...                              Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды				
							If TRB2->BM1_CODTIP <> '101' .AND. TRB2->BM1_CODTIP <> '102' .AND. TRB2->BM1_CODTIP <> '103'
								TRB2->( dbSkip() )
								Loop
							Endif

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Quebra do produto...                                                     Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If TRB2->BM1_CODTIP <> '103'
								@ nLi, 010 Psay STR0031+" ->         "+Alltrim(TRB2->BM1_CODEVE)+" / "+STR0017+" -> "+TRB2->BM1_VERCON+; //"Produto"###"Versao"
								" - "+Posicione("BI3",1,xFilial("BI3")+;
								TRB2->BM1_CODINT+Substr(TRB2->BM1_CODEVE,1,4),;
								"BI3_DESCRI")
							Else
								@ nLi, 001 Psay STR0032+" ->" //"Taxa de Incricao"
							Endif
							nLi += 2
							
							cCodEve		:= TRB2->BM1_CODEVE
							While !TRB2->( Eof() ) .and. TRB2->BM1_CONEMP == cNumCon .and. TRB2->BM1_VERCON == cVerCon .and. ;
								TRB2->BM1_SUBCON == cSubCon .and. TRB2->BM1_VERSUB == cVerSub .and. ;
								TRB2->BM1_CODEVE == cCodEve
								
								If (nPos := Ascan(aAcumula, {| x |	 x[2] == TRB2->BM1_VALOR  .and.;
									x[3] == TRB2->BM1_IDAINI .and.;
									x[4] == TRB2->BM1_IDAFIN})) == 0
									Aadd(aAcumula, {1, TRB2->BM1_VALOR, TRB2->BM1_IDAINI, TRB2->BM1_IDAFIN})
								Else
									aAcumula[nPos][1] += 1
								Endif
								
								TRB2->( dbSkip() )
							Enddo
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Imprimea as faixas, qtd. de usuarios e valores...                        Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							For nCnt := 1 To Len(aAcumula)
								@ nLi, 030 Psay STR0033+StrZero(aAcumula[nCnt][3],3)+" a "+; //"Faixa de "
								StrZero(aAcumula[nCnt][4],3)+"     -   "+;
								Transform(aAcumula[nCnt][1], "@E 999999")+"      x   "+;
								Transform(aAcumula[nCnt][2], "@E 99,999,999,999.99")+"      =   "+;
								Transform((aAcumula[nCnt][2]*aAcumula[nCnt][1]),"@E 9,999,999,999,999.99")
								
								nGroup1 += aAcumula[nCnt][1]
								nGroup2 +=(aAcumula[nCnt][2]*aAcumula[nCnt][1])
								
								nLi++
							Next

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Imprime o valor total por produto...                                     Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды							    
							@ nLi, 080 Psay STR0034+" -> " //"Total"
							@ nLi, 100 Psay Transform(nGroup2,"@E 9,999,999,999,999.99")
							nLi+= 2
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Reseta as variaveis totalizadoras...                                     Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды							    							
							aAcumula := {}
							nGroup1  := 0
							nGroup2  := 0							
						Enddo
					Enddo
				Enddo
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula os tipo de lancamentos num array para imprimi-lo...        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				a595Usu1 := {}
				a595Usu2 := {}
				TRB2->( dbGotop() )
				
				While !TRB2->( Eof() )
					If TRB2->BM1_TIPO == '1'
						nPos  := Ascan(a595Usu1, {|x| x[2] == TRB2->BM1_CODTIP .AND. x[4] == TRB2->BM1_TIPO} )
						If nPos == 0
							Aadd(a595Usu1, {TRB2->BM1_VALOR, TRB2->BM1_CODTIP, TRB2->BM1_DESTIP,;
							TRB2->BM1_TIPO,TRB2->BM1_LTOTAL,1})
						Else
							a595Usu1[nPos][1] += TRB2->BM1_VALOR  
							a595Usu1[nPos][6] ++
						Endif
						
					Elseif TRB2->BM1_TIPO == '2'
						nPos  := Ascan(a595Usu2, {|x| x[2] == TRB2->BM1_CODTIP .AND. x[4] == TRB2->BM1_TIPO} )
						If nPos == 0
							Aadd(a595Usu2, {TRB2->BM1_VALOR, TRB2->BM1_CODTIP, TRB2->BM1_DESTIP,;
							TRB2->BM1_TIPO,TRB2->BM1_LTOTAL,1})
						Else
							a595Usu2[nPos][1] += TRB2->BM1_VALOR
							a595Usu2[nPos][6] ++
						Endif
					Endif
					TRB2->( dbSkip() )
				Enddo
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Ordena o array por tipo de lancamento...                           Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aSort(a595Usu,,,{|x, y| x[2] < y[2]})
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime o resumo dos debitos da fatura...                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nCo := 4                            				
				
				@ nLi, 000 Psay Replicate('-', 132); nLi++				
				@ nLi, 010 Psay STR0026 //"Debitos:"
				@ nLi, 075 Psay STR0027 //"Creditos:"
				
				nMax := Iif(Len(a595Usu1) >= Len(a595Usu2), Len(a595Usu1), Len(a595Usu2))
				
				nLi++
				For nCnt := 1 To nMax
					VldPag()
					If nCnt <= Len(a595Usu1)
						@ nLi, 005 Psay Alltrim(Left(a595Usu1[nCnt][3],28))
						@ nLi, 038 Psay " - "+Transform(a595Usu1[nCnt][6],"99999")
						@ nLi, 050 Psay Transform(a595Usu1[nCnt][1],"@E 9,999,999,999,999.99")
						nTotDeb += a595Usu1[nCnt][1]
					Endif
					
					If nCnt <= Len(a595Usu2)
						@ nLi, 075 Psay Alltrim(Left(a595Usu2[nCnt][3],28))
						@ nLi, 102 Psay " - "+Transform(a595Usu2[nCnt][6],"99999")
						@ nLi, 110 Psay Transform(a595Usu2[nCnt][1],"@E 9,999,999,999,999.99")
						nTotCre += a595Usu2[nCnt][1]
					Endif
					nLi++
				Next
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime o total dos debitos da fatura...                           Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If (nTotDeb+nTotCre) <> 0
					nLi++
				Endif
				
				If nTotDeb <> 0
					VldPag()
					@ nLi, 005 Psay STR0028 //"Total dos Debitos:"
					@ nLi, 050 Psay Transform(nTotDeb,"@E 9,999,999,999,999.99")
					nTotDeb := 0
				Endif
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Imprime o total dos creditos da fatura...                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nTotCre <> 0
					VldPag()
					@ nLi, 075 Psay STR0029 //"Total dos Creditos:"
					@ nLi, 110 Psay Transform(nTotCre,"@E 9,999,999,999,999.99")
					nTotCre := 0
				Endif
				
				nLi++
				@ nLi, 000 Psay Replicate("=",132)
				nLi++
				TRB2->( dbClosearea() )
			Endif
			TRB1->( dbSkip() )
		Enddo
		nLi++
	Enddo
	TRB1->( dbCloseArea() )
	r595Imp->( dbSkip() )
Enddo

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
R595Imp->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 
    Set Printer To
    Ourspool(cRel)
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("BDC")

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠ 
╠╠ЁPrograma   Ё R595Cabec Ё Autor Ё Tulio Cesar          Ё Data Ё 14.06.02 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime Cabecalho                                          Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function R595Cabec()      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime cabecalho...                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nLi := Cabec(cTitulo,cCabec1,cCabec2,cRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return                                                                       
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠ 
╠╠ЁPrograma   Ё VLDPAG    Ё Autor Ё Tulio Cesar          Ё Data Ё 14.06.02 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Valida a proxima pagina...                                 Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/
Static Function VldPag()

If nLi > nQtdLin
   R595Cabec()
Endif 

Return

/*                                                                           
          10        20        30        40        50        60        70        80        90        100       110
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
GRUPO                                               CONTRATO    VERSAO  SUB CONTRATO  VERSAO  
Cliente                               		    PRF  NUMERO      Data Vencimento                        Valor
-----------------------------------------------------------------------------------------------------------------
9999   - ASSOCIACAO DOS FUNCIONARIOS DA UNIFAC	    0000000001  0001      000001      0001
999999 - SPADOTTO & SPADOTTO LTDA ME  		    PLS  000001	    20/03/04			  			 9.999.999,99
	    
Debitos:
Produto/Plano (Mensalidade): 999.999,99  Taxa InscriГЦo/AdesЦo: 999.999,99  Custo Operacional.....: 999.999,99
CartЦo de IdentificaГЦo....:  99.999,99  Taxa Administrativa..:  99.999,99  Mensalidade Retroativa: 999.999,99
Valor base IR..............: 999.999,99  Valor do IR..........:  99.999,99
*/


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Fun┤┘o    ЁAjustaSX1 Ё Autor Ё Julio C.Guerato       Ё Data Ё 16/03/10 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descri┤┘o |Ajusta SX1 com as consultas padroes                         Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso       Ё                                                            Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AjustaSX1()

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

//Matricula De
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"11")) .And. AllTrim(SX1->X1_F3) <> "BA1PLS"  
    RecLock("SX1",.F.)
   		SX1->X1_F3 := "BA1PLS" 
    SX1->(MsUnlock())
EndIf

//Matricula Ate
If SX1->(DbSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"12")) .And. AllTrim(SX1->X1_F3) <> "BA1PLS" 
    RecLock("SX1",.F.)
       	SX1->X1_F3 := "BA1PLS" 
    SX1->(MsUnlock())
EndIf

If SX1->(dbSeek((Padr(cPerg,Len(SX1->X1_GRUPO))+"14"))) .And. !Empty(AllTrim(SX1->X1_DEF03))
	RecLock("SX1",.F.)
	SX1->X1_DEF03   := ""
	SX1->X1_DEFSPA3 := ""
	SX1->X1_DEFENG3 := ""
	SX1->(msUnLock())
EndIf

Return     


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠Ё Fun┤┘o    ЁAjustaSXB Ё Autor Ё Totvs                 Ё Data Ё 25/07/11 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠Ё Descri┤┘o |Ajusta a SXB                                                Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso       Ё                                                            Ё╠╠
╠╠цдддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function AjustaSXB() 

Local nJ      := 0 
Local nI      := 0
Local aSXB 	  := {}
Local bAtu	  := .F.      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                             
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If !SXB->(DbSeek("BA1PLS"))        
	bAtu := .T.
    aAdd(aSXB,{"BA1PLS","1","01","DB","Usuarios","Usuarios","Users","BA1",""})	 
	aAdd(aSXB,{"BA1PLS","2","01","02","Matricula","Matricula","Registration","",""})
	aAdd(aSXB,{"BA1PLS","2","02","03","Nome","Nombre","Name","",""})                 
	aAdd(aSXB,{"BA1PLS","2","03","01","Numero do Contrato","Numero del Contrato","Contract Number","",""})
	aAdd(aSXB,{"BA1PLS","2","04","05","Matric Sist.Antigo","Matric Sist.Anterior","Former System Reg.","",""})
	aAdd(aSXB,{"BA1PLS","4","01","01","Matricula","Matricula","Registration","BA1->(BA1_CODINT+'.'+BA1_CODEMP+'.'+BA1_MATRIC + '-' + BA1_TIPREG+'-'+BA1_DIGITO)",""})
	aAdd(aSXB,{"BA1PLS","4","01","02","Nome do Usuario","Nombre del Usuario","User Name","BA1_NOMUSR",""})
	aAdd(aSXB,{"BA1PLS","4","02","01","Matricula","Matricula","Registration","BA1->(BA1_CODINT+'.'+BA1_CODEMP+'.'+BA1_MATRIC + '-' + BA1_TIPREG+'-'+BA1_DIGITO)",""})
	aAdd(aSXB,{"BA1PLS","4","02","02","Nome do Usuario","Nombre del Usuario","User Name","BA1_NOMUSR",""})
	aAdd(aSXB,{"BA1PLS","4","03","01","Numero do Contrato","Numero del Contrato","Contract Number","BA1_NUMCON",""})
	aAdd(aSXB,{"BA1PLS","4","03","02","Nome do Usuario","Nombre del Usuario","User Name","BA1_NOMUSR",""})
	aAdd(aSXB,{"BA1PLS","4","04","01","Matric Sist.Antigo","Matric Sist.Anterior","Former System Reg.","BA1->(BA1_MATANT+BA1_TIPANT)",""})
	aAdd(aSXB,{"BA1PLS","4","04","02","Matricula","Matricula","Registration","BA1->(BA1_CODINT+'.'+BA1_CODEMP+'.'+BA1_MATRIC + '-' + BA1_TIPREG+'-'+BA1_DIGITO)",""})
	aAdd(aSXB,{"BA1PLS","4","04","03","Nome do Usuario","Nombre del Usuario","User Name","BA1_NOMUSR",""})
	aAdd(aSXB,{"BA1PLS","5","01","01","","","","BA1_MATRIC",""})
	aAdd(aSXB,{"BA1PLS","6","01","01","","","","PLSFilTp6('BA1')",""})						 
EndIf 

If bAtu	
	For nI := 1 To Len(aSXB)
		If !SXB->(MsSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI][3]+aSXB[nI][4]))
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		EndIf  
		For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	Next nI
EndIf

Return
