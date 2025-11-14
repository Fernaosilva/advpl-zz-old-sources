#INCLUDE "QDOR060.CH"
#INCLUDE "Report.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QDOR060  ³ Autor ³ Leandro S. Sabino     ³ Data ³ 01/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Protocolo de Entrega de Documentos		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs:      ³ (Versao Relatorio Personalizavel) 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR060	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function QDOR060(lBat)
Local oReport
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel utiLizada para verificar se o relatorio foi iniciado³
//³ pelo MNU ou pela rotina de documentos.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lBat:= If(lBat == NIL,.F.,lBat)
Private cPerg	:= If(lBat,"QDR061","QDR060")

AjusteSx1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a posicao do Documento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lBat
	Private cChave:= M->QDH_FILIAL+M->QDH_DOCTO+M->QDH_RV
Endif

If FindFunction("TRepInUse") .And. TRepInUse()
    // Interface de impressao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utiLizadas para parametros                               ³
	//³ mv_par01	// Quebra por Departamento 1- Sim 2-Nao                 ³
	//³ mv_par02	// De Documento                                         ³
	//³ mv_par03	// Ate Documento                                        ³
	//³ mv_par04	// De  Revisao                                          ³
	//³ mv_par05	// Ate Revisao                                          ³
	//³ mv_par06	// De  Depto. Destino                                   ³
	//³ mv_par07	// Ate Depto. Destino  
	//³ mv_par08	// Tipo de Distribuicao                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    Pergunte(cPerg,.F.) 
    oReport := ReportDef(lBat)
    oReport:PrintDialog()
Else
	QDOR060R3(lBat) 
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 01/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(lBat)
Local oReport                                             
Local oSection1, oSection2 

DEFINE REPORT oReport NAME "QDOR060" TITLE OemToAnsi(STR0001) PARAMETER cPerg   ACTION {|oReport| PrintReport(oReport,lBat)} DESCRIPTION (OemToAnsi(STR0002)+OemToAnsi(STR0003)+OemToAnsi(STR0004))
//"PROTOCOLO DE ENTREGA DE DOCUMENTOS E REGISTROS DA QUALIDADE"
//"Este programa ir  imprimir o Protocolo de Entrega de Documentos"
//"e Registros da QuaLidade, que assegura o recebimento de documentos"
//"por todos os envolvidos em sua implementa‡„o"

oReport:SetPortrait() 


DEFINE SECTION oSection1 OF oReport TABLES "TRB","QDH" TITLE STR0019 
DEFINE CELL NAME "cDOCTO"  OF oSection1 ALIAS "TRB" TITLE OemToAnsi(STR0019) SIZE 50// "Documento"
DEFINE CELL NAME "cRV"     OF oSection1 ALIAS "TRB" TITLE OemToAnsi(STR0020) SIZE 03//"Revisao" 
DEFINE CELL NAME "cTITULO" OF oSection1 ALIAS "TRB" TITLE OemToAnsi(STR0021) AUTO SIZE//"Titulo" 
DEFINE CELL NAME "cDESCTP" OF oSection1 ALIAS "TRB" TITLE OemToAnsi(STR0022) SIZE 80//"Texto do protocolo"
oSection1:Cell("cDESCTP"):SeTLineBREAK(.T.)


DEFINE SECTION oSection2 OF oSection1 TITLE Oemtoansi(STR0025) //"Responsavel"
DEFINE CELL NAME "cDEPTO" OF oSection2 TITLE OemToAnsi(STR0023) SIZE 30//"Depto"
DEFINE CELL NAME "cSETOR" OF oSection2 TITLE OemToAnsi(STR0024) SIZE 26//"Setor"
DEFINE CELL NAME "cRESP"  OF oSection2 TITLE OemToAnsi(STR0025) SIZE 30//"Responsavel"
DEFINE CELL NAME "cTIPO"  OF oSection2 TITLE OemToAnsi(STR0026) SIZE 20//"Tipo"
DEFINE CELL NAME "cNCOP"  OF oSection2 TITLE OemToAnsi(STR0027) SIZE 23//"Copias"
DEFINE CELL NAME "cDATA"  OF oSection2 TITLE OemToAnsi(STR0028) SIZE 12//"Data"
DEFINE CELL NAME "cAssin" OF oSection2 TITLE OemToAnsi(STR0029) SIZE 25  //"Assinatura"
Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 01/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1,ExpO21)   	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±³          | ExpO2 = variavel lBat									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QADR080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport( oReport,lBat)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local cTipPro    := GETMV("MV_QDOTPPR") // Parametro para impressao de somente copias em pael ou nao
Local cAliasQDH  := "QDH"
Local cAliasQD1  := "QD1"
Local cBreak	 := .F. 
Local cFiltro	 := ""
Local cKey		 := ""
Local cTPDIST	 := ""
Local cChave1	 := ""             
Local cChave2	 := ""             
Local cProtocolo := "" 
Local aCampos    := {}
Local aTexC      := {}
Local nI        
Local cNomArq    := ""
Local cIndex     := ""
Local cIndex2    := ""
Local aRegQDG	 := {}
Local lPrim      :=.F.
Local cTpDistr  := iif(!lbat,iif(type("MV_PAR08")='N', cvaltochar(mv_par08),mv_par08),iif(type("MV_PAR02")='N', cvaltochar(mv_par02), mv_par02))
if lbat
	mv_par08 :=mv_par02
EndIf

DbSelectArea("QD2")
DbSetOrder(1)

DbSelectArea("QDG")
DbSetOrder(3)

DbSelectarea("QD1")
DbSetOrder(1)
                                                                
DbSelectarea("QDH")                                                           
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho temporario  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCampos,{"cDOCTO"	,"C",18,0})
Aadd(aCampos,{"cRV"  	,"C",03,0})
Aadd(aCampos,{"cTITULO"	,"C",100,0})
Aadd(aCampos,{"cDESCTP"	,"C",1000,0})
Aadd(aCampos,{"cDEPTO"	,"C",30,0})
Aadd(aCampos,{"cSETOR"	,"C",26,0})
Aadd(aCampos,{"cRESP"	,"C",30,0})
Aadd(aCampos,{"cTIPO"	,"C",20,0})
Aadd(aCampos,{"cNCOP"	,"C",23,0})
Aadd(aCampos,{"cDATA"	,"C",12,0})
Aadd(aCampos,{"cAssin"	,"C",25,0})	
Aadd(aCampos,{"QDHREC"  ,"N",10,0})
Aadd(aCampos,{"QD1REC"  ,"N",10,0})

cNomArq := CriaTrab(aCampos,.T.)
dbUseArea(.T.,__LocalDriver,cNomArq,"TRB", .F., .F. ) 

IndRegua ( "TRB",cNomArq,"cDOCTO+cRV+cDEPTO",,,)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Manipula dados do arquivos QDH 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lBat
	cIndex	:= CriaTrab(NIL,.F.)
	cFiltro:= 'QDH->QDH_FILIAL == "'+xFiLial("QDH")+'".And. '
	cFiltro+= 'QDH->QDH_DOCTO >= "'+mv_par02+'".And. QDH->QDH_DOCTO <= "'+mv_par03+'".And. '
	cFiltro+= 'QDH->QDH_RV >= "'+mv_par04+'".And. QDH->QDH_RV <= "'+mv_par05+'"'
	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QDH")))
		cFiltro+= ' .And. '+oReport:Section(1):GetAdvplExp("QDH")
	Endif
	IndRegua(cAliasQDH,cIndex,QDH->(IndexKey()),,cFiltro,OemToAnsi(STR0007))	//"Selecionando Registros.."
	dbGoTop()
Else
	QDH->(DbSeek(cChave))//Retorna a Posicao do QDH - Documentos
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Manipula dados do arquivos QD1 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex2:= CriaTrab(Nil,.F.)
cKey   := QD1->(IndexKey())
If !lBat
	cFiltro:= 'QD1->QD1_FILIAL == "'+xFiLial("QD1")+'".And. '
	cFiltro+= 'QD1->QD1_DOCTO >= "'+mv_par02+'".And. QD1->QD1_DOCTO <= "'+mv_par03+'".And. '
	cFiltro+= 'QD1->QD1_RV >= "'+mv_par04+'".And. QD1->QD1_RV <= "'+mv_par05+'".And. '
	cFiltro+= 'QD1->QD1_DEPTO >= "'+mv_par06+'".And. QD1->QD1_DEPTO <= "'+mv_par07+'".And. '
	cFiltro+= 'QD1->QD1_TPPEND == "L  " .And. QD1->QD1_SIT <> "I"'
Else
	cFiltro:= 'QD1->QD1_FILIAL == "'+QDH->QDH_FILIAL+'".And. '
	cFiltro+= 'QD1->QD1_DOCTO == "'+QDH->QDH_DOCTO+'".And. '
	cFiltro+= 'QD1->QD1_RV == "'+QDH->QDH_RV+'".And. '
	cFiltro+= 'QD1->QD1_TPPEND == "L  " .And. QD1->QD1_SIT <> "I"'
EndIf

If cTipPro == "S"
	cFiltro+= '.And. QD1->QD1_TPDIST $ "2,3"'
Else
	cFiltro+=".And. QD1->QD1_TPDIST == '" + cTpDistr + "'"
Endif
If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QD1")))
	cFiltro+= ' .And. '+oReport:Section(1):GetAdvplExp("QD1")
Endif

IndRegua(cAliasQD1,cIndex2,cKey,,cFiltro,OemToAnsi(STR0007))	//"Selecionando Registros.."
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processando os arquivos 	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

While (cAliasQDH)->(!Eof())
	
	If (cAliasQD1)->(DbSeek((cAliasQDH)->QDH_FILIAL+(cAliasQDH)->QDH_DOCTO+(cAliasQDH)->QDH_RV))
		While (cAliasQD1)->(!Eof()) .And. (cAliasQDH)->QDH_FILIAL+(cAliasQDH)->QDH_DOCTO+(cAliasQDH)->QDH_RV ==;
									       (cAliasQD1)->QD1_FILIAL+(cAliasQD1)->QD1_DOCTO+(cAliasQD1)->QD1_RV

        	If (cAliasQD1)->QD1_SIT == "I"
				Loop
			EndIf
			
			RecLock("TRB",.T.)
			
			TRB->cDOCTO := (cAliasQDH)->QDH_DOCTO
			TRB->cRV    := (cAliasQDH)->QDH_RV
			TRB->cTITULO:= (cAliasQDH)->QDH_TITULO
			TRB->QDHREC := (cAliasQDH)->(RECNO())	
			
			TRB->cDEPTO := (cAliasQD1)->QD1_DEPTO
			TRB->cSETOR := QA_NDEPT((cAliasQD1)->QD1_DEPTO,.T.,xFilial("QAD"))
			TRB->cRESP  := (SubsTr(QA_NUSR((cAliasQD1)->QD1_FILMAT,(cAliasQD1)->QD1_MAT,.T.),1,30)) 
			
			cProtocolo:=""
			
			If QD2->(DbSeek(xFilial("QD2")+(cAliasQDH)->QDH_CODTP))
				aTexC:=JustificaTXT(MSMM(QD2->QD2_PROTOC,80),80,.T.)	
			    For nI:=1 to Len(aTexC)
			      	cProtocolo += aTexC[nI]
			    Next  	 
			  	TRB->cDESCTP := cProtocolo
			EndIf
            
			If QDG->(DbSeek((cAliasQD1)->QD1_FILIAL+(cAliasQD1)->QD1_DOCTO+(cAliasQD1)->QD1_RV+(cAliasQD1)->QD1_FILMAT+(cAliasQD1)->QD1_DEPTO+(cAliasQD1)->QD1_MAT))
				While QDG->(!Eof()) .And. QDG->QDG_DOCTO+QDG->QDG_RV+QDG->QDG_FILMAT+QDG->QDG_DEPTO+QDG->QDG_MAT == (cAliasQD1)->QD1_DOCTO+(cAliasQD1)->QD1_RV+(cAliasQD1)->QD1_FILMAT+(cAliasQD1)->QD1_DEPTO+(cAliasQD1)->QD1_MAT
					If aScan(aRegQDG,{ |X| X == QDG->(Recno()) }) == 0 .AND. QDG->QDG_TPRCBT == (cAliasQD1)->QD1_TPDIST
						aAdd(aRegQDG,QDG->(Recno()))
						Exit
					EndIf
					QDG->(DbSkip())
				EndDo
				If (QDG->QDG_TIPO == "D")
					TRB->cTIPO :=OemToAnsi(STR0017)
				Else	
					TRB->cTIPO :=OemToAnsi(STR0018)
				Endif	
				Do Case 
					Case (cAliasQD1)->QD1_TPDIST == "1"
						cTPDIST:=OemToAnsi(STR0011)// " Eletronicas"
					Case (cAliasQD1)->QD1_TPDIST == "2"
						cTPDIST:=OemToAnsi(STR0012)// " Em Papel"
					Case (cAliasQD1)->QD1_TPDIST == "3"
						cTPDIST:=OemToAnsi(STR0013)// " Eletronica/Papel"
					Case (cAliasQD1)->QD1_TPDIST == "4"
						cTPDIST:=OemToAnsi(STR0014)// " Nao Recebe"
				EndCase
				TRB->cNCOP := (StrZero(QDG->QDG_NCOP,4))+" "+cTPDIST
	        Endif
			TRB->QD1REC := (cAliasQD1)->(RECNO())	        
			TRB->cDATA  := "___/___/___"
			TRB->cAssin := RepLicate("_",40)
			MsUnlock()		
		    (cAliasQD1)->(dbSkip())
		EndDo
	Endif
	(cAliasQDH)->(dbSkip())
EndDo

If mv_par01 == 1
	cBreak:= .T.
Else
	cBreak:= .F.
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do arquivo temporario ³
//|ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
oSection2:SetLinesBefore(3)
While !oReport:Cancel() .And. TRB->(!Eof())
	dbselectarea("QDH")						// posiciona tabelas para posibilitar personalizar campos no relatorio
	QDH->(dbgoto(TRB->QDHREC))
	dbselectarea("QD1")
	QD1->(dbgoto(TRB->QD1REC))

	If cChave1 <> TRB->cDOCTO+TRB->cRV
	    oSection1:Finish()
		oSection2:Finish()
		oSection1:Init()
		oSection1:PrintLine()
		oSection2:Init()
		oSection1:SetPageBreak(.T.)
		lPrim := .T.
    Else
		If cChave2 <> TRB->cDOCTO+TRB->cRV+TRB->cDEPTO
			If cBreak
				oSection1:SetPageBreak(.T.) 
				oSection1:Finish()
				oSection2:Finish()
	 			oSection1:Init()
				oSection1:PrintLine()
				oSection2:Init()					
				lPrim := .T.
	        Endif
	    Endif
	EndIf
	cChave1 := TRB->cDOCTO+TRB->cRV
	cChave2 := TRB->cDOCTO+TRB->cRV+TRB->cDEPTO
	If lPrim
		oSection2:Cell("cDEPTO"):SetValue("")
		oSection2:Cell("cSETOR"):SetValue("")
		oSection2:Cell("cRESP"):SetValue("")
		oSection2:Cell("cTipo"):SetValue("")
		oSection2:Cell("cNCOP"):SetValue("")
		oSection2:Cell("cData"):SetValue("")
		oSection2:Cell("cAssin"):SetValue("")
		lPrim := .F.

	Else
		oSection2:Cell("cDEPTO"):SetValue(TRB->cDEPTO)
		oSection2:Cell("cSETOR"):SetValue(TRB->cSETOR)
		oSection2:Cell("cRESP"):SetValue(TRB->cRESP)
		oSection2:Cell("cTipo"):SetValue(TRB->cTipo)
		oSection2:Cell("cNCOP"):SetValue(TRB->cNCOP)
		oSection2:Cell("cData"):SetValue(TRB->cData)
		oSection2:Cell("cAssin"):SetValue(TRB->cAssin)
						
		TRB->(dbSkip())
	Endif
	oSection2:PrintLine()
   	oReport:SkipLine(3)
Enddo
             
TRB->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve as ordens originais dos arquivos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("QDH")
Set Filter to

RetIndex("QD1")
Set Filter to

QDG->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FErase(cNomArq+GetDBExtension())
FErase(cNomArq+OrdBagExt())

cIndex  += OrdBagExt()
Delete File &(cIndex)

cIndex2 += OrdBagExt()
Delete File &(cIndex2)

Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QDOR060  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 15/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Protocolo de Entrega de Documentos e Registros da QuaLidade³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR060R3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALiZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo S.  ³28/03/02³ ---- ³ Otimizacao e Melhoria.                   ³±±
±±³Eduardo S.  ³03/09/02³ ---- ³ Acerto para listar corretamente o texto  ³±±
±±³            ³        ³      ³ do protocolo.                            ³±±
±±³Eduardo S.  ³08/11/02³ ---- ³ Acerto para imprimir o docto correto.    ³±±
±±³Eduardo S.  ³16/01/03³061944³ Acerto para listar somente os usuarios   ³±±
±±³            ³        ³      ³ ativos.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QDOR060R3(lBat)

Local cTitulo:= OemToAnsi(STR0001) //"PROTOCOLO DE ENTREGA DE DOCUMENTOS E REGISTROS DA QUALIDADE"
Local cDesc1 := OemToAnsi(STR0002) //"Este programa ir  imprimir o Protocolo de Entrega de Documentos"
Local cDesc2 := OemToAnsi(STR0003) //"e Registros da QuaLidade, que assegura o recebimento de documentos"
Local cDesc3 := OemToAnsi(STR0004) //"por todos os envolvidos em sua implementa‡„o"
Local cString:= "QDH"
Local wnrel	 := "QDOR060"
Local Tamanho:= "P"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel utiLizada para verificar se o relatorio foi iniciado³
//³ pelo MNU ou pela rotina de documentos.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lBat:= If(lBat == NIL,.F.,lBat)

Private cPerg	 := If(lBat,"QDR061","QDR060")
Private aReturn := { STR0005,1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administra‡„o"
Private nLastKey:= 0
Private INCLUI	 := .F.	// Colocada para utiLizar as funcoes

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva a posicao do Documento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lBat
	Private cChave:= M->QDH_FILIAL+M->QDH_DOCTO+M->QDH_RV
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utiLizadas para parametros                               ³
//³ mv_par01	// Quebra por Departamento 1- Sim 2-Nao                 ³
//³ mv_par02	// De Documento                                         ³
//³ mv_par03	// Ate Documento                                        ³
//³ mv_par04	// De  Revisao                                          ³
//³ mv_par05	// Ate Revisao                                          ³
//³ mv_par06	// De  Depto. Destino                                   ³
//³ mv_par07	// Ate Depto. Destino                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel  := SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)
cTitulo:= If(TYPE("NewHead") <> "U",NewHead,cTitulo)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| QDOR060Imp(@lEnd,ctitulo,wnRel,tamanho,lBat)},ctitulo)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QDOR060Imp³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 15/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QDOR060Imp(lEnd,ctitulo,wnRel,tamanho,lBat)

Local cCabec1  := ""
Local cOldDoc	:= ""
Local cOldDepto:= ""
Local cCompara	:= ""
Local cCompara2:= ""
Local cIndex1	:= ""
Local cIndex2	:= ""
Local cFiltro	:= ""
Local cKey		:= ""
Local cFilDep  := xFilial("QAD")
Local cTipPro  := GETMV("MV_QDOTPPR") // Parametro para impressao de somente copias em pael ou nao
Local aRegQDG  := {}
Local aTxtCopia:= {	OemToAnsi(STR0011),; // " Eletronicas"
							OemToAnsi(STR0012),; // " Em Papel"
							OemToAnsi(STR0013),; // " Eletronica/Papel"
							OemToAnsi(STR0014)}  // " Nao Recebe"
Local cTpDistr  := iif(!lbat,iif(type("MV_PAR08")='N', cvaltochar(mv_par08),mv_par08),iif(type("MV_PAR02")='N', cvaltochar(mv_par02), mv_par02))
if lbat
	mv_par08 :=mv_par02
EndIf

Private aDriver := ReadDriver()

DbSelectArea("QD2")
DbSetOrder(1)

DbSelectArea("QDG")
DbSetOrder(3)

DbSelectarea("QD1")
DbSetOrder(1)

DbSelectarea("QDH")
DbSetOrder(1)

If !lBat
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice Condicional nos arquivos utiLizados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndex1:= CriaTrab(Nil,.F.)
	cKey   := QDH->(IndexKey())	
	cFiltro:= 'QDH->QDH_FILIAL == "'+xFiLial("QDH")+'".And. '
	cFiltro+= 'QDH->QDH_DOCTO >= "'+mv_par02+'".And. QDH->QDH_DOCTO <= "'+mv_par03+'".And. '
	cFiltro+= 'QDH->QDH_RV >= "'+mv_par04+'".And. QDH->QDH_RV <= "'+mv_par05+'"'
	IndRegua("QDH",cIndex1,cKey,,cFiltro,OemToAnsi(STR0007))	//"Selecionando Registros.."
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna a Posicao do QDH - Documentos  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QDH->(DbSeek(cChave))
EndIf

cIndex2:= CriaTrab(Nil,.F.)
cKey   := QD1->(IndexKey())
If !lBat
	cFiltro:= 'QD1->QD1_FILIAL == "'+xFiLial("QD1")+'".And. '
	cFiltro+= 'QD1->QD1_DOCTO >= "'+mv_par02+'".And. QD1->QD1_DOCTO <= "'+mv_par03+'".And. '
	cFiltro+= 'QD1->QD1_RV >= "'+mv_par04+'".And. QD1->QD1_RV <= "'+mv_par05+'".And. '
	cFiltro+= 'QD1->QD1_DEPTO >= "'+mv_par06+'".And. QD1->QD1_DEPTO <= "'+mv_par07+'".And. '
	cFiltro+= 'QD1->QD1_TPPEND == "L  " .And. QD1->QD1_SIT <> "I"'
Else
	cFiltro:= 'QD1->QD1_FILIAL == "'+QDH->QDH_FILIAL+'".And. '
	cFiltro+= 'QD1->QD1_DOCTO == "'+QDH->QDH_DOCTO+'".And. '
	cFiltro+= 'QD1->QD1_RV == "'+QDH->QDH_RV+'".And. '
	cFiltro+= 'QD1->QD1_TPPEND == "L  " .And. QD1->QD1_SIT <> "I"'
EndIf

If cTipPro == "S"
	cFiltro+= '.And. QD1->QD1_TPDIST $ "2,3"'
Else
	cFiltro+=".And. QD1->QD1_TPDIST == '" + cTpDistr + "'"
Endif

IndRegua("QD1",cIndex2,cKey,,cFiltro,OemToAnsi(STR0007))	//"Selecionando Registros.."

//          1         2         3         4         5         6         7         8
//012345678901234567890123456789012345678901234567890123456789012345678901234567890
//RESPONSAVEL                  TIPO    COPIAS                DATA    ASSINATURA

cCabec1:= OemToAnsi(STR0008) // "RESPONSAVEL                  TIPO    COPIAS                DATA    ASSINATURA"

Li   := 80
m_pag:= 1

SetRegua(If(!lBat,QDH->(LastRec()),QD1->(LastRec()))) // Total de Elementos da Regua

While QDH->(!Eof())
	cCompara:= "QD1->QD1_FILIAL+QD1->QD1_DOCTO+QD1->QD1_RV"	
	If QD1->(DbSeek(QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV))
		//COMPARACAO DO QDH COM O QD1
		While QD1->(!Eof()) .And. QDH->QDH_FILIAL+QDH->QDH_DOCTO+QDH->QDH_RV == &(cCompara)
             
			If QDH->QDH_DOCTO+QDH->QDH_RV <> cOldDoc
				cOldDoc:= QDH->QDH_DOCTO+QDH->QDH_RV
				Li:= 80
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso parametrizado, quebra pagina por departamento destino   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If QD1->QD1_DEPTO <> cOldDepto
				If !Empty(cOldDepto) .And. mv_par01 == 1
					Li:= 80
				Else
					If Li > 54
						Cabec060(@Li,cTitulo)
					EndIf
					cOldDepto:= QD1->QD1_DEPTO
				EndIf
			EndIf
			If Li > 58
				Cabec060(@Li,cTitulo)
			EndIf
			If lEnd
				Li++
				@ PROW()+1,001 PSAY OemToAnsi(STR0009) //"CANCELADO PELO OPERADOR"
				Exit
			EndIf
			If FWModeAccess("QAD") == "E" //!Empty(cFilDep)
				cFilDep:= QD1->QD1_FILMAT
			EndIf
			@ Li,000 PSay Upper(OemToAnsi(STR0010))+AllTrim(QD1->QD1_DEPTO)+" - "+QA_NDEPT(QD1->QD1_DEPTO,.T.,cFilDep) //"Departamento: "
			Li++			
			cSeek2   := QD1->QD1_FILIAL+QD1->QD1_DOCTO+QD1->QD1_RV+QD1->QD1_DEPTO
			cCompara2:= "QD1->QD1_FILIAL+QD1->QD1_DOCTO+QD1->QD1_RV+QD1->QD1_DEPTO"
			If QD1->(DbSeek(cSeek2))
				@ Li,000 PSay cCabec1
				Li++
				@ Li,000 PSay __PrtFatLine()
				Li++
				aRegQDG := {}
				While QD1->(!Eof()) .And. cSeek2 == &(cCompara2)

					If QD1->QD1_SIT == "I"
						QD1->(DbSkip())
						Loop
					EndIf

					IncRegua()
					If Li > 58
						Cabec060(@Li,cTitulo)
						If FWModeAccess("QAD") == "E" //!Empty(cFilDep)
							cFilDep:= QD1->QD1_FILMAT
						EndIf
						@ Li,000 PSay Upper(OemToAnsi(STR0010))+AllTrim(QD1->QD1_DEPTO)+" - "+QA_NDEPT(QD1->QD1_DEPTO,.T.,cFilDep) //"Departamento: "
						Li++
						@ Li,000 PSay cCabec1
						Li++
						@ Li,000 PSay __PrtFatLine()
						Li++
					EndIf
					If lEnd
						Li++
						@ PROW()+1,001 PSAY OemToAnsi(STR0009) //"CANCELADO PELO OPERADOR"
						Exit
					EndIf
					Li++
					@ Li,000 PSay SubsTr(QA_NUSR(QD1->QD1_FILMAT,QD1->QD1_MAT,.T.),1,23)
					
					If QDG->(DbSeek(QD1->QD1_FILIAL+QD1->QD1_DOCTO+QD1->QD1_RV+QD1->QD1_FILMAT+QD1->QD1_DEPTO+QD1->QD1_MAT))
						While QDG->(!Eof()) .And. QDG->QDG_DOCTO+QDG->QDG_RV+QDG->QDG_FILMAT+QDG->QDG_DEPTO+QDG->QDG_MAT == QD1->QD1_DOCTO+QD1->QD1_RV+QD1->QD1_FILMAT+QD1->QD1_DEPTO+QD1->QD1_MAT
							If aScan(aRegQDG,{ |X| X == QDG->(Recno()) }) == 0 .AND. QDG->QDG_TPRCBT == QD1->QD1_TPDIST
								aAdd(aRegQDG,QDG->(Recno()))
								Exit
							Endif							
							QDG->(DbSkip())
						Enddo						
						@ Li,024 PSay If(QDG->QDG_TIPO == "D",OemToAnsi(STR0017),OemToAnsi(STR0018)) // "Usuario" ### "Pasta"
						@ Li,032 PSay StrZero(QDG->QDG_NCOP,4)					
					EndIf
					
					@ Li,036 PSay aTxtCopia[IF(Val(QD1->QD1_TPDIST)==0,4,Val(QD1->QD1_TPDIST))]
					@ Li,055 PSay "___/___/___"
					@ Li,068 PSay RepLicate("_",12)					
					Li++
					QD1->(DbSkip())
				EndDo
			EndIf
			@ Li,000 Psay __PrtThinLine()
			Li+=2
		EndDo
	EndIf
	If lBat
		Exit
	EndIf
	QDH->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve as ordens originais dos arquivos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("QDH")
Set Filter to

RetIndex("QD1")
Set Filter to

QDG->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex1 += OrdBagExt()
Delete File &(cIndex1)

cIndex2 += OrdBagExt()
Delete File &(cIndex2)

Set Device To Screen

If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif
MS_FLUSH()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cabec060  ³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 16/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime dados pertinentes ao cabecalho do programa.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cabec060(ExpN1,ExpC1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha                                   ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QDOR060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Cabec060(Li,cTitulo)

Local nCnt     := 0
Local cArqTexto:= " "
Local aTexC    := {}
Local nI       := 1

If aReturn[4] == 1  // Comprimido
	@ 0,0 PSAY &(aDriver[1])
Else					  // Normal
	@ 0,0 PSAY &(aDriver[2])
Endif

Li:= 0
@ Li,000 PSay __PrtLogo()

Li+=3
@ Li,000 PSay __PrtCenter(cTitulo) //"PROTOCOLO DE ENTREGA DE DOCUMENTOS E REGISTROS DA QUALIDADE"

Li+=3
@ Li,000 PSay Upper(OemToAnsi(STR0015))+AllTrim(QDH->QDH_DOCTO)+"/"+QDH->QDH_RV	// "Documento: "

Li++
@ Li,000 PSay OemToAnsi(STR0016)+Substr(Alltrim(QDH->QDH_TITULO),1,70) // "T¡tulo :"

If !Empty(Substr(Alltrim(QDH->QDH_TITULO),71))
	Li++
	@ Li,009 PSay Substr(Alltrim(QDH->QDH_TITULO),71)
EndIf
Li++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime Texto do protocolo                          	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QD2->(DbSeek(xFilial("QD2")+QDH->QDH_CODTP))
	Li++
  	aTexC:=JustificaTXT(MSMM(QD2->QD2_PROTOC,80),80,.T.)	
    For nI:=1 to Len(aTexC)
      	@ Li,000 PSay aTexC[nI]
      	Li++
    Next  	 
EndIf
Li++

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÑÍÑÍÑÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QDOR060   ºAutor Eliane Machado  ³Microsiga   º Data ³  09/28/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc. Criar Pergunta no SX1    ³                                                                   º±±
±±º          ³                                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjusteSx1()

Local aArea 	 := GetArea()
Local aAreaSX1 := SX1->(GetArea())

DbSelectArea("SX1")

//PutSx1(cPerg,"08","Tipo de Distribuicao ?","Tipo de Distribuicao ?","Tipo de Distribuicao ?","mv_ch8","N",1,,1,"C","","","","","mv_par08","1-Eletronica","1-Eletronica","1-Eletronica","","2-Em Papel","2-Em Papel","2-Em Papel","3-Eletr. e Pap.","3-Eletr. e Pap.","3-Eletr. e Pap.","4-Nao Recebe","4-Nao Recebe","4-Nao Recebe","","","",,,,"")
// Acerto do texto para primeira criação do PutSx1
SX1->(DbSetOrder(1))
If SX1->(DbSeek(PadR("QDR060",10)+"08"))
	If Empty(SX1->X1_DEF03) 
		RecLock("SX1",.F.)
		SX1->X1_VAR03   := ""		
		SX1->X1_DEF03   := "3-Eletr. e Pap."
		SX1->X1_DEFSPA3 := "3-Electr.y Pap."
		SX1->X1_DEFENG3 := "3-Elect.and Pap"
		SX1->X1_VAR04   := ""
		SX1->X1_DEF04   := "4-Não Recebe"
		SX1->X1_DEFSPA4 := "4-No Recibe"
		SX1->X1_DEFENG4 := "4-Not Receive"
		SX1->(MsUnlock())
	Endif
Endif

// Criação da Pergunta 8 para o grupo QDR060 e QDR061
PutSx1("QDR060","08","Tipo de Distribuição ?","¿Tipo de Distribución ?","Distribution Type?",;
"mv_ch8","N",1,0,3,"C","","","","","mv_par08","1-Eletrônica","1-Electrónica","1-Electronics",,;
"2-Em Papel","2-En Papel","2-In Paper","3-Eletr. e Pap.","3-Electr.y Pap.","3-Elect.and Pap",;
"4-Não Recebe","4-No Recibe","4-Not Receive",,,,,,)

PutSx1("QDR061","08","Tipo de Distribuição ?","¿Tipo de Distribución ?","Distribution Type?",;
"mv_ch8","N",1,0,3,"C","","","","","mv_par08","1-Eletrônica","1-Electrónica","1-Electronics",,;
"2-Em Papel","2-En Papel","2-In Paper","3-Eletr. e Pap.","3-Electr.y Pap.","3-Elect.and Pap",;
"4-Não Recebe","4-No Recibe","4-Not Receive",,,,,,)


SX1->(DbCloseArea())

RestArea(aAreaSX1)
RestArea(aArea)

Return Nil

