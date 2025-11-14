#INCLUDE "PLSR987.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "topconn.CH"


/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSR987 Ё Autor Ё Marcos Alves           Ё Data Ё 03/05/04 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Relatorio de reembolso                                     Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR987()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSR987()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis padroes para todos os relatorios...                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cDesc1            := STR0001  //"RelaГЦo dos Reembolso Concedidos"
Local cDesc2            := STR0002 //" Concedidos"
Local cDesc3            := ""
Local cAlias            := "B44"
Local aOrdens           := {STR0003,STR0004,STR0019} //"Matricula","Reembolso"
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis da funcao SETPRINTER											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private wnrel
Private cTitulo     	:= STR0001 //"RelaГЦo dos Reembolsos concedidos"
Private cCabec1     	:= STR0005 //"Num.Reemb. Matricula             Nome Usuario                                        Codigo Nome Rede Nao Credenciada                Dt Util  Dt Digit Vlr Pago       Vlr Reembolso"
Private cCabec2     	:= STR0006 //"           Procedimento     Descricao                                                                                                                                 Vlr Reembolso"
Private cNomeProg   	:= "PLSR987"
Private cPerg       	:= PADR("PLR987", Len(SX1->X1_GRUPO))
Private Li              := 99
Private m_pag       	:= 1
Private aReturn     	:= { STR0007, 1,STR0008, 1, 1, 1, "",1 } //"Zebrado"#"Administracao"
Private cTamanho	    := "G"
Private lDicion     	:= .F.
Private lCompres    	:= .F.
Private lCrystal    	:= .F.
Private lFiltro     	:= .T.
Private lAbortPrint 	:= .F.                                                                       
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama SetPrint                                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := "PLSR987"
wnRel := SetPrint(cAlias, wnRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrdens,,cTamanho,,lFiltro, lCrystal)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se foi cancelada a operacao                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  nLastKey  == 27
    Return
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Configura impressora                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetDefault(aReturn,cAlias)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Emite relat╒rio                                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
msAguarde( {|| PLSR987IMP() }, cTitulo ,"", .T.)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   ЁPLSR987IMPЁ Autor Ё Marcos Alves          Ё Data Ё 03/05/04 Ё╠╠
╠╠цдддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Imprime detalhe do relatorio...                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function PLSR987IMP()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nQtdLin  	:= 58
Local nColuna  	:= 00
Local nLimite  	:= 220
Local cLinha    := ""
Local cSQL		:= ""
Local nOrdSel  	:= aReturn[8] 
//Local cBA1Name 	:= RetSQLName("BA1")
//Local cBKDName 	:= RetSQLName("B44")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis para o pergunte                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cOper   	:= Space(4)
Local cEmpIni  	:= Space(4)
Local cEmpFim  	:= Space(4)
Local cContIni 	:= Space(12)
Local cContFim 	:= Space(12)
Local cSubContI	:= Space(9)
Local cSubContF	:= Space(9)
Local cMesIni  	:= Space(2)
Local cMesFim  	:= Space(2)
Local cAnoIni  	:= Space(4)
Local cAnoFim	:= Space(4)
Local lProc    	:= .F.
Local lImMatAn    := .F.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do grupo de cabecalho                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aVar		   := {} 
Local lFirst		:= .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa parametros do relatorio...                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
cOper    := mv_par01
cEmpIni  := mv_par02
cEmpFim  := mv_par03
cContIni := mv_par04
cContFim := mv_par05
cSubContI:= mv_par06
cSubContF:= mv_par07
cMesIni  := mv_par08
cMesFim  := mv_par09
cAnoIni  := mv_par10
cAnoFim  := mv_par11   
lProc    := (mv_par12==1)
lImMatAn := (mv_par13!=1)   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializacao do array do cabecalho de grupo/empresas                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aVar,Space(TamSx3("B44_FILIAL")[1]))								//[1]Filial
aadd(aVar,Space(TamSx3("B44_OPEMOV")[1]+TamSx3("B44_CODEMP")[1]))		//[2]Grupo/empresa
aadd(aVar,Space(TamSx3("BA1_CONEMP")[1]))								//[3]Contrato
aadd(aVar,Space(TamSx3("BA1_VERCON")[1]))								//[4]Versao do contrato
aadd(aVar,Space(TamSx3("BA1_SUBCON")[1]))								//[5]SubContrato
aadd(aVar,Space(TamSx3("BA1_VERSUB")[1]))                              //[6]Versao do subcontrato
aadd(aVar,Space(TamSx3("BKD_NOMEMP")[1]))								//[7]Nome Empresa
aadd(aVar,Space(TamSx3("B44_MESPAG")[1]))								//[8]Mes Base do Pagamento
aadd(aVar,Space(TamSx3("B44_ANOPAG")[1]))								//[9]Ano Base do Pagamento
aadd(aVar,0)															//[10]Totalizador de Mes/Ano
aadd(aVar,0)															//[11]Totalizador de SubContrato
aadd(aVar,0)															//[12]Totalizador de Contrato
aadd(aVar,0)															//[13]Totalizador de Grupo empresa
aadd(aVar,0)															//[14]Totalizador Geral
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
B44->(DbSetOrder(1)) // Cabecalho do reembolso
B45->(DBSetOrder(1)) // Itens do reembolso (procedimentos)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mensagem de processamento                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
msProcTxt(STR0009) //"Selecionando registros ..."
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSQL := "SELECT  "
cSQL += "       B44.B44_NUMAUT, "
cSQL += "       B44.B44_OPEMOV, "
cSQL += "       B44.B44_CODEMP, "
cSQL += "       B44.B44_MATRIC, "
cSQL += "       B44.B44_TIPREG, "
cSQL += "       B44.B44_REGEXE, "
cSQL += "       B44.B44_NOMSOL, "
cSQL += "       B44.B44_DATPRO, "  
cSQL += "       B44.B44_DTDIGI, "
cSQL += "       B44.B44_MESPAG, "
cSQL += "       B44.B44_ANOPAG, "
cSQL += "       B44.B44_VLRMAN, "  //VALOR REEMBOLSADO
cSQL += "       B44.B44_VLRPAG, "  //pago pelo usuario
cSQL += "       BA1.BA1_CONEMP, "
cSQL += "       BA1.BA1_VERCON, "
cSQL += "       BA1.BA1_SUBCON, "
cSQL += "       BA1.BA1_VERSUB, "  
cSQL += "       BA1.BA1_MATANT  "    
cSQL +=      " FROM" + RetSQLName("B44") + " B44 "
cSQL += 	 "	JOIN  " + RetSQLName("BA1") + " BA1    ON B44.B44_CODEMP = BA1.BA1_CODEMP AND B44.B44_MATRIC = BA1.BA1_MATRIC AND "
cSQL +=      "  B44.B44_TIPREG = BA1.BA1_TIPREG AND BA1.D_E_L_E_T_ <> '*'  AND "
cSQL +=      " B44.B44_CODEMP  BETWEEN '" + cEmpIni + "' AND '" + cEmpFim + "' AND "
cSQL +=      " B44.B44_MESPAG      BETWEEN '" + cMesIni + "' AND '" + cMesFim + "' AND "
cSQL +=      " B44.B44_ANOPAG      BETWEEN '" + cAnoIni + "' AND '" + cAnoFim + "' AND "
cSQL +=      " B44.D_E_L_E_T_ <> '*'  "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acrescenta filtro informado pelo usuario na funcao setprint              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  ! Empty(aReturn[7])
    cSQL += " AND (" + alltrim(aReturn[7])+" ) "
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acrescenta a ordem selecionada                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Do Case
   Case nOrdSel == 1
		cSQL += " ORDER BY   B44.B44_CODEMP , BA1.BA1_CONEMP , BA1.BA1_VERCON , BA1.BA1_SUBCON , BA1.BA1_VERSUB , B44.B44_MESPAG , B44.B44_ANOPAG "//1-B44.B44_CODINT, U-B44.B44_CODRBS
   Case nOrdSel == 2
		cSQL += " ORDER BY  B44.B44_CODEMP , BA1.BA1_CONEMP , BA1.BA1_VERCON , BA1.BA1_SUBCON , BA1.BA1_VERSUB , B44.B44_MESPAG , B44.B44_ANOPAG , B44.B44_MATRIC , B44.B44_TIPREG" //1-B44.B44_CODINT +
	Case nOrdSel == 3
		cSQL += " ORDER BY B44.B44_MESPAG , B44.B44_ANOPAG , BA1.BA1_MATANT , B44.B44_MATRIC , B44.B44_TIPREG"
EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha o arquivo BKD, para abri-lo com a query                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
B44->(dbCloseArea())
 cSQL :=  ChangeQuery(cSQL)

 TCQUERY cSQL NEW ALIAS "QRY"
 DbSelectArea("QRY")
 DbGoTop()
 
If !lProc
   cCabec2:=''
EndIf
While ! B44->(Eof())
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se foi cancelada a impressao                                 Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Interrupcao(lAbortPrint)
		Li ++
		@ Li, nColuna pSay PLSTR0002
		Exit
	Endif                              
	nTotal := 0
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Mensagem de processamento                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MsProcTXT(STR0010+B44->B44_NUMAUT+"...") //"Imprimindo Reembolso :"
	If nOrdSel <> 3
		If  !PLR987Val(@aVar,1).OR.Li > nQtdLin
			Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
			@ Li++,nColuna pSay STR0011+aVar[2]+" - "+aVar[7]  //"Grupo/Empresa       : "
			@ Li++,nColuna pSay STR0012+aVar[3]+"/"+aVar[4]    //"Contrato/Versao     : "
			@ Li++,nColuna pSay STR0013+aVar[5]+"/"+aVar[6]    //"Subcontrato/Versao  : "
		EndIf		
		If !PLR987Val(@aVar,2)
			@ Li++,nColuna pSay ""
			@ Li++,nColuna pSay STR0014+aVar[8]+"/"+aVar[9]  //"Mes/Ano Pagamento   : "
			@ Li++,nColuna pSay ""
		EndIf
	Else
		If  lFirst .or. Li > nQtdLin
			Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
			lFirst := .F.
		Endif
				
		If !PLR987Val(@aVar,3)
			@ Li++,nColuna pSay ""
			@ Li++,nColuna pSay STR0014+aVar[8]+"/"+aVar[9]  //"Mes/Ano Pagamento   : "
			@ Li++,nColuna pSay ""
		EndIf
	Endif
	cLinha:=B44->B44_NUMAUT+Space(5)
	If !lImMatAn
		cLinha+=B44->B44_OPEMOV+"."
		cLinha+=B44->B44_CODEMP+"."
		cLinha+=B44->B44_MATRIC+"."
		cLinha+=B44->B44_TIPREG+"-"
		cLinha+=BA1->BA1_DIGITO+" "
	Else
		cLinha+=BA1->BA1_MATANT+" "
	Endif
	cLinha+=BA1->BA1_NOMUSR+" "
	cLinha+=B44->B44_REGEXE+" "
	cLinha+=B44->B44_NOMSOL+"    "
	//cLinha+=Posicione("BK6",3,xFilial("BK6")+B44->B44_REGEXE,"BK6_NOME")+" " ///Rede nЦo credenciada
	cLinha+=DToC(B44->B44_DATPRO)+"  "  // data utilizaГЦo
	cLinha+=DToC(B44->B44_DTDIGI)+"  "// data digitaГЦo
	cLinha+=Transform(B44->B44_VLRMAN,"@E 999,999,999.99")+" "//valor pagamento do Beneficiario
	/*If !lProc
		cLinha+=Transform(B44->B44_VLRPAG,"@E 999,999,999.99")
   Endif*/
	@ Li++,nColuna pSay cLinha
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Impressao dos procedimentos                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lProc
		dbSelectArea("B45")
		dbsetorder(1)
		dbSeek(xFilial("B45")+B44->B44_OPEMOV+ B44->B44_ANOAUT + B44->B44_MESAUT + B44->B44_NUMAUT )
		While !Eof().AND.B44->B44_FILIAL==xFilial("B45").AND.B45->B45_NUMAUT==B44->B44_NUMAUT .AND. B45->B45_OPEMOV ==B44->B44_OPEMOV ;
			.AND. B45->B45_ANOAUT==B44->B44_ANOAUT .AND. B45->B45_MESAUT == B44->B44_MESAUT
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Trata quantidade de linhas...                                     Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  Li+5 > nQtdLin
				Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
			Endif
			//cLinha:=BKE->BKE_CODPRO+" "
			//
			cLinha:= padr(PLSPICPRO(B45->B45_CODPAD,B45->B45_CODPRO),len(B45->B45_CODPRO))+" "
			cLinha+=Subs(Posicione("BR8",1,xFilial("BR8")+B45->B45_CODPAD+B45->B45_CODPRO,"BR8_DESCRI"),1,136)+" "
			cLinha+=Transform(B45->B45_VLRBPR,"@E 999,999,999.99")
			nTotal += B45->B45_VLRBPR
			@ Li++,nColuna+11 pSay cLinha
			B45->(dbSkip())
		End
		If lProc
			If  Li+5 > nQtdLin
				Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
			Endif
			cLinha:= space(Len(B45->B45_CODPRO))+" "
			cLinha+=space(Len(Subs(Posicione("BR8",1,xFilial("BR8")+B45->B45_CODPAD+B45->B45_CODPRO,"BR8_DESCRI"),1,110)))+STR0023+space(21)
			cLinha+=Transform(nTotal,"@E 999,999,999.99")
			@ Li++,nColuna+11 pSay cLinha
		Endif	
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores                                                   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aVar[10]+=B44->B44_VLRPAG 	//[10]Totalizador de Mes/Ano
	aVar[11]+=B44->B44_VLRPAG 	//[11]Totalizador de SubContrato
	aVar[12]+=B44->B44_VLRPAG 	//[12]Totalizador de Contrato
	aVar[13]+=B44->B44_VLRPAG 	//[13]Totalizador de Grupo empresa
	aVar[14]+=B44->B44_VLRPAG 	//[14]Totalizador Geral
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                               Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	B44->(DBSkip())
	dbSelectArea("BA1")
	dbSetOrder(2)
	dbSeek(xFilial("BKD")+B44->B44_OPEMOV+B44->B44_CODEMP+B44->B44_MATRIC+B44->B44_TIPREG)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trata quantidade de linhas...                                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Li+5 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Totalizador de Mes/Ano                                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  aVar[8]<>B44->B44_MESPAG.OR.aVar[9]<>B44->B44_ANOPAG
		@ Li++,nColuna pSay STR0020+aVar[8]+"/"+aVar[9]+space(121)+Transform(aVar[10],"@E 999,999,999.99") //"           Total Ano/Mes "
		@ Li++,nColuna pSay replicate("-",nLimite)
		aVar[10]:=0		//[10]Totalizador de Mes/Ano
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trata quantidade de linhas...                                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Li+5 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Totalizador de SubContrato                                       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aVar[5]<>BA1->BA1_SUBCON .and. (nOrdSel == 1 .or. nOrdSel == 2)
		li++
		@ Li++,nColuna pSay STR0015+aVar[5]+"/"+aVar[6]+space(115)+Transform(aVar[11],"@E 999,999,999.99") //"           Total Subcontrato/Versao "
		aVar[11]:=0		//[11]Totalizador de SubContrato
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trata quantidade de linhas...                                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Li+5 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Totalizador de Contrato                                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд`ддды
	If aVar[3]<>BA1->BA1_CONEMP .and. (nOrdSel == 1 .or. nOrdSel == 2)
		li++
		@ Li++,nColuna pSay STR0016+aVar[3]+"/"+aVar[4]+space(115)+Transform(aVar[12],"@E 999,999,999.99") //"           Total Contrato/Versao 	"
		aVar[12]:=0    	//[12]Totalizador de Contrato
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Trata quantidade de linhas...                                     Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  Li+5 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	Endif
	If  Li+5 > nQtdLin
		Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime Totalizador de Grupo empresa                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If aVar[2]<>(B44->B44_OPEMOV+B44->B44_CODEMP) .and. (nOrdSel == 1 .or. nOrdSel == 2)
		li++
		@ Li++,nColuna pSay STR0017+aVar[2]+" - "+Subs(aVar[7],1,136)+space(42)+Transform(aVar[13],"@E 999,999,999.99")  //"           Total Grupo/Empresa 	"
		aVar[13]:=0		//[13]Totalizador de Grupo empresa
	EndIf
Enddo
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Trata quantidade de linhas...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  Li+5 > nQtdLin
   Cabec(cTitulo,cCabec1,cCabec2,wnRel,cTamanho,IIF(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime totalizadores Geral                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li++
@ Li++,nColuna pSay STR0018+"  "+Transform(aVar[14],"@E 999,999,999.99") //"           Total Geral			                                                                                                                                 "
aVar[14]:=0		//[13]Totalizador de Grupo empresa
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime rodape do relatorio...                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Roda(0,space(10),cTamanho)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo...                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
B44->(dbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Libera impressao                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  aReturn[5] == 1 
    Set Printer To
    Ourspool(wnRel)
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim do Relat╒rio                                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return 
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLR987Val  Ё Autor Ё Marcos Alves        Ё Data Ё 06.06.04 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validae quebra de totalizador                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Modulo do PLS                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ aVar                                      				  Ё╠╠
╠╠Ё          Ё nTip - 1 - Valida Grupo/empresa ; 2 - Valida Mes/Ano       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁObservacaoЁ Layout do aVar                            				  Ё╠╠
╠╠Ё          Ё------------------------------------------------------------Ё╠╠
╠╠Ё          Ё   [1]Filial                                                Ё╠╠
╠╠Ё          Ё   [2]Grupo/empresa                                         Ё╠╠
╠╠Ё          Ё   [3]Contrato                                              Ё╠╠
╠╠Ё          Ё   [4]Versao do contrato                                    Ё╠╠
╠╠Ё          Ё   [5]SubContrato                                           Ё╠╠
╠╠Ё          Ё   [6]Versao do subcontrato                                 Ё╠╠
╠╠Ё          Ё   [7]Nome Empresa                                          Ё╠╠
╠╠Ё          Ё   [8]Mes Base do Pagamento                                 Ё╠╠
╠╠Ё          Ё   [9]Ano Base do Pagamento                                 Ё╠╠
╠╠Ё          Ё   [10]Totalizador de Mes/Ano                               Ё╠╠
╠╠Ё          Ё   [11]Totalizador de SubContrato                           Ё╠╠
╠╠Ё          Ё   [12]Totalizador de Contrato                              Ё╠╠
╠╠Ё          Ё   [13]Totalizador de Grupo empresa                         Ё╠╠
╠╠Ё          Ё   [14]Totalizador Geral                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
 ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLR987Val(aVar,nTip)
Local lRet	:=.F.

dbSelectArea("BA1")
dbSetOrder(2)
dbSeek(xFilial("BKD")+B44->B44_OPEMOV+B44->B44_CODEMP+B44->B44_MATRIC+B44->B44_TIPREG)
If nTip=2
	If 	aVar[8]==B44->B44_MESPAG.AND.;
		aVar[9]==B44->B44_ANOPAG
		lRet:=.T.
	Else
		aVar[8]:=B44->B44_MESPAG
		aVar[9]:=B44->B44_ANOPAG
		lRet:=.F.
	EndIf
	Return lRet
EndIf
If nTip=3
	If 	aVar[8]==B44->B44_MESPAG.AND.;
		aVar[9]==B44->B44_ANOPAG
		lRet:=.T.
	Else
		aVar[8]:=B44->B44_MESPAG
		aVar[9]:=B44->B44_ANOPAG
		lRet:=.F.
	EndIf
	Return lRet
EndIf
If 	aVar[1]==xFilial("BKD").AND.;
	aVar[2]==B44->B44_OPEMOV+B44->B44_CODEMP.AND.;
	aVar[3]==BA1->BA1_CONEMP.AND.;
	aVar[4]==BA1->BA1_VERCON.AND.;
	aVar[5]==BA1->BA1_SUBCON.AND.;
	aVar[6]==BA1->BA1_VERSUB
	lRet:=.T.
Else
	aVar[1]:=xFilial("BKD")
	aVar[2]:=B44->B44_OPEMOV+B44->B44_CODEMP
	aVar[3]:=BA1->BA1_CONEMP
	aVar[4]:=BA1->BA1_VERCON
	aVar[5]:=BA1->BA1_SUBCON
	aVar[6]:=BA1->BA1_VERSUB
	aVar[7]:=Posicione("BG9",1,xFilial("BG9")+B44->B44_OPEMOV+B44->B44_CODEMP,"BG9_DESCRI")
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Inicializando o array do mes e ano para impressao do cabecalho sempreЁ
    //Ё que imprimir o cabecalho do grupo/empresa                            Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aVar[8]:=Space(TamSx3("B44_MESPAG")[1])
	aVar[9]:=Space(TamSx3("B44_ANOPAG")[1])
	lRet:=.F.
EndIf

Return lRet

