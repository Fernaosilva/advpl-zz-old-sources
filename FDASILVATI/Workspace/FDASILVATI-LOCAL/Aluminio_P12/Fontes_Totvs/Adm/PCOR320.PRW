#INCLUDE "pcor320.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE	CELLTAMDATA	400
#DEFINE	DEF_SEMVAL	"..."


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PCOR320  ³ AUTOR ³ Edson Maricate        ³ DATA ³ 18/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Programa de impressao do demonstrativo de saldos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PCOR320                                                      ³±±
±±³_DESCRI_  ³ Programa de impressao do demonstrativo de saldos             ³±±
±±³_FUNC_    ³ Esta funcao devera ser utilizada com a sua chamada normal a  ³±±
±±³          ³ partir do Menu do sistema.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOR320(aPerg)

Local aArea	  	:= GetArea()
Local lPrint	:=	.T.
Local cCubo		:=	""

Private COD_CUBO	

Default aPerg := {}

If FindFunction("TRepInUse") .And. TRepInUse()
	// Adiciona pergunta padrao de configuracao de cubo
	AddPergCubo()
	If Len(aPerg) == 0
		If Pergunte("PCRCUB",.T.)
			cCubo	:=	mv_par01
			//Acerta a pergunta do cubo e nao permite mudar, pois as colunas sao configuradas em base ao cubo selecionado
			dbSelectArea("SX1")
			dbSetOrder(1)
			If MsSeek(PadR("PCR320",Len(SX1->X1_GRUPO))+"01")
				Reclock("SX1", .F.)
				SX1->X1_CNT01 	:= cCubo
				SX1->X1_GSC 	:= "S"
				MsUnlock()
			EndIf

			If FindFunction('SetMVValue')
				SetMVValue("PCR320","MV_PAR01",cCubo) 
			Endif        

			COD_CUBO := cCubo

			If MyParamBox(cCubo,".F.")
				aPeriodos	:= PcoRetPer( MV_PAR02/*dIniPer*/, MV_PAR03/*dFimPer*/, Str(MV_PAR05,1)/*cTipoPer*/, MV_PAR06==1/*lAcumul*/)
				If Len(aPeriodos) > 100 //limitar em 100 no maximo
		        	Aviso("Atencao", STR0039, {"Ok"})  //"Consulta limitada a 100 periodos no maximo. Verifique a periodicidade."  
					lPrint	:=	.F.			
				EndIf
				If lPrint
					oReport		:= PCOR320Def( "PCR320", cCubo, aPeriodos)
				EndIf
			Else
				lPrint	:=	.F.			
			Endif
		Else
			lPrint	:=	.F.
		Endif
	Else
		aEval(aPerg, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
		aPeriodos	:= PcoRetPer( MV_PAR02/*dIniPer*/, MV_PAR03/*dFimPer*/, Str(MV_PAR05,1)/*cTipoPer*/, MV_PAR06==1/*lAcumul*/)
		If Len(aPeriodos) > 100 //limitar em 100 no maximo
		   	Aviso("Atencao", STR0039, {"Ok"})  //"Consulta limitada a 100 periodos no maximo. Verifique a periodicidade."  
			lPrint	:=	.F.			
		EndIf
		If lPrint
			oReport		:= PCOR320Def( "PCR320", cCubo, aPeriodos )
		EndIf		
	EndIf
	If lPrint	
		oReport:PrintDialog()
		dbSelectArea("SX1")
		dbSetOrder(1)
		If MsSeek(PadR("PCR320",Len(SX1->X1_GRUPO))+"01")
			Reclock("SX1", .F.)
			SX1->X1_GSC 	:= "G"
			MsUnlock()
		EndIf
	Endif
Else

	dbSelectArea("SX1")
	dbSetOrder(1)
	If MsSeek(PadR("PCR320",Len(SX1->X1_GRUPO))+"01") .And. SX1->X1_GSC != "G"
		Reclock("SX1", .F.)
		SX1->X1_GSC 	:= "G"
		MsUnlock()
	EndIf

	Pergunte("PCR320",.F.)
	
	Return PCOR320R3(aPerg)

EndIf
	
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOR320Defº Autor ³ Gustavo Henrique   º Data ³  12/06/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Grupo de perguntas do relatorio                    º±±
±±º          ³ EXPC2 - Codigo do cubo em que o relatorio deve ser impressoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOR320Def( cPerg, cCubo, aPeriodos )

Local cReport	:= "PCOR320" 	// Nome do relatorio
Local cTitulo	:= STR0001		// Titulo do relatorio
Local cDescri	:= STR0010 		// Descricao do relatorio

Local aNiveis	:= {}
Local aSections := {}
            
Local nTotSec	:= 0
Local nTotPer	:= 0
Local nSection	:= 1	// Contador de secoes
Local nSldPer	:= 1	// Contador de celulas de saldos por periodo

Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New( cReport, cTitulo, cPerg, { |oReport| PrintReport( oReport, aNiveis, aSections, aPeriodos ) }, cDescri ) // "Este relatorio ira imprimir o Demonstrativo de Saldos por Periodo de acordo com os parâmetros solicitados pelo usuário. Para mais informações sobre este relatorio consulte o Help do Programa ( F1 )."
oReport:ParamReadOnly()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as secoes do relatorio a partir dos niveis do cubo selecionado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := PCOTRCubo( @oReport, cCubo, @aNiveis, @aSections)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as secoes especificas do relatorio                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotSec := Len( aSections )
nTotPer := Len( aPeriodos )

For nSection := 1 To nTotSec
	TRCell():New( aSections[nSection], "MOVIMENTOS", /*Alias*/, "Movimentos", /*Picture*/, 16/*Tamanho*/, .T. )
	For nSldPer := 1 To nTotPer
		cTitulo := Alltrim(SubStr(aPeriodos[ nSldPer ], 1 , 10)) + "-" + Alltrim(SubStr(aPeriodos[ nSldPer ], 14 , 10))
		TRCell():New( aSections[nSection], aPeriodos[ nSldPer ],/*Alias*/,cTitulo,"@E 999,999,999,999.99"/*Picture*/,18/*Tamanho*/,.T.,,,.T.,,,,.T.)
	Next nSldPer
	aSections[nSection]:Cell( aNiveis[nSection,2] ):SetSize( 20,.F. )
	aSections[nSection]:Cell( aNiveis[nSection,3] ):SetSize( 40,.F. )
	aSections[nSection]:Cell( aNiveis[nSection,3] ):SetLineBreak()

Next nSection	

Return oReport      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PrintReport ºAutor³ Gustavo Henrique   º Data ³  12/06/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao das secoes do relatorio definida em cima da      º±±
±±º          ³ configuracao do cubo no array aSections.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPO1 - Objeto TReport do relatorio                        º±±
±±º          ³ EXPA2 - Array com os niveis do cubo selecionado            º±±
±±º          ³ EXPA3 - Array com os objetos das secoes de cada nivel      º±±
±±º          ³ EXPA4 - Array com os periodos selecionados para impressao  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport( oReport, aNiveis, aSections, aPeriodos )

Local nX		:= 1 					// Contador generico
Local nZ		:= 1 					// Contador generico
Local nNivCub	:= 0					// Total de niveis do cubo selecionado
Local nTotPer	:= Len( aPeriodos )

Local aFilIni	:= {}
Local aFilFim	:= {}
Local aCfgCube	:= {}
Local nSection 

Local aAcessoCfg_1
Local aProcCube := {}
Local aConfig 	:= {}
Local cCodCube
Local cCfg_1
Local oStructCube_1
Local aParametros
Local lZerado
Local lEditCfg1
Local cWhereTpSld_1
Local dDataIni, dDataFim, lAcumul, nTpPer
Local aPerAux := {}

Local nMoeda
Local lContinua := .T.

Private aSavPar		:= {}
Private aProcessa	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pergunte do Relatorio                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
01 - Codigo Cubo Gerencial ?
02 - Periodo de ?
03 - Periodo Ate ?
04 - Qual Moeda ?
05 - Tipo Periodo ?
06 - Acumulado ?
07 - Configuracao do Cubo ?
08 - Editar Configuracoes do Cubo ?
09 - Considerar Zerados ?
10 - Relat.Resumido ?*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva parametros para nao conflitar com parambox                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSavPar := { MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10 }

cCodCube := MV_PAR01
dDataIni := MV_PAR02 //manipula data base do sistema (tem que voltar depois para conteudo variavel dBase)
dDataFim := MV_PAR03 //manipula data base do sistema (tem que voltar depois para conteudo variavel dBase)

If ValType(MV_PAR04) == "C"
	nMoeda := Val(MV_PAR04)
Else
	nMoeda := MV_PAR04
EndIf

nTpPer  := MV_PAR05
lAcumul := ( MV_PAR06 == 1 )

cCfg_1 := MV_PAR07
lEditCfg1 := ( MV_PAR08 == 1 )

lZerado := ( MV_PAR09 == 1 )

If SuperGetMV("MV_PCOCNIV",.F., .F.)

	//modo utilizando querys para buscar os saldos nas datas em bloco
	//verificar se usuario tem acesso as configuracoes do cubo
	aAcessoCfg_1 := PcoVer_Acesso( cCodCube, cCfg_1 )  	//retorna posicao 1 (logico) .T. se tem acesso
	   													//							.F. se nao tem
	   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
	lContinua := aAcessoCfg_1[1]
	
	If ! lContinua

		Aviso(STR0011, STR0012,{"Ok"}) //"Atencao"###"Usuario sem acesso ao relatorio. Verifique as configuracoes."

	Else
	

		oStructCube_1 := PcoStructCube( cCodCube, cCfg_1 )
				
		If Empty(oStructCube_1:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
			lContinua := .F.
		EndIf
	                
		If lContinua

			PcoRetPer( aSavPar[02]/*dIniPer*/, aSavPar[03]/*dFimPer*/, Str(aSavPar[05],1)/*cTipoPer*/, aSavPar[06]==1/*lAcumul*/, aPerAux)
	
			//monta array aParametros para ParamBox
			aParametros := PcoParametro( oStructCube_1, lZerado, aAcessoCfg_1[1]/*lAcesso*/, aAcessoCfg_1[2]/*nDirAcesso*/ )
	
	        //exibe parambox para edicao ou visualizacao
			Pco_aConfig(aConfig, aParametros, oStructCube_1, lEditCfg1/*lViewCfg*/, @lContinua)
					
			Pergunte("PCR320",.F.)
		
			If lContinua
				lZerado	:=	aConfig[Len(aConfig)-1]          //penultimo informacao da parambox (check-box)
				lSintetica	:=	aConfig[Len(aConfig)]        //ultimo informacao da parambox (check-box)
				//veja se tipo de saldo inicial e final eh o mesmo e se nao ha filtro definido neste nivel
				cWhereTpSld_1 := ""
				If oStructCube_1:nNivTpSld > 0 .And. ;
					oStructCube_1:aIni[oStructCube_1:nNivTpSld] == oStructCube_1:aFim[oStructCube_1:nNivTpSld] .And. ;
					Empty(oStructCube_1:aFiltros[oStructCube_1:nNivTpSld])
						cWhereTpSld_1 := " AKT.AKT_TPSALD = '" + oStructCube_1:aIni[oStructCube_1:nNivTpSld] + "' AND "
				EndIf								
						
				aProcCube := { aPerAux, oStructCube_1, aAcessoCfg_1, lZerado, lSintetica, cWhereTpSld_1, lAcumul }
	
				aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
				
				//processamento normal do relatorio
				If aSavPar[10] == 2    //Relatorio Normal
					R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
					
				ElseIf aSavPar[10] == 1    //Novo Relatorio Resumido
					R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
				
				ElseIf aSavPar[10] == 3   //Relatorio Norma + Relatorio resumido
				
					aCfgCube	:= {}
                    aSavPar[10] := 2
					R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
				                        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Forca quebra de pagina antes da impressao do relatorio resumido ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oReport:EndPage()	
				
					For nX := 1 To Len( aSections )
						For nZ := 1 To nTotPer
							aSections[nX]:Cell( aPeriodos[nZ] ):SetBlock( { || 0 } )
						Next nZ
					Next nX
						
					aFilIni 	:= {}
					aFilFim 	:= {}
					nNivCub 	:= Len( aNiveis )	
				
					For nX := 1 + nNivCub To Len(aCfgCube)-2 STEP 3
						aAdd(aFilIni, aCfgCube[nX])
						aAdd(aFilFim, aCfgCube[nX+1])
					Next	
				
					aSavPar[10] := 1
					R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
					
				EndIf
							
			EndIf
		
		EndIf
		
	EndIf

Else

	//processamento normal do relatorio
	If aSavPar[10] == 2    //Relatorio Normal
		aProcessa 	:= PcoRunCube( aSavPar[1], nTotPer*4, "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
		ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
		R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
		
	ElseIf aSavPar[10] == 1    //Novo Relatorio Resumido
		aProcessa	:= PcoRunCube( aSavPar[1], nTotPer*4, "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
		ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
		R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, aSavPar[10] )
	
	ElseIf aSavPar[10] == 3   //Relatorio Norma + Relatorio resumido
	
		aCfgCube	:= {}
		aProcessa	:= PcoRunCube( aSavPar[1], nTotPer*4, "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, aCfgCube,/*lProcessa*/,.T./*lVerAcesso*/)
		ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
		R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, 2 )
	                        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Forca quebra de pagina antes da impressao do relatorio resumido ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:EndPage()	
	
		For nX := 1 To Len( aSections )
			For nZ := 1 To nTotPer
				aSections[nX]:Cell( aPeriodos[nZ] ):SetBlock( { || 0 } )
			Next nZ
		Next nX
			
		aFilIni 	:= {}
		aFilFim 	:= {}
		nNivCub 	:= Len( aNiveis )	
	
		For nX := 1 + nNivCub To Len(aCfgCube)-2 STEP 3
			aAdd(aFilIni, aCfgCube[nX])
			aAdd(aFilFim, aCfgCube[nX+1])
		Next
	
		aProcessa := PcoRunCube( aSavPar[1], nTotPer*4, "Pcor320Sld", aSavPar[7], 2/*aSavPar[8]*/, (aSavPar[9]==1), /*aNiveis*/,aFilIni,aFilFim,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.F./*lVerAcesso*/)
		ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
		R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, 1 )
		
	EndIf
EndIf

Return      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R320Imp  ºAutor  ³ Gustavo Henrique   º Data ³  14/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime os relatorios nas opcoes do parametro MV_PAR10     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPO1 - Objeto TReport para impressao                      º±±
±±º          ³ EXPA2 - Array com os valores por periodo                   º±±
±±º          ³ EXPA3 - Array com os objetos das secoes                    º±±
±±º          ³ EXPA4 - Array com os niveis do cubo selecionado            º±±
±±º          ³ EXPA5 - Array com os periodos selecionados para impressao  º±±
±±º          ³ EXPN6 - Tipo de impressao (1=Resumido;2=Normal)            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R320Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, nTipo )

Local nX		:= 1					// Contador generico
Local nY		:= 1					// Contador generico
Local nLinImp	:= 0
Local nNivAtu 	:= 0
Local nTotLin	:= 0
Local nLoop		:= 1
Local nPerAtu	:= 0
Local nSections	:= Len( aSections )		// Total de secoes desconsiderando a ultima referente ao grupo de perguntas
Local nTotRecs	:= Len( aProcessa )
Local nTotPer	:= Len( aPeriodos )		// Total de periodos

Local lChangeNiv:= .T.					// Indica se houve troca de nivel durante a impressao do relatorio

Local bShowCod	:= { ||		aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):ShowHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Show() } 
							
Local bShowDes	:= { || 	aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):ShowHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):Show() }

Local bHideCod	:= { |lParam|	aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):HideHeader(),;
								If( lParam, .T., aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Hide() ) }
							
Local bHideDes	:= { || 	aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):HideHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):Hide() }
                                                          
Pergunte("PCR320", .F.)

If nTotRecs > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza conteudo das celulas com o valor que deve ser impresso a partir do array aProcessa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To nSections

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza conteudo das colunas codigo e descricao                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSections[nX]:Cell(aNiveis[nX,2]):SetBlock( { || If( nLinImp == 1 .And. lChangeNiv, aNiveis[aProcessa[nLoop,8],5], aProcessa[nLoop,14] ) } )
		aSections[nX]:Cell(aNiveis[nX,3]):SetBlock( { || aProcessa[nLoop,6] } )
	
		aSections[nX]:SetRelation( { || xFilial( aNiveis[nLoop][1] ) + aProcessa[nLoop,14] }, aNiveis[nLoop][1], 3, .T. )

		//BLOCO PARA AJUSTE DA IMPRESSAO DA SECAO 1 NO RELATORIO (NAO RETIRAR SE NAO DESALINHA AS COLUNAS)
		aSections[nX]:Init()
		For nY := 1 TO Len(aSections[nX]:aCell)
			aSections[nX]:aCell[nY]:HideHeader()
		Next	
		aSections[nX]:PrintHeader()	
		For nY := 1 TO Len(aSections[nX]:aCell)
			aSections[nX]:aCell[nY]:ShowHeader()
		Next	
		aSections[nX]:Finish()
		//FIM DO BLOCO PARA AJUSTE DA IMPRESSAO DA SECAO 1 NO RELATORIO
	
	Next

	oReport:SetMeter( nTotRecs )

	Do While !oReport:Cancel() .And. nLoop <= nTotRecs
	                                         
		If oReport:Cancel()
			Exit
		EndIf
	
		oReport:IncMeter()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia impressao da proxima secao, caso a atual for diferente da secao anterior    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lChangeNiv 	:= (nNivAtu <> aProcessa[nLoop,8])
		nNivAtu		:= aProcessa[nLoop,8]
		
		If lChangeNiv
			aSections[nNivAtu]:Init()
			nTotLin := 2	// Duas linhas para troca de nivel, sendo na 1a. nome do nivel e na 2a o detalhe
		Else
			nTotLin := 1	// Uma linha com o detalhe do nivel
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime o nome do nivel da chave do cubo na 1a. linha e o detalhe da chave na 2a.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	For nLinImp := 1 To nTotLin  
	 	
	 		If nLinImp == 1 .And. lChangeNiv
	                                 
	 			aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):Disable()
					
				For nPerAtu := 1 To nTotPer
		 			aSections[ nNivAtu ]:Cell( aPeriodos[ nPerAtu ] ):Disable()
		 		Next nPerAtu			
	            
				Eval( bHideCod, .F. )
				Eval( bHideDes )
	
				aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Show()
	 			aSections[ nNivAtu ]:PrintLine()
	
		 	Else
	
				Eval( bShowCod )
				Eval( bShowDes )			
				
				R320ImpDet(	oReport, aSections, aPeriodos, aNiveis, { bHideCod, bHideDes }, nNivAtu, nTotPer, nLoop, nTipo )
		 				
	 		EndIf
	
	 	Next nLinImp    
	    
		nLoop ++
	
		If (nLoop <= nTotRecs .And. nNivAtu	<>aProcessa[nLoop,8]) 
			If aProcessa[nLoop,8] == 1
				oReport:SkipLine()
			EndIf	
			aSections[nNivAtu]:Finish()
		ElseIf nLoop > nTotRecs
			aSections[nNivAtu]:Finish()
		EndIf
	
	EndDo        
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R320ImpDetºAutor  ³ Gustavo Henrique   º Data ³  14/06/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao do relatorio detalhado. Parametro MV_PAR10       º±±
±±º          ³ igual a 2.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPO1 - Objeto TReport para impressao                      º±±
±±º          ³ EXPA2 - Array com os objetos das secoes                    º±±
±±º          ³ EXPA3 - Array com os periodos selecionados para impressao  º±±
±±º          ³ EXPA4 - Array com os niveis do cubo selecionado            º±±
±±º          ³ EXPA5 - Array com os code blocks para desabilitar a        º±±
±±º          ³         impressao dos campos Codigo e Descricao do cubo    º±±
±±º          ³ EXPN6 - Nivel atual de impressao do cubo                   º±±
±±º          ³ EXPN7 - Total de periodos selecionados para impressao      º±±
±±º          ³ EXPN8 - Linha atual do vetor aProcessa                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R320ImpDet( oReport, aSections, aPeriodos, aNiveis, aHide, nNivAtu, nTotPer, nLoop, nTipo )

Local cBlock	:= ""

Local aCelHide	:= {}
Local aLinTit	:= {	STR0005,;		// "Saldo Inicial: "
						STR0006,;		// "Mov.Credito (C):"
						STR0007,;		// "Mov.Debito (D)"
						STR0008 }		// "Res.Mov.(C - D):"
                                     
Local nPerAtu	:= 1		// Contador de periodo atual
Local nColPer	:= 1		// Contador das colunas referentes ao periodo de cada linha de movimento
Local nLinMov	:= 1		// Contador de linhas de movimento
Local nX		:= 1		// Contador generico
Local nLinInic  := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia impressao na 3a. coluna subsequente as colunas de codigo e descricao do nivel do cubo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1   //resumo
	aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):Disable()
	nLinInic  := 4	
Else	   //normal
	aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):Enable()
	nLinInic  := 1
EndIf
 			
For nPerAtu := 1 To nTotPer Step 4
                    
	aCelHide := {}
	
	For nLinMov := nLinInic To 4		// Linhas de movimentos (Saldo Inicial/Debitos/Creditos/Credito-Debito)
                                                     
		aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):SetValue( aLinTit[ nLinMov ] )

		For nColPer := nPerAtu To (nPerAtu + 3)		// Total de 4 colunas para periodos
                            
			If nColPer <= nTotPer

 				cBlock := "{ || aProcessa[ " + AllTrim( Str( nLoop ) ) + ", 2, " + AllTrim( Str( nLinMov + (4*(nColPer-1)) ) ) + " ] }"
				aSections[ nNivAtu ]:Cell( aPeriodos[ nColPer ] ):SetBlock( MontaBlock( cBlock ) )

				If nLinMov == nLinInic
	 				aSections[ nNivAtu ]:Cell( aPeriodos[ nColPer ] ):Enable()
					AAdd( aCelHide, aPeriodos[ nColPer ] )
	 			EndIf
 			
 			EndIf

	 	Next nColPer
                        
		If nLinMov == nLinInic
			aSections[ nNivAtu ]:PrintHeader()
		EndIf
			
		aSections[ nNivAtu ]:PrintLine()
                                                      
		If nLinMov == nLinInic
            Eval( aHide[1], .F. )
			Eval( aHide[2] )
			aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):HideHeader()
		EndIf
                
	Next nLinMov

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita celulas jah impressas antes da quebra de periodos            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len( aCelHide )
		aSections[ nNivAtu ]:Cell( aCelHide[ nX ] ):Disable()
	Next nX                               

Next nPerAtu

aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):ShowHeader()

Return


/*
--------------------------------------------------------------- RELEASE 3 ------------------------------------------------------
*/


/*/
_F_U_N_C_ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PCOR320  ³ AUTOR ³ Edson Maricate        ³ DATA ³ 18/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Programa de impressao do demonstrativo saldo/Periodo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PCOR320                                                      ³±±
±±³_DESCRI_  ³ Programa de impressao do demonstrativo saldo/periodo         ³±±
±±³_FUNC_    ³ Esta funcao devera ser utilizada com a sua chamada normal a  ³±±
±±³          ³ partir do Menu do sistema.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOR320R3(aPerg)
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd	:= .F.
Local aCfgCube := {}
Local aFilIni := {}
Local aFilFim := {}
Local nZ
Local nNivCub

Local aAcessoCfg_1
Local aProcCube := {}
Local aConfig 	:= {}
Local cCodCube
Local cCfg_1
Local oStructCube_1
Local aParametros
Local lZerado
Local lEditCfg1
Local cWhereTpSld_1
Local dDataIni, dDataFim, lAcumul, nTpPer
Local aPerAux := {}

Local nMoeda
Local lContinua := .T.

Private aSavPar	
Private cCadastro := STR0001 //"Demonstrativo de Saldos por Periodo"
Private nLin	:= 10000
Private aPeriodo

Default aPerg := {}

If Len(aPerg) == 0
	If MyParamBox()
		oPrint := PcoPrtIni(cCadastro,.T.,2,,@lOk,"")
	Else
		RestArea(aArea)
		Return
	Endif
Else
	aEval(aPerg, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
	oPrint := PcoPrtIni(cCadastro,.T.,2,,@lOk,"")
EndIf

If lOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pergunte do Relatorio                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*
	01 - Codigo Cubo Gerencial ?
	02 - Periodo de ?
	03 - Periodo Ate ?
	04 - Qual Moeda ?
	05 - Tipo Periodo ?
	06 - Acumulado ?
	07 - Configuracao do Cubo ?
	08 - Editar Configuracoes do Cubo ?
	09 - Considerar Zerados ?
	10 - Relat.Resumido ?*/
	aSavPar := {MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04,MV_PAR05,MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10}
	aPeriodos := PcoRetPer(aSavPar[2]/*dIniPer*/, aSavPar[3]/*dFimPer*/, Str(aSavPar[5],1)/*cTipoPer*/, aSavPar[6]==1/*lAcumul*/)

	cCodCube := MV_PAR01
	dDataIni := MV_PAR02 //manipula data base do sistema (tem que voltar depois para conteudo variavel dBase)
	dDataFim := MV_PAR03 //manipula data base do sistema (tem que voltar depois para conteudo variavel dBase)
	
	If ValType(MV_PAR04) == "C"
		nMoeda := Val(MV_PAR04)
	Else
		nMoeda := MV_PAR04
	EndIf
	
	nTpPer  := MV_PAR05
	lAcumul := ( MV_PAR06 == 1 )
	
	cCfg_1 := MV_PAR07
	lEditCfg1 := ( MV_PAR08 == 1 )
	
	lZerado := ( MV_PAR09 == 1 )
	
	If SuperGetMV("MV_PCOCNIV",.F., .F.)
	
		//modo utilizando querys para buscar os saldos nas datas em bloco
		//verificar se usuario tem acesso as configuracoes do cubo
		aAcessoCfg_1 := PcoVer_Acesso( cCodCube, cCfg_1 )  	//retorna posicao 1 (logico) .T. se tem acesso
		   													//							.F. se nao tem
		   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
		lContinua := aAcessoCfg_1[1]
		
		If ! lContinua
	
			Aviso(STR0011, STR0012,{"Ok"}) //"Atencao"###"Usuario sem acesso ao relatorio. Verifique as configuracoes."
	
		Else
		
	
			oStructCube_1 := PcoStructCube( cCodCube, cCfg_1 )
					
			If Empty(oStructCube_1:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
				lContinua := .F.
			EndIf
		                
			If lContinua
	
				PcoRetPer( aSavPar[02]/*dIniPer*/, aSavPar[03]/*dFimPer*/, Str(aSavPar[05],1)/*cTipoPer*/, aSavPar[06]==1/*lAcumul*/, aPerAux)
		
				//monta array aParametros para ParamBox
				aParametros := PcoParametro( oStructCube_1, lZerado, aAcessoCfg_1[1]/*lAcesso*/, aAcessoCfg_1[2]/*nDirAcesso*/ )
		
		        //exibe parambox para edicao ou visualizacao
				Pco_aConfig(aConfig, aParametros, oStructCube_1, lEditCfg1/*lViewCfg*/, @lContinua)
						
				If lContinua
					lZerado	:=	aConfig[Len(aConfig)-1]          //penultimo informacao da parambox (check-box)
					lSintetica	:=	aConfig[Len(aConfig)]        //ultimo informacao da parambox (check-box)
					//veja se tipo de saldo inicial e final eh o mesmo e se nao ha filtro definido neste nivel
					cWhereTpSld_1 := ""
					If oStructCube_1:nNivTpSld > 0 .And. ;
						oStructCube_1:aIni[oStructCube_1:nNivTpSld] == oStructCube_1:aFim[oStructCube_1:nNivTpSld] .And. ;
						Empty(oStructCube_1:aFiltros[oStructCube_1:nNivTpSld])
							cWhereTpSld_1 := " AKT.AKT_TPSALD = '" + oStructCube_1:aIni[oStructCube_1:nNivTpSld] + "' AND "
					EndIf								
							
					aProcCube := { aPerAux, oStructCube_1, aAcessoCfg_1, lZerado, lSintetica, cWhereTpSld_1, lAcumul }
		
					//processamento normal do relatorio
					If aSavPar[10] == 2    //Relatorio Normal
						aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						RptStatus( {|lEnd| PCOR320Imp(@lEnd,oPrint,aProcessa)})

					ElseIf aSavPar[10] == 1    //Novo Relatorio Resumido
						aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						RptStatus( {|lEnd| PCOR320ResImp(@lEnd,oPrint,aProcessa)})
					
					ElseIf aSavPar[10] == 3   //Relatorio Norma + Relatorio resumido
					
	                    aSavPar[10] := 2
						aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						RptStatus( {|lEnd| PCOR320Imp(@lEnd,oPrint,aProcessa)})

						aSavPar[10] := 1
						aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						RptStatus( {|lEnd| PCOR320ResImp(@lEnd,oPrint,aProcessa)})
						
					EndIf
					
					PcoPrtEnd(oPrint)
								
				EndIf
			
			EndIf
			
		EndIf
	
	Else
	
		//processamento normal do relatorio
	    If aSavPar[10] == 2    //Relatorio Normal
			//Len(aPeriodos)*4 // 4 linhas SALDO INICIAL MOV.CREDITO  MOV.DEBITO MOV.RES.CRE-DEB
			aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
			ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
			RptStatus( {|lEnd| PCOR320Imp(@lEnd,oPrint,aProcessa)})
		ElseIf aSavPar[10] == 1    //Novo Relatorio Resumido
			aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4  , "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
			ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
			RptStatus( {|lEnd| PCOR320ResImp(@lEnd,oPrint,aProcessa)})
		ElseIf aSavPar[10] == 3   //Relatorio Norma + Relatorio resumido
			//Len(aPeriodos)*4 // 4 linhas SALDO INICIAL MOV.CREDITO  MOV.DEBITO MOV.RES.CRE-DEB
			aCfgCube := {}
			aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor320Sld", aSavPar[7], aSavPar[8], (aSavPar[9]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, aCfgCube,/*lProcessa*/,.T./*lVerAcesso*/)
			ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
			RptStatus( {|lEnd| PCOR320Imp(@lEnd,oPrint,aProcessa)})
			aFilIni := {}
			aFilFim := {}
			nNivCub := R320NivCub(aSavPar[1])  //qtos niveis o cubo possui
			nLin	:= 10000  //provoca saldo de pagina antes do resumido
			
			For nZ := 1+nNivCub TO Len(aCfgCube)-2 STEP 3
				aAdd(aFilIni, aCfgCube[nZ])
				aAdd(aFilFim, aCfgCube[nZ+1])
			Next	
			
			aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4  , "Pcor320Sld", aSavPar[7], 2/*aSavPar[8]*/, (aSavPar[9]==1), /*aNiveis*/,aFilIni,aFilFim,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.F./*lVerAcesso*/)
			ASORT(aProcessa,,,{|x,y|x[1]<y[1]})
			RptStatus( {|lEnd| PCOR320ResImp(@lEnd,oPrint,aProcessa)})
	
		EndIf
	
	EndIf	
		
	PcoPrtEnd(oPrint)
	
EndIf

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pcor320Sld³ Autor ³ Edson Maricate        ³ Data ³18/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento do demonstrativo saldo / periodo.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pcor320Sld                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Pcor320Sld(cConfig,cChave)
Local aRetorno := {}
Local aRetIni,aRetFim
Local nCrdIni
Local nDebIni
Local nCrdFim
Local nDebFim
Local ny

For ny := 1 to Len(aPeriodos)

	dIni := CtoD(Subs(aPeriodos[ny],1,10))
	dFim := CtoD(Subs(aPeriodos[ny],14))

	aRetIni := PcoRetSld(cConfig,cChave, dIni-1 )
	nCrdIni := aRetIni[1, aSavPar[4]]
	nDebIni := aRetIni[2, aSavPar[4]]

	aRetFim := PcoRetSld(cConfig,cChave,dFim)
	nCrdFim := aRetFim[1, aSavPar[4]]
	nDebFim := aRetFim[2, aSavPar[4]]

	nSldIni := nCrdIni-nDebIni
	nMovCrd := nCrdFim-nCrdIni
	nMovDeb := nDebFim-nDebIni
	nMovPer := nMovCrd-nMovDeb

	aAdd(aRetorno,nSldIni)
	aAdd(aRetorno,nMovCrd)
	aAdd(aRetorno,nMovDeb)
	aAdd(aRetorno,nMovPer)

Next

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pcor320SdF³ Autor ³ Paulo Carnelossi      ³ Data ³21/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento do demonstrativo saldo / periodo.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pcor320SdF                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Pcor320SdF(cConfig,cChave)
Local aRetorno := {}
Local aRetIni,aRetFim
Local nCrdIni
Local nDebIni
Local nCrdFim
Local nDebFim
Local ny

For ny := 1 to Len(aPeriodos)

	dIni := CtoD(Subs(aPeriodos[ny],1,10))
	dFim := CtoD(Subs(aPeriodos[ny],14))

	aRetIni := PcoRetSld(cConfig,cChave, dIni-1 )
	nCrdIni := aRetIni[1, aSavPar[4]]
	nDebIni := aRetIni[2, aSavPar[4]]

	aRetFim := PcoRetSld(cConfig,cChave,dFim)
	nCrdFim := aRetFim[1, aSavPar[4]]
	nDebFim := aRetFim[2, aSavPar[4]]

	If aSavPar[6] == 1
		nSldFim := nCrdFim-nDebFim
		aAdd(aRetorno,nSldFim)
    Else
    	nSldFim := (nCrdFim-nCrdIni) - (nDebFim-nDebIni)
    	aAdd(aRetorno, nSldFim) 
    EndIf
Next

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pcor320Imp³ Autor ³ Edson Maricate        ³ Data ³18/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao do demonstrativo de saldos/periodo.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOR320Imp(lEnd)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Pcor320Imp(lEnd,oPrint,aProcessa)

Local nx, ny, nZ, nW, nCol, nAlvo
Local cQuebra  := ""
Local aColFix  := { 10, 450, 1200 }
Local aTitFix  := {STR0002, STR0003, STR0004} //"Codigo"###"Descricao"###"Movimentos"
Local aLinMov  := {STR0005, STR0006, STR0007, STR0008} //"Saldo Inicial: "###"Mov.Credito (C):"###"Mov.Debito (D)"###"Res.Mov.(C - D):"
Local aColAux  := {}
Local aColunas := {}
Local aAuxCol, aImprFinal
Local nColuna, nLinha, nTamLin := 50
Local nBlocoImp

Pergunte("PCR320", .F.)
If Empty(aColunas)
	//configura o tamanho e os titulos das colunas
	aColAux := aClone(aColFix)
	aAuxTit := aClone(aTitFix)
	nCol := aColFix[3] + 350

	For nY := 1 TO Len(aPeriodos)
		If aColAux[Len(aColAux)] < (3150-CELLTAMDATA)
			aAdd(aColAux, nCol)
			nCol += CELLTAMDATA				
			aAdd(aAuxTit, aPeriodos[nY])
		Else 
			aAdd(aColunas, {aClone(aColAux), aClone(aAuxTit)})
			aColAux := {}
			aAuxTit := {}
			aAdd(aColAux, aColFix[3])
			aAdd(aAuxTit, aTitFix[3])
			nCol := aColFix[3] + 350
			aAdd(aColAux, nCol)
			aAdd(aAuxTit, aPeriodos[nY])
			nCol += CELLTAMDATA				
		EndIf
	Next
	aAdd(aColunas, {aClone(aColAux), aClone(aAuxTit)})
EndIf

//COLOCAR EM ORDEM POIS SERA UTILIZADO NA QUEBRA
//ASORT(aProcessa,,, { |x, y| x[3] < y[3] })

SetRegua(Len(aProcessa))
For nx := 1 To Len(aProcessa)
	IncRegua()
	If PcoPrtLim(nLin+(nTamLin*4))     //sempre considerar o bloco para salto
		nLin := 200
		PcoPrtCab(oPrint)
		nLin+=20
	EndIf
	
	If cQuebra<>aProcessa[nx,5]
		nLin+= 25
		PcoPrtCol({10})
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aProcessa[nx,5],oPrint,1,2,/*RgbColor*/)
		nLin+=50
		cQuebra := aProcessa[nx,5]
	EndIf
    
    aAuxCol := {}
    
	For nZ := 1 TO Len(aColunas)
		If nZ == 1 //diminuir 03 colunas fixas
			aAdd(aAuxCol, Len(aColunas[nZ,1])-3 )
		Else
			aAdd(aAuxCol, Len(aColunas[nZ,1])-1 )
		EndIf
	Next
	
	nProc := 1
	nAlvo := 0
	aImprFinal := {}
    //linha de teste nao tirar //comentario
	//somente para popular o array aProcessa com numeros sequenciais para conferencia
	//AEVAL(aProcessa[nX,2],{|cX,nXyz| aProcessa[nx,2,nXyz]:=nXyz})

    //Quebra aProcessa[nx,2] em blocos de impressao
    For nColuna := 1 TO Len(aAuxCol)
    	nCols := aAuxCol[nColuna]
    	nAlvo += (4*nCols) //4 LINHAS
    	aCols := {}
    	For nLinha:=1 TO 4  //4 LINHAS SALDO/CRED/DEB/CRED-DEB
    	    aAdd(aCols, aClone(ARRAY(nCols)))
    	    aFill(aCols[nLinha], 0)
    	    For nW:=1 TO nCols     
    	    	aCols[nLinha,nW] := aProcessa[nX,2,nProc+(4*(nW-1))]  // 4 linhas por isto seq 4 e 4
    	    Next
    	    nProc++
    	Next
    	nProc := nAlvo+1
    	aAdd(aImprFinal, aClone(aCols))
	Next
	
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0009,oPrint,2,1,RGB(230,230,230)) //"Impressao cancelada pelo operador..."
	Endif
	
	For nBlocoImp := 1 TO Len(aAuxCol)
	
		nColImp := 1   //imprime sempre na 1a. coluna
	
		//Verificar se quebra Pagina
	   	If PcoPrtLim(nLin+(nTamLin*4))        //sempre considerar o bloco para salto
	   		nLin := 200
			PcoPrtCab(oPrint)
			nLin+=20
		EndIf
			
	    //impressao do cabecalho da linha detalhe
	  
		PcoPrtCol(aColunas[nBlocoImp,1])
	    For nZ := 1 TO Len(aColunas[nBlocoImp,2])
	    	PcoPrtCell(PcoPrtPos(nZ), nLin, PcoPrtTam(nZ), 30, aColunas[nBlocoImp,2,nZ],oPrint,2,1,RGB(230,230,230))
		Next
        nLin += nTamLin
        
		If nBlocoImp == 1  //no primeiro bloco imprime codigo/descricao da conta
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),240,aProcessa[nx,14],oPrint,1,2,/*RgbColor*/) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),240,aProcessa[nx,6],oPrint,1,2,/*RgbColor*/) 
			nColImp := Len(aColFix)  //qdo for o 1o. bloco impressao
		EndIf
		
        //aqui imprime a linha detalhe (4 linhas SALDO CRE DEB CRE-DEB)
        For nLinha:=1  TO 4				
        	PcoPrtCell(PcoPrtPos(nColImp),nLin,PcoPrtTam(nColImp),60,aLinMov[nLinha],oPrint,1,2,/*RgbColor*/,"") 

        	//imprime os valores de cada periodo
	 		For nColuna := 1 TO aAuxCol[nBlocoImp]
                If aSavPar[6] == 1 .And. nLinha == 1 .And. (nColuna > 1 .Or. (nColuna == 1 .And. nBlocoImp > 1))   	// Acumulado igual a "Sim"
					PcoPrtCell(PcoPrtPos(nColuna+nColImp)-20,nLin,PcoPrtTam(nColuna+nColImp),60,DEF_SEMVAL,oPrint,1,2,/*RgbColor*/,"",.T.) 
                Else
					PcoPrtCell(PcoPrtPos(nColuna+nColImp),nLin,PcoPrtTam(nColuna+nColImp),60,Transform(aImprFinal[nBlocoImp,nLinha,nColuna],"@E 999,999,999,999.99"),oPrint,1,2,/*RgbColor*/,"",.T.) 
				EndIf
			Next
			nLin += nTamLin
		Next
		
		nLin += nTamLin
		
	Next
    
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pcor320ResImp³ Autor ³ Paulo Carnelossi   ³ Data ³20/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao do resumo demonstr.saldos/periodo.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOR320ResImp(lEnd)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Pcor320ResImp(lEnd,oPrint,aProcessa)

Local nx, ny, nZ, nW, nCol, nAlvo
Local cQuebra  := ""
Local aColFix  := { 10, 450}
Local aTitFix  := {STR0002, STR0003} //"Codigo"###"Descricao
Local aColAux  := {}
Local aColunas := {}
Local aAuxCol, aImprFinal
Local nColuna, nTamLin := 50
Local nBlocoImp

Pergunte("PCR320", .F.)
If Empty(aColunas)
	//configura o tamanho e os titulos das colunas
	aColAux := aClone(aColFix)
	aAuxTit := aClone(aTitFix)
	nCol := aColFix[2] + 350

	For nY := 1 TO Len(aPeriodos)
		If aColAux[Len(aColAux)] < (3150-CELLTAMDATA)
			aAdd(aColAux, nCol)
			nCol += CELLTAMDATA				
			aAdd(aAuxTit, aPeriodos[nY])
		Else 
			aAdd(aColunas, {aClone(aColAux), aClone(aAuxTit)})
			aColAux := {}
			aAuxTit := {}
			nCol := aColFix[2] + 350
			aAdd(aColAux, nCol)
			aAdd(aAuxTit, aPeriodos[nY])
			nCol += CELLTAMDATA				
		EndIf
	Next
	aAdd(aColunas, {aClone(aColAux), aClone(aAuxTit)})
EndIf

SetRegua(Len(aProcessa))
For nx := 1 To Len(aProcessa)
	IncRegua()
	If PcoPrtLim(nLin+nTamLin)     //sempre considerar o bloco para salto
		nLin := 200
		PcoPrtCab(oPrint)
		nLin+=20
	EndIf
	
	If cQuebra<>aProcessa[nx,5]
		nLin+= 05
		PcoPrtCol({10})
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aProcessa[nx,5],oPrint,1,2,/*RgbColor*/)
		nLin+=50
		cQuebra := aProcessa[nx,5]
	EndIf
    
    aAuxCol := {}
    
	For nZ := 1 TO Len(aColunas)
		If nZ == 1 //diminuir 02 colunas fixas
			aAdd(aAuxCol, Len(aColunas[nZ,1])-2 )
		Else
			aAdd(aAuxCol, Len(aColunas[nZ,1]))
		EndIf
	Next
	
	nProc := 1
	nAlvo := 0
	aImprFinal := {}
    //linha de teste nao tirar //comentario
	//somente para popular o array aProcessa com numeros sequenciais para conferencia
	//AEVAL(aProcessa[nX,2],{|cX,nXyz| aProcessa[nx,2,nXyz]:=nXyz})

    //Quebra aProcessa[nx,2] em blocos de impressao
    For nColuna := 1 TO Len(aAuxCol)
    	nCols := aAuxCol[nColuna]
    	nAlvo += nCols
    	aCols := {}
   	    aAdd(aCols, aClone(ARRAY(nCols)))
   	    aFill(aCols[Len(aCols)], 0)
   	    For nW:=1 TO nCols     
   	    	aCols[Len(aCols),nW] := aProcessa[nX,2,4*(nProc+(1*(nW-1)))]  // 4 linhas por isto seq 4 e 4
   	    Next
 
    	nProc := nAlvo+1
    	aAdd(aImprFinal, aClone(aCols))
    	
	Next
	
	If lEnd
		PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0009,oPrint,2,1,RGB(230,230,230)) //"Impressao cancelada pelo operador..."
	Endif
	
	For nBlocoImp := 1 TO Len(aAuxCol)
	
		nColImp := 1   //imprime sempre na 1a. coluna
	
		//Verificar se quebra Pagina
	   	If PcoPrtLim(nLin+nTamLin)        //sempre considerar o bloco para salto
	   		nLin := 200
			PcoPrtCab(oPrint)
			nLin+=20
		EndIf
			
	    //impressao do cabecalho da linha detalhe
	    PcoPrtCol(aColunas[nBlocoImp,1])
		
	    For nZ := 1 TO Len(aColunas[nBlocoImp,2])
	    	PcoPrtCell(PcoPrtPos(nZ), nLin, PcoPrtTam(nZ), 30, aColunas[nBlocoImp,2,nZ],oPrint,2,1,RGB(230,230,230))
		Next
        nLin += nTamLin
        
        If nBlocoImp == 1  //no primeiro bloco imprime codigo/descricao da conta
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),nTamLin,aProcessa[nx,14],oPrint,1,2,/*RgbColor*/) 
			PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),nTamLin,aProcessa[nx,6],oPrint,1,2,/*RgbColor*/) 
			nColImp := Len(aColFix)  //qdo for o 1o. bloco impressao
		Else
			nColImp := 0
		EndIf

        //imprime os valores de cada periodo
 		For nColuna := 1 TO aAuxCol[nBlocoImp]
			PcoPrtCell(PcoPrtPos(nColuna+nColImp),nLin,PcoPrtTam(nColuna+nColImp),60,Transform(aImprFinal[nBlocoImp,Len(aCols),nColuna],"@E 999,999,999,999.99"),oPrint,1,2,/*RgbColor*/,"",.T.) 
		Next
		nLin += nTamLin
	Next
	
    
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R320NivCubºAutor  ³Paulo Carnelossi    º Data ³  21/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna quantos niveis tem o cubo gerencial                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R320NivCub(cCodCubo)
Local aArea := GetArea()
Local aAreaAKW := AKW->(GetArea())
Local nNiveis := 0
dbSelectArea("AKW")
dbSetOrder(1)

If dbSeek(xFilial("AKW")+cCodCubo)
    
    While AKW->(!Eof() .AND. AKW_FILIAL+AKW_COD=xFilial("AKW")+cCodCubo)
    
    	nNiveis++
		AKW->(dbSkip())

	End

EndIf

RestArea(aAreaAKW)
RestArea(aArea)

Return nNiveis
//------------------------------------------------------------------------------------------------------------------//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoProcCubo ºAutor  ³Paulo Carnelossi    º Data ³ 03/10/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta as querys baseados nos parametros e configuracoes de  º±±
±±º          ³cubo e executa essas querys para gerar os arquivos tempora- º±±
±±º          ³rios cujos nomes sao devolvidos no array aTabResult         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoProcCubo(aProcCube, nMoeda, nQtdVal)
Local cCodCube
Local cArquivo 		:= ""
Local aQueryDim, cArqTmp
Local nZ

Local cWhereTpSld 	:= ""
Local cWhere 		:= ""
Local nNivel 		:= 1 //sempre processar a partir do primeiro nivel
Local aCposNiv 		:= {}
Local aFilesErased 	:= {}
Local aProcCub 		:= {}
Local cArqAS400 	:= ""
Local cSrvType 		:= Alltrim(Upper(TCSrvType()))
Local lDebito 		:= .T.
Local lCredito 		:= .T.
Local aDtSaldo 		:= {}
Local aDtIni 		:= {}
Local nX, aPeriodo, oStructCube, lZerado, lSintetica, lTotaliza
Local lMovimento 	:= .F.
Local lAcumul
aPeriodo	:= aProcCube[1]
oStructCube := aProcCube[2]
lZerado 	:= aProcCube[4]
lSintetica 	:= aProcCube[5]
lTotaliza 	:= .F.
cWhereTpSld := aProcCube[6]
lAcumul		:= aProcCube[7]
cCodCube 	:= oStructCube:cCodeCube

If cSrvType == "ISERIES" //outros bancos de dados que nao DB2 com ambiente AS/400
	//cria arquivo para popular
	PcoCriaTemp(oStructCube, @cArqAS400, nQtdVal)
	aAdd(aFilesErased, cArqAS400)
EndIf

//cria arquivo para popular
PcoCriaTemp(oStructCube, @cArquivo, nQtdVal)
aAdd(aFilesErased, cArquivo)

aQryDim 	:= {}
For nZ := 1 TO oStructCube:nMaxNiveis
	If lSintetica .And. nZ > nNivel
		aQueryDim := PcoCriaQueryDim(oStructCube, nZ, lSintetica, .T./*lForceNoSint*/)
	Else
		aQueryDim := PcoCriaQueryDim(oStructCube, nZ, lSintetica)
	EndIf
	//aqui fazer tratamento quando expressao de filtro e expressao sintetica nao for resolvida
	If (aQueryDim[2] .And. aQueryDim[3])  //neste caso foi resolvida
		
		If ! aQueryDim[4]
			aAdd( aQryDim, { aQueryDim[1], ""} )
		Else	
			aAdd( aQryDim, { aQueryDim[1], aQueryDim[5]} )
		EndIf
		
	Else  //se filtro ou condicao de sintetica nao foi resolvida pela query

		aQueryDim := PcoQueryDim(oStructCube, nZ, @cArqTmp, aQueryDim[1] )
		aAdd(aFilesErased, cArqTmp)
		
		If ! aQueryDim[4]
			aAdd( aQryDim, { aQueryDim[1], ""} )
		Else	
			aAdd( aQryDim, { aQueryDim[1], aQueryDim[5]} )
		EndIf
	
	EndIf	
Next

For nZ := nNivel+1 TO oStructCube:nMaxNiveis
	If nZ == oStructCube:nNivTpSld
		aAdd(aCposNiv, "AKT_TPSALD")
	Else
		aAdd(aCposNiv, "AKT_NIV"+StrZero(nZ, 2) )
	EndIf
Next

For nX := 1 TO Len(aPeriodo)
	aAdd(aDtIni, STOD(aPeriodo[nX,1])) 
	aAdd(aDtSaldo, STOD(aPeriodo[nX, 2])) 
Next

aQuery := PcoCriaQry( cCodCube, nNivel, nMoeda, cArqAS400, nQtdVal, aDtSaldo, aQryDim, cWhere, cWhereTpSld, oStructCube:nNivTpSld, lMovimento, aDtIni, .T./*lAllNiveis*/, aCposNiv, lDebito, lCredito )

PcoPopulaTemp(oStructCube, cArquivo, aQuery, nQtdVal, lZerado, cArqAS400, lDebito, lCredito )

dbSelectArea(cArquivo)
dbCloseArea()

CarregaProcessa(aProcCub, oStructCube, cArquivo, nQtdVal, lAcumul)

If ! Empty(aFilesErased)
	//apaga os arquivos temporarios criado no banco de dados
	For nZ := 1 TO Len(aFilesErased)
		If Select(Alltrim(aFilesErased[nZ])) > 0
			dbSelectArea(Alltrim(aFilesErased[nZ]))
			dbCloseArea()
		EndIf	
		MsErase(Alltrim(aFilesErased[nZ]))
	Next
EndIf

Return aProcCub


Static Function CarregaProcessa(aProcCub, oStructCube, cArquivo, nQtdVal, lAcumul)
Local cChave, nTamNiv, nPai, cChavOri, cDescrAux, lAuxSint
Local nNivel
Local nX, nZ, nY
Local cQuery
Local aValor, nSldIni, nMovCrd, nMovDeb, nMovPer

For nX := 1 TO oStructCube:nMaxNiveis

	nNivel := nX
	nTamNiv := oStructCube:aTam[nNivel]

	cQuery := " SELECT "

	For nZ := 1 TO nNivel
		cQuery += If(nZ>1, ", ", "") + "AKT_NIV"+StrZero(nZ,2)
	Next //nZ

	For nY := 1 TO nQtdVal
		cQuery += " , SUM(AKT_DEB"+StrZero(nY,3)+") AKT_DEB"+StrZero(nY,3)
		cQuery += " , SUM(AKT_CRD"+StrZero(nY,3)+") AKT_CRD"+StrZero(nY,3)
		cQuery += " , SUM(AKT_SLD"+StrZero(nY,3)+") AKT_SLD"+StrZero(nY,3)
	Next //nY

	cQuery +=" FROM "+cArquivo

	cQuery += " GROUP BY "
	For nZ := 1 TO nNivel
		cQuery += If(nZ>1, ", ", "") + "AKT_NIV"+StrZero(nZ,2)
	Next //nZ
	cQuery += " ORDER BY "
	For nZ := 1 TO nNivel
		cQuery += If(nZ>1, ", ", "") + "AKT_NIV"+StrZero(nZ,2)
	Next //nZ

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cArquivo, .T., .T. )

	dbSelectArea(cArquivo)
	dbGoTop()
	
	While (cArquivo)->( ! Eof() )
		cChave := ""
		For nZ := 1 TO nX	
			cChave += PadR( (cArquivo)->(FieldGet(FieldPos("AKT_NIV"+StrZero(nZ,2)))) , oStructCube:aTamNiv[nZ])
		Next //nZ
		cChave := PadR( cChave , nTamNiv)

		nPai := 0
		cChavOri := cChave
		//descricao tem q macro executar a expressao contida em oStrucCube:aDescRel
		dbSelectArea(oStructCube:aAlias[nNivel])
		If dbSeek(xFilial()+PadR( (cArquivo)->(FieldGet(FieldPos("AKT_NIV"+StrZero(nNivel,2)))) , oStructCube:aTamNiv[nNivel]) )
			cDescrAux := &(oStructCube:aDescRel[nNivel])
			If ! Empty(oStructCube:aCondSint[nNivel])
				lAuxSint := &(oStructCube:aCondSint[nNivel])
			Else	
				lAuxSint := .F.	
			EndIf
		Else
			cDescrAux := "OUTROS ( NAO ESPECIFICADO )"
			lAuxSint := .F.		
		EndIf	
		
		aValor := {}

		nSldIni := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(1,3))) - FieldGet(FieldPos("AKT_DEB"+StrZero(1,3)))  ) // nCrdIni-nDebIni
		nMovCrd := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(1,3))) )  //nCrdIni	
		nMovDeb := (cArquivo)->( FieldGet(FieldPos("AKT_DEB"+StrZero(1,3))) ) // nDebIni
		nMovPer :=  nMovCrd-nMovDeb

		aAdd(aValor, nSldIni )
		aAdd(aValor, nMovCrd )
		aAdd(aValor, nMovDeb )
		aAdd(aValor, nMovPer )

		For nY := 2 TO nQtdVal
            
			If lAcumul
				nSldIni := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(1,3))) - FieldGet(FieldPos("AKT_DEB"+StrZero(1,3)))  ) // nCrdIni-nDebIni
				nMovCrd := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(nY,3)))   - FieldGet(FieldPos("AKT_CRD"+StrZero(1,3))) )  // nCrdFim-nCrdIni	
				nMovDeb := (cArquivo)->( FieldGet(FieldPos("AKT_DEB"+StrZero(nY,3)))   - FieldGet(FieldPos("AKT_DEB"+StrZero(1,3))) ) // nDebFim-nDebIni
				nMovPer :=  nMovCrd-nMovDeb
		    Else
				nSldIni := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(nY-1,3))) - FieldGet(FieldPos("AKT_DEB"+StrZero(nY-1,3)))  ) // nCrdIni-nDebIni
				nMovCrd := (cArquivo)->( FieldGet(FieldPos("AKT_CRD"+StrZero(nY,3)))   - FieldGet(FieldPos("AKT_CRD"+StrZero(nY-1,3))) )  // nCrdFim-nCrdIni	
				nMovDeb := (cArquivo)->( FieldGet(FieldPos("AKT_DEB"+StrZero(nY,3)))   - FieldGet(FieldPos("AKT_DEB"+StrZero(nY-1,3))) ) // nDebFim-nDebIni
				nMovPer :=  nMovCrd-nMovDeb
		    EndIf

			aAdd(aValor, nSldIni )
			aAdd(aValor, nMovCrd )
			aAdd(aValor, nMovDeb )
			aAdd(aValor, nMovPer )

        Next  //nY

	  	aAdd(aProcCub, {	cChave, ;
	  						aClone(aValor), ;
		  					oStructCube:aConcat[nNivel], ;
		  					oStructCube:aAlias[nNivel], ;
	  						oStructCube:aDescri[nNivel], ;
	  						cDescrAux,;
		  					1,;
		  					nNivel,;
	  						cChavOri,;
	  						lAuxSint/*oStructCube:aCondSint[nNivel]*/,;
	  						nPai,;
		  					.T.,;
		  					oStructCube:aDescCfg[nNivel],;
							Right(cChave, oStructCube:aTamNiv[nNivel]),;
							( nNivel  == oStructCube:nMaxNiveis ) })
	
		dbSelectArea(cArquivo)
		(cArquivo)->(dbSkip())
	
	EndDo	
	
	dbSelectArea(cArquivo)
	dbCloseArea()

Next // nX

ASORT(aProcCub,,,{|x,y|x[1]<y[1]})

Return

//Montagem da ParamBox
Static Function MyParamBox(cCubo,cEdtCubo)

Local aPcor320 := {}
Local aRet := {}
Local lRet := .F.
Local aPeriodos := {"1="+STR0013,"2="+STR0014,"3="+STR0015,"4="+STR0016,"5="+STR0017,"6="+STR0018,"7="+STR0019,"8="+STR0020} //"Semanal"###"Quinzenal"###"Mensal"###"Bimestral"###"Semestral"###"Anual"###"Diario"###"Trimestral"
Local aArea := GetArea()
Local cPerg := PadR("PCR320",Len(SX1->X1_GRUPO))

DEFAULT cCubo := MV_PAR01
DEFAULT cEdtCubo := ".T."

// Montagem do Parambox de Ativacao da aceleracão
aAdd(aPCOR320,{1,STR0021,cCubo ,"",'Vazio() .or. ExistCpo("AL1")',"AL1",cEdtCubo,0,.F.}) //"Codigo Cubo Gerencial"
aAdd(aPCOR320,{1,STR0022,Ctod("//"),"","","","",50,.F.}) //"Periodo De"
aAdd(aPCOR320,{1,STR0038,Ctod("//"),"","","","",50,.F.})//"Periodo Ate"
aAdd(aPCOR320,{2,STR0023,1,{"1="+STR0024,"2="+STR0025,"3="+STR0026,"4="+STR0027,"5="+STR0028},50,"",.F.})  //"Qual Moeda"###"Moeda 1"###"Moeda 2"###"Moeda 3"###"Moeda 4"###"Moeda 5"
aAdd(aPCOR320,{2,STR0029,1,aPeriodos,50,"",.F.}) //"Tipo Periodo"
aAdd(aPCOR320,{2,STR0030,2,{"1="+STR0031,"2="+STR0032},50,"",.F.}) //"Acumulado "###"Sim"###"Não"
aAdd(aPCOR320,{1,STR0033,Space(TamSX3("AL3_CODIGO")[1]),,'Vazio() .Or. ExistCpo("AL3")',"AL3",,2,.F.}) //"Configuracao do Cubo"
aAdd(aPCOR320,{2,STR0034,1,{"1="+STR0031,"2="+STR0032},50,"",.F.}) //"Editar Configuracoes Cubo"###"Sim"###"Não"
aAdd(aPCOR320,{2,STR0035,1,{"1="+STR0031,"2="+STR0032},50,"",.F.}) //"Considerar Zerados"###"Sim"###"Não"
aAdd(aPCOR320,{2,STR0036,1,{"1="+STR0031,"2="+STR0032},50,"",.F.}) //"Relat.Resumido"###"Sim"###"Não"

// Parametros da função Parambox()
// -------------------------------
// 1- Vetor com as configurações
// 2- Título da janela
// 3- Vetor passador por referencia que contém o retorno dos parâmetros
// 4- Code block para validar o botão Ok
// 5- Vetor com mais botões além dos botões de Ok e Cancel
// 6- Centralizar a janela
// 7- Se não centralizar janela coordenada X para início
// 8- Se não centralizar janela coordenada Y para início
// 9- Utiliza o objeto da janela ativa
//10- Nome do perfil se caso for carregar
//11- Salvar os dados informados por perfil	
//12- Salvar os dados informados por Usuario	
If ParamBox(aPCOR320,STR0037,@aRet,,,.T.,,,,"PCR320",.T.,.T.) //"Parâmetros..."
	aRet := AjRetParam(aRet,aPCOR320)
	aEval(aRet, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
	
	//nao retirar (serve para gravar corretamente os MV_PAR?? da Parambox - referente campos combo modificados)
	ParamSave(__cUserID+"_PCR320",aPCOR320,"1")
	  
	lRet := .T.
	If MV_PAR01 <> cCubo
		MV_PAR01 := cCubo
	EndIf

	// Grava as Respostas no SX1
	nX := 0
	SX1->(dbSetOrder(1)) // X1_GRUPO+X1_ORDEM
	SX1->(MsSeek(cPerg))
	While SX1->X1_GRUPO == cPerg .And. SX1->(!EOF())
		nX++
		xConteudo := &(SX1->X1_VAR01)
      If ValType(xConteudo) == "N"
			xConteudo := cValToChar(xConteudo)
		ElseIf ValType(xConteudo) == "D"
			xConteudo := DToC(xConteudo)
		EndIf
		RecLock("SX1",.F.)
		If !Empty(SX1->X1_DEF01) // Tipo de pergunta Choice
			xConteudo := Val(xConteudo)
			SX1->X1_PRESEL := 1 //MV_PAR da pergunta
			SX1->X1_DEF01  := aPcor320[nX,4,xConteudo]
			SX1->X1_DEFSPA1:= aPcor320[nX,4,xConteudo]
			SX1->X1_DEFENG1:= aPcor320[nX,4,xConteudo]
		Else
			SX1->X1_CNT01 :=  xConteudo //MV_PAR da pergunta 
		EndIf
		MsUnLock()
		SX1->(dbSkip())
	EndDo

Endif

RestArea(aArea)

Return lRet


Static Function AjRetParam(aRet,aParamBox)
Local nX	:= 1

IF ValType(aRet) == "A" .AND. Len(aRet) == Len(aParamBox)
	For nX := 1 to Len(aParamBox)
		If aParamBox[nX][1] == 1
			aRet[nX] := aRet[nX]
		ElseIf aParamBox[nX][1] == 2 .AND. ValType(aRet[nX]) == "C"
			aRet[nX] := aScan(aParamBox[nX][4],{|x| Alltrim(Subs(x,1,AT("=",x)-1)) == aRet[nX]})
		ElseIf aParamBox[nX][1] == 2 .AND. ValType(aRet[nX]) == "N"
			aRet[nX] := aRet[nX]
		Endif	
	Next nX
ENDIF

Return aRet

