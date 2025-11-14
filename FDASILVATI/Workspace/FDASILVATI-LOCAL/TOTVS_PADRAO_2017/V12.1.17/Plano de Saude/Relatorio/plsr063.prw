
#include "PLSMGER.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR063 ³ Autor ³ Eduardo Motta          ³ Data ³ 07.07.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relatorio da Curva de Gauss por Especialidade              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR063()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR063()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nQtdLin     := 55
PRIVATE cNomeProg   := "PLR063"
PRIVATE nLimite     := 220
PRIVATE cTamanho    := "G"
PRIVATE cTitulo     := FunDesc() //"Curva de Gauss por Especialidade"
PRIVATE cDesc1      := FunDesc() //"Curva de Gauss por Especialidade"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BSR"
PRIVATE cPerg       := "PLR063"
PRIVATE nRel        := "PLSR063"
PRIVATE nLi         := nQtdLin+1
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := "                                               Numero de  Numero de    Qtd CHs     Qtd CHs     Qtd. CHs  CHs Exames      Variacao na  Desvio"
PRIVATE cCabec2     := "Codigo CRM        Nome                         Consultas  Exames       Gerados  Auto-Gerados      Total  /Consultas      Curva Gauss  Padrao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros do relatorio (SX1)...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cOperad
PRIVATE cMes
PRIVATE cAno
PRIVATE cRdaIni
PRIVATE cRdaFim
PRIVATE cEspIni
PRIVATE cEspFim
PRIVATE nOculta
PRIVATE cLocIni
PRIVATE cLocFim

AJUSTASX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama SetPrint                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRel := SetPrint(cAlias,nRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lDicion,aOrderns,lCompres,cTamanho,{},lFiltro,lCrystal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi cancelada a operacao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey  == 27
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros do relatorio...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

cOperad := mv_par01
cMes    := mv_par02
cAno    := mv_par03
cRdaIni := mv_par04
cRdaFim := mv_par05
cEspIni := mv_par06
cEspFim := mv_par07
nOculta := mv_par08
cLocIni := mv_par09
cLocFim := mv_par10

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsAguarde({|| R063Imp() }, cTitulo, "", .T.)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R063Imp  ³ Autor ³ Eduardo Motta         ³ Data ³ 07.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R063Imp()

Local cDesLoc := ""
Local cSql    := ""
Local cCurva  := ""
Local cCodLoc := ""
Local cCodEsp := ""
Local nCont   := 0
Local nTot01  := 0.00
Local nTot02  := 0.00
Local nTot03  := 0.00
Local nTot04  := 0.00
Local nTot05  := 0.00
Local cMvCOMP := GetMv("MV_COMP")
Local cMvNORM := GetMv("MV_NORM")

Private cEspAnt := ""

BSS->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query principal...	                                     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT * FROM " + RetSqlName("BSR")
cSql += " WHERE BSR_FILIAL = '" + xFilial("BSR") + "' AND "
cSql +=       " BSR_CODOPE = '" + cOperad + "' AND "
cSql +=       " BSR_ANO = '" + cAno + "' AND "
cSql +=       " BSR_MES = '" + cMes + "' AND "
cSql +=       " BSR_CODRDA >= '" + cRdaIni + "' AND "
cSql +=       " BSR_CODRDA <= '" + cRdaFim + "' AND "
cSql +=       " BSR_CODESP >= '" + cEspIni + "' AND "
cSql +=       " BSR_CODESP <= '" + cEspFim + "' AND "
cSql +=       " BSR_CODLOC >= '" + cLocIni + "' AND "
cSql +=       " BSR_CODLOC <= '" + cLocFim + "' AND "
cSql += " D_E_L_E_T_ <> '*' "
cSql += " ORDER BY BSR_CODLOC, BSR_CODESP,BSR_CODRDA "

PLSQuery(cSQL,"TRBBSR")

If TRBBSR->(Eof())
	MsgStop("Nenhuma RDA encontrada.")
Endif

While ! TRBBSR->(Eof())
    
	nCont   := 1
	nTot01  := 0.00
	nTot02  := 0.00
	nTot03  := 0.00
	nTot04  := 0.00
	nTot05  := 0.00
	nLi     := nQtdLin+1

	cCodLoc := TRBBSR->BSR_CODLOC
	Do Case
		Case cCodLoc == "1"
			cDesLoc := "CONSULTORIO"
		Case cCodLoc == "2"
			cDesLoc := "PRONTO ATENDIMENTO"
		Case cCodLoc == "3"
			cDesLoc := "HOSPITAL"
		Case cCodLoc == "4"
			cDesLoc := "MEDICINA DO TRABALHO"
		Case cCodLoc == "5"
			cDesLoc := "PRESTADOR NA EMPRESA"
		Case cCodLoc == "6"
			cDesLoc := "TRANSCRICAO"
	EndCase

	While TRBBSR->BSR_CODLOC == cCodLoc .and. ! TRBBSR->(Eof())

		cCodEsp := TRBBSR->BSR_CODESP      

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime cabecalho...	                                  				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLi := Cabec(Upper(alltrim(cTitulo))+" - "+cDesLoc,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,cMvCOMP,cMvNORM))
	
		@ ++nLi, 00 pSay "Especialidade : "+TRBBSR->BSR_CODESP+" "+Posicione("BAQ",1,xFilial("BAQ")+cOperad+TRBBSR->BSR_CODESP,"BAQ_DESCRI")
		nLI++

		While TRBBSR->(BSR_CODLOC+BSR_CODESP) == (cCodLoc+cCodEsp) .and. ! TRBBSR->(Eof())
		
			MsProcTxt("Processando: "+cDesLoc+" "+TRBBSR->BSR_CODRDA)

			If ! BAU->(DbSeek(xFilial("BAU")+TRBBSR->BSR_CODRDA))
				TRBBSR->(DbSkip())
				Loop
			Endif
		
			If TRBBSR->BSR_DESCON > 0
				cCurva := "Desconta "+Str(TRBBSR->BSR_DESCON,6,2)+"%"
			Else
				cCurva := "Media"
			EndIf   

			cCurva := PadR(cCurva,20)
			
			If nOculta == 2
				cDesRDA := TRBBSR->BSR_CODRDA+" "+BAU->BAU_CONREG+" "+Substr((BAU->BAU_NOME+Space(30)),1,30)
			Else
				cDesRDA := PadR("Colega "+Str(nCont++,10),48)
			EndIf   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime cabecalho do relatorio...                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLi > nQtdLin
				nLi := Cabec(Upper(alltrim(cTitulo))+" - "+cDesLoc,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,cMvCOMP,cMvNORM))
			Endif
			
			@ ++nLi, 00 pSay cDesRDA+"    "+Str(TRBBSR->BSR_NUMCON,4)+"      "+Str(TRBBSR->BSR_NUMEXA,4)+"  "+Transform(TRBBSR->BSR_QTDCH,"@E 999,999.99")+"    "+Transform(TRBBSR->BSR_QTDCHA,"@E 999,999.99")+" "+Transform(TRBBSR->BSR_CHTOT,"@E 999,999.99")+"  "+Transform(TRBBSR->BSR_COEFIC,"@E 999,999.99")+"  "+Transform(TRBBSR->BSR_VARCUR,"@E 999,999.9999999")+"  "+cCurva

			nTot01 += TRBBSR->BSR_NUMCON
			nTot02 += TRBBSR->BSR_NUMEXA
			nTot03 += TRBBSR->BSR_QTDCH
			nTot04 += TRBBSR->BSR_QTDCHA
			nTot05 += TRBBSR->BSR_CHTOT

			TRBBSR->(DbSkip())
        EndDo

		If (nTot01+nTot02+nTot03+nTot04+nTot05) > 0
		
			If BSS->(DbSeek(xFilial("BSS")+cOperad+cAno+cMes+cCodEsp+cCodLoc))
		
				@ ++nLi,00 PSAY __PrtThinLine()  
				@ ++nLi,00 pSay Space(52)+Str(nTot01,4)+"      "+Str(nTot02,4)+"  "+Transform(nTot03,"@E 999,999.99")+"    "+Transform(nTot04,"@E 999,999.99")+" "+Transform(nTot05,"@E 999,999.99")+"  "+Transform(nTot05/nTot01,"@E 999,999.99")
				nLI++
			
				@ ++nLi,00 pSay "Media         : "+Transform(BSS->BSS_MEDIA,"@E 999,999.99")
				@ ++nLi,00 pSay "Nro. Prestadores  :  "+Str(BSS->BSS_NUMPRE,4)
				@ ++nLi,00 pSay "Desvio Padrao : "+Transform(BSS->BSS_DESPAD,"@E 999,999.9999999")
				@ ++nLi,00 PSay __PrtThinLine()  
		    
		    Endif
		    
			nTot01 := 0.00
			nTot02 := 0.00
			nTot03 := 0.00
			nTot04 := 0.00
			nTot05 := 0.00
		
		EndIf   
        
    EndDo
EndDo   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Temporario...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBSR->(DbCloseArea())

If aReturn[5] == 1
	Set Printer To
	Ourspool(nRel)
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim do Relat¢rio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³Eduardo Motta       º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AJUSTASX1()

Local aRegs	:=	{}

aadd(aRegs,{"PLR063","01","Operadora"            ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","B39",""})
aadd(aRegs,{"PLR063","02","Mes"                  ,"","","mv_ch2","C", 2,0,0,"G","","mv_par02",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR063","03","Ano"                  ,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR063","04","Rda Inicial"          ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","BAS",""})
aadd(aRegs,{"PLR063","05","Rda Final"            ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","BAS",""})
aadd(aRegs,{"PLR063","06","Especialidade Inicial","","","mv_ch6","C", 3,0,0,"G","","mv_par06",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","B2H",""})
aadd(aRegs,{"PLR063","07","Especialidade Final"  ,"","","mv_ch7","C", 3,0,0,"G","","mv_par07",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","","B2H",""})
aadd(aRegs,{"PLR063","08","Ocultar Nomes"        ,"","","mv_ch8","N", 1,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR063","09","Local Inicial"        ,"","","mv_ch9","C", 1,0,0,"G","","mv_par09",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR063","10","Local Final"          ,"","","mv_cha","C", 1,0,0,"G","","mv_par10",""   ,"","","","",""   ,"","","","","","","","","","","","","","","","","","",""   ,""})

PlsVldPerg( aRegs )


Return
