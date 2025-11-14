#INCLUDE "pcor520.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE CELLTAMDATA 420

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PCOR520  ³ AUTOR ³ Edson Maricate        ³ DATA ³ 18/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Programa de impressao do demonstrativo saldo/Periodo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PCOR520                                                      ³±±
±±³_DESCRI_  ³ Programa de impressao do demonstrativo saldo/periodo         ³±±
±±³_FUNC_    ³ Esta funcao devera ser utilizada com a sua chamada normal a  ³±±
±±³          ³ partir do Menu do sistema.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOR520(aPerg)

Local aArea	  	:= GetArea()
Local lPrint	:=	.T.

Private oReport
Private aPeriodos := {}
private nHeight	:= 0 // Tamanho total em Pixel de um nivel do cubo
Default aPerg 	  := {}

If FindFunction("TRepInUse") .And. TRepInUse()
	If Len(aPerg) == 0
		lPrint := MyParamBox()
	Else
		aEval(aPerg, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})
	EndIf
	If lPrint
		If MV_PAR05 == 7 //OPCAO DIARIO NAO IMPRIME EM R4
		   Aviso(STR0056, STR0058, {"Ok"})//"Atencao"###"Período diario não imprime em modo personalizavel. Utilize modulo não personalizavel se necessario."  
		Else		
			aPeriodos := PcoRetPer( MV_PAR02/*dIniPer*/, MV_PAR03/*dFimPer*/, Str(MV_PAR05,1)/*cTipoPer*/, MV_PAR06==1/*lAcumul*/)
			If Len(aPeriodos) > 0
				If Len(aPeriodos) > 100
				   Aviso(STR0056, STR0059, {"Ok"})   //"Atencao"###"Consulta limitada a 100 periodos no maximo. Verifique a periodicidade."  
				Else
		   			oReport := PCOR520Def( MV_PAR01 )	// Codigo do Cubo
					oReport:PrintDialog()
				EndIf
			EndIf
		EndIf
	Endif
Else
	Return PCOR520R3(aPerg)
EndIf
	
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOR520Defº Autor ³ Gustavo Henrique   º Data ³  12/06/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do cubo em que o relatorio deve ser impressoº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOR520Def( cCubo )

Local cReport	:= "PCOR520" 	// Nome do relatorio
Local aNiveis	:= {}
Local aSections := {}
            
Local nTotSec	:= 0
Local nTotPer	:= 0
Local nSection	:= 1	// Contador de secoes
Local nSldPer	:= 1	// Contador de celulas de saldos por periodo
Local nX, nSections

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
oReport := TReport():New( cReport, STR0001,'PCR520', { |oReport| PrintReport( oReport, aNiveis, aSections ) }, STR0024 ) // "Cubos Comparativos - Demonstrativo de Saldos por Periodo" ### "Este relatorio ira imprimir o Cubos Comparativos - Demonstrativo de Saldos por Periodo de acordo com os parâmetros solicitados pelo usuário. Para mais informações sobre este relatorio consulte o Help do Programa ( F1 )."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as secoes do relatorio a partir dos niveis do cubo selecionado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := PCOTRCubo( @oReport, cCubo, @aNiveis, @aSections )

oReport:ParamReadOnly()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as secoes especificas do relatorio                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotSec := Len( aSections )
nTotPer := Len( aPeriodos )

For nSection := 1 To nTotSec
	TRCell():New( aSections[nSection], "MOVIMENTOS", /*Alias*/, STR0026 /*Titulo*/, /*Picture*/, 20/*Tamanho*/, .T. )	// "Movimentos"
	For nSldPer := 1 To nTotPer
		TRCell():New( aSections[nSection], aPeriodos[ nSldPer ],/*Alias*/, aPeriodos[ nSldPer ] /*Titulo*/,"@E 999,999,999,999.99"/*Picture*/,Len(aPeriodos[ nSldPer ])/*Tamanho*/,.T.,/*{||}*/,"RIGHT",,"RIGHT")
	Next nSldPer
Next nSection

oDescComp := TRSection():New( oReport, STR0025 )	// "Comparativo entre configurações" 

TRCell():New( oDescComp, "DESCRI_COMP1",/*Alias*/,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/)
TRCell():New( oDescComp, "DESCRI_COMP2",/*Alias*/,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/)

oDescComp:SetHeaderPage()

nSections	:= Len( aSections )		// Total de secoes desconsiderando a ultima referente ao grupo de perguntas

For nX := 1 To nSections
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tamanho das celulas de codigo e descricao do nivel do cubo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSections[nX]:Cell(aNiveis[nX,2]):SetSize( 25, .F. )
	aSections[nX]:Cell(aNiveis[nX,3]):SetSize( 40, .F. )
	aSections[nX]:Cell(aNiveis[nX,3]):SetLineBreak()

Next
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
Static Function PrintReport( oReport, aNiveis, aSections )

Local nX			:= 1
Local lInc			:= .F.
Local cConfig1		:= ""
Local cConfig2		:= ""

Local aAcessoCfg_1
Local aAcessoCfg_2

Local aProcCube := {}
Local aConfig 	:= {}
Local cCodCube
Local cCfg_1
Local cCfg_2
Local oStructCube_1
Local oStructCube_2
Local aParametros
Local lZerado
Local lEditCfg1
Local lEditCfg2
Local cWhereTpSld_1
Local cWhereTpSld_2
Local dDataIni, dDataFim, lAcumul, nTpPer
Local aPerAux := {}

Local nMoeda
Local lContinua := .T.

Private aSavPar		:= {}
Private aProcessa	:= {}
Private aProcComp	:= {}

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
07 - Configuracao do Cubo-1 ?
08 - Editar Configuracoes Cubo-1 ?
09 - Configuracao do Cubo-2 ?
10 - Editar Configuracoes Cubo-2 ?
11 - Considera Zerados ?
12 - Total Geral no Resumo ?
13 - Considerar Cfg. 1 Cubo ?
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva parametros para nao conflitar com parambox                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSavPar   := { MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10, MV_PAR11, MV_PAR12, MV_PAR13 }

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

cCfg_2 := MV_PAR09
lEditCfg2 := ( MV_PAR10 == 1 )

lZerado := ( MV_PAR11 == 1 )

If SuperGetMV("MV_PCOCNIV",.F., .F.)

	//modo utilizando querys para buscar os saldos nas datas em bloco
	//verificar se usuario tem acesso as configuracoes do cubo
	aAcessoCfg_1 := PcoVer_Acesso( cCodCube, cCfg_1 )  	//retorna posicao 1 (logico) .T. se tem acesso
	   													//							.F. se nao tem
	   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
	lContinua := aAcessoCfg_1[1]
	
	If lContinua 
		aAcessoCfg_2 := PcoVer_Acesso( cCodCube, cCfg_2 )  	//retorna posicao 1 (logico) .T. se tem acesso
	   												   		//							.F. se nao tem
		   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
		lContinua := aAcessoCfg_2[1]

	EndIf

	If ! lContinua

		Aviso(STR0056, STR0057,{"Ok"}) //"Atencao"###"Usuario sem acesso ao relatorio. Verifique as configuracoes."

	Else
	

		oStructCube_1 := PcoStructCube( cCodCube, cCfg_1 )
				
		If Empty(oStructCube_1:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
			lContinua := .F.
		EndIf
	                
		If lContinua

			PcoRetPer( aSavPar[02]-1/*dIniPer*/, aSavPar[03]/*dFimPer*/, Str(aSavPar[05],1)/*cTipoPer*/, aSavPar[06]==1/*lAcumul*/, aPerAux)
	
			lContinua := Len(aPerAux) > 0
			
			If lContinua

				//monta array aParametros para ParamBox
				aParametros := PcoParametro( oStructCube_1, lZerado, aAcessoCfg_1[1]/*lAcesso*/, aAcessoCfg_1[2]/*nDirAcesso*/ )
		
		        //exibe parambox para edicao ou visualizacao
				Pco_aConfig(aConfig, aParametros, oStructCube_1, lEditCfg1/*lViewCfg*/, @lContinua)
					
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
					
			EndIf

			aEval(aSavPar, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})  //Pergunte( "PCR520" , .F. )
					
		EndIf

		If lContinua

			oStructCube_2 := PcoStructCube( cCodCube, cCfg_2 )
				
			If Empty(oStructCube_2:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
				lContinua := .F.
			EndIf
	                
			If lContinua
	
				//monta array aParametros para ParamBox
				aParametros := PcoParametro( oStructCube_2, lZerado, aAcessoCfg_2[1]/*lAcesso*/, aAcessoCfg_2[2]/*nDirAcesso*/ )
		
		        //exibe parambox para edicao ou visualizacao
				Pco_aConfig(aConfig, aParametros, oStructCube_2, lEditCfg1/*lViewCfg*/, @lContinua)
						
				If lContinua
					lZerado	:=	aConfig[Len(aConfig)-1]          //penultimo informacao da parambox (check-box)
					lSintetica	:=	aConfig[Len(aConfig)]        //ultimo informacao da parambox (check-box)
					//veja se tipo de saldo inicial e final eh o mesmo e se nao ha filtro definido neste nivel
					cWhereTpSld_2 := ""
					If oStructCube_2:nNivTpSld > 0 .And. ;
						oStructCube_2:aIni[oStructCube_2:nNivTpSld] == oStructCube_2:aFim[oStructCube_2:nNivTpSld] .And. ;
						Empty(oStructCube_2:aFiltros[oStructCube_2:nNivTpSld])
							cWhereTpSld_2 := " AKT.AKT_TPSALD = '" + oStructCube_2:aIni[oStructCube_2:nNivTpSld] + "' AND "
					EndIf								
							
					aProcCube := { aPerAux, oStructCube_2, aAcessoCfg_2, lZerado, lSintetica, cWhereTpSld_2, lAcumul}
		
					aProcComp := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						
				EndIf
			
			EndIf

			aEval(aSavPar, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})  //Pergunte( "PCR520" , .F. )
			
		EndIf	
		
	EndIf

Else

	//modo atual utilizando a funcao pcoruncube()
	//processamento do relatorio
	aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor520Sld", aSavPar[7], aSavPar[8] , (aSavPar[11]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
	aProcComp := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor520Sld", aSavPar[9], aSavPar[10], (aSavPar[11]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
	
EndIf	

AL3->( dbSetOrder( 1 ) )

If Len(aProcessa) > 0
	cConfig1 := aProcessa[1,13]
Else
	AL3->( MsSeek( xFilial("AL3") + MV_PAR07 ) )
	cConfig1 := AllTrim(AL3->AL3_DESCRI)
Endif

If Len(aProcComp) > 0
	cConfig2 := aProcComp[1,13]
Else
	AL3->( MsSeek( xFilial("AL3") + MV_PAR09 ) )
	cConfig2 := AllTrim(AL3->AL3_DESCRI)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona no aProcessa de origem as chaves de cubo so existem no destino                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aProcComp)
	If aScan(aProcessa,{|x| x[9]== aProcComp[nX][9]}) == 0
		AAdd(aProcessa,aClone(aProcComp[nX]))
		aProcessa[Len(aProcessa),13] := cConfig1
		aFill(aProcessa[Len(aProcessa),2],0)
		lInc := .T.
	Endif
Next	

If lInc
	aSort(aProcessa,,,{|x,y| x[9]<y[9]})
Endif

R520Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, cConfig1, cConfig2 )
	
Return      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R520Imp  ºAutor  ³ Gustavo Henrique   º Data ³  14/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Imprime os relatorios nas opcoes do parametro MV_PAR10     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPO1 - Objeto TReport para impressao                      º±±
±±º          ³ EXPA2 - Array com os valores por periodo                   º±±
±±º          ³ EXPA3 - Array com os objetos das secoes                    º±±
±±º          ³ EXPA4 - Array com os niveis do cubo selecionado            º±±
±±º          ³ EXPA5 - Array com os periodos selecionados para impressao  º±±
±±º          ³ EXPC6 - Descricao da 1a. configuracao de cubo (mv_par07)   º±±
±±º          ³ EXPC7 - Descricao da 2a. configuracao de cubo (mv_par09)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R520Imp( oReport, aProcessa, aSections, aNiveis, aPeriodos, cConfig1, cConfig2 )

Local nX		:= 1					// Contador generico
Local nLinImp	:= 0
Local nNivAtu 	:= 0
Local nTotLin	:= 0
Local nLoop		:= 1                             
Local nPerAtu	:= 0
Local nPosComp	:= 0					// Posicao do aProcessa no aPosComp
Local nSections	:= Len( aSections )		// Total de secoes desconsiderando a ultima referente ao grupo de perguntas
Local nTotRecs	:= Len( aProcessa )
Local nTotPer	:= Len( aPeriodos )		// Total de periodos

Local lChangeNiv:= .T.					// Indica se houve troca de nivel durante a impressao do relatorio

Local bShowCod	:= { ||		aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):ShowHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Show() } 
							
Local bShowDes	:= { ||		aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):ShowHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):Show() }

Local bHideCod	:= { |lParam|	aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):HideHeader(),;
								If( lParam, .T., aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Hide() ) }
							
Local bHideDes	:= { || 	aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):HideHeader(),;
							aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 3 ] ):Hide() }

Local aLinTit	:= {	STR0005,;	//"Saldo Inicial (A1): "
						STR0006,;	//"Saldo Inicial (A2): "
						STR0007,;	//"Diferenca (A1-A2):"
						STR0008,;	//"Dif. (A2/A1 %):"
						STR0009,;	//"Mov.Credito (C1):"
						STR0010,;	//"Mov.Credito (C2):"
						STR0011,;	//"Diferenca (C1-C2):"
						STR0012,;	//"Dif. (C2/C1 %):"
						STR0013,;	//"Mov.Debito (D1)"
						STR0014,;	//"Mov.Debito (D2)"
						STR0015,;	//"Diferenca (D1-D2):"
						STR0016,;	//"Dif. (D2/D1 %):"
						STR0017,;	//"Res.Mov.(C1 - D1):"
						STR0018,;	//"Res.Mov.(C2 - D2):"
						STR0019,;	//"Diferenca Res.:"
						STR0020 } 	//"Dif. Res. (%):"

If nTotRecs > 0

	aEval(aSavPar, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})  ////Pergunte("PCR520",.F.)

	If MV_PAR05 > 5 
		MV_PAR05 := Str(MV_PAR05)  //necessario pois nao vai encontrar a opcao no combo no pergunte qdo maior que 5
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza conteudo das celulas com o valor que deve ser impresso a partir do array aProcessa ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To nSections
	    
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza conteudo das colunas codigo e descricao                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSections[nX]:Cell(aNiveis[nX,2]):SetBlock( { || If( nLinImp == 1 .And. lChangeNiv, aNiveis[aProcessa[nLoop,8],5], aProcessa[nLoop,9] ) } )
		aSections[nX]:Cell(aNiveis[nX,3]):SetBlock( { || aProcessa[nLoop,6]  } )
	
		aSections[nX]:SetRelation( { || xFilial( aNiveis[nLoop][1] ) + aProcessa[nLoop,14] }, aNiveis[nLoop][1], 3, .T. )
		aSections[nX]:SetAutoSize(.T.)
	
	Next
	
	oReport:Section(2):Cell("DESCRI_COMP1"):SetTitle( STR0021 + cConfig1 +" (1)" )	// "COMPARATIVO ENTRE A CONFIGURACAO: "
	oReport:Section(2):Cell("DESCRI_COMP2"):SetTitle( STR0022 + cConfig2 +" (2)" )	// " E A CONFIGURAÇÃO: "
	
	oReport:SetLandScape()
	oReport:SetMeter( nTotRecs )
	
	Do While !oReport:Cancel() .And. nLoop <= nTotRecs
	                                         
		If oReport:Cancel()  
			oReport:PrintText(STR0021) //"Impressao cancelada pelo operador..."
			Exit
		EndIf
	
		oReport:IncMeter()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza impressao da secao atual, caso for maior que a proxima secao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nNivAtu <> aProcessa[nLoop,8] 
			For nX := nNivAtu To aProcessa[nLoop,8] Step - 1
				aSections[nNivAtu]:Finish()
			Next nX	
	  	EndIf
	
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

 		If nLoop>1
	 		If oReport:GetOrientation()==1
		 		 If (oReport:nRow - nHeight) > 2853
		 		 	oReport:EndPage()
		 		 EndIf
	 		Else
		 		 If (oReport:nRow - nHeight) > 1553
		 		 	oReport:EndPage()
		 		 EndIf 			
	 		EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime o nome do nivel da chave do cubo na 1a. linha e o detalhe da chave na 2a.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	If nLoop==1
		 	nHeight := oReport:nRow
	 	EndIf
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
	
				If !lChangeNiv
					aSections[ nNivAtu ]:Cell( aNiveis[ nNivAtu, 2 ] ):Show()
				EndIf
				Eval( bShowDes )			
				
				R520ImpDet(	oReport, aSections, aPeriodos, aNiveis, { bHideCod, bHideDes },;
							nNivAtu, nTotPer, nLoop, aLinTit )
	 				
	 		EndIf
	
	 	Next nLinImp    
	    
   	 	If nLoop==1
		 	nHeight := oReport:nRow - nHeight
	 	EndIf
	    
		nLoop ++
		
	EndDo        
	
	For nX := nNivAtu To 1 Step -1
		aSections[ nX ]:Finish()
	Next nX

EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ R520ImpDetºAutor  ³ Gustavo Henrique   º Data ³  14/06/06  º±±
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
±±º          ³ EXPN9 - Array com os titulos das linhas de movimentos      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R520ImpDet(	oReport, aSections, aPeriodos, aNiveis, aHide,;
							nNivAtu, nTotPer, nLoop, aLinTit )

Local cBlock	:= ""				// Bloco de codigo com a expressa para impressao do conteudo das celulas
Local cPosProc	:= ""				// Posicao no aProcessa
Local cPosComp	:= ""				// Posicao no aProcComp
Local cValProc	:= ""				// Valor do aProcessa ou aProcComp

Local aCelHide	:= {}

Local nPerAtu	:= 1				// Contador de periodo atual
Local nColPer	:= 1				// Contador das colunas referentes ao periodo de cada linha de movimento
Local nLinMov	:= 1				// Contador de linhas de movimento
Local nLinTit	:= 1				// Contador de linhas de titulo dos movimentos
Local nBlocoImp	:= 1				// Bloco de impressao atual. Total de 4 blocos cada um com 4 linhas de movimento 
Local nLenTit	:= Len( aLinTit )	// Tamanho dos titulos das 4 linhas de movimentos
Local nPosComp	:= 0				// Posicao do aProcessa no aPosComp

Local nX		:= 1		// Contador generico

nPosComp := aScan(aProcComp, { |x| x[1] == aProcessa[nLoop][1] })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia impressao na 3a. coluna subsequente as colunas de codigo e descricao do nivel do cubo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):Enable()

For nPerAtu := 1 To nTotPer Step 4
                    
	aCelHide 	:= {}
	nBlocoImp 	:= 1
	
	For nLinTit := 1 To nLenTit Step 4

		For nLinMov := 1 To 4		// Linhas de movimentos 
	                                                     
			aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):SetValue( aLinTit[ nLinMov + (nLinTit-1) ] )
	
			For nColPer := nPerAtu To (nPerAtu + 3)		// Total de 4 colunas para periodos
	                            
				If nColPer <= nTotPer             
                        
   					cPosProc := AllTrim( Str( nLoop ) )
   					cPosComp := AllTrim( Str( nPosComp ) ) 
    				cValProc := AllTrim( Str( nBlocoImp + ( 4 * ( nColPer-1 ) ) ) )

					Do Case
			    
									Case nLinMov == 1	// Movimento 1 - Ex.: Mov.Credito (C1)

							If  Val(cValProc) <= Len(aProcessa[Val(cPosProc),2])
			 					cBlock := "{ || aProcessa[ " + cPosProc + ", 2, " + cValProc + " ] }"
							Else
				 				cBlock := "{ || 0 }"             
							EndIf	

									Case nLinMov == 2	// Movimento 2 - Ex.: Mov.Credito (C2)
							If nPosComp > 0 .And. Val(cValProc) <= Len(aProcComp[Val(cPosComp),2]) 
				 				cBlock := "{ || aProcComp[ " + cPosComp + ", 2, " + cValProc + " ] }"
							Else
				 				cBlock := "{ || 0 }"             
							EndIf	
						
									Case nLinMov == 3	// Movimento 1-Movimento 2 - Ex.: Diferenca (C1-C2)
							If nPosComp > 0 .And. Val(cValProc) <= Len(aProcessa[Val(cPosProc),2]) .And. Val(cValProc) <= Len(aProcComp[Val(cPosComp),2])   
				 				cBlock := "{ || aProcessa[ "+cPosProc+", 2, "+cValProc+" ] - aProcComp[ "+cPosComp+", 2, "+cValProc+" ] }"
							Else
								If  Val(cValProc) <= Len(aProcessa[Val(cPosProc),2]) 
					 				cBlock := "{ || aProcessa[ "+cPosProc+", 2, "+cValProc+" ] }"
								Else
				 					cBlock := "{ || 0 }"
				 				EndIf             
							EndIf	
						
									Case nLinMov == 4	// Movimento 2/Movimento 1 - Ex.: Dif. (C2/C1 %)
							If nPosComp > 0 .And. Val(cValProc) <= Len(aProcessa[Val(cPosProc),2]) .And. Val(cValProc) <= Len(aProcComp[Val(cPosComp),2])  
				 				cBlock := "{ || aProcComp[ "+cPosComp+", 2, "+cValProc+" ] / aProcessa[ "+cPosProc+", 2, "+cValProc+" ] * 100 }"
							Else
				 				cBlock := "{ || 0 }"             
							EndIf	
						
					EndCase

					aSections[ nNivAtu ]:Cell( aPeriodos[ nColPer ] ):SetBlock( MontaBlock( cBlock ) )
                                                    
					If nLinMov == 1                           
		 				aSections[ nNivAtu ]:Cell( aPeriodos[ nColPer ] ):Enable()
						AAdd( aCelHide, aPeriodos[ nColPer ] )
					EndIf
                                                     		
	 			EndIf

		 	Next nColPer
	                        
			If nLinTit == 1 .And. nLinMov == 1
				aSections[ nNivAtu ]:PrintHeader()
			EndIf

			aSections[ nNivAtu ]:PrintLine()
                 
			If nLinMov == 1
	            Eval( aHide[1], .F. )
				Eval( aHide[2] )
				aSections[ nNivAtu ]:Cell( "MOVIMENTOS" ):HideHeader()
			EndIf
	                
		Next nLinMov
		                                     
		nBlocoImp ++
		
        oReport:ThinLine()
		
	Next nLinTit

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
------------------------------------------------------- RELEASE 3 --------------------------------------------------------------
*/



/*/
_F_U_N_C_ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ PCOR520R3³ AUTOR ³ Edson Maricate        ³ DATA ³ 18/02/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Programa de impressao do demonstrativo saldo/Periodo         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PCOR520                                                      ³±±
±±³_DESCRI_  ³ Programa de impressao do demonstrativo saldo/periodo         ³±±
±±³_FUNC_    ³ Esta funcao devera ser utilizada com a sua chamada normal a  ³±±
±±³          ³ partir do Menu do sistema.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOR520R3(aPerg)
Local aArea		:= GetArea()
Local lOk		:= .F.
Local lEnd	:= .F.
Local nX	:=	1
Local lInc	:=	.F.

Local aAcessoCfg_1
Local aAcessoCfg_2

Local aProcCube := {}
Local aConfig 	:= {}
Local cCodCube
Local cCfg_1
Local cCfg_2
Local oStructCube_1
Local oStructCube_2
Local aParametros
Local lZerado
Local lEditCfg1
Local lEditCfg2
Local cWhereTpSld_1
Local cWhereTpSld_2
Local dDataIni, dDataFim, lAcumul, nTpPer
Local aPerAux := {}

Local nMoeda
Local lContinua := .T.

Private aSavPar		:= {}
Private aProcessa	:= {}
Private aProcComp	:= {}
Private cCadastro := STR0001 //"Cubos Comparativos - Demonstrativo de Saldos por Periodo"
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
07 - Configuracao do Cubo-1 ?
08 - Editar Configuracoes Cubo-1 ?
09 - Configuracao do Cubo-2 ?
10 - Editar Configuracoes Cubo-2 ?
11 - Considera Zerados ?
12 - Total Geral no Resumo ?
13 - Considerar Cfg. 1 Cubo ?
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva parametros para nao conflitar com parambox                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSavPar   := { MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10, MV_PAR11, MV_PAR12, MV_PAR13 }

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

cCfg_2 := MV_PAR09
lEditCfg2 := ( MV_PAR10 == 1 )

lZerado := ( MV_PAR11 == 1 )

aPeriodos := PcoRetPer(aSavPar[2]/*dIniPer*/, aSavPar[3]/*dFimPer*/, Str(aSavPar[5],1)/*cTipoPer*/, aSavPar[6]==1/*lAcumul*/)

If SuperGetMV("MV_PCOCNIV",.F., .F.)

	//modo utilizando querys para buscar os saldos nas datas em bloco
	//verificar se usuario tem acesso as configuracoes do cubo
	aAcessoCfg_1 := PcoVer_Acesso( cCodCube, cCfg_1 )  	//retorna posicao 1 (logico) .T. se tem acesso
	   													//							.F. se nao tem
	   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
	lContinua := aAcessoCfg_1[1]
	
	If lContinua 
		aAcessoCfg_2 := PcoVer_Acesso( cCodCube, cCfg_2 )  	//retorna posicao 1 (logico) .T. se tem acesso
	   												   		//							.F. se nao tem
		   													//        posicao 2 - Nivel acesso (0-Bloqueado 1-Visualiza 2-altera 
		lContinua := aAcessoCfg_2[1]

	EndIf

	If ! lContinua

		Aviso(STR0056, STR0057,{"Ok"}) //"Atencao"###"Usuario sem acesso ao relatorio. Verifique as configuracoes."

	Else
	

		oStructCube_1 := PcoStructCube( cCodCube, cCfg_1 )
				
		If Empty(oStructCube_1:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
			lContinua := .F.
		EndIf
	                
		If lContinua

			PcoRetPer( aSavPar[02]-1/*dIniPer*/, aSavPar[03]/*dFimPer*/, Str(aSavPar[05],1)/*cTipoPer*/, aSavPar[06]==1/*lAcumul*/, aPerAux)
	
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
	
				aProcessa := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
					
			EndIf
		
		EndIf

		If lContinua

			oStructCube_2 := PcoStructCube( cCodCube, cCfg_2 )
				
			If Empty(oStructCube_2:aAlias)  //se estiver vazio eh pq a estrutura nao esta correta
				lContinua := .F.
			EndIf
	                
			If lContinua
	
				//monta array aParametros para ParamBox
				aParametros := PcoParametro( oStructCube_2, lZerado, aAcessoCfg_2[1]/*lAcesso*/, aAcessoCfg_2[2]/*nDirAcesso*/ )
		
		        //exibe parambox para edicao ou visualizacao
				Pco_aConfig(aConfig, aParametros, oStructCube_2, lEditCfg1/*lViewCfg*/, @lContinua)
						
				If lContinua
					lZerado	:=	aConfig[Len(aConfig)-1]          //penultimo informacao da parambox (check-box)
					lSintetica	:=	aConfig[Len(aConfig)]        //ultimo informacao da parambox (check-box)
					//veja se tipo de saldo inicial e final eh o mesmo e se nao ha filtro definido neste nivel
					cWhereTpSld_2 := ""
					If oStructCube_2:nNivTpSld > 0 .And. ;
						oStructCube_2:aIni[oStructCube_2:nNivTpSld] == oStructCube_2:aFim[oStructCube_2:nNivTpSld] .And. ;
						Empty(oStructCube_2:aFiltros[oStructCube_2:nNivTpSld])
							cWhereTpSld_2 := " AKT.AKT_TPSALD = '" + oStructCube_2:aIni[oStructCube_2:nNivTpSld] + "' AND "
					EndIf								
							
					aProcCube := { aPerAux, oStructCube_2, aAcessoCfg_2, lZerado, lSintetica, cWhereTpSld_2, lAcumul}
		
					aProcComp := PcoProcCubo(aProcCube, nMoeda, Len(aPerAux)/*nQtdVal*/)
						
				EndIf
			
			EndIf
	    
		EndIf	
		
	EndIf

Else

	//modo atual utilizando a funcao pcoruncube()
	//processamento do relatorio
	aProcessa := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor520Sld", aSavPar[7], aSavPar[8], (aSavPar[11]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
	aProcComp := PcoRunCube(aSavPar[1], Len(aPeriodos)*4, "Pcor520Sld", aSavPar[9], aSavPar[10], (aSavPar[11]==1), /*aNiveis*/,/*aFilIni*/,/*aFilFim*/,/*lReserv*/, /*aCfgCube*/,/*lProcessa*/,.T./*lVerAcesso*/)
	
EndIf	

If lOk
	AL3->( dbSetOrder( 1 ) )
	
	If Len(aProcessa) > 0
		cConfig1 := aProcessa[1,13]
	Else
		AL3->( MsSeek( xFilial("AL3") + MV_PAR07 ) )
		cConfig1 := AllTrim( AL3->AL3_DESCRI )
	Endif
	
	If Len(aProcComp) > 0
		cConfig2 := aProcComp[1,13]
	Else
		AL3->( MsSeek( xFilial("AL3") + MV_PAR09 ) )
		cConfig2 := AllTrim( AL3->AL3_DESCRI )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona no aProcessa de origem as chaves de cubo so existem no destino                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aProcComp)
		If aScan(aProcessa,{|x| x[9]== aProcComp[nX][9]}) == 0
			AAdd(aProcessa,aClone(aProcComp[nX]))
			aProcessa[Len(aProcessa),13] := cConfig1
			aFill(aProcessa[Len(aProcessa),2],0)
			lInc	:=	.T.
		Endif
	Next	
	
	If lInc
		aSort(aProcessa,,,{|x,y| x[9]<y[9]})
	Endif

	RptStatus( {|lEnd| PCOR520Imp(@lEnd,oPrint,aProcessa, aProcComp, cConfig1, cConfig2)})
	PcoPrtEnd(oPrint)
EndIf

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Pcor520Sld³ Autor ³ Edson Maricate        ³ Data ³18/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de processamento do demonstrativo saldo / periodo.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pcor520Sld                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Pcor520Sld(cConfig,cChave)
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

	aRetIni := PcoRetSld(cConfig,cChave,dIni-1)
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
±±³Fun‡…o    ³Pcor520Imp³ Autor ³ Paulo Carnelossi      ³ Data ³23/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao do demonstrativo de saldos/periodo.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOR520Imp(lEnd)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd - Variavel para cancelamento da impressao pelo usuario³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Pcor520Imp(lEnd, oPrint, aProcessa, aProcComp, cConfig1, cConfig2)

Local nx, ny, nZ, nW, nCol, nAlvo
Local aCols, aCols1
Local cQuebra := ""
Local aColFix := { 10, 450, 1200 }
Local aTitFix := {STR0002, STR0003, STR0004} //"Codigo"###"Descricao"###"Movimentos"
Local aLinMov  := {STR0005, ;  //"Saldo Inicial (A1): "
					STR0006, ;  //"Saldo Inicial (A2): "
					STR0007, ;  //"Diferenca (A1-A2):"
					STR0008, ;  //"Dif. (A2/A1 %):"
					STR0009, ; //"Mov.Credito (C1):"
					STR0010, ; //"Mov.Credito (C2):"
					STR0011, ;  //"Diferenca (C1-C2):"
					STR0012, ;  //"Dif. (C2/C1 %):"
					STR0013, ; //"Mov.Debito (D1)"
					STR0014, ; //"Mov.Debito (D2)"
					STR0015, ; //"Diferenca (D1-D2):"
					STR0016, ; //"Dif. (D2/D1 %):"
					STR0017, ; //"Res.Mov.(C1 - D1):"
					STR0018, ; //"Res.Mov.(C2 - D2):"
					STR0019, ; //"Diferenca Res.:"
					STR0020} //"Dif. Res. (%):"

Local bLinMov  := {/*"Saldo Inicial (A1): "*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna] }, ;
				   /*"Saldo Inicial (A2): "*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna] }, ;
					/*"Diferenca (A1-A2):"*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna] - aImprFinal[nBlocoImp][2][nLinha][nColuna] }, ;
					/*"Dif. (A2/A1 %):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna] / aImprFinal[nBlocoImp][1][nLinha][nColuna] * 100 }, ;
					/*"Mov.Credito (C1):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna]}, ;
					/*"Mov.Credito (C2):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna]}, ;
					/*"Diferenca (C1-C2):"*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna] - aImprFinal[nBlocoImp][2][nLinha][nColuna] }, ;
					/*"Dif. (C2/C1 %):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna] / aImprFinal[nBlocoImp][1][nLinha][nColuna] * 100 }, ;
					/*"Mov.Debito (D1)"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna]}, ;
					/*"Mov.Debito (D2)"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna]}, ;
					/*"Diferenca (D1-D2):"*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna] - aImprFinal[nBlocoImp][2][nLinha][nColuna] }, ;
					/*"Dif. (D2/D1 %):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna] / aImprFinal[nBlocoImp][1][nLinha][nColuna] * 100 }, ;
					/*"Res.Mov.(C1 - D1):"*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna]}, ;
					/*"Res.Mov.(C2 - D2):"*/	{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna]}, ;
					/*"Diferenca Res.:"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][1][nLinha][nColuna] - aImprFinal[nBlocoImp][2][nLinha][nColuna] }, ;
					/*"Dif. Res. (%):"*/		{|nBlocoImp,nLinha,nColuna| aImprFinal[nBlocoImp][2][nLinha][nColuna] / aImprFinal[nBlocoImp][1][nLinha][nColuna] * 100 } }

Local aColAux := {}
Local aColunas := {}
Local aAuxCol, aImprFinal
Local nColuna, nLinha, nTamLin := 50
Local nBlocoImp, nPosComp
Local nTotRecs := Len(aProcessa)

If nTotRecs > 0

	aEval(aSavPar, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})  ////Pergunte("PCR520",.F.)

	If Empty(aColunas)
		//configura o tamanho e os titulos das colunas
		aColAux := aClone(aColFix)
		aAuxTit := aClone(aTitFix)
		nCol := aColFix[3] + 350
	
		For nY := 1 TO Len(aPeriodos)
			If aColAux[Len(aColAux)] < 2800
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
	
	For nx := 1 To Len(aProcessa)
	
		nPosComp := ASCAN(aProcComp, { |x| x[1] == aProcessa[nx][1] })
	
		If PcoPrtLim(nLin+(nTamLin*(4*4)))     //sempre considerar o bloco para salto
			nLin := 200
			PcoPrtCab(oPrint)
			PcoPrtCol({20})
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0021+cConfig1+" (1) "+STR0022+cConfig2+" (2)",oPrint,1,2,/*RgbColor*/) // "COMPARATIVO ENTRE A CONFIGURACAO: " ### " E A CONFIGURAÇÃO: " 
			nLin+=45
			PcoPrtLine(PcoPrtPos(1),nLin)
			nLin+=25
		EndIf
		
		If cQuebra<>aProcessa[nx,3]
			nLin+= 25
			PcoPrtCol({10})
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aProcessa[nx,3],oPrint,1,2,/*RgbColor*/)
			nLin+=50
			cQuebra := aProcessa[nx,3]
		EndIf
	    
	    aAuxCol := {}
	    
		For nZ := 1 TO Len(aColunas)
			If nZ == 1 //diminuir 03 colunas fixas
				aAdd(aAuxCol, Len(aColunas[nZ][1])-3 )
			Else
				aAdd(aAuxCol, Len(aColunas[nZ][1])-1 )
			EndIf
		Next
		
		nProc := 1
		nAlvo := 0
		aImprFinal := {}
	    //linha de teste nao tirar //comentario
		//somente para popular o array aProcessa com numeros sequenciais para conferencia
		//AEVAL(aProcessa[nX][2],{|cX,nXyz| aProcessa[nx][2][nXyz]:=nXyz*3})
		//AEVAL(aProcComp[nX][2],{|cX,nXyz| aProcComp[nx][2][nXyz]:=nXyz})
	
	    //Quebra aProcessa[nx][2] em blocos de impressao
	    For nColuna := 1 TO Len(aAuxCol)
	    	nCols := aAuxCol[nColuna]
	    	nAlvo += (4*nCols) //4 LINHAS
	    	aCols := {}
	    	aCols1 := {}
	    	For nLinha:=1 TO 4  //4 LINHAS SALDO/CRED/DEB/CRED-DEB
	    	    aAdd(aCols, aClone(ARRAY(nCols)))
	    	    aFill(aCols[nLinha], 0)
	    	    aAdd(aCols1, aClone(ARRAY(nCols)))
	    	    aFill(aCols1[nLinha], 0)
	    	    For nW:=1 TO nCols
	    	    	aCols[nLinha][nW] := aProcessa[nX][2][nProc+(4*(nW-1))]  // 4 linhas por isto seq 4 e 4
	    	    	If nPosComp > 0
		    	    	aCols1[nLinha][nW] := aProcComp[nPosComp][2][nProc+(4*(nW-1))]  // 4 linhas por isto seq 4 e 4
	    	    	EndIf
	    	    Next
	    	    nProc++
	    	Next
	    	nProc := nAlvo+1
	    	aAdd(aImprFinal, { aClone(aCols), aClone(aCols1) } )
		Next
		
		If lEnd
			PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),30,STR0023,oPrint,2,1,RGB(230,230,230)) //"Impressao cancelada pelo operador..."
		Endif
		
		For nBlocoImp := 1 TO Len(aAuxCol)
		
			nColImp := 1   //imprime sempre na 1a. coluna
		
			//Verificar se quebra Pagina
		   	If PcoPrtLim(nLin+(nTamLin*(4*4)))        //sempre considerar o bloco para salto
		   		nLin := 200
				PcoPrtCab(oPrint)
				PcoPrtCol({20})		
				If  nPosComp > 0
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0021+aProcessa[nx,13]+" (1) "+STR0022+aProcComp[nPosComp,13]+" (2)",oPrint,1,2,/*RgbColor*/) // "COMPARATIVO ENTRE A CONFIGURACAO: " ### " E A CONFIGURAÇÃO: " 
				Else
					PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,STR0021+aProcessa[nx,13]+" (1) "+STR0022+" (2)",oPrint,1,2,/*RgbColor*/) // "COMPARATIVO ENTRE A CONFIGURACAO: " ### " E A CONFIGURAÇÃO: " 
				EndIf	
				nLin+=45
				PcoPrtLine(PcoPrtPos(1),nLin)
				nLin+=25
			EndIf
				
		    //impressao do cabecalho da linha detalhe
		  	aColAux := aClone(aColunas[nBlocoImp][1])
			If Len(aPeriodos)<4
				aAdd(aColAux, aColAux[Len(aColAux)] + CELLTAMDATA)
			EndIf
			PcoPrtCol(aColAux)
		    For nZ := 1 TO Len(aColunas[nBlocoImp][2])
		    	PcoPrtCell(PcoPrtPos(nZ), nLin, PcoPrtTam(nZ), 30, aColunas[nBlocoImp][2][nZ],oPrint,2,1,RGB(230,230,230))
			Next
	        nLin += 20
	        
			If nBlocoImp == 1  //no primeiro bloco imprime codigo/descricao da conta
				PcoPrtCell(PcoPrtPos(1),nLin,PcoPrtTam(1),60,aProcessa[nx,1],oPrint,1,2,/*RgbColor*/) 
				PcoPrtCell(PcoPrtPos(2),nLin,PcoPrtTam(2),60,aProcessa[nx,6],oPrint,1,2,/*RgbColor*/) 
				nColImp := Len(aColFix)  //qdo for o 1o. bloco impressao
			EndIf
			
	        //aqui imprime a linha detalhe (4 linhas SALDO CRE DEB CRE-DEB) para cada cubo
	        For nLinha := 1 TO 4
		        For nW:=1  TO 4
	    	    	PcoPrtCell(PcoPrtPos(nColImp),nLin,PcoPrtTam(nColImp),60,aLinMov[nLinha*4-(4-nW)],oPrint,1,2,/*RgbColor*/,"") 
	        		//imprime os valores de cada periodo do cubo 1
		 			For nColuna := 1 TO aAuxCol[nBlocoImp]
						PcoPrtCell(PcoPrtPos(nColuna+nColImp),nLin,PcoPrtTam(nColuna+nColImp),60,Transform(Eval(bLinMov[nLinha*4-(4-nW)],nBlocoImp,nLinha,nColuna), "@E 999,999,999,999.99"),oPrint,1,2,/*RgbColor*/,"",.T.,NIL,NIL,NIL,.F./*lNumero*/) 
					Next
					nLin += nTamLin
				Next
				If nLinha < 4
					PcoPrtLine(PcoPrtPos(nColImp), nLin)
				EndIf	
			Next
			
			nLin += 20
			
		Next
	    
	Next
	
EndIf

Return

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
			cDescrAux := ""
			lAuxSint := .F.		
		EndIf	
		
		aValor := {}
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
							PadR(cChave, nTamNiv),;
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
Static Function MyParamBox()

Local aPcor520 := {}
Local aRet := {}
Local lRet := .F.
Local aPeriodos := {"1="+STR0027,"2="+STR0028,"3="+STR0029,"4="+STR0030,"5="+STR0031,"6="+STR0032,"7="+STR0033,"8="+STR0034} //"Semanal"###"Quinzenal"###"Mensal"###"Bimestral"###"Semestral"###"Anual"###"Diario"###"Trimestral"
Local aArea := GetArea()
Local nX := 0
Local cPerg := PadR("PCR520",Len(SX1->X1_GRUPO))

// Montagem do Parambox de Ativacao da aceleracão
aAdd(aPCOR520,{1,STR0035,Space(2) ,"",'Vazio() .or. ExistCpo("AL1")',"AL1","",0,.F.}) //"Codigo Cubo Gerencial"
aAdd(aPCOR520,{1,STR0036 ,Ctod("//"),"","","","",50,.F.}) //"Periodo de"
aAdd(aPCOR520,{1,STR0055,Ctod("//"),"","","","",50,.F.}) //"Periodo Ate"
aAdd(aPCOR520,{2,STR0037 ,1,{"1="+STR0038,"2="+STR0039,"3="+STR0040,"4="+STR0041,"5="+STR0042},50,"",.F.}) //"Qual Moeda"###"Moeda 1"###"Moeda 2"###"Moeda 3"###"Moeda 4"###"Moeda 5"
aAdd(aPCOR520,{2,STR0043,1,aPeriodos,50,"",.F.}) //"Tipo Periodo"
aAdd(aPCOR520,{2,STR0044 ,2,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Acumulado "###"Sim"###"Não"
aAdd(aPCOR520,{1,STR0047,Space(Len(AL3->AL3_CODIGO)),,'Vazio() .Or. ExistCpo("AL3")',"AL3",,2,.F.}) //"Configuracao do Cubo-1"
aAdd(aPCOR520,{2,STR0048 ,1,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Editar Configuracoes Cubo-1"###"Sim"###"Não"
aAdd(aPCOR520,{1,STR0049,Space(Len(AL3->AL3_CODIGO)),,'Vazio() .Or. ExistCpo("AL3")',"AL3",,2,.F.}) //"Configuracao do Cubo-2"
aAdd(aPCOR520,{2,STR0050,1,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Editar Configuracoes Cubo-2"###"Sim"###"Não"
aAdd(aPCOR520,{2,STR0051,1,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Considera Zerados"###"Sim"###"Não"
aAdd(aPCOR520,{2,STR0052,1,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Total Geral no Resumo"###"Sim"###"Não"
aAdd(aPCOR520,{2,STR0053,1,{"1="+STR0045,"2="+STR0046},50,"",.F.}) //"Considerar Cfg. 1 Cubo"###"Sim"###"Não"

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
If ParamBox(aPCOR520,STR0054,@aRet,,,.T.,,,,"PCR520",.T.,.T.) //"Parâmetros..."
	aRet := AjRetParam(aRet,aPCOR520)
	aEval(aRet, {|x, y| &("MV_PAR"+StrZero(y,2)) := x})  
	
	//nao retirar (serve para gravar corretamente os MV_PAR?? da Parambox - referente campos combo modificados)
	ParamSave(__cUserID+"_PCR520",aPCOR520,"1")
	
	lRet := .T.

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
			SX1->X1_PRESEL := xConteudo //MV_PAR da pergunta
		Else
			SX1->X1_CNT01 :=  xConteudo //MV_PAR da pergunta 
		EndIf
		MsUnLock()
		SX1->(dbSkip())
	EndDo

Endif

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjRetParamºAutor  ³Alvaro Camillo Neto º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta as repostas do aParambox                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFA175                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

