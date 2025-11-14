
#include "PLSMGER.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSR062 ³ Autor ³ Eduardo Motta          ³ Data ³ 07.07.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relatorio de Atividades dos Prestadores                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSR062()                                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSR062()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis padroes para todos os relatorios...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nQtdLin     := 55
PRIVATE cNomeProg   := "PLR062"
PRIVATE nLimite     := 132
PRIVATE cTamanho    := "M"
PRIVATE cTitulo     := FunDesc() //"Atividades de Prestadores"
PRIVATE cDesc1      := FunDesc() //"Atividades de Prestadores"
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BDH"
PRIVATE cPerg       := "PLR062"
PRIVATE nRel        := "PLSR062"
PRIVATE nLi         := nQtdLin+1
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aOrderns    := {}
PRIVATE aReturn     := { "Zebrado", 1,"Administracao", 1, 1, 1, "",1 }
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := "Codigo do Usuario    Nome do Usuario          Procedimento                                Qtdade  Data     Guia"
PRIVATE cCabec2     := ""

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
cLocIni := mv_par08
cLocFim := mv_par09

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura impressora                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetDefault(aReturn,cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Emite relat¢rio                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsAguarde({|| R062Imp() }, cTitulo, "", .T.)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ R062Imp  ³ Autor ³ Eduardo Motta         ³ Data ³ 07.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Emite relatorio                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R062Imp()

Local cSql    := ""
Local cCodTip := ""
Local cDesTip := ""
Local cCodRda := ""
Local cCodLoc := ""
Local cDesLoc := ""
Local cCodEsp := ""
Local cDesEsp := ""
Local cCodBk6 := ""
Local cNomUsr := ""
Local nTot    := 0
Local dData   := CtoD("")
Local dData1  := CtoD("")
Local dData2  := CtoD("")
Local nMeses  := GetNewPar("MV_PLSGAUS",3)
Local cMvCOMP := GetMv("MV_COMP")
Local cMvNORM := GetMv("MV_NORM")

dData  := CtoD("01/"+cMes+"/"+cAno)
dData1 := TiraMes(dData,(nMeses+1))
dData2 := TiraMes((dData-1),1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query principal...	                                     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT * FROM " + RetSqlName("BSU")
cSql += " WHERE BSU_FILIAL = '" + xFilial("BSR") + "' AND "
cSql +=       " BSU_CODOPE = '" + cOperad + "' AND "
cSql +=       " BSU_ANO = '" + cAno + "' AND "
cSql +=       " BSU_MES = '" + cMes + "' AND "
cSql +=       " BSU_CODRDA >= '" + cRdaIni + "' AND "
cSql +=       " BSU_CODRDA <= '" + cRdaFim + "' AND "
cSql +=       " BSU_CODESP >= '" + cEspIni + "' AND "
cSql +=       " BSU_CODESP <= '" + cEspFim + "' AND "
cSql +=       " BSU_CODLOC >= '" + cLocIni + "' AND "
cSql +=       " BSU_CODLOC <= '" + cLocFim + "' AND "  
cSql +=       " SUBSTRING(BSU_CODGUI,28,1) <> ' ' AND "
cSql += " D_E_L_E_T_ <> '*' "
cSql += " ORDER BY BSU_CODLOC, BSU_CODRDA, BSU_CODESP, BSU_TIPO, BSU_USUARI "

PLSQuery(cSQL,"TRBBSU")

While ! TRBBSU->(Eof())

	cCodLoc := TRBBSU->BSU_CODLOC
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

	While TRBBSU->BSU_CODLOC == cCodLoc .and. ! TRBBSU->(Eof())

		cCodRda := TRBBSU->BSU_CODRDA
		cCodEsp := TRBBSU->BSU_CODESP
		cDesEsp := Posicione("BAQ",1,xFilial("BAQ")+cOperad+cCodEsp,"BAQ_DESCRI")
		cCodBk6 := Posicione("BAU",1,xFilial("BAU")+TRBBSU->BSU_CODRDA,"BAU_CODBK6")
		
		nLi := cabec(Upper(alltrim(cTitulo))+" - "+cDesLoc,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,cMvCOMP,cMvNORM))
		@ ++nLi, 00 pSay "Prestador     : "+TRBBSU->BSU_CODRDA+" "+Posicione("BAU",1,xFilial("BAU")+TRBBSU->BSU_CODRDA,"BAU_NOME")+"   Numero/"+BAU->BAU_SIGLCR+" : "+BAU->BAU_CONREG+"/"+BAU->BAU_ESTCR
		@ ++nLi, 00 pSay "Especialidade : "+TRBBSU->BSU_CODESP+" "+Posicione("BAQ",1,xFilial("BAQ")+cOperad+TRBBSU->BSU_CODESP,"BAQ_DESCRI")
		@ ++nLi,00 PSAY __PrtThinLine()  

		While TRBBSU->(BSU_CODLOC+BSU_CODRDA+BSU_CODESP) == (cCodLoc+cCodRda+cCodEsp) .and. ! TRBBSU->(Eof())
		
			MsProcTxt("Processando: "+cDesLoc+" "+TRBBSU->BSU_CODRDA+" - "+TRBBSU->BSU_CODESP)
			
			cCodTip := TRBBSU->BSU_TIPO
			cDesTip := IIF(cCodTip=="1","Consultas","Exames")
			
			@ ++nLi, 00 pSay cDesTip
			@ ++nLi, 00 PSAY __PrtThinLine()  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca Guias...                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While TRBBSU->(BSU_CODLOC+BSU_CODRDA+BSU_CODESP+BSU_TIPO) == (cCodLoc+cCodRda+cCodEsp+cCodTip) .and. ! TRBBSU->(Eof())

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime cabecalho do relatorio...                                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLi > nQtdLin
					nLi := cabec(Upper(alltrim(cTitulo))+" - "+cDesLoc,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,cMvCOMP,cMvNORM))
				Endif
				
				@ ++nLi, 00 pSay Transform(TRBBSU->BSU_USUARI,__cPictUsr)+" "+PadR(TRBBSU->BSU_NOMUSR,24)+" "+TRBBSU->BSU_CODPAD+"."+TRBBSU->BSU_CODPRO+" "+PadR(Posicione("BR8",1,xFilial("BR8")+TRBBSU->(BSU_CODPAD+BSU_CODPRO),"BR8_DESCRI"),23)+" "+Transform(TRBBSU->BSU_QTDPRO,"@R 9999.99")+" "+DtoC(TRBBSU->BSU_DATA)+" "+TransForm(substr(TRBBSU->BSU_CODGUI,5,20),"@R !!!!.!!!!!!!!.!!!!!!!!")
				nTot += TRBBSU->BSU_QTDPRO

				TRBBSU->(DbSkip())
		    EndDo

			nLi++
			@ ++nLi, 00 PSAY "Total de " + cDesTip + ": " + Transform(nTot,"@R 999,999,999.99")
			@ ++nLi, 00 PSAY __PrtThinLine()  
			nLi++
			nTot := 0

		EndDo	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca Reembolso...                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := " SELECT BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG, BKE_CODTAB, BKE_CODPRO, BKE_QTDPRO, BKD_DATA, BKD_CODRBS "
		cSQL += " FROM " + RetSqlName("BKD") + ", " + RetSqlName("BKE")
		cSQL += " WHERE BKD_FILIAL = '" + xFilial("BKD") + "' AND "
		cSQL += 	  " BKE_FILIAL = '" + xFilial("BKE") + "' AND "
		cSQL += 	  " BKD_CODINT = '" + cOperad + "' AND " 
		cSQL +=       " BKD_CODCRE = '" + cCodBk6 + "' AND "
		cSQL += 	  " BKD_LOCREQ = '" + cCodLoc + "' AND " 
		cSQL += 	  " BKD_CODESP = '" + cCodEsp + "' AND " 
		cSQL += 	  " BKD_DATA >= '" + DtoS(dData1) + "' AND "
		cSQL += 	  " BKD_DATA <= '" + DtoS(dData2) + "' AND "
		cSQL += 	  " BKD_CODRBS = BKE_CODRBS AND "
		cSQL += RetSqlName("BKD") + ".D_E_L_E_T_ <> '*' AND "
		cSQL += RetSqlName("BKE") + ".D_E_L_E_T_ <> '*' "

		PLSQuery(cSQL,"TRBBKE")
		
		While TRBBKE->(!Eof())

			@ ++nLi, 00 pSay "Reembolso"
			@ ++nLi, 00 PSAY __PrtThinLine()  
            
			cNomUsr := Posicione("BA1",2,xFilial("BA1")+TRBBKE->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG),"BA1_NOMUSR")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime cabecalho do relatorio...                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLi > nQtdLin
				nLi := cabec(Upper(alltrim(cTitulo))+" - "+cDesLoc,cCabec1,cCabec2,cNomeProg,cTamanho,IIF(aReturn[4]==1,cMvCOMP,cMvNORM))
			Endif

			@ ++nLi, 00 pSay Transform(TRBBKE->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG),__cPictUsr)+" "+PadR(cNomUsr,24)+" "+TRBBKE->BKE_CODTAB+"."+TRBBKE->BKE_CODPRO+" "+PadR(Posicione("BR8",1,xFilial("BR8")+TRBBKE->(BKE_CODTAB+BKE_CODPRO),"BR8_DESCRI"),23)+" "+Transform(TRBBKE->BKE_QTDPRO,"@R 9999.99")+" "+DtoC(TRBBKE->BKD_DATA)+" "+TRBBKE->BKD_CODRBS
			nTot += TRBBKE->BKE_QTDPRO
		
			TRBBKE->(DbSkip())
		EndDo
        
		If nTot > 0
			nLi++
			@ ++nLi, 00 PSAY "Total de Reembolso: " + Transform(nTot,"@R 999,999,999.99")
			@ ++nLi, 00 PSAY __PrtThinLine()  
			nLi++
			nTot := 0
		Endif
		
		TRBBKE->(DbCloseArea())
            
    EndDo
EndDo
		
TRBBSU->(DbCloseArea())

If  aReturn[5] == 1
    Set Printer To
    Ourspool(nRel)
End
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

aadd(aRegs,{"PLR062","01","Operadora"            ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","B39",""})
aadd(aRegs,{"PLR062","02","Mes"                  ,"","","mv_ch2","C", 2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR062","03","Ano"                  ,"","","mv_ch3","C", 4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""})
aadd(aRegs,{"PLR062","04","Rda Inicial"          ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","BAS",""})
aadd(aRegs,{"PLR062","05","Rda Final"            ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BAS",""})
aadd(aRegs,{"PLR062","06","Especialidade Inicial","","","mv_ch6","C", 3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","B2H",""})
aadd(aRegs,{"PLR062","07","Especialidade Final"  ,"","","mv_ch7","C", 3,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","B2H",""})
aadd(aRegs,{"PLR062","08","Local Inicial"        ,"","","mv_ch8","C", 1,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLR062","09","Local Final"          ,"","","mv_ch9","C", 1,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})

PlsVldPerg( aRegs )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TiraMes   ºAutor  ³Eduardo Motta       º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que tira numero de meses solicitados                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TiraMes(dData,nMeses)
Local dRet := dData
Local nDia := 0
Local nMes := 0
Local nAno := 0
Local nI
Local nDiaOri := Day(dData)
For nI := 1 to nMeses
	nDia := nDiaOri
	nMes := Month(dRet)
	nAno := Year(dRet)
	nMes--
	If nMes == 0
		nMes := 12
		nAno--
	EndIf
	dRet := CtoD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	While Empty(dRet)
		nDia--
		dRet := CtoD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	EndDo
Next

Return dRet
