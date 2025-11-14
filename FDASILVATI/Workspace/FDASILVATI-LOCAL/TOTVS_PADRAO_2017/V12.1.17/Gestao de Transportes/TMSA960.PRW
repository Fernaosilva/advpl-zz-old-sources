#INCLUDE "TMSA960.CH"
#Include "PROTHEUS.CH"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

#DEFINE REPORT_CONOUT		.F.

Static nCheck	:= 0

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSA960   ³ Autor ³Patricia A. Salomao    ³ Data ³   09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Simulado dos Clientes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGATMS (Modulo de Transporte)                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA960()
Local cAliasTRB	 	:= "SML" + PswRet()[1][1]
Local cTitulo 	 	:= STR0001 //-- "Simulado Clientes"
Local cDesc1  	 	:= STR0002 //-- "Lista o Simulado dos Clientes conforme LayOut Selecionado" 
Local cDesc2  	 	:= ""
Local cDesc3  	 	:= ""
Local cPerg	 	 	:= "TMA960"	
Local aSays     	:= {}
Local aButtons   	:= {}                                                             
Local nOpca		 	:= 0
Local cAliasQry  	:= GetNextAlias()
Local lForm      	:= .F.
Local cQuery     	:= ""
Local cArquivo   	:= "sml" + PswRet()[1][1] + ".par"
Local cBuffer    	:= ""                               	
Local nHandle    	:= 0
Local nJobHan    	:= 0
Local nCount     	:= 0
Local bProcesso     := {|oSelf| TMSA960Qry (oSelf,cAliasTRB,lForm,nHandle,cArquivo) }
Local oTProces
Private aJobs    	:= {}
Private lJob     	:= .T.  
Private lVersao101	:= GetRpoRelease() >= "R1.1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Data de Emissao De:                                         ³
//³mv_par02 - Data de Emissao Ate:                                        ³
//³mv_par03 - Recalcula p/: (Remetente/Destinatario/Devedor/Despachante)  ³
//³mv_par04 - Cliente De :                                                ³
//³mv_par05 - Loja Cliente De :                                           ³
//³mv_par06 - Tipo Transp. :                             	              ³
//³mv_par07 - Documento : (CTRC/Nota Fiscal/Ambos)                        ³
//³mv_par08 - Tipo Frete : (CIF/FOB/CIF-FOB)                              ³
//³mv_par09 - Tipo Filial :(Origem/Destino/Negociacao)                    ³
//³mv_par10 - Filial De:                                                  ³
//³mv_par11 - Filial Ate:                                                 ³
//³mv_par12 - Cliente com Contrato ? (S/N)                                ³
//³mv_par13 - Base Cliente:                                               ³
//³mv_par14 - Loja Base Cliente:                                          ³
//³mv_par15 - Agupamento : Cliente / Grupo / Ambos / Nenhum               ³
//³mv_par16 - Com Imposto ? (S/N)                                         ³
//³mv_par17 - Tabela de Frete :                                           ³
//³mv_par18 - Tipo da Tabela :                                            ³
//³mv_par19 - Produto :                                                   ³
//³mv_par20 - Servico :                                                   ³
//³mv_par21 - Calcula por Ajuste ? (S/N)                                  ³
//³mv_par22 - Tipo Relat.:  Composicao Faixa                              ³
//³                         Resumo Cliente                                ³
//³            			    Fil. Negociacao / Cliente                     ³
//³							    Fil. Negociacao / UF Calculo                  ³
//³mv_par23 - Mantem Calculo Efetuado:  Sim                               ³
//³                                     Não                               ³
//³mv_par24 - Calcula com Densidade:                                      ³
//³mv_par25 - Negociacao :                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

If ( nJobHan := TmsLock(cAliasTrb)) == -1
	Help(' ',1,'TMSA96010' )  //-- "Apenas uma conexao do simulado por usuario e permitida"	
	Return .F.
EndIf

If TCCanOpen( cAliasTRB )
	If MsgYesNo(STR0028) //"Existe processamento anterior não concluido. Tecle 'SIM' para concluir a impressao utilizando esse processamento, ou tecle 'NAO' para excluir o processamento anterior e reprocessar os dados."
		lForm := .T.
		If File(cArquivo)
			FT_FUse(cArquivo)
			FT_FGoTop()	
			DbSelectArea("SX1")
			DbSetOrder(1)
			DbSeek(cPerg)
			While !Eof() .And. SX1->X1_GRUPO == cPerg
				cBuffer       := FT_FReadLn()
				Reclock("SX1",.F.)
				If X1_GSC == "C"
					cBuffer       := Substr(cBuffer,At("=",cBuffer)+1,1)
					SX1->X1_PRESEL:= Val(cBuffer)
				Else
					cBuffer       := AllTrim( Substr(cBuffer,At("=",cBuffer)+1,60) )
					SX1->X1_CNT01 := cBuffer
				EndIf
				SX1->(MsUnlock())
				FT_FSKIP()
				SX1->(DbSkip())
			EndDo	
		Else
			lForm := .F.
		EndIf
	Else
		TcDelFile(cAliasTRB)
	EndIf
EndIf

If lVersao101
   	oTProces := tNewProcess():New("TMSA960", STR0001, bProcesso , OemToAnsi(STR0002), "TMA960",,,,,.T.,.T.)
   	oTProces:SaveLog(OemToAnsi(STR0030))            
Else
	Aadd( aSays, STR0003 ) //-- "Este programa tem como finalidade listar um Simulado de Clientes,"
	Aadd( aSays, STR0004 ) //-- "utilizando varias opcoes de escolha para analise dos relatorios."
	Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End() } } )
	Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
	If !lForm
		Aadd( aButtons, { 5, .T., {|| Pergunte(cPerg,.T.) } } )
	EndIf

	FormBatch( cTitulo, aSays, aButtons )

	If (nOpca==1)					
		If !lForm
			If File(cArquivo)
				Ferase(cArquivo)
			EndIf
			nHandle := FCreate(cArquivo, 0)
			DbSelectArea("SX1")
			DbSetOrder(1)
			DbSeek(cPerg)
			While !Eof() .And. SX1->X1_GRUPO == cPerg
				If X1_GSC == "C"
					cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + AllTrim( Str(SX1->X1_PRESEL)) + "   " + CHR(13)+ CHR(10)
				Else
					cBuffer := AllTrim( SX1->X1_VARIAVL ) + "=" + SX1->X1_CNT01 + "   " + CHR(13)+ CHR(10)
				EndIf
				Fwrite(nHandle,cBuffer,Len(cBuffer))
				SX1->(DbSkip())
			EndDo
		EndIf
		//-- Funcao para executar a Query
		Processa({|lEnd|TMSA960Qry(,cAliasTRB,lForm,nHandle,cArquivo) })
   EndIf
EndIf

TmsUnLock(nJobHan)

Tm960Apaga("sml")

Return Nil
                      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA960Qry³ Autor ³Patricia A. Salomao    ³ Data ³   /09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa Query                          			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA960Qry()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA960Qry(oSelf,cAliasTRB,lForm,nHandle,cArquivo) 

Local nRecno    	:= 0
Local cQuery    	:= ''
Local cQueryCnt 	:= ''
Local cDocTMS   	:= ''
Local cCliDe    	:= ''
Local cLojDe    	:= ''
Local cCliAte   	:= ''
Local cLojAte   	:= ''                            
Local cCatTab   	:= ''
Local cPesCob   	:= SuperGetMV("MV_PESCOB",NIL,"")
Local cAliasQry 	:= "T" + GetNextAlias()
Local cFilTro   	:= ''
Local lTm960Fl1 	:= ExistBlock("Tm960Fl1")
Local lTm960Fl2 	:= ExistBlock("Tm960Fl2")
Local nQtdTot   	:= 0
Local nJob      	:= 1
Local nCount    	:= 0
Local nX        	:= 0
Local nNumJobs  	:= 0
Local aTam      	:= {}
Local aSize     	:= {}
Local aObjects  	:= {}
Local aInfo 	 	:= {}
Local aPosObj   	:= {}
Local oGet2
Local nOpca     	:= 1
Local cSelect   	:= ''
Local cWhere    	:= ''
Local cJoin     	:= ''
Local cOrder    	:= ''
Local cAliasTmp 	:= GetNextAlias()
Local cDelete   	:= ''
Local oSize		:= FwDefSize():New( .F. )
Local naux        := 0
Local lmv_par25   := Iif(lTMSItCt,!(Empty(mv_par25)),.T.)

Private nDivJob
Private aHeader 	:= {}
Private aCols   	:= {}
Private aAltera 	:= {}
Private aRotina 	:= {}
Private Inclui  	:= .T.
//-- aRotina definido por ser obrigatorio na utilizacao da GetDados. */
aRotina :={	{ STR0005, "Axpesqui", 0, 1},; //-- "Pesquisar"
	   		{ STR0006, "AxVisual", 0, 2},; //-- "Visualizar"
		   	{ STR0007, "AxInclui", 0, 3},; //-- "Incluir"
		   	{ STR0008, "AxAltera", 0, 4} } //-- "Alterar"

//-- Se o campo 'Base Cliente' estiver preenchido, sera' obrigatorio informar a Tabela de Frete e o Servico
If !Empty(mv_par13) .And. !Empty(mv_par14)
	If Empty(mv_par17) .Or. Empty(mv_par18) .Or. Empty(mv_par20) .Or. !lmv_par25 
		Help(' ',1,'TMSA96001' )  //-- "Informe a Tabela de Frete / Tipo da Tab. Frete / Servico / Negociação..."	
		Return .F.		
	EndIf
EndIf

If !Empty(mv_par17) .And. !Empty(mv_par18)
	DT0->(dbSetOrder(1))
	If !DT0->(MsSeek(xFilial('DT0')+mv_par17+mv_par18))
		Help(' ',1,'TMSA96002' )  //-- "Nao existe preco cadastrado para a Tabela de Informada ..."
		Return .F.
	EndIf

	cCatTab := Posicione('DTL',1, xFilial('DTL')+mv_par17+mv_par18, 'DTL_CATTAB') 
   If cCatTab ==  StrZero(2, Len(DT0->DT0_CATTAB)) 
		Help(' ',1,'TMSA96003' )  //-- "Nao sera permitido utilizar tabelas de frete a Pagar ..."
		Return .F.      
   EndIf
EndIf
             
If (mv_par22 == 1 .or. mv_par24 == 1 ) .And. Empty(cPesCob)     //-- Tipo Relatorio: Composicao por Faixa
	Help(' ',1,'TMSA96004' )  //-- "Parametro MV_PESCOB (Componente Peso Cobrado) nao esta preenchido ..."
	Return .F.
EndIf

//-- Monta aHeader
DbSelectArea("SX3")
DbSetOrder(2) //-- X3_CAMPO
If SX3->(DbSeek("DTC_CLIREM"))
	Aadd(aHeader, {STR0031, SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, 'TMSA960Vld(ReadVar(), "", "")', USADO,;
		           SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT})
EndIf

If SX3->(DbSeek("DTC_LOJREM"))
	Aadd(aHeader, {STR0032, SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, 'TMSA960Vld(ReadVar(), "", "")', USADO,;
		           SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT})
EndIf

If SX3->(DbSeek("DTC_NOMREM"))
	Aadd(aHeader, {STR0033, SX3->X3_CAMPO, SX3->X3_PICTURE, SX3->X3_TAMANHO, SX3->X3_DECIMAL, 'TMSA960Vld(ReadVar(), "", "")', USADO,;
		           SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT})
EndIf

//-- Campos que podem ser alterados
Aadd(aAltera,"DTC_CLIREM")
Aadd(aAltera,"DTC_LOJREM")

//-- Monta aCols
aCols    := {}
aButtons := {}

If lForm
	While .T.
		cBuffer  := FT_FReadLn()	
		If Substr(cBuffer,1,1) == "C"//clientes
			Aadd(aCols,{Substr(cBuffer,2,Len(DTC->DTC_CLIREM)),Substr(cBuffer,Len(DTC->DTC_CLIREM) + 3,Len(DTC->DTC_LOJREM))})
			FT_FSKIP()
		Else
			Exit
		EndIf
	EndDo
Else
	//-- Clientes a Excluir
	oSize:lLateral:= .F.  // Calculo vertical

	// adiciona Enchoice
	oSize:AddObject( "GRID", 100, 10, .T., .T. ) // Adiciona enchoice
	
	// Dispara o calculo
	oSize:Process()
	
	DEFINE MSDIALOG oDialog2 TITLE STR0029 FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
	
	oGet2 := MSGetDados():New(oSize:GetDimension("ENCHOICE","LININI") + 30, oSize:GetDimension("GRID","COLINI"),oSize:GetDimension("GRID","LINEND" ),oSize:GetDimension("GRID","COLEND"),4,"TMSA960Vld()",'AllWaysTrue',,.T.,aAltera,,,300,,,,NIL)
	
	ACTIVATE MSDIALOG oDialog2 ON INIT EnchoiceBar(oDialog2,{||nOpca:=1,oDialog2:End()},{||oDialog2:End()},,aButtons)
	
	If nOpca == 1
		If lVersao101
			If nHandle == 0 // Nao Criou o Arquivo para Gravacao 
				If File(cArquivo)
					Ferase(cArquivo)
				EndIf
				nHandle := FCreate(cArquivo, 0)
			EndIf	
		EndIf
		For nCount := 1 To Len(aCols)
			cBuffer := "C" + aCols[nCount,1] + "/" + aCols[nCount,2] + CHR(13) + CHR(10)
			FWrite(nHandle,cBuffer)
		Next nCount
	EndIf
EndIf

//-- Query para pegar os CTRC's do 'pai'
cSelect := " SELECT DT6_FILDOC FILDOC, DT6_DOC DOC,DT6_SERIE SERIE,DT6_TIPFRE TIPFRE,DT6_PESO PESO,DT6_PESOM3 PESOM3,DT6_PESCOB PESCOB,DT6_VALMER VALMER,DT6_CLICAL CLICAL, "
cSelect += "  DT6_LOJCAL LOJCAL, DT6_CLIREM CLIREM, DT6_LOJREM LOJREM, DT6_CLIDES CLIDES, DT6_LOJDES LOJDES, DT6_CLIDEV CLIDEV, DT6_LOJDEV LOJDEV, DT6_CLIDPC CLIDPC, DT6_LOJDPC LOJDPC,"
cSelect += "  DT6_CDRORI CDRORI, DT6_CDRDES CDRDES, DT6_FILDES FILDES, DT6_QTDVOL QTDVOL, DT6_DOCTMS DOCTMS, DT6_TIPTRA TIPTRA, DT6_DATEMI DATEMI, DT6_CDRCAL CDRCAL,"  
cSelect += "  DT6_SERTMS SERTMS, DT6_NCONTR NCONTR, DT6_TABFRE TABFRE, DT6_TIPTAB TIPTAB, DT6_SERVIC SERVIC,"
If lTMSItCt
	cSelect += " DT6_CODNEG CODNEG,"
EndIf
cSelect += "  DE4.DE4_CNPJ CNPJPAI, SA12.A1_COD CODPAI, SA12.A1_LOJA LOJPAI, DT6.R_E_C_N_O_ RECNODT6"
cSelect += ", DT6_FILNEG FILNEG"
cJoin := " FROM " + RetSqlName("DT6") + " DT6 "
cJoin += "     JOIN " + RetSqlName("SA1") + " SA1 "
cJoin += "       ON SA1.A1_FILIAL = '" + xFilial("SA1")+"'"
If mv_par03 == 1	 //-- Recalcula por Cliente Remetente     
	cJoin += "   AND SA1.A1_COD  = DT6.DT6_CLIREM "
	cJoin += "   AND SA1.A1_LOJA = DT6.DT6_LOJREM "
ElseIf mv_par03 == 2	//-- Recalcula por Cliente Destinatario
	cJoin += "   AND SA1.A1_COD  = DT6.DT6_CLIDES "
	cJoin += "   AND SA1.A1_LOJA = DT6.DT6_LOJDES "
ElseIf mv_par03 == 3	//-- Recalcula por Cliente Devedor           
	cJoin += "   AND SA1.A1_COD  = DT6.DT6_CLIDEV "
	cJoin += "   AND SA1.A1_LOJA = DT6.DT6_LOJDEV "
ElseIf mv_par03 == 4	//-- Recalcula por Cliente Despachante
	cJoin += "   AND SA1.A1_COD  = DT6.DT6_CLIDPC "
	cJoin += "   AND SA1.A1_LOJA = DT6.DT6_LOJDPC "
EndIf
cJoin += "      AND SA1.D_E_L_E_T_ = ' ' "                     

cJoin += "   LEFT JOIN " + RetSqlName("DE4") + " DE4 "
cJoin += "     ON DE4.DE4_FILIAL = '" + xFilial("DE4")+"'"
cJoin += "    AND DE4.DE4_CNPJ1 = SA1.A1_CGC "
cJoin += "    AND DE4.D_E_L_E_T_ = ' '"

cJoin += "   LEFT JOIN " + RetSqlName("SA1") + " SA12 "
cJoin += "     ON SA12.A1_FILIAL  = '"+xFilial("SA1")+"'"
cJoin += "    AND SA12.A1_CGC     = DE4_CNPJ"
cJoin += "    AND SA12.D_E_L_E_T_ = ' ' "   

cWhere += "  WHERE DT6.DT6_FILIAL  = '"+xFilial("DT6")+"'"
If Empty(mv_par04) //-- Se o codigo/loja do cliente estiver em branco, considerar 'Todos os Cliente'
	cCliDe  := Space(Len(DT6->DT6_CLIREM))
	cLojDe  := Space(Len(DT6->DT6_LOJREM))
	cCliAte := Replicate('z',Len(DT6->DT6_CLIREM))
	cLojAte := Replicate('z',Len(DT6->DT6_LOJREM))
ElseIf Empty(mv_par05)
	cCliDe  := mv_par04 
	cCliAte := mv_par04
	cLojDe  := Space(Len(DT6->DT6_LOJREM))
	cLojAte := Replicate('z',Len(DT6->DT6_LOJREM))
Else
   cCliDe  := mv_par04 
   cLojDe  := mv_par05
	cCliAte := mv_par04
	cLojAte := mv_par05
EndIf	

//-- Agrupa por Cliente           
If mv_par15 == 1 
	If mv_par03 == 1	 //-- Recalcula por Cliente Remetente  
		cWhere += "   AND  DT6.DT6_CLIREM BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"	
   ElseIf mv_par03 == 2 //-- Recalcula por Cliente Destinatario
		cWhere += "   AND  DT6.DT6_CLIDES BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"	
	ElseIf mv_par03 == 3 //-- Recalcula por Cliente Devedor
		cWhere += "   AND  DT6.DT6_CLIDEV BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"
	ElseIf mv_par03 == 4 //-- Recalcula por Cliente Despachante
		cWhere += "   AND  DT6.DT6_CLIDPC BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"    
	EndIf	               	
//-- Agrupa por Grupo OU Ambos OU Nao Agrupa
ElseIf mv_par15 == 2 .Or. mv_par15 == 3 .Or. mv_par15 == 4
	If mv_par03 == 1	 //-- Recalcula por Cliente Remetente  
		cWhere += "   AND  DT6.DT6_CLIREM BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"	
		If mv_par15 == 2 .Or. mv_par15 == 4 //-- Agrupa por Grupo OU Nao Agrupa
			cWhere += "   AND  DT6.DT6_LOJREM BETWEEN '"+cLojDe+"' AND '"+cLojAte+"'"    
		EndIf	
   ElseIf mv_par03 == 2 //--  Recalcula por Cliente Destinatario 
		cWhere += "   AND  DT6.DT6_CLIDES BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"	
		If mv_par15 == 2 .Or. mv_par15 == 4 //-- Agrupa por Grupo OU Nao Agrupa
			cWhere += "   AND  DT6.DT6_LOJDES BETWEEN '"+cLojDe+"' AND '"+cLojAte+"'"    
		EndIf	
	ElseIf mv_par03 == 3 //--  Recalcula por Cliente Devedor
		cWhere += "   AND  DT6.DT6_CLIDEV BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"
		If mv_par15 == 2 .Or. mv_par15 == 4 //-- Agrupa por Grupo OU Nao Agrupa
			cWhere += "   AND  DT6.DT6_LOJDEV BETWEEN '"+cLojDe+"' AND '"+cLojAte+"'"    
      EndIf
	ElseIf mv_par03 == 4 //--  Recalcula por Cliente Despachante
		cWhere += "   AND  DT6.DT6_CLIDPC BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"    
		If mv_par15 == 2  .Or. mv_par15 == 4 //-- Agrupa por Grupo OU Nao Agrupa	
			cWhere += "   AND  DT6.DT6_LOJDPC BETWEEN '"+cLojDe+"' AND '"+cLojAte+"'"    
		EndIf	
	EndIf	            	                           
EndIf
//-- Data de Emissao
cWhere += "   AND  DT6.DT6_DATEMI BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"
//-- Tipo de Transporte
cWhere += "   AND  DT6.DT6_TIPTRA ='"+mv_par06+"'"
//-- Documento de Transporte
If mv_par07 <> 3 //-- Se Documento de transporte for diferente de 'Ambos' (CTRC/Nota Fiscal)
   cDocTMS := IIf(mv_par07 == 1, '2','5')
	cWhere += "   AND  DT6.DT6_DOCTMS ='"+cDocTMS+"'"
Else
	cWhere += "   AND (DT6.DT6_DOCTMS ='2' OR DT6.DT6_DOCTMS ='5')"
EndIf	         
//-- Tipo de Frete
If mv_par08 <> 3 //-- Se Tipo de Frete for diferente de 'CIF/FOB'
	cWhere += "   AND DT6.DT6_TIPFRE = '"+Str(mv_par08,Len(DT6->DT6_TIPFRE))+"'"
EndIf	
//-- Tipo Filial
If mv_par09 == 1  //-- Filial Origem
	cWhere += "   AND  DT6.DT6_FILORI BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
ElseIf mv_par09 == 2 //-- Filial Destino                                   
	cWhere += "   AND  DT6.DT6_FILDES BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
ElseIf mv_par09 == 3 //-- Filial Negociacao                                      
	cWhere += "  AND  DT6.DT6_FILNEG BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
EndIf	
cWhere += " AND DT6.DT6_SERIE <> 'PED'"
cWhere += " AND DT6.D_E_L_E_T_  = ' '"
//-- Considera Clientes com contrato ?
If mv_par12 <> 3 //-- Ambos (Considera os clientes com e sem contrato)
   If mv_par12 == 1 //-- Considera somente clientes com contrato
		cWhere += " AND EXISTS ( "
	Else                         
		cWhere += " AND NOT EXISTS ( "	//-- Nao considera clientes com contrato
	EndIf	
	cWhere += "  SELECT AAM_FILIAL,AAM_CODCLI FROM "
	cWhere += "  "+RetSqlName('AAM') + " AAM "
	cWhere += "  WHERE AAM.AAM_FILIAL  = '"+xFilial("AAM")+"'"		                                                                                 
	//-- Recalcula por :
	If mv_par03 == 1  //-- Cliente Remetente 
		cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIREM"
		cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJREM"
	ElseIf mv_par03 == 2 //-- Cliente Destinatario
		cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDES"
		cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDES"
	ElseIf mv_par03 == 3 //-- Cliente Devedor
		cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDEV"
		cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDEV"
	ElseIf mv_par03 == 4 //-- Cliente Despachante
		cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDPC"
		cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDPC"
	EndIf	            				
	cWhere += "		AND AAM.AAM_STATUS  = '"+StrZero(1, Len(AAM->AAM_STATUS))+"'"		
	cWhere += "    AND ((AAM.AAM_INIVIG <= '"+DTOS(dDataBase)+"'"
	cWhere += " 	AND AAM.AAM_FIMVIG >= '"+DTOS(dDataBase) +"') OR AAM.AAM_FIMVIG = ' ')"
	If mv_par08 <> 3 //-- Tipo de Frete diferente de CIF/FOB
	 	cWhere += "    AND AAM.AAM_TIPFRE  = '"+Str(mv_par08,Len(DT6->DT6_TIPFRE))+"'"
	EndIf	
	cWhere += " 	AND AAM.D_E_L_E_T_  = ' ' )"
EndIf

If lTm960Fl1
	cFiltro :=ExecBlock("TM960Fl1",.F.,.F.,)
	If ValType(cFiltro) == "C" .And. !Empty(cFiltro)
		cWhere    += cFiltro
	EndIf
EndIf 

If Len(aCols) > 0
	For nCount := 1 To Len(aCols)
		If !Empty(aCols[nCount,1] + aCols[nCount,2])
			cWhere    += " AND SA1.A1_CGC <> '" + Posicione("SA1",1,xFilial("SA1") + aCols[nCount,1] + aCols[nCount,2],"A1_CGC") + "' "
		EndIf
	Next nCount
EndIf

If Empty(mv_par04) .Or. Empty(mv_par05) .Or. ( mv_par15 <> 3 .And. mv_par15 <> 2)
	If mv_par03 == 1	 //-- Recalcula por Cliente Remetente     
		cOrder += "   ORDER BY CLIREM,LOJREM"
	ElseIf mv_par03 == 2	//-- Recalcula por Cliente Destinatario
		cOrder += "   ORDER BY CLIDES,LOJDES"
	ElseIf mv_par03 == 3	//-- Recalcula por Cliente Devedor           
		cOrder += "   ORDER BY CLIDEV,LOJDEV"
	ElseIf mv_par03 == 4	//-- Recalcula por Cliente Despachante
		cOrder += "   ORDER BY CLIDPC,LOJDPC"
	EndIf
	cQueryCnt := "SELECT DT6.R_E_C_N_O_ "
	cQueryCnt += cJoin + cWhere
	If lForm
		cWhere += " AND NOT EXISTS ( SELECT '1' FROM " + cAliasTRB + " TEMP "
		cWhere += "  WHERE DT6.R_E_C_N_O_ = TEMP.R_E_C_N_O_ ) "
	EndIf
	cQuery    := cSelect + cJoin + cWhere + cOrder
	If lForm
		cDelete   := " DELETE FROM " + cAliasTRB 
		cDelete   += " WHERE R_E_C_N_O_ NOT IN ("
		cDelete   += cQueryCnt
		cDelete   += " ) "
	EndIf
Else
	cWhere += " AND SA1.A1_CGC NOT IN (SELECT DE4_CNPJ1 FROM " + RetSqlName("DE4")
	cWhere += " 						 WHERE DE4_FILIAL = '" + xFilial("DE4") + "' "
	cWhere += " 						   AND DE4_CNPJ   = (SELECT A1_CGC FROM " + RetSqlName("SA1") 
	cWhere += " 						 						    WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
 	cWhere += "															AND A1_COD    = '" + cCliDe  + "' "
	cWhere += "															AND A1_LOJA   = '" + cLojDe  + "' "
	cWhere += "															AND D_E_L_E_T_= ' ' )" 
	cWhere += " 						   AND D_E_L_E_T_ = ' ' ) "

	cQueryCnt := "SELECT DT6.R_E_C_N_O_ "
	cQueryCnt += cJoin + cWhere

	If lForm
		cWhere += " AND NOT EXISTS ( SELECT '1' FROM " + cAliasTRB + " TEMP "
		cWhere += "  WHERE DT6.R_E_C_N_O_ = TEMP.R_E_C_N_O_ ) "
	EndIf

	cQuery    := cSelect + cJoin + cWhere

	//-- UNION ALL : Query para pegar os CTRC's dos CNPJ's agrupados ao CNPJ do 'pai' (arquivo DE4)
	cSelect := "   UNION ALL "	
	cSelect += " SELECT DT6_FILDOC FILDOC, DT6_DOC DOC,DT6_SERIE SERIE,DT6_TIPFRE TIPFRE,DT6_PESO PESO,DT6_PESOM3 PESOM3,DT6_PESCOB PESCOB,DT6_VALMER VALMER,DT6_CLICAL CLICAL, "
	cSelect += "  DT6_LOJCAL LOJCAL, DT6_CLIREM CLIREM, DT6_LOJREM LOJREM, DT6_CLIDES CLIDES, DT6_LOJDES LOJDES, DT6_CLIDEV CLIDEV, DT6_LOJDEV LOJDEV, DT6_CLIDPC CLIDPC, DT6_LOJDPC LOJDPC,"
	cSelect += "  DT6_CDRORI CDRORI, DT6_CDRDES CDRDES, DT6_FILDES FILDES, DT6_QTDVOL QTDVOL, DT6_DOCTMS DOCTMS, DT6_TIPTRA TIPTRA, DT6_DATEMI DATEMI, DT6_CDRCAL CDRCAL,"  
	cSelect += "  DT6_SERTMS SERTMS, DT6_NCONTR NCONTR, DT6_TABFRE TABFRE, DT6_TIPTAB TIPTAB, DT6_SERVIC SERVIC,"
	If lTMSItCt
		cSelect += " DT6_CODNEG CODNEG,"
	EndIf
	cSelect += "	 DE4_CNPJ CNPJPAI, SA11.A1_COD CODPAI, SA11.A1_LOJA LOJPAI,DT6.R_E_C_N_O_ RECNODT6"  
	cSelect += ", DT6_FILNEG FILNEG"
	
	cJoin := "  FROM  " + RetSqlName("SA1")+ " SA11, " + RetSqlName("SA1") + " SA12, " + RetSqlName("DE4") + " DE4, " + RetSqlName("DT6") + " DT6 "
	
	//-- Verifica os CNPJ's agrupados (filhos) ao CNPJ do pai
	cWhere := " WHERE DE4_FILIAL = '" + xFilial("DE4") + "'"  
	cWhere += "   AND DE4_CNPJ = SA11.A1_CGC "
	cWhere += "   AND DE4.D_E_L_E_T_ = ' '"
	//-- Filtra o SA1 para pegar os CNPJ's  (pai)
	cWhere += "   AND SA11.A1_FILIAL = '"+xFilial("SA1")+"'"
	cWhere += "   AND SA11.A1_COD  BETWEEN '"+cCliDe+"' AND '"+cCliAte+"'"	
	cWhere += "   AND SA11.A1_LOJA BETWEEN '"+cLojDe+"' AND '"+cLojAte+"'"			
	cWhere += "   AND SA11.D_E_L_E_T_ = ' ' "
	//-- Verifica o codigo/loja dos CNPJ's (filhos)
	cWhere += "   AND SA12.A1_FILIAL  = '"+xFilial("SA1")+"'"
	cWhere += "   AND SA12.A1_CGC     = DE4_CNPJ1"
	cWhere += "   AND SA12.D_E_L_E_T_ = ' ' "   
	cWhere += "   AND DT6.DT6_FILIAL  = '"+xFilial("DT6")+"'"
	If mv_par03 == 1	 //-- Recalcula por Cliente Remetente  
		cWhere += "   AND  DT6.DT6_CLIREM  = SA12.A1_COD"	
		cWhere += "   AND  DT6.DT6_LOJREM  = SA12.A1_LOJA"
   ElseIf mv_par03 == 2 //--  Recalcula por Cliente Destinatario 
		cWhere += "   AND  DT6.DT6_CLIDES  = SA12.A1_COD"
		cWhere += "   AND  DT6.DT6_LOJDES  = SA12.A1_LOJA"
	ElseIf mv_par03 == 3 //--  Recalcula por Cliente Devedor
		cWhere += "   AND  DT6.DT6_CLIDEV  = SA12.A1_COD"
		cWhere += "   AND  DT6.DT6_LOJDEV  = SA12.A1_LOJA"
	ElseIf mv_par03 == 4 //--  Recalcula por Cliente Despachante
		cWhere += "   AND  DT6.DT6_CLIDPC  = SA12.A1_COD"
		cWhere += "   AND  DT6.DT6_LOJDPC  = SA12.A1_LOJA"
	EndIf	            	                           

	//-- Date de Emissao
	cWhere += "   AND  DT6.DT6_DATEMI BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"
	//-- Tipo de Transporte
	cWhere += "   AND  DT6.DT6_TIPTRA ='"+mv_par06+"'"
	//--  Documento de Transporte
	If mv_par07 <> 3 //-- Se Documento de transporte for diferente de 'Ambos' (CTRC/Nota Fiscal)
	   cDocTMS := IIf(mv_par07 == 1, '2','5')
		cWhere += "   AND  DT6.DT6_DOCTMS ='"+cDocTMS+"'"
	Else
		cWhere += "   AND (DT6.DT6_DOCTMS ='2' OR DT6.DT6_DOCTMS ='5')"
	EndIf	         
	//-- Tipo de Frete
	If mv_par08 <> 3 //-- Se Tipo de Frete for diferente de 'CIF/FOB'
		cWhere += "   AND DT6.DT6_TIPFRE = '"+Str(mv_par08,Len(DT6->DT6_TIPFRE))+"'"
	EndIf	
	//-- Tipo Filial
	If mv_par09 == 1  //-- Filial Origem
		cWhere += "   AND  DT6.DT6_FILORI BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
	ElseIf mv_par09 == 2 //-- Filial Destino
		cWhere += "   AND  DT6.DT6_FILDES BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
	ElseIf mv_par09 == 3 //-- Filial Negociacao                                   
		cWhere += "   AND  DT6.DT6_FILNEG BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"	
	EndIf	
	cWhere += " AND DT6.DT6_SERIE <> 'PED'"	
	cWhere += " AND DT6.D_E_L_E_T_  = ' '"

	If mv_par12 <> 3 //-- Ambos (Considera os clientes com e sem contrato)
	   If mv_par12 == 1 //-- Considera somente clientes com contrato
			cWhere += " AND EXISTS ( "
		Else                         
			cWhere += " AND NOT EXISTS ( "	//-- Nao considera clientes com contrato
		EndIf	
		cWhere += "  SELECT AAM_FILIAL,AAM_CODCLI FROM "
		cWhere += "  "+RetSqlName('AAM') + " AAM "
		cWhere += "  WHERE AAM.AAM_FILIAL  = '"+xFilial("AAM")+"'"		                                                                                 
		//-- Recalcula por :
		If mv_par03 == 1  //-- Cliente Remetente 
			cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIREM"
			cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJREM"
		ElseIf mv_par03 == 2 //-- Cliente Destinatario
			cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDES"
			cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDES"
		ElseIf mv_par03 == 3 //-- Cliente Devedor
			cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDEV"
			cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDEV"
		ElseIf mv_par03 == 4 //-- Cliente Despachante
			cWhere += "    AND AAM.AAM_CODCLI  = DT6.DT6_CLIDPC"
			cWhere += "    AND AAM.AAM_LOJA    = DT6.DT6_LOJDPC"
		EndIf	            				
		cWhere += "		AND AAM.AAM_STATUS  = '"+StrZero(1, Len(AAM->AAM_STATUS))+"'"		
		cWhere += "    AND ((AAM.AAM_INIVIG <= '"+DTOS(dDataBase)+"'"
		cWhere += " 	AND AAM.AAM_FIMVIG >= '"+DTOS(dDataBase) +"') OR AAM.AAM_FIMVIG = ' ')"
		If mv_par08 <> 3 //-- Tipo de Frete diferente de CIF/FOB	
		 	cWhere += "    AND AAM.AAM_TIPFRE  = '"+Str(mv_par08,Len(DT6->DT6_TIPFRE))+"'"
		EndIf 	
		cWhere += " 	AND AAM.D_E_L_E_T_  = ' ' )"
	EndIf
	If lTm960Fl2
		cFiltro :=ExecBlock("TM960Fl2",.F.,.F.,)
		If ValType(cFiltro) == "C" .And. !Empty(cFiltro)
			cWhere    += cFiltro
		EndIf
	EndIf 
	For nCount := 1 To Len(aCols)
		If !Empty(aCols[nCount,1] + aCols[nCount,2])
			cWhere    += " AND SA11.A1_CGC <> '" + Posicione("SA1",1,xFilial("SA1") + aCols[nCount,1] + aCols[nCount,2],"A1_CGC") + "' "
		EndIf
	Next nCount
	cQueryCnt += " UNION ALL "
	cQueryCnt += " SELECT DT6.R_E_C_N_O_ "
	cQueryCnt += cJoin + cWhere

	If lForm
		cWhere  +=" AND NOT EXISTS ( SELECT '1' FROM " + cAliasTRB + " TEMP "
		cWhere  +="  WHERE DT6.R_E_C_N_O_ = TEMP.R_E_C_N_O_ ) "
	EndIf
	If mv_par03 == 1	 //-- Recalcula por Cliente Remetente     
		cOrder += "   ORDER BY CLIREM,LOJREM"
	ElseIf mv_par03 == 2	//-- Recalcula por Cliente Destinatario
		cOrder += "   ORDER BY CLIDES,LOJDES"
	ElseIf mv_par03 == 3	//-- Recalcula por Cliente Devedor           
		cOrder += "   ORDER BY CLIDEV,LOJDEV"
	ElseIf mv_par03 == 4	//-- Recalcula por Cliente Despachante
		cOrder += "   ORDER BY CLIDPC,LOJDPC"
	EndIf
	cQuery += cSelect + cJoin + cWhere
	If lForm
		cDelete   := " DELETE FROM " + cAliasTRB 
		cDelete   += " WHERE R_E_C_N_O_ NOT IN ("
		cDelete   += cQueryCnt
		cDelete   += " ) "
	EndIf
EndIf
cQueryCnt := "SELECT Count(*) NUMREG FROM ( " + cQueryCnt + " ) QUERY "
cQueryCnt := ChangeQuery(cQueryCnt)	
cQuery    := ChangeQuery(cQuery)

dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryCnt),cAliasQry,.T.,.T.)	
If (cAliasQry)->(!Eof() )
	nQtdTot := (cAliasQry)->NUMREG
EndIf
If lForm
	//Este comando vai verificar se as informacoes que estao na temporaria continua validas
	//caso nao estejam, vai apagar da temporaria
	TcSqlExec(cDelete)
	cQueryCnt := " SELECT COUNT(*) RegCount FROM " + cAliasTRB
	cQueryCnt := ChangeQuery(cQueryCnt)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryCnt),cAliasTmp,.T.,.T.)	
	If (cAliasTmp)->(!Eof())
		nRecno := (cAliasTmp)->RegCount
	EndIf
	(cAliasTmp)->(dbCloseArea())
EndIf	

nQtdTot -= nRecno
If nQtdTot < 1000
   lJob := .F.
ElseIf nQtdTot >= 1000 .And. nQtdTot <= 20000
	nNumJobs := 2
ElseIf nQtdTot > 20000 .And. nQtdTot <= 40000
	nNumJobs := 3
ElseIf nQtdTot > 40000 .And. nQtdTot <= 60000
	nNumJobs := 4
ElseIf nQtdTot > 60000 .And. nQtdTot <= 80000
	nNumJobs := 5
ElseIf nQtdTot > 80000
	nNumJobs := 6
EndIf
If lJob
	nDivJob := Round( nQtdTot / nNumJobs,0 )
	For nX  := 1 To nNumJobs
		nJob := ( nDivJob * (nX - 1) )
		Aadd(aJobs,{ nX ,nJob ,.F.  } )		
	Next nX
Else
	nDivJob := nQtdTot
EndIf
nQtdTot := (cAliasQry)->NUMREG
(cAliasQry)->( dbCloseArea() )
If nQtdTot == 0
	Help(' ',1,'TMSA96005' )  //-- "Nao foi encontrado nenhum registro para processamento ..."
Else	
	TMSA960Trb(cAliasQry, mv_par01, mv_par02, mv_par03, mv_par08, mv_par13, mv_par14, mv_par15, mv_par16, mv_par17,;
								 mv_par18, mv_par19, mv_par20, "", "", "", "", mv_par21, mv_par22, '', '', '',nRecno,;
								 cAliasTRB,lForm,cArquivo,nHandle,cQuery,nQtdTot,mv_par24,Iif(lTMSItCt,mv_par25,''))
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA960Trb³ Autor ³Patricia A. Salomao    ³ Data ³   /09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Arquivo de Trabalho              			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA960Trb()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Alias Query                                         ³±± 
±±³          ³ExpD1 - Data Inicial                                        ³±±
±±³          ³ExpD2 - Data Final                                          ³±±
±±³          ³ExpN1 - Recalcula por (Remetente/Destinat./Devedor/Despach.)³±±
±±³          ³ExpN2 - Tipo de Frete (CIF/FOB/CIF-FOB)                     ³±±
±±³          ³ExpC2 - Cliente Base                                        ³±±
±±³          ³ExpL1 - Loja Base                                           ³±±
±±³          ³ExpN3 - Agrupa por ?  (Cliente/Grupo/Ambos/Nenhum)          ³±±
±±³          ³ExpL2 - Com Imposto?                                        ³±±
±±³          ³ExpC3 - Tabela de Frete Simulado                            ³±±
±±³          ³ExpC4 - Tipo da Tabela Simulado                             ³±±
±±³          ³ExpC5 - Produto Simulado                                    ³±± 
±±³          ³ExpC6 - Servico Simulado                                    ³±±
±±³          ³ExpC7 - Tabela de Frete Padrao                              ³±±
±±³          ³ExpC8 - Tipo da Tabela Padrao                               ³±±
±±³          ³ExpC9 - Produto Padrao                                      ³±± 
±±³          ³ExpC10- Servico Padrao                                      ³±±
±±³          ³ExpL3 - Calcula por Ajuste                                  ³±±
±±³          ³ExpN4 - Tipo Relat.:  Composicao Faixa                      ³±±       
±±³          ³                      Resumo Cliente                        ³±±
±±³          ³  	              	  	Fil. Negociacao / Cliente             ³±±
±±³			 ³			            	Fil. Negociacao / UF Calculo          ³±±
±±³          ³ExpC11- Codigo Cliente (Arquivo Texto)                      ³±±
±±³          ³ExpC12- Loja Cliente (Arquivo Texto)                        ³±±
±±³          ³ExpC13- Nome Cliente (Arquivo Texto)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960 / TMSA962                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA960Trb(cAliasQry, dDatIni, dDatFim, nRecalc, nTipFre, cCliBase, cLojBase, nAgrupa, ;
							lComImp, cCodTab, cCodTip, cCodPro, cCodSer, cTabPad, cTipPad, cProPad, cSerPad, ;
							nAjuste, nTipRel, cCliTxt, cLojTxt, cNomTxt,nRecno,cAliasTRB,lForm,cArquivo,nHandle,;
							cQuery,nQtdTot,nDensid,cCodNeg,cCodNegPad)

Local cNContrt  := '' 
Local cCliGen   := SuperGetMV("MV_CLIGEN",NIL,"")
Local cPerg	 	 := "TMA960"
Local nTam      := 0
Local nX        := 0
Local nPosAcr   := 0
Local nPosDsc   := 0
Local nPosCodPas:= 0
Local nPosValAte:= 0
Local aStruct   := {}
Local aContrat  := {}
Local aComp     := {'','','','','','',''}
Local lCalcAju  := (nAjuste==1) //-- Calcula por Ajuste ?
Local oDlg    
Local oGetDados 
Local lOk       := .T.
Local aSize     := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aAlter    := {}
Local cTitWrk    := ''
Local cStrWrk    := ''
Local cRelWrk    := ''
Local cDescW1    := ''
Local cDescW2    := ''
Local cDescW3    := ''
Local cTamWrk    := "G"
Local cPergWk    := ''
Local nOpcRel1   := 0
Local nOpcRel2   := 0
Local nJobs      := 1
Local cNomeTmp   := GetNextAlias()
Local nJobsNoAr  := 0
Local cAliasTmp  := ""
Local nRecnoTmp  := 1
Local cAliasCnt  := GetNextAlias()
Local nJaProc    := 0
Local nCount     := 0
Local aParam     := {}
Local nHandMain  := 0
Local nRetry     := 0
Local lContinua  := .T.
Local cQueryCnt  := ''
Local oSize		:= FwDefSize():New( .T. )

//-- Formato do Vetor aReturn
//[1] Reservado para Formulario
//[2] Reservado para N§ de Vias
//[3] Destinatario
//[4] Formato => 1-Comprimido 2-Normal
//[5] Midia   => 1-Disco 2-Impressora
//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
//[7] Expressao do Filtro
//[8] Ordem a ser selecionada
//[9]..[10]..[n] Campos a Processar (se houver)
Private aReturn  := {STR0017,1,STR0018,2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey := 0
Private lErro   := .F.
Private aCols   := {}
Private aHeader := {}
Private aRotina := {}                              
Private aVisErr := {}

Default dDatIni    := dDataBase
Default dDatFim    := dDataBase
Default cCodTab    := ' '
Default cCodTip    := ' '
Default cCodPro    := ' '
Default cCodSer    := ' '
Default cTabPad    := ' '
Default cTipPad    := ' '
Default cProPad    := ' '
Default cSerPad    := ' '
Default cCliTxt    := ' '
Default cLojTxt    := ' '
Default cNomTxt    := ' '
Default cArquivo   := ''
Default nHandle    := 0
Default cCodNeg    := ''
Default cCodNegPad := ''

//-- aRotina definido por ser obrigatorio na utilizacao da GetDados. */
aRotina :={	{ STR0005, "Axpesqui", 0, 1},; //-- "Pesquisar"
	   		{ STR0006, "AxVisual", 0, 2},; //-- "Visualizar"
		   	{ STR0007, "AxInclui", 0, 3},; //-- "Incluir"
		   	{ STR0008, "AxAltera", 0, 4} } //-- "Alterar"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aHeader.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
DbSelectArea("SX3")
aTam:=TamSX3("DVE_CODPAS")	
Aadd(aHeader,{RetTitle("DVE_CODPAS"),"DVE_CODPAS" ,PesqPict("DVE","DVE_CODPAS",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DVE"," "})
aTam:=TamSX3("DVE_DESPAS")	
Aadd(aHeader,{RetTitle("DVE_DESPAS"),"DVE_DESPAS" ,PesqPict("DVE","DVE_DESPAS",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DVE"," "})
aTam:=TamSX3("DT6_DECRES")	
Aadd(aHeader,{STR0008,"DT6_DECRES" ,PesqPict("DT6","DT6_DECRES",atam[1]),atam[1],aTam[2],"",USADO, "N" ,"DT6"," "})
aTam:=TamSX3("DT6_ACRESC")	
Aadd(aHeader,{STR0009,"DT6_ACRESC" ,PesqPict("DT6","DT6_ACRESC",atam[1]),aTam[1],aTam[2],"",USADO, "N" ,"DT6"," "})	
aTam:=TamSX3("DT1_VALATE")	
Aadd(aHeader,{STR0010,"DT1_VALATE", PesqPict("DT1","DT1_VALATE",atam[1]),aTam[1],aTam[2],"",USADO, "N" ,"DT1"," "})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrego as variaveis aHeader e aCols para utilizar na GetDados Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aAlter , "DT6_DECRES" )
AAdd( aAlter , "DT6_ACRESC" )
AAdd( aAlter , "DT1_VALATE" )
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aCols.                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Empty(cCodTab) .And. Empty(cCodTip)
	DT3->(dbSetOrder(1))
	DT3->(MsSeek(xFilial("DT3")))
	Do While !DT3->(Eof()) 
		If lForm
		   cDesc   := DT3->DT3_DESCRI
			cBuffer := FT_FReadLn()
			cBuffer := Substr(cBuffer,4,Len(cBuffer))
			For nCount := 1 To 3
				nCampo := At("/",cBuffer)
				If nCount == 1
					cDecres := AllTrim( Substr(cBuffer,1,nCampo - 1) )
				ElseIf nCount == 2
					cAcresc := AllTrim( Substr(cBuffer,1,nCampo - 1) )
				ElseIf nCount == 3	
					cValAte := AllTrim( Substr(cBuffer,1,Len(cBuffer) ) )
				EndIf
				cBuffer := Substr(cBuffer,nCampo + 1,Len(cBuffer))
			Next nCount
			AAdd(aCols,{DT3->DT3_CODPAS, DT3->DT3_DESCRI, Val(cDecres), Val(cAcresc), Val(cValAte), .F.})			
			FT_FSKIP()
		Else
			AAdd(aCols,{DT3->DT3_CODPAS, DT3->DT3_DESCRI, 0, 0, 0, .F.})		
		EndIf
		DT3->(dbSkip())
	EndDo		
Else                  
	DVE->( DbSetOrder( 1 ) )
	DVE->( MsSeek( xFilial("DVE")+cCodTab+cCodTip ) )
	Do While DVE->(!Eof()) .And. DVE->DVE_FILIAL + DVE->DVE_TABFRE + DVE->DVE_TIPTAB == xFilial("DVE")+cCodTab+cCodTip
		If lForm
			cBuffer := FT_FReadLn()
			cBuffer := Substr(cBuffer,4,Len(cBuffer))
		   cDesc   :=Posicione('DT3',1,xFilial('DT3')+DVE->DVE_CODPAS,'DT3_DESCRI')
			For nCount := 1 To 3
				nCampo := At("/",cBuffer)
				If nCount == 1
					cDecres := AllTrim( Substr(cBuffer,1,nCampo - 1) )
				ElseIf nCount == 2
					cAcresc := AllTrim( Substr(cBuffer,1,nCampo - 1) )
				ElseIf nCount == 3	
					cValAte := AllTrim( Substr(cBuffer,1,Len(cBuffer) ) )
				EndIf
				cBuffer := Substr(cBuffer,nCampo + 1,Len(cBuffer))
			Next nCount
			AAdd(aCols,{DVE->DVE_CODPAS, cDesc, Val(cDecres), Val(cAcresc), Val(cValAte), .F.})			
			FT_FSKIP()
		Else
		   cDesc:=Posicione('DT3',1,xFilial('DT3')+DVE->DVE_CODPAS,'DT3_DESCRI')
			AAdd(aCols,{DVE->DVE_CODPAS, cDesc, 0, 0, 0, .F.})
		EndIf		
		DVE->(dbSkip())
   EndDo
EndIf	

If !lForm
	oSize:lLateral:= .F.  // Calculo vertical

	// adiciona Enchoice
	oSize:AddObject( "ENCHOICE", 100, 10, .T., .T. ) // Adiciona enchoice

	// adiciona grid
	oSize:AddObject( "Grid",100, 90, .T., .T. ) // Adiciona Grid

	// Dispara o calculo
	oSize:Process()

	DEFINE MSDIALOG oDlg TITLE STR0011 From oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] Of oDlg PIXEL 
		
	@ oSize:GetDimension("ENCHOICE","LININI")   ,oSize:GetDimension("ENCHOICE","COLINI")     SAY STR0012 SIZE 30,9  OF oDlg RIGHT PIXEL 
	@ oSize:GetDimension("ENCHOICE","LININI")   ,oSize:GetDimension("ENCHOICE","COLINI")+55  MSGET cCodTab SIZE 25,9  OF oDlg PIXEL WHEN .F.
	@ oSize:GetDimension("ENCHOICE","LININI")   ,oSize:GetDimension("ENCHOICE","COLINI")+90  SAY STR0013 SIZE 30,9  OF oDlg RIGHT PIXEL //"Tipo"
	@ oSize:GetDimension("ENCHOICE","LININI")   ,oSize:GetDimension("ENCHOICE","COLINI")+130 MSGET cCodTip   SIZE 25,9  OF oDlg PIXEL WHEN .F.
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ GetDados Principal.                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oGetDados  := MsGetDados():New(oSize:GetDimension("ENCHOICE","LININI")+20, oSize:GetDimension("Grid","COLINI"), oSize:GetDimension("Grid","LINEND"),oSize:GetDimension("Grid","COLEND"),3,"TMSA960LOk",,,.F.,aAlter,,.F.,Len( aCols ),,,,,oDlg)
					                                     
	ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{|| IIf( (lOk := IIf(TMSA960LOk(),.T.,.F.)) ,oDlg:End(),NIL)},{|| lOk := .F.,oDlg:End() },,)  )
		
	If !lOk                            
		Return .T.
	EndIf
		
	For nCount := 1 To Len(aCols)
		cBuffer := aCols[nCount,1] + "=" + AllTrim(Str( aCols[nCount,3])) + "/" + AllTrim(Str( aCols[nCount,4])) + "/"+ AllTrim(Str( aCols[nCount,5]))+ "   " + CHR(13)+ CHR(10)
		FWrite(nHandle,cBuffer)
	Next nCount
EndIf
If !lForm
	FClose(nHandle)
Else
	FT_FUse()
EndIf

//-- Verifica se o servico informado, existe no Contrato do Cliente informado no campo 'Base Cliente'
If !Empty(cCliBase) .And. !Empty(cLojBase) 
	aContrat := TMSContrat(cCliBase,cLojBase,,cCodSer,.F.,AllTrim(Str(nTipFre)),,,,,,,,,,,,,,,,cCodNeg)
	If Len(aContrat) == 0         
		Help(' ',1,'TMSA96006' )  //-- "Contrato nao encontrado para o Cliente informado no campo 'Base Cliente' ..."
		Return .F.
	EndIf   		
EndIf

//-- Montagem da Set Print fora do relatorio, pois se for necessario rodar fora de expediente,
//-- o processo pode ser derrubado por time out.
If nTipRel == 1 //-- Composicao por Faixa           
	cTitWrk    := STR0022 //"Emissao do Simulado Composicao por Faixa"
	cStrWrk    := "DT6"
	cRelWrk    := "TMSR512"
	cDescW1    := STR0023 //"Este programa ira imprimir o simulado composicao"
	cDescW2    := STR0024 //"por faixa."
	cDescW3    := ""
	cPergWk := "TMR512"
ElseIf nTipRel == 2 //-- Resumo Cliente
	cTitWrk    := STR0019 //"Emissao do Simulado Resumo de Cliente"
	cStrWrk    := "DT6"
	cRelWrk    := "TMSR511"
	cDescW1    := STR0020 //"Este programa ira imprimir o simulado resumido"
	cDescW2    := STR0021 //"de cliente."
	cDescW3    := ""
ElseIf nTipRel == 3 //-- Fil.Negociacao/Cliente
	cTitWrk    := STR0014 //"Emissao do Simulado por Filial de Negociacao/Cliente"
	cStrWrk    := "DT6"
	cRelWrk    := "TMSR510"
	cDescW1    := STR0015 //"Este programa ira imprimir o simulado por filial de"
	cDescW2    := STR0016 //"negociacao e cliente."
	cDescW3    := ""
	cPergWk := "TMR510"
ElseIf nTipRel == 4 //-- Fil.Negociacao/UF Calculo
	cTitWrk    := STR0025 //"Emissao Simulado Filial Negociacao/UF Calculo"
	cStrWrk    := "DT6"
	cRelWrk    := "TMSR513"
	cDescW1    := STR0026 //"Este programa ira imprimir o simulado por filial"
	cDescW2    := STR0027 //"negociacao e UF de calculo."
	cDescW3    := ""
	cPergWk := "TMR513"
EndIf
	
Pergunte(cPergWk,.F.)
//--No Release 4 nao e necessario chamar estas funcoes, por nao existir mais o SetPrint
//--e porque o processamento fica armazenado, se o timeout desligar o usuario pode acessar de novo
//--e imprimir o relatorio
If !TRepInUse()
	cRelWrk  := SetPrint(cStrWrk,cRelWrk,cPergWk,@cTitWrk,cDescW1,cDescW2,cDescW3,.F.,,.F.,cTamWrk)
	If (nLastKey == 27)
		dbSelectArea(cStrWrk)
		dbSetOrder(1)
		DbClearFilter()
		Return
	Endif
	
	SetDefault(aReturn,cStrWrk)
	
	If (nLastKey == 27)
		dbSelectArea(cStrWrk)
		dbSetOrder(1)
		DbClearFilter()
		Return
	Endif
EndIf

If nTipRel <> 2
	nOpcRel1 := mv_par01
EndIf
If nTipRel == 4
	nOpcRel2 := mv_par02
EndIf

If lJob
	cAliasTmp := "smlTmp" +PswRet()[1][1]
	If TcCanOpen(cAliasTmp)             
		cQueryCnt := "SELECT MAX(R_E_C_N_O_) MAX_RECNO FROM " + cAliasTmp
		cQueryCnt := ChangeQuery(cQueryCnt)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQueryCnt ), cAliasTmp ,.T.,.T.)			
		nRecnoTmp := (cAliasTmp)->( MAX_RECNO )
		(cAliasTmp)->( DbCloseArea() )
	Else
		AAdd(aStruct, {"MSGERR"   , "C", 200   ,0}) 
		AAdd(aStruct, {"COD"      , "C", 2     ,0})
		AAdd(aStruct, {"CHELP"     , "C", 10    ,0})
		dbCreate( cAliasTmp, aStruct, "TOPCONN" )
	EndIf
EndIf

nPosAcr    := Ascan(aHeader,{|x| AllTrim(x[2]) == "DT6_ACRESC"})  
nPosDsc    := Ascan(aHeader,{|x| AllTrim(x[2]) == "DT6_DECRES"})
nPosCodPas := Ascan(aHeader,{|x| AllTrim(x[2]) == "DVE_CODPAS"})
nPosValAte := Ascan(aHeader,{|x| AllTrim(x[2]) == "DT1_VALATE"})

If !lForm
	/* Cria estrutura do arquivo de trabalho. */                 
	AAdd(aStruct, {"CLIENTE"  , "C", TamSX3("A1_COD")[1]      , 0 })
	AAdd(aStruct, {"LOJA"     , "C", TamSX3("A1_LOJA")[1]     , 0 })
	AAdd(aStruct, {"FILDOC"   , "C", TamSX3("DT6_FILDOC")[1]  , 0 })
	AAdd(aStruct, {"DOC"      , "C", TamSX3("DT6_DOC")[1]	  , 0 })
	AAdd(aStruct, {"SERIE"    , "C", TamSX3("DT6_SERIE")[1]	  , 0 })
	AAdd(aStruct, {"TIPFRE"   , "C", TamSX3("DT6_TIPFRE")[1]  , 0 })
	AAdd(aStruct, {"VALANT1"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	 
	AAdd(aStruct, {"VALANT2"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALANT3"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALANT4"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALANT5"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALANT6"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALANT7"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU1"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	 
	AAdd(aStruct, {"VALATU2"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU3"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU4"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU5"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU6"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	
	AAdd(aStruct, {"VALATU7"  , "N", TamSX3("DT6_VALTOT")[1]  , 2 })	   
	AAdd(aStruct, {"PESO"     , "N", TamSX3("DT6_PESO")[1]    , 2 })	
	AAdd(aStruct, {"PESOM3"   , "N", TamSX3("DT6_PESOM3")[1]  , 2 })	
	AAdd(aStruct, {"PESCOB"   , "N", TamSX3("DT6_PESCOB")[1]  , 2 })	
	AAdd(aStruct, {"VALMER"   , "N", TamSX3("DT6_VALMER")[1]  , 2 })	 
	AAdd(aStruct, {"CDRCAL"   , "C", TamSX3("DT6_CDRCAL")[1]  , 0 })	
	AAdd(aStruct, {"FILNEG"   , "C", TamSX3("DT6_FILORI")[1]  , 0 })	
	AAdd(aStruct, {"FILDES"   , "C", TamSX3("DT6_FILDES")[1]  , 0 })	
	AAdd(aStruct, {"QTDVOL"   , "N", TamSX3("DT6_QTDVOL")[1]  , 0 }) 
	AAdd(aStruct, {"VALATE"   , "N", TamSX3("DT1_VALATE")[1]  , 0 })
	AAdd(aStruct, {"TIPTRA"   , "C", TamSX3("DT6_TIPTRA")[1]  , 0 })
	AAdd(aStruct, {"PESOM3ATU", "N", TamSX3("DT6_PESOM3")[1]  , 2 })	   
	
	dbCreate( cAliasTRB, aStruct, "TOPCONN" )
EndIf
JobStatus(.F.,"inicio do processamento [" + TIME() + "] ")
Aadd(aParam,cEmpAnt) //1
Aadd(aParam,cFilAnt) //2
Aadd(aParam,cNomeTmp)//3
Aadd(aParam,aCols)   //4
Aadd(aParam,cQuery)  //5
Aadd(aParam,lForm)  //6
Aadd(aParam,cAliasTmp)//7
Aadd(aParam,nRecalc) //8
Aadd(aParam,cCodSer) //9
Aadd(aParam,cCliBase) //10
Aadd(aParam,cLojBase) //11
Aadd(aParam,lCalcAju) //12
Aadd(aParam,cCliGen) //13
Aadd(aParam,cCliTxt)// 14
Aadd(aParam,cLojTxt)//15
Aadd(aParam,aClone(aComp))//16
Aadd(aParam,lComImp)//17
Aadd(aParam,cCodTab)//18
Aadd(aParam,cCodTip)//19
Aadd(aParam,cCodPro)//20
Aadd(aParam,cAliasTRB)//21
Aadd(aParam,cTabPad)//22
Aadd(aParam,cTipPad)//23
Aadd(aParam,cProPad)//24
Aadd(aParam,cSerPad)//25
Aadd(aParam,nPosAcr)//26
Aadd(aParam,nPosDsc)//27
Aadd(aParam,nPosCodPas)//28
Aadd(aParam,nPosValAte)//29
Aadd(aParam,nAgrupa)//30
Aadd(aParam,nDivJob)//31
Aadd(aParam,lJob )//32 
Aadd(aParam,nRecnoTmp)//33
Aadd(aParam,aClone(aJobs))//34
Aadd(aParam,nDensid)//35
Aadd(aParam,cCodNeg)//36
Aadd(aParam,cCodNegPad)//37

If lJob
	nJobs     := Len(aJobs)
	If lForm//caso o relatorio esteja aproveitando processamento e necessario ter certeza 
		nHandMain := TmsLock(cAliasTRB + "main")
	EndIf
	For nX := 1 to nJobs
		// Sobe os jobs na maquina local - mesmo ambiente 
		// passar parametros do relatorio iniciais - que nao sao alterados durante 
		// o processamento 
											
		Startjob("TMA960Job",GetEnvServer(),.F.,aParam,nX,aJobs[nX,2] )
		aJobs[nX,3] := .T.
 	Next nX
	nJobsNoar := nJobs

	If lForm
		//espera jobs fazerem a query pra liberar todos para processar
		While nJobsNoar > 0 .And. nRetry <= 600
			Sleep(1000)
			For nX := 1 to nJobs
				If !TmsJobLock(cAliasTrb+"main"+AllTrim( Str(nX) ) ) .And. aJobs[nX,3]
					aJobs[nX,3] := .F.
					nJobsNoar--
				EndIf
			Next nX
			nRetry++
		EndDo
	EndIf
	If nRetry > 600
		//se o numero de tentativas excedeu alguma thread nao liberou a trava nao posso continuar
		lContinua := .F.
	Else
		// se deu tudo certo, libera todas threads para processar.
		TmsUnLock(nHandMain)
	EndIf
	For nX := 1 To nJobs
		aJobs[nX,3] := .T.
	Next nX
			
	If lContinua
		nJobsNoar := nJobs
		// espera jobs terminarem ou cairem
		While nJobsNoar <> 0
			Sleep(1000)
			For nX := 1 to nJobs
				If !TmsJobLock(cAliasTrb+ AllTrim( Str(nX) ) ) .And. aJobs[nX,3]
					aJobs[nX,3] := .F.
					nJobsNoar--
				EndIf
			Next nX
		EndDo
		cQuery := "SELECT COUNT(*) JAPROC FROM " + cAliasTRB
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasCnt,.T.,.T.)			
		If (cAliasCnt)->( !Eof())
			nJaProc := (cAliasCnt)->JAPROC
		EndIf
		(cAliasCnt)->( dbCloseArea() )
		If nJaProc <> nQtdTot
			Help(' ',1,'TMSA96011' )  //-- "Relatorio apresentou problema no processamento, favor informar a equipe Microsiga
			lErro := .T.
		EndIf
	Else
		Help(' ',1,'TMSA96011' )  //-- "Relatorio apresentou problema no processamento, favor informar a equipe Microsiga
		lErro := .T.
	EndIf
Else
	Tma960Job( aParam,0,0 )
EndIf

JobStatus(.F.,"fim do processamento [" + TIME() + "] ")

Pergunte(cPergWk,.F.)

If !lErro             
	If nTipRel == 1 //-- Composicao por Faixa           
		TMSR512(aReturn,cRelWrk,nOpcRel1 ,cAliasTRB,cCliTxt ,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
	ElseIf nTipRel == 2 //-- Resumo Cliente
		TMSR511(aReturn,cRelWrk,cAliasTRB,cCliTxt  ,cLojTxt ,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
	ElseIf nTipRel == 3 //-- Fil.Negociacao/Cliente
		TMSR510(aReturn,cRelWrk,nOpcRel1 ,cAliasTRB,cCliTxt ,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
	ElseIf nTipRel == 4 //-- Fil.Negociacao/UF Calculo
		TMSR513(aReturn,cRelWrk,nOpcRel1 ,nOpcRel2,cAliasTRB,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
	EndIf
EndIf

Pergunte(cPerg,.F.)

If !lErro .And. mv_par23 == 2 //-- Nao Mantem Calculo Efetuado
	Sleep(1000)
	//-- Apaga arquivo de Trabalho
	TCDelFile( cAliasTRB )
EndIf

If ! Empty( aVisErr )
	TmsMsgErr( aVisErr )
EndIf	

	             	
Return .T.
                      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA960LOk³ Autor ³Patricia A. Salomao    ³ Data ³   /09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a linha digitada na GetDados    			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA960LOk()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA960LOk()
             
If GdFieldGet('DT6_ACRESC',n) > 0 .And. GdFieldGet('DT6_DECRES',n) > 0 
	Help(' ',1,'TMSA96008' )  //-- "Nao e permitido informar Acrescimo e Desconto para o mesmo componente"
	Return .F.
EndIf

Return .T.

           
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA960Vld ³ Autor ³Patricia A. Salomao    ³ Data ³   /09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao do SX1                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMA960Vld()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMA960Vld()
Local lRet     := .T.
Local aContrat := {}                                                                                 
      
//-- Verifica se o servico informado, existe no Contrato do Cliente informado no campo 'Base Cliente'
If !Empty(mv_par08) .And. !Empty(mv_par13) .And. !Empty(mv_par14) .And. !Empty(mv_par20) 
	aContrat := TMSContrat(mv_par13,mv_par14,,mv_par20,.F.,AllTrim(Str(mv_par08)),,,,,,,,,,,,,,,,mv_par25)
	If Len(aContrat) == 0 
		Help(' ',1,'TMSA96009' )  //-- "Servico nao encontrado no Contrato do Cliente Base ..."
		lRet := .F.
	EndIf   		
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA960Job ³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do job para processamento paralelo                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Tma960Job(aParam,nJobID,nSplitJob)
Local aParms     := {}
Local nRetry     := 0
Local cCliDe     := ''
Local cLojDe     := ''
Local cCliAte    := ''
Local cLojAte    := ''
Local cDocTMS    := ''
Local cFiltro    := ''
Local cPerg	 	  := "TMA960"	
Local cAliasQry  := "T" + GetNextAlias()
Local cCodCliDT6 := ''
Local cLojCliDT6 := ''
Local bWhile     := {||}
Local cPesCob    := ''
Local nCheck     := 0
Local nCount     := 1
Local lExit      := .F.
Local nJobHan    := 0
Local nPosIni    := 1
Local cMVComp    := ''
Local nX         := 0
Local cEmp       := aParam[1]
Local cFil       := aParam[2]
Local cNomeTMP   := aParam[3]
Local cQuery     := aParam[5]
Local lForm      := aParam[6]
Local cAliasTmp  := aParam[7]
Local nRecalc    := aParam[8]
Local cCodSer    := aParam[9]
Local cCliBase   := aParam[10]
Local cLojBase   := aParam[11]
Local lCalcAju   := aParam[12]
Local cCliGen    := aParam[13]
Local cCliTxt    := aParam[14]
Local cLojTxt    := aParam[15]
Local aComp      := aParam[16]
Local lComImp    := aParam[17]
Local cCodTab    := aParam[18]
Local cCodTip    := aParam[19]
Local cCodPro    := aParam[20]
Local cAliasTRB  := aParam[21]
Local cTabPad    := aParam[22]
Local cTipPad    := aParam[23]
Local cProPad    := aParam[24]
Local cSerPad    := aParam[25]
Local nPosAcr    := aParam[26]
Local nPosDsc    := aParam[27]
Local nPosCodPas := aParam[28]
Local nPosValAte := aParam[29]
Local nAgrupa    := aParam[30]
Local nDivJob    := aParam[31]
Local lJob       := aParam[32]
Local nRecnoTmp  := aParam[33]
Local aJobs      := aClone(aParam[34])
Local cLock      := cAliasTrb+AllTrim( Str(nJobID) )
Local lContinua  := .T.
Local nFile      := 0
Local nDensid    := aParam[35]
Local cCodNeg    := aParam[36]
Local cCodNegPad := aParam[37]

Private aCols    := aParam[4]


//Cria lock para dar condicoes a thread principal verificar se acabou o relato
If ( nJobHan := TmsLock( cLock ) ) == -1
	JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+"Existe outro job, Finalizando  " )
	Return .F.
EndIf

If lJob .And. lForm
	nFile := TmsLock(cAliasTRB + "main" + AllTrim(Str(nJobID)) )
EndIf
JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] Job ["+strzero(nJobID,2)+"] Iniciando")

If lJob
	// Seta job para nao consumir licensas
	RpcSetType(3)
	// preparar ambiente ERP ( conecta com TOP, abre SXS )
	RpcSetEnv(cEmp,cFil)
	// Seta que RecLock, em caso de falha, nao vai fazer retry automatico
	SetLoopLock(.f.)
EndIf

JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" Ambiente montado " )

//verifica se thread principal ainda esta no ar
If !TmsJobLock(cAliasTrb)
	If lJob
		RpcClearEnv()
	EndIf
	JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+"thread principal fora, Finalizando  " )
	Return .F.
EndIf

JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" Pronta  " )

cPesCob  := SuperGetMV("MV_PESCOB",NIL,"")

Pergunte(cPerg,.F.)
dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)	
AEval(DT6->(DbStruct()), {|x| Iif(x[2] <> 'C', TcSetField(cAliasQry,x[1],x[2],x[3],x[4]),Nil)})
If lJob .And. lForm
	TmsUnLock(nFile)//avisa para a thread principal que a thread de processamento acabou a query
	While TmsJobLock(cAliasTRB + "main") .And. nRetry <= 600 .And. lContinua //aguarda a thread principal liberar todas as threads de processamento comecarem a guardar na tabela temporaria
		Sleep(1000)
		nRetry++
		JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" Em Espera Job [" + AllTrim(Str(nJobID))+"]  [" + TIME() + "] Retry [" + AllTrim(Str(nRetry)) + "] " )
		lContinua := !Check(cAliasTRB,lJob)//verifica se a thread principal continua no ar
	EndDo
	If nRetry > 600
		lContinua := .F.
		JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" TimeOut na espera de todas as threads  [" + TIME() + "] " )
	EndIf	
Else
	lContinua := .T.
EndIf
If lContinua
	If (cAliasQry)->(!Eof())
		If (cAliasQry)->TIPTRA = '1' //-- Rodoviario
		   cMVComp := GetNewPar("MV_COMPROD","")  //-- Parametro que contem os 6 Componentes do 'Rodoviario' que serao impressos no simulado
		ElseIf (cAliasQry)->TIPTRA = '2' //-- Aereo                    
		   cMVComp  := GetNewPar("MV_COMPAER","") //-- Parametro que contem os 6 Componentes do 'Aereo' que serao impressos no simulado			
		ElseIf (cAliasQry)->TIPTRA = '3' //-- Fluvial
		   cMVComp  := GetNewPar("MV_COMPFLU","") //-- Parametro que contem os 6 Componentes do 'Fluvial' que serao impressos no simulado			
		EndIf			                                   
		nTam := At(";",cMVComp)                
		For nX := 1 To 6
		   aComp[nX] :=  Substr(cMVComp,nPosIni,Len(DT3->DT3_CODPAS)) 	
			nPosIni+=Len(DT3->DT3_CODPAS)+1   
		Next
		If lJob .And. nJobId > 1
			(cAliasQry)->( dbSkip( nSplitJob  ) )   
		EndIf
	EndIf
	While !(cAliasQry)->(Eof()) .And. nCount <= nDivJob .And. !lExit
		//-- Recalcula por :
		If nRecalc == 1  //-- Cliente Remetente 
		   cCodCliDT6 := (cAliasQry)->CLIREM
		   cLojCliDT6 := (cAliasQry)->LOJREM
			If nJobID <> Len(aJobs)
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIREM  == cCodCliDT6 .And. (cAliasQry)->LOJREM  == cLojCliDT6 .And. nCount <= nDivJob}
			Else
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIREM  == cCodCliDT6 .And. (cAliasQry)->LOJREM  == cLojCliDT6}
			EndIf
		ElseIf nRecalc == 2 //-- Cliente Destinatario
		   cCodCliDT6 := (cAliasQry)->CLIDES
		   cLojCliDT6 := (cAliasQry)->LOJDES
			If nJobID <> Len(aJobs)
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDES  == cCodCliDT6 .And. (cAliasQry)->LOJDES  == cLojCliDT6 .And. nCount <= nDivJob}
			Else
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDES  == cCodCliDT6 .And. (cAliasQry)->LOJDES  == cLojCliDT6}
			EndIf
		ElseIf nRecalc == 3 //-- Cliente Devedor
		   cCodCliDT6 := (cAliasQry)->CLIDEV    
		   cLojCliDT6 := (cAliasQry)->LOJDEV    		
			If nJobID <> Len(aJobs)
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDEV  == cCodCliDT6 .And. (cAliasQry)->LOJDEV  == cLojCliDT6 .And. nCount <= nDivJob}
			Else
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDEV  == cCodCliDT6 .And. (cAliasQry)->LOJDEV  == cLojCliDT6}
			EndIf
		ElseIf nRecalc == 4 //-- Cliente Despachante
		   cCodCliDT6 := (cAliasQry)->CLIDPC    
		  	cLojCliDT6 := (cAliasQry)->LOJDPC    		
			If nJobID <> Len(aJobs)
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDPC  == cCodCliDT6 .And. (cAliasQry)->LOJDPC  == cLojCliDT6 .And. nCount <= nDivJob}
			Else
			   bWhile     := { || !(cAliasQry)->(Eof()) .And. (cAliasQry)->CLIDPC  == cCodCliDT6 .And. (cAliasQry)->LOJDPC  == cLojCliDT6}
			EndIf
		EndIf   
		    			                                                                                                      
		While Eval(bWhile) .And. !lExit
	   	
			//se ao for job mas estiver com tabela temporaria criada passa tudo pro array
			If (cAliasQry)->( TMS960proc(  FILDOC, DOC, SERIE, TIPFRE, PESO, PESOM3,PESCOB, VALMER, CLICAL, ;
												LOJCAL, CLIREM, LOJREM, CLIDES, LOJDES, CLIDEV, LOJDEV, CLIDPC, LOJDPC,;
												CDRORI, CDRDES, FILDES, QTDVOL, DOCTMS, TIPTRA, DATEMI, CDRCAL, FILNEG,;
												SERTMS, NCONTR, TABFRE, TIPTAB, SERVIC,CNPJPAI, CODPAI, LOJPAI ;
												,nRecalc,cCodSer,cCliBase,cLojBase,lCalcAju,cCliGen,cCliTxt,cLojTxt,;
												aComp,lComImp,cCodTab,cCodTip,cCodPro,cAliasTRB,cTabPad,cTipPad,cProPad,;
												cSerPad,nPosAcr,nPosDsc,nPosCodPas,nPosValAte,nAgrupa, RECNODT6 ,cPesCob,;
												 .T. ,cAliasTmp,nRecnoTmp++,cCodCliDT6,cLojCliDT6,nDensid,cCodNeg,cCodNegPad ) )
				lExit := .T.
			EndIf
			(cAliasQry)->( dbSkip() )
			nCount++
			lExit := Check(cAliasTRB,lJob)//verifica se caiu a thread principal ou se a thread foi derrubada pelo monitor	

		EndDo
	EndDo        
EndIf
If lJob
	RpcClearEnv()
EndIf
//libera lockbyname para a thread principal verificar se acabou o relatório
TmsUnLock(nJobHan)

JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" Finalizando  [" + TIME() + "] " )

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA960Proc³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processamento do calculo e gravacao da tabela temporaria    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMS960Proc(cFilDoc, cDoc, cSerie, cTipfre, nPeso, nPesoM3,nPescob, nValmer, cClical, ;
									cLojcal, cClirem, cLojrem, cClides, cLojdes, cClidev, cLojdev, cClidpc, cLojdpc,;
									cCdrori, cCdrdes, cFildes, nQtdvol, cDoctms, cTiptra, cDatemi, cCdrcal,cFilNeg,;
									cSertms, cNcontr, cTabfre, cTiptab, cServic,cCnpjpai, cCodpai, cLojpai,;
									nRecalc,cCodSer,cCliBase,cLojBase,lCalcAju,cCliGen,cCliTxt,cLojTxt,;
									aComp,lComImp,cCodTab,cCodTip,cCodPro,cAliasTRB,cTabPad,cTipPad,cProPad,;
									cSerPad,nPosAcr,nPosDsc,nPosCodPas,nPosValAte,nAgrupa,nRecnoCnt,cPesCob,;
									lJob,cAliasTmp,nRecnoTmp,cCodCliDT6,cLojCliDT6,nDensid,cCodNeg,cCodNegPad)

Local aContrtCli := {}
Local cServico   := ''
Local cNContrt   := ''		
Local cCodCli    := ''
Local cLojCli    := ''
Local	nValAnt1   := nValAnt2 := nValAnt3 := nValAnt4 := nValAnt5 := nValAnt6 := nValAnt7 := 0
Local nValAtu1   := nValAtu2 := nValAtu3 := nValAtu4 := nValAtu5 := nValAtu6 := nValAtu7 := 0
Local nValFre    := 0       
Local nSeek      := 0
Local aContrat   := {}
Local cAliasDT8  := ''
Local cQuery     := ''
Local cTabela    := ''
Local cTipo      := ''
Local cProduto   := ''
Local aFaixaTab  := {}
Local nCont1     := 0
Local nCont2     := 0
Local cTabWrk    := ''
Local cTipWrk    := ''
Local cProWrk    := ''
Local cSerWrk    := ''
Local aTabelas   := {}
Local cFilOld    := cFilAnt
Local aFrete     := {}
Local cIncIss    := ''
Local cTipoCli   := ''
Local nX         := 0
Local nValComp   := 0   
Local nPosCod    := 0 
Local nValAte    := 0
Local nErro      := 0
Local aMsgErr    := {}
Local lErro      := .F.
Local lDensid    := .F.
Local nPesoM3ATU := 0
Local cNegWrk    := ''

Default cCodNeg     := ''
Default cCodNegPad  := ''

//-- Se nao foi informado Servico, utilizar o servico do documento Original	
If Empty(cCodSer)
	cServico := cServic
Else
	cServico := cCodSer
EndIf        
     		
cNContrt := ''		
If !Empty(cCliBase) .And. !Empty(cLojBase)
	cCodCli := cCliBase
	cLojCli := cLojBase
Else  
    If Empty(cCliTxt) .And. lCalcAju
		cCodCli := cCodCliDT6             
		cLojCli := cLojCliDT6	
	Else
		cCodCli := Left(Alltrim(cCliGen),Len(DTC->DTC_CLIREM))
		cLojCli := Right(Alltrim(cCliGen),Len(DTC->DTC_LOJREM))
	EndIf
EndIf				

nSeek := Ascan(aContrtCli,{|x| x[1]+x[2]+x[3] == cCodCli+cLojCli+cServico})    
If nSeek == 0       
	aContrat := TMSContrat(cCodCli,cLojCli,,cServico,.F., cTipFre,,,,,,,,,,,,,,,,cCodNeg)
	If Len(aContrat) > 0 
		AAdd(aContrtCli, {cCodCli,cLojCli,cServico,aContrat[1][1]})
		cNContrt := aContrat[1][1]				
	EndIf	                           
Else
	cNContrt := aContrtCli[nSeek][4]	
EndIf	
		   	
nValAnt1   := nValAnt2 := nValAnt3 := nValAnt4 := nValAnt5 := nValAnt6 := nValAnt7 := 0
nValAtu1   := nValAtu2 := nValAtu3 := nValAtu4 := nValAtu5 := nValAtu6 := nValAtu7 := 0
nValFre    := 0       
   
If Empty(cCliTxt) .And. Empty(cLojTxt)
   //-- Faz Query no DT8 para obter o valor Anterior de cada componente
   cAliasDT8 := GetNextAlias()
   cQuery := "SELECT  DT8_CODPAS,DT8_VALPAS,DT8_VALTOT"
   cQuery += " FROM " + RetSqlName("DT8") + " DT8 " 
   cQuery += " WHERE "
	cQuery += " DT8_FILIAL = '"+xFilial("DT8")+"'"
	cQuery += " AND DT8_FILDOC = '"+cFilDoc+"'"
	cQuery += " AND DT8_DOC    = '"+cDoc+"'"
	cQuery += " AND DT8_SERIE  = '"+cSerie+"'"
	cQuery += " AND DT8.D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)	                           
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT8,.T.,.T.)	
	TCSetField(cAliasDT8,"DT8_VALPAS","N",TamSx3("DT8_VALPAS")[1],TamSx3("DT8_VALPAS")[2])
	TCSetField(cAliasDT8,"DT8_VALTOT","N",TamSx3("DT8_VALTOT")[1],TamSx3("DT8_VALTOT")[2])	
	While (cAliasDT8)->(!Eof())
	   If (cAliasDT8)->DT8_CODPAS <> 'TF'
	      If (cAliasDT8)->DT8_CODPAS == aComp[1]
				nValAnt1	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)
	      ElseIf (cAliasDT8)->DT8_CODPAS == aComp[2]
				nValAnt2	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      ElseIf (cAliasDT8)->DT8_CODPAS == aComp[3]
				nValAnt3	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      ElseIf (cAliasDT8)->DT8_CODPAS == aComp[4]
				nValAnt4	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      ElseIf (cAliasDT8)->DT8_CODPAS == aComp[5]	
				nValAnt5	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      ElseIf (cAliasDT8)->DT8_CODPAS == aComp[6]
				nValAnt6	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      Else 
				nValAnt7	+= IIf(lComImp == 2, (cAliasDT8)->DT8_VALPAS,(cAliasDT8)->DT8_VALTOT)   	      
	      EndIf 
	   EndIf 
		(cAliasDT8)->(dbSkip())
	EndDo
	(cAliasDT8)->(dbCloseArea())
EndIf
	                                                                    
//-- Se nao foi informada tabela de Frete/Tipo, utilizar os dados do documento Original
If Empty(cCodTab) .Or. Empty(cCodTip) 
	cTabela := cTabFre
	cTipo   := cTipTab
Else
	cTabela := cCodTab
	cTipo   := cCodTip
EndIf                                      
				
//-- Se o Cliente Nao foi informado (Base Cliente),considerar o cliente de Calculo do Documento
If !Empty(cCliBase) .And. !Empty(cLojBase)                    
   cCodCli := cCliBase
   cLojCli := cLojBase
Else 
    If Empty(cCliTxt) .And. lCalcAju
	   cCodCli := cCliCal
	   cLojCli := cLojCal
	Else
		cCodCli := Left(Alltrim(cCliGen),Len(DTC->DTC_CLIREM))
		cLojCli := Right(Alltrim(cCliGen),Len(DTC->DTC_LOJREM))
	EndIf
EndIf                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             
//-- Se o Produto nao foi informado, considerar os produtos da Nota Fiscal
If !Empty(cCodPro)
	cProduto := cCodPro
Else                                   
	//-- Considera o Produto da Nota Fiscal
   DTC->(dbSetOrder(3))
   DTC->(MsSeek(xFilial('DTC')+cFilDoc+cDoc+cSerie))
	cProduto := DTC->DTC_CODPRO	
EndIf	                         

//-- Se Calcula a Densidade
If nDensid == 1
	If nPeso == nPesoM3
		lDensid := .F.
		DUO->(DbSetOrder( 1 ))
		If	DUO->(DbSeek(xFilial('DUO') + cCodCli + cLojCli))
			If DUO->DUO_FTCUBA  > 0                                   
				//-- Faz Query no DT8 para componete de combranca do peso
				cAliasDT8 := GetNextAlias()
				cQuery := "SELECT DT8_CODPAS"
				cQuery += " FROM " + RetSqlName("DT8") + " DT8 "
				cQuery += " WHERE "
				cQuery += " DT8_FILIAL = '"+xFilial("DT8")+"'"
				cQuery += " AND DT8_FILDOC = '"+cFilDoc+"'"
				cQuery += " AND DT8_DOC    = '"+cDoc+"'"
				cQuery += " AND DT8_SERIE  = '"+cSerie+"'"
				cQuery += " AND DT8_CODPAS = '"+cPesCob+"'"
				cQuery += " AND DT8.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDT8,.T.,.T.)
				If (cAliasDT8)->(Eof())				
					nPesoM3 := 	(nPesoM3ATU := (nPeso * DUO->DUO_FTCUBA ))
					lDensid := .T.
				EndIf                   
				(cAliasDT8)->(dbCloseArea())
			EndIf
		EndIf
	EndIf
EndIf

aFaixaTab := {}	//-- Retorna a Faixa da Tabela de Cada Componente
	
aMsgErr := {}
              		
//-- Chama a TMSCalFret() para obter o Novo Valor de Cada Componente
If Empty(cCliTxt) .And. Empty(cLojTxt)
	nCont2 := 2 //-- Tabela Simulado
Else
	nCont2 := 1 //-- Tabela Padrao
EndIf

For nCont1 := nCont2 To 2
	If nCont1 == 1 //-- Tabela Padrao
		cTabWrk := cTabPad
		cTipWrk := cTipPad
		cProWrk := cProPad
		cSerWrk := cSerPad
		cNegWrk := cCodNegPad
	Else //-- Tabela Simulado
		cTabWrk := cTabela
		cTipWrk := cTipo
		cProWrk := cProduto
		cSerWrk := cServico
		cNegWrk := cCodNeg
	EndIf
	aFrete := TmsCalFret(cTabWrk      	 		   	,; // Tabela de Frete
				 	  		   cTipWrk             			,; // Tipo da Tabela
												  	    			,; // Seq. Tabela
								cCdrOri							,; // Regiao Origem
								cCdrCal							,; // Regiao Calculo
			  					cCodCli                    ,; // Cod. Cliente
								cLojCli             			,; // Loja Cliente
								cProWrk							,; // Produto      															                
								cSerWrk                    ,; // Servico       															                																                
								cSerTms							,; // Serv. de Transp.
								cTipTra							,; // Tipo Transp.
								cNContrt                   ,; // No. Contrato
								@aMsgErr			            ,; // Array Mensagens de Erro
													  			   ,; // NF's por Conhecimento
								nValMer							,; // Valor da Mercadoria																				    
 							   nPeso								,; // Peso Real do Docto. 
								nPesoM3							,; // Peso Cubado do Docto. 
								nPesCob							,; // Peso Cobrado
								nQtdVol							,; // Qtde. de Volumes do Docto.     ''
								0                				,; // Desconto        
								0                          ,; // Seguro
								0                          ,; // Metro Cubico
								0                          ,; // Qtde. de Doctos
								0                          ,; // No. de Diarias ( Semana )
								0                          ,; // Km percorridos															
								0                          ,; // Pernoites
								.T.								,; // Estabelece o valor minimo do componente
								IIf(lCalcAju,.F.,.T.)		,; // Cliente generico ? Sim - Nao pesquisa Ajuste / Nao - Pesquisa Ajuste/Tabela de Frete 
								.F.                        ,; // Ajuste automatico, envia msg se nao encontrar
  								0                          ,; // Qtde.de Entregas 
								0                          ,; // Quantidade de Unitizadores
								0					            ,; // Valor do Frete do Despachante
								0 									,;	// CTRC sem Impostos
								0 									,; // CTRC com Impostos
								{} 				            ,; // Valor Informado
								{}            					,; // Tipo de Veiculo
								''                 			,; // Documento de Transporte
								0                          ,; // No. de Diarias ( Fim de Semana )
								0                          ,; // Peso Viagem
								0                          ,; // Cubado Viagem
								0                          ,; // M3 Viagem
								0                          ,; // Val Merc Viagem
								0                          ,; // Qtde Vol Viagem
								0									,; // Dias Armazenagem
								aFaixaTab                  ,; //  Faixas Tabela
								""						,; // Lote Nota Fiscal
								,,,,,,,,,,,,,,,,,Iif(lTMSItCt,cNegWrk,""),;  //Codigo da Negociacao
								{},;  							//Taxa de Devedor
								{})  							//Frete Coleta

	//-- Calcula impostos		
	If lComImp == 1
		cIncIss  := Iif(Posicione('SA1',1,xFilial('SA1')+cCliDev+cLojDev,'A1_INCISS') == "S","S","N")
		cTipoCli := SA1->A1_TIPO				
		cFilAnt  := cFilDoc
		TmsA040Imp( aFrete, cCliDev, cLojDev, cDocTMS, cTipFre, cCdrDes, .T.,,,cTipoCli,,;
						 cCdrOri,, cIncISS, cCliRem,  cLojRem,cCliDes, cLojDes,.F.)  
      cFilAnt := cFilOld						 
	EndIf
	If nCont1 == 2 //-- Tabela Simulado
	    //-- Verifica se foi dado acrescimo / desconto em algum componente
		If (Ascan(aCols, {|x| x[nPosAcr] <> 0 .Or. x[nPosDsc] <> 0}) > 0 )                                                             
			For nX := 1 To Len(aFrete)   
				If aFrete[nX,3] <> 'TF'                       		
					nValComp := aFrete[nX,2]                   						
					nSeek    := Ascan(aCols, {|x| x[nPosCodPas] == aFrete[nX,3]})               
	 			   nPosCod  := Ascan(aFaixaTab, {|x| x[1] == aFrete[nX,3]})               
					If nSeek > 0  .And. nPosCod > 0 .And. aCols[nSeek][nPosValAte] <> 0 .And. aFaixaTab[nPosCod][3] <= aCols[nSeek][nPosValAte]
					   //-- Aplicar o Acrescimo no Componente
					   If aCols[nSeek][nPosAcr] > 0
							nValComp := TmsA200Acr(aFrete[nX,2],aCols[nSeek][nPosAcr])		
						EndIf
					
					   //-- Aplicar o Desconto no Componente
					   If aCols[nSeek][nPosDsc] > 0 
							nValComp := TmsA040Pct(.T.,aFrete[nX,2], aCols[nSeek][nPosDsc])
						EndIf				
					EndIf	     
					aFrete[nX,2] := nValComp	       
					nValFre += nValComp						
				Else       
					aFrete[nX,2] := nValFre			
					aFrete[nX,6] := aFrete[nX,2]
				EndIf	
			Next
		EndIf
		nValAte := 0
		nSeek   := Ascan(aFaixaTab, {|x| x[1] == cPesCob})
		If nSeek > 0                                                                                      
			nValAte := aFaixaTab[nSeek][2]
		EndIf	
	EndiF
	For nX := 1 To Len(aFrete)   	
		If aFrete[nX][3] <> 'TF'
		   If aFrete[nX][3] == aComp[1]
				If nCont1 == 1
					nValAnt1	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu1	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   ElseIf aFrete[nX][3] == aComp[2]
				If nCont1 == 1
					nValAnt2	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu2	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   ElseIf aFrete[nX][3] == aComp[3]
				If nCont1 == 1
					nValAnt3	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu3	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   ElseIf aFrete[nX][3] == aComp[4]
				If nCont1 == 1
					nValAnt4	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu4	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   ElseIf aFrete[nX][3] == aComp[5]
				If nCont1 == 1
					nValAnt5	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu5	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   ElseIf aFrete[nX][3] == aComp[6]
				If nCont1 == 1
					nValAnt6	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu6	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   Else 
				If nCont1 == 1
					nValAnt7	+= aFrete[nX][2]+aFrete[nX][5]
				Else
					nValAtu7	+= aFrete[nX][2]+aFrete[nX][5]
				EndIf
		   EndIf 					   
		EndIf   
	Next nX
Next nCont1

If nAgrupa == 0
	cCodCli := cCliBase
	cLojCli := cLojBase
Else       	       
	//-- Agrupa por : 1-Cliente / 2-Grupo / 3-Ambos / 4-Nenhum	
	If ( nAgrupa == 2 .Or. nAgrupa == 3 ) .And. !Empty(cCnpjpai) //-- Agrupar Por Grupo (DE4) ou Ambos
		cLojCli := StrZero(0, Len(cLojRem))		
   	cCodCli := cCodPai
   	If nAgrupa == 2
	   	cLojCli := cLojpai	
	   EndIf	
   Else
		cLojCli := StrZero(0, Len(cLojRem))
		If nRecalc == 1	 //-- Recalcula por Cliente Remetente  
			cCodCli := cCliRem  			
			If nAgrupa == 4 .Or. nAgrupa == 2 //-- Agrupa por : 4-Nenhum / 2-Grupo 
				cLojCli := cLojRem  		
			EndIf	
	   ElseIf nRecalc == 2 //-- Recalcula por Cliente Destinatario
			cCodCli := cCliDes
			If nAgrupa == 4 .Or. nAgrupa == 2	 //-- Agrupa por : 4-Nenhum / 2-Grupo 
				cLojCli := cLojDes 		
			EndIf	
		ElseIf nRecalc == 3 //-- Recalcula por Cliente Devedor
			cCodCli := cClidev  
			If nAgrupa == 4 .Or. nAgrupa == 2	 //-- Agrupa por : 4-Nenhum / 2-Grupo 	
				cLojCli := cLojdev  		
			EndIf	
		ElseIf nRecalc == 4 //-- Recalcula por Cliente Despachante
			cCodCli := cClidpc  
			If nAgrupa == 4 .Or. nAgrupa == 2	 //-- Agrupa por : 4-Nenhum / 2-Grupo 	
				cLojCli := cLojdpc  		
			EndIf	
		EndIf	               	
	EndIf		                  
EndIf

//-- Se Calculou a Densidade
If nDensid == 1
	If lDensid
		nPesoM3 := nPeso
	EndIf
EndIf

cQuery := "INSERT INTO  " + cAliasTRB + " (  CLIENTE, LOJA, FILDOC, DOC, SERIE, TIPFRE, VALANT1, VALANT2, VALANT3, VALANT4, VALANT5, VALANT6, VALANT7, "
cQuery += " VALATU1, VALATU2, VALATU3, VALATU4, VALATU5, VALATU6, VALATU7, PESO , PESOM3, PESCOB, VALMER, CDRCAL, FILNEG, FILDES, QTDVOL, VALATE, TIPTRA, "
cQuery += " PESOM3ATU, "
cQuery += " R_E_C_N_O_,D_E_L_E_T_ ) "                  
cQuery += "VALUES ( " 	     
cQuery += "'"+cCodCli+"','"+cLojCli+"','"+cFilDoc+"','"+cDoc+"','"+cSerie+"','"+cTipFre+"',"+AllTrim(Str(nValAnt1))+','+AllTrim(Str(nValAnt2))+','
cQuery += AllTrim(Str(nValAnt3))+','+AllTrim(Str(nValAnt4))+','+AllTrim(Str(nValAnt5))+','+AllTrim(Str(nValAnt6))+','+AllTrim(Str(nValAnt7))+","
cQuery += AllTrim(Str(nValAtu1))+','+AllTrim(Str(nValAtu2))+','+AllTrim(Str(nValAtu3))+','+AllTrim(Str(nValAtu4))+','+AllTrim(Str(nValAtu5))+","
cQuery += AllTrim(Str(nValAtu6))+','+AllTrim(Str(nValAtu7))+','+AllTrim(Str(nPeso))+","+AllTrim(Str(nPesoM3))+","+AllTrim(Str(nPesCob))+"," 	 	 	
cQuery += AllTrim(Str(nValmer))+",'"+cCdrcal+"','"+cFilneg+"','"+cFildes+"',"+AllTrim(Str(nQtdvol))+","
cQuery += AllTrim(Str(nValAte))+",'"+cTiptra+"',"
cQuery += AllTrim(Str(nPesoM3ATU))+','
cQuery += AllTrim(Str(nRecnoCnt))+",' ' )"
		                                        				
If (nErro:=TCSqlExec(cQuery)) <> 0
	If !lJob
		Help(' ',1,'TMSA96007')  //-- "Erro ao incluir registro no Arquivo Temporario ... Erro : "
	Else
		TMSLogMsg("ERROR","Problema da inclusao na temporaria" + Chr(10) + cQuery )
	EndIf
	lErro := .T.
EndIf				
//-- Carrega o Array com as mensagens de Erro  		
If !Empty(aMsgErr)
	If !lJob
		AaddMsgErr( aMsgErr, aVisErr )	
	Else
		For nX := 1 To Len(aMsgErr)
			cQuery := "INSERT INTO  " + cAliasTmp + " ( MSGERR , COD , CHELP , R_E_C_N_O_,D_E_L_E_T_ ) "
			cQuery += " VALUES ( '" + aMsgErr[nX,1] + " FilDoc:" + cFilDoc + " Doc:" + cDoc + " Serie:" + cSerie + "','"+aMsgErr[nX,2]+"','" 
			cQuery += aMsgErr[nX,3] + "'," + AllTrim(Str(nRecnoTmp)) + ", ' ') "
			If (nErro:=TCSqlExec(cQuery)) <> 0
				If !lJob
					Help(' ',1,'TMSA96007')  //-- "Erro ao incluir registro no Arquivo Temporario ... Erro : "
				Else
					TMSLogMsg("ERROR","Problema da inclusao na tabela de log de erro de calculo " + Chr(10) + cQuery )
         	EndIf
				lErro := .T.
			EndIf				
		Next nX
	EndIf
EndIf
Return lErro


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsLock   ³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria arquivo para travar processos e garantir que sao unicos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsLock(cId)
Local nHJob := fcreate(cId+'.lck')
Return nHJob


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsJobLock³ Autor ³Wellington A Santos   ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se a trava esta no ar                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsJobLock(cId)
Local nHJob := fcreate(cId+'.lck')
If nHJob <> -1
	FClose(nHJob)
Endif
Return (nHJob == -1)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsUnLock ³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Encerra a trava                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsUnLock(cId)
FClose(cId)
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³JobStatus ³ Autor ³Julio Wittwer          ³ Data ³ 22/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza Status do Job p/ Monitor do Protheus               ³±±
±±³          ³E informa msg no console do Protheus                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function JobStatus(lJob,cMsg)
If REPORT_CONOUT
	TMSLogMsg(,cMsg)
Endif
If lJob
	PtInternal(1,cMsg)
Endif
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Check     ³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³verifica se caiu a thread principal ou se a thread foi      ³±±
±±³          ³ derrubada pelo monitor	                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Check(cAliasTRB,lJob)
Local lErro   := .F.

nCheck++
If nCheck > 10
	//verifica se thread principal ainda esta no ar
	If !TmsJobLock(cAliasTrb)
		JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] THREAD PRINCIPAL TERMINOU [" + TIME() + "] " )	
		lErro := .T.
	EndIf
	nCheck := 0
EndIf
If KillApp()
	JobStatus(lJob,"Thread ["+AllTrim( str(ThreadID()))+"] "+" Finalizando pelo Administrador [" + TIME() + "] " )			
	lErro := .T.
EndIf
Return lErro

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tm960Apaga³ Autor ³Wellington A Santos    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Apaga arquivos criados para fazer trava ao final do reltorio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tm960Apaga(cPrefix)
Local nX   := 0
Local cExt := ".lck"
FErase(cPrefix + PswRet()[1][1]+ cExt)
For nX := 1 To Len(aJobs)
	FErase(cPrefix + PswRet()[1][1] + AllTrim(Str(nX)) + cExt )
	FErase(cPrefix + PswRet()[1][1] + "main" + AllTrim(Str(nX)) + cExt)
Next nX
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA960Vld³ Autor ³guilherme.eduardo      ³ Data ³ 06/07/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao utilizada para validar os campos: Cliente e Loja     ³±±
±±³          ³e para validar a linha do grid para que as informacoes      ³±±
±±³          ³sejam validas                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA960                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA960Vld(cCampo, cCodCli, cLojCli)

Local aAreaAnt := GetArea()
Local lRet     := .T.
Local lValidL  := .F. //-- Valida a linha?
Local lLinDel  := aCols[n][4] //-- Status da linha (T - eliminada)

Default cCodCli := GdFieldGet('DTC_CLIREM', n)
Default cLojCli := GdFieldGet('DTC_LOJREM', n)

If !lLinDel
	GDFieldPut("DTC_NOMREM", "", n)
	
	Do Case
		Case cCampo == "M->DTC_CLIREM"
			cCodCli := M->DTC_CLIREM
			cLojCli := GdFieldGet("DTC_LOJREM", n)
	
		Case cCampo == "M->DTC_LOJREM"
			cCodCli := GdFieldGet("DTC_CLIREM", n)
			cLojCli := M->DTC_LOJREM
		Otherwise
			lValidL := .T.
	EndCase
	
	If (!Empty(cCodCli) .And. !Empty(cLojCli)) .Or. lValidL
		SA1->(dbSetOrder(1))
		If SA1->(MsSeek(xFilial("SA1") + cCodCli + cLojCli))
			GDFieldPut("DTC_NOMREM", SA1->A1_NOME, n)
		Else
			Help(" ", 1, "REGNOIS") //-- Nao existe registro relacionado a este codigo
			lRet := .F.
		Endif
	EndIf
EndIf

RestArea(aAreaAnt)

Return lRet