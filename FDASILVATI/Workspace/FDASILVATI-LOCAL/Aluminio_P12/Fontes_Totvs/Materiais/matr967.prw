#INCLUDE "MATR967.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR967   ºAutor  ³Mary C. Hergert     º Data ³  07/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio dos valores de credito de IPTU nas notas fiscais  º±±
±±º          ³eletronicas de entrada de ISS de Sao Paulo - SP             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍíÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR967()

Local cTitulo	:= ""
Local cErro		:= ""
Local cSolucao	:= ""
Local cCampos	:= ""

Local oReport               

PRIVATE cPerg := "MTR967"

If SF1->(FieldPos("F1_NFELETR")) == 0
	cCampos +=  "F1_NFELETR - "
Endif
If SF1->(FieldPos("F1_EMINFE")) == 0
	cCampos +=  "F1_EMINFE - "
Endif
If SF1->(FieldPos("F1_HORNFE")) == 0
	cCampos += "F1_HORNFE - "
Endif
If SF1->(FieldPos("F1_CODNFE")) == 0
	cCampos += "F1_CODNFE - "
Endif
If SF1->(FieldPos("F1_CREDNFE")) == 0
	cCampos += "F1_CREDNFE - "
Endif
If SF2->(FieldPos("F2_NFELETR")) == 0
	cCampos += "F2_NFELETR - "
Endif
If SF2->(FieldPos("F2_EMINFE")) == 0
	cCampos += "F2_EMINFE - "
Endif
If SF2->(FieldPos("F2_HORNFE")) == 0
	cCampos += "F2_HORNFE - "
Endif
If SF2->(FieldPos("F2_CODNFE")) == 0
	cCampos += "F2_CODNFE - "
Endif
If SF2->(FieldPos("F2_CREDNFE")) == 0
	cCampos += "F2_CREDNFE - "
Endif
If SF3->(FieldPos("F3_NFELETR")) == 0
	cCampos += "F3_NFELETR - "
Endif
If SF3->(FieldPos("F3_EMINFE")) == 0
	cCampos += "F3_EMINFE - "
Endif
If SF3->(FieldPos("F3_HORNFE")) == 0
	cCampos += "F3_HORNFE - "
Endif
If SF3->(FieldPos("F3_CODNFE")) == 0
	cCampos += "F3_CODNFE - "
Endif
If SF3->(FieldPos("F3_CREDNFE")) == 0
	cCampos += "F3_CREDNFE - "
Endif
If AliasIndic("SFT")
	If SFT->(FieldPos("FT_NFELETR")) == 0
		cCampos += "FT_NFELETR - "
	Endif
	If SFT->(FieldPos("FT_EMINFE")) == 0
		cCampos += "FT_EMINFE - "
	Endif
	If SFT->(FieldPos("FT_HORNFE")) == 0
		cCampos += "FT_HORNFE - "
	Endif
	If SFT->(FieldPos("FT_CODNFE")) == 0
		cCampos += "FT_CODNFE - "
	Endif
	If SFT->(FieldPos("FT_CREDNFE")) == 0
		cCampos += "FT_CREDNFE - "
	Endif
Endif

If !AliasIndic("SFT") .Or. !Empty(cCampos)
	cTitulo 	:= STR0034 				//"Implementação não efetuada"	
	cErro		:= STR0035 				//"A implementação do processo da Nota "
	cErro		+= STR0036 				//"Fiscal Eletrônica não foi efetuada corretamente, "
	cErro		+= STR0037 				//"visto que existem tabelas e campos que "
	cErro		+= STR0038 				//"não estão disponíveis no dicionário de dados."
	If !AliasIndic("SFT")
		cErro		+= STR0042 			//"Tabela SFT "
	Endif
	cErro		+= STR0043 + cCampos 	//"Campos: "
	cSolucao	:= STR0039 				//"verifique a documentação que acompanha a rotina e "
	cSolucao	+= STR0040 				//"execute todos os procedimentos indicados e processe "
	cSolucao	+= STR0041 				//"esta rotina novamente."
	xMagHelpFis(cTitulo,cErro,cSolucao)
Else
	AjustaSx1(.T.)
	     
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressao                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport := ReportDef()
		oReport:PrintDialog()
	Else     
		MATR967R3()
	EndIf
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Mary C. Hergert        ³ Data ³06/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local aOrdem := {STR0018,STR0019} // "Fornecedor","Nota Fiscal Eletrônica"
Local oReport
Local oCredito                             
Local aFilterGC
Local cFunction:= "MethIsMemberOf"

oReport := TReport():New("MATR967",STR0001,CPERG, {|oReport| ReportPrint(oReport)},STR0002+STR0003) 	// "Relação de Créditos - Nota Fiscal Eletrônica"
																														// "Este programa irá imprimir uma relação com todos os documentos de entrada "
If FindFunction(cFunction)
	If !&cFunction.(oReport,"GetGClist")
		oReport:GetGClist(.F.)
    Endif
EndIf

oReport:SetTotalInLine(.F.)
oReport:SetLandscape()   
oReport:SetUseGC(.F.) // Remove botão da gestão de empresas pois conflita com a pergunta "Seleciona Filiais" 

Pergunte(CPERG,.F.)			
// AQUI, COLOCA O FOR PARA SABER DE QUAIS FILIAIS IMPRIMIR.

oCredito := TRSection():New(oReport,STR0004,{"SF1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) //"Crédito - NF-e"
oCredito:SetTotalInLine(.F.)                                                                        
TRCell():New(oCredito,"F1_FILIAL"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_NFELETR"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_SERIE"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_DTDIGIT"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_FORNECE"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_LOJA"		,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"A2_NOME"		,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Left(SA2->A2_NOME,40) })  
If SF1->(FieldPos("F1_NUMRPS")) > 0
	TRCell():New(oCredito,"F1_NUMRPS"  	,"SF1",STR0020 /*RPS*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
Else
	TRCell():New(oCredito,"F1_DOC"   	,"SF1",STR0020 /*RPS*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
Endif
 TRCell():New(oCredito,"F1_CODNFE"	,"SF1",STR0022 /*Cód. Verif.*/,"@R !!!!-!!!!",/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_EMINFE"	,"SF1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oCredito,"F1_CREDNFE"	,"SF1",STR0021 /*Val. Crédito*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  

oCredito:Cell("F1_FILIAL"):Disable()

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Mary C. Hergert        ³ Data ³07/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

Local cAliasSF1 := "SF1"

Local nX        := 0             
Local nOrdem    := oReport:Section(1):GetOrder() 

Local oCredito	:= oReport:Section(1)
Local oBreak
Local oBreakFil

Local cNomeFil	 :=""
Local nForFilial := 0
Local aFilsCalc  := {} 
Local lFiliais   := Iif( MV_PAR05==1 , .T. , .F. ) 
Local lFilAgl    := Iif( MV_PAR06==1 , .T. , .F. )

#IFDEF TOP
	Local cNumRPS	:= Iif(SF1->(FieldPos("F1_NUMRPS")) > 0,"%,F1_NUMRPS%","%%")
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicio da impressao do fluxo do relatório                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SM0->( DbSeek( cEmpAnt + cFilAnt ) ) 
If nOrdem == 1
	oBreak := TRBreak():New(oCredito,oCredito:Cell("F1_FORNECE"),STR0005,.F.)  // "Total do fornecedor"
	oBreakFil := TRBreak():New(oCredito,oCredito:Cell("F1_FILIAL"),"Total Filial",.F.)  // "Total do fornecedor"
	If lFiliais	.And. !lFilAgl
		TRFunction():New(oCredito:Cell("F1_CREDNFE"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
		TRFunction():New(oCredito:Cell("F1_CREDNFE"),/* cID */,"SUM",oBreakFil,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.,.F.,.F.)
	ElseIf !lFiliais
		TRFunction():New(oCredito:Cell("F1_CREDNFE"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.,.T.,.F.)
	Else
		TRFunction():New(oCredito:Cell("F1_CREDNFE"),/* cID */,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.,.T.,.F.)
	EndIf
Else
	TRFunction():New(oCredito:Cell("F1_CREDNFE"),/* cID */,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F.,.T.,.F.)
Endif        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona Filiais?                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
If lFiliais 
	If MV_PAR06==2               
		aFilsCalc  := MatFilCalc(lFiliais)
	else
		aFilsCalc := MatFilCalc(lFiliais,,,lFilAgl,,Iif(MV_PAR06 == 1,2,0)) //Parametro Exp6 Valida apenas CNPJ+IE iguais
	Endif 
Else
	aFilsCalc:={{.T.,cFilAnt}}
EndIf

If lFiliais

	For nForFilial := 1 To Len(aFilsCalc)
	
		If aFilsCalc[ nForFilial, 1 ]
		
		   
		   cFilAnt := aFilsCalc[ nForFilial, 2 ]
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona na próxima filial selecionada                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            SM0->( DbSetOrder(1) )
			SM0->( DbSeek( cEmpAnt + cFilAnt ) )   
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Transforma parametros Range em expressao SQL                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MakeSqlExpr(oReport:uParam)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Filtragem do relatório                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			#IFDEF TOP
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Query do relatório da secao 1                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lQuery := .T.
				oCredito:BeginQuery()	
				         
				cAliasSF1 := GetNextAlias()
						
				If nOrdem == 1
					BeginSql Alias cAliasSF1
					SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE %Exp:cNumRPS%
						
					FROM %table:SF1% SF1
						
					WHERE F1_FILIAL = %xFilial:SF1% AND 
						F1_DTDIGIT >= %Exp:mv_par01% AND 
						F1_DTDIGIT <= %Exp:mv_par02% AND 
						F1_FORNECE >= %Exp:mv_par03% AND 
						F1_FORNECE <= %Exp:mv_par04% AND
						F1_CREDNFE > 0 AND
						SF1.%NotDel% 
					ORDER BY F1_FORNECE, F1_LOJA, F1_NFELETR
					EndSql
				Else
					BeginSql Alias cAliasSF1
					SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE %Exp:cNumRPS% 
						
					FROM %table:SF1% SF1
						
					WHERE F1_FILIAL = %xFilial:SF1% AND 
						F1_DTDIGIT >= %Exp:mv_par01% AND 
						F1_DTDIGIT <= %Exp:mv_par02% AND 
						F1_FORNECE >= %Exp:mv_par03% AND 
						F1_FORNECE <= %Exp:mv_par04% AND
						F1_CREDNFE > 0 AND
						SF1.%NotDel% 
					ORDER BY F1_NFELETR, F1_FORNECE, F1_LOJA
					EndSql
				Endif 
			
				oCredito:EndQuery(/*Array com os parametros do tipo Range*/)
				oCredito:SetParentQuery()			                  
			#ELSE                           
			
				MakeAdvplExpr(oReport:uParam)
				dbSelectArea("SF1")
			
				cCondicao := 'F1_FILIAL == "' + xFilial("SF1") + '" .And. ' 
				cCondicao += 'Dtos(F1_DTDIGIT) >= "' + Dtos(mv_par01) + '" .And. Dtos(F1_DTDIGIT) <= "' + Dtos(mv_par02) + '" .And. '
				cCondicao += 'F1_FORNECE >= "' + mv_par03 + '" .And. F1_FORNECE <= "' + mv_par04 + '" .And. '
				cCondicao += 'F1_CREDNFE > 0'
				
				If nOrdem == 1
					oCredito:SetFilter(cCondicao,"F1_FORNECE+F1_LOJA+F1_NFELETR")
				Else
					oCredito:SetFilter(cCondicao,"F1_NFELETR+F1_FORNECE+F1_LOJA")
				Endif	
				
			#ENDIF		
			
		 	TRPosition():New(oCredito,"SA2",1,{|| xFilial("SA2") + (cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA})
			
			oCredito:Cell("F1_NFELETR"):SetBlock({||(cAliasSF1)->F1_NFELETR})
			oCredito:Cell("F1_SERIE"):SetBlock({||(cAliasSF1)->F1_SERIE})
			oCredito:Cell("F1_DTDIGIT"):SetBlock({||(cAliasSF1)->F1_DTDIGIT})
			oCredito:Cell("F1_FORNECE"):SetBlock({||(cAliasSF1)->F1_FORNECE})
			oCredito:Cell("F1_LOJA"):SetBlock({||(cAliasSF1)->F1_LOJA})
			If SF1->(FieldPos("F1_NUMRPS")) > 0
				oCredito:Cell("F1_NUMRPS"):SetBlock({||(cAliasSF1)->F1_NUMRPS}) 
			Else
				oCredito:Cell("F1_DOC"):SetBlock({||(cAliasSF1)->F1_DOC}) 
			Endif
			oCredito:Cell("F1_CODNFE"):SetBlock({||(cAliasSF1)->F1_CODNFE})
			oCredito:Cell("F1_EMINFE"):SetBlock({||(cAliasSF1)->F1_EMINFE})
			oCredito:Cell("F1_CREDNFE"):SetBlock({||(cAliasSF1)->F1_CREDNFE})
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicio da impressao do fluxo do relatório                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  
			(cAliasSF1)->(dbGoTop())
			dbSelectArea(cAliasSF1)
			
			If !Empty((cAliasSF1)->F1_NFELETR)
			oReport:EndPage() //Reinicia Paginas
			EndIf
			
			oReport:SetMeter((cAliasSF1)->(LastRec()))
		
			While !oReport:Cancel() .And. !(cAliasSF1)->(Eof())
				
				If oReport:Cancel()
					Exit
				EndIf
				
				If !Empty((cAliasSF1)->F1_NFELETR)	                            
				oCredito:Init()
				EndIf
		    
		    	While !oReport:Cancel() .And. !(cAliasSF1)->(Eof()) 
					oCredito:PrintLine()
					oReport:IncMeter()
					(cAliasSF1)->(DbSkip())
				Enddo                                         
				oReport:IncMeter()
			
			Enddo
            
			oCredito:Finish()
								
		EndIf
	
	Next nForFilial

Else

	oReport:EndPage() //Reinicia Paginas
			
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na próxima filial selecionada                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    SM0->( DbSetOrder(1) )
	SM0->( DbSeek( cEmpAnt + cFilAnt ) )   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtragem do relatório                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Query do relatório da secao 1                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lQuery := .T.
		oCredito:BeginQuery()	
		         
		cAliasSF1 := GetNextAlias()
				
		If nOrdem == 1
			BeginSql Alias cAliasSF1
			SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE %Exp:cNumRPS%
				
			FROM %table:SF1% SF1
				
			WHERE F1_FILIAL = %xFilial:SF1% AND 
				F1_DTDIGIT >= %Exp:mv_par01% AND 
				F1_DTDIGIT <= %Exp:mv_par02% AND 
				F1_FORNECE >= %Exp:mv_par03% AND 
				F1_FORNECE <= %Exp:mv_par04% AND
				F1_CREDNFE > 0 AND
				SF1.%NotDel% 
			ORDER BY F1_FORNECE, F1_LOJA, F1_NFELETR
			EndSql
		Else
			BeginSql Alias cAliasSF1
			SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE %Exp:cNumRPS% 
				
			FROM %table:SF1% SF1
				
			WHERE F1_FILIAL = %xFilial:SF1% AND 
				F1_DTDIGIT >= %Exp:mv_par01% AND 
				F1_DTDIGIT <= %Exp:mv_par02% AND 
				F1_FORNECE >= %Exp:mv_par03% AND 
				F1_FORNECE <= %Exp:mv_par04% AND
				F1_CREDNFE > 0 AND
				SF1.%NotDel% 
			ORDER BY F1_NFELETR, F1_FORNECE, F1_LOJA
			EndSql
		Endif 
	
		oCredito:EndQuery(/*Array com os parametros do tipo Range*/)
		oCredito:SetParentQuery()			                  
	#ELSE                           
			
		MakeAdvplExpr(oReport:uParam)
		dbSelectArea("SF1")
	
		cCondicao := 'F1_FILIAL == "' + xFilial("SF1") + '" .And. ' 
		cCondicao += 'Dtos(F1_DTDIGIT) >= "' + Dtos(mv_par01) + '" .And. Dtos(F1_DTDIGIT) <= "' + Dtos(mv_par02) + '" .And. '
		cCondicao += 'F1_FORNECE >= "' + mv_par03 + '" .And. F1_FORNECE <= "' + mv_par04 + '" .And. '
		cCondicao += 'F1_CREDNFE > 0'
		
		If nOrdem == 1
			oCredito:SetFilter(cCondicao,"F1_FORNECE+F1_LOJA+F1_NFELETR")
		Else
			oCredito:SetFilter(cCondicao,"F1_NFELETR+F1_FORNECE+F1_LOJA")
		Endif	
				
	#ENDIF		
			
 	TRPosition():New(oCredito,"SA2",1,{|| xFilial("SA2") + (cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA})
	
	oCredito:Cell("F1_NFELETR"):SetBlock({||(cAliasSF1)->F1_NFELETR})
	oCredito:Cell("F1_SERIE"):SetBlock({||(cAliasSF1)->F1_SERIE})
	oCredito:Cell("F1_DTDIGIT"):SetBlock({||(cAliasSF1)->F1_DTDIGIT})
	oCredito:Cell("F1_FORNECE"):SetBlock({||(cAliasSF1)->F1_FORNECE})
	oCredito:Cell("F1_LOJA"):SetBlock({||(cAliasSF1)->F1_LOJA})
	If SF1->(FieldPos("F1_NUMRPS")) > 0
		oCredito:Cell("F1_NUMRPS"):SetBlock({||(cAliasSF1)->F1_NUMRPS}) 
	Else
		oCredito:Cell("F1_DOC"):SetBlock({||(cAliasSF1)->F1_DOC}) 
	Endif
	oCredito:Cell("F1_CODNFE"):SetBlock({||(cAliasSF1)->F1_CODNFE})
	oCredito:Cell("F1_EMINFE"):SetBlock({||(cAliasSF1)->F1_EMINFE})
	oCredito:Cell("F1_CREDNFE"):SetBlock({||(cAliasSF1)->F1_CREDNFE})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicio da impressao do fluxo do relatório                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
	(cAliasSF1)->(dbGoTop())
	dbSelectArea(cAliasSF1)
	oReport:SetMeter((cAliasSF1)->(LastRec()))

	While !oReport:Cancel() .And. !(cAliasSF1)->(Eof())
		
		If oReport:Cancel()
			Exit
		EndIf
			                            
		oCredito:Init()
    
    	While !oReport:Cancel() .And. !(cAliasSF1)->(Eof()) 
	
			oCredito:PrintLine()
			oReport:IncMeter()
			(cAliasSF1)->(DbSkip())
		Enddo                                         
		oReport:IncMeter()
	Enddo

	oCredito:Finish()

EndIf	
                                                              

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Mary C. Hergert     º Data ³  07/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria as perguntas necessarias a geracao do relatorio.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1(IncFil)

Local	aHelpPor	:=	{}

aHelpPor	:=	{}
Aadd (aHelpPor, STR0006) //"Informe a data de emissão inicial "
Aadd (aHelpPor, STR0007) //"para seleção dos documentos a imprimir."
PutSx1(CPERG,"01",STR0008,STR0008,STR0008,"mv_ch1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)

aHelpPor	:=	{}
Aadd (aHelpPor, STR0009) //"Informe a data de emissão final "
Aadd (aHelpPor, STR0007) //"para seleção dos documentos a imprimir."
PutSx1(CPERG,"02",STR0010,STR0010,STR0010,"mv_ch2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)
 
aHelpPor	:=	{}
Aadd (aHelpPor, STR0011) //"Informe o fornecedor inicial "
Aadd (aHelpPor, STR0007) //"para seleção dos documentos a imprimir."
Aadd (aHelpPor, STR0012) //"Deixe esta pergunta em branco, para que "
Aadd (aHelpPor, STR0013) //"todos os fornecedores sejam processados."
PutSx1(CPERG,"03",STR0014,STR0014,STR0014,"mv_ch3","C",TamSx3("A2_COD")[1],0,0,"G","","SA2","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)

aHelpPor	:=	{}
Aadd (aHelpPor, STR0015) //"Informe o fornecedor final "
Aadd (aHelpPor, STR0007) //"para seleção dos documentos a imprimir."
Aadd (aHelpPor, STR0016) //"Informe ZZZZZZ, para que "
Aadd (aHelpPor, STR0013) //"todos os fornecedores sejam processados."
PutSx1(CPERG,"04",STR0017,STR0017,STR0017,"mv_ch4","C",TamSx3("A2_COD")[1],0,0,"G","","SA2","","","MV_PAR04","","","","","","","","","","","","","","","","",aHelpPor,aHelpPor,aHelpPor)
                                
if IncFil
	aHelpPor	:=	{}
	aHelpPor := { 'Seleciona as filiais desejadas. Se NAO',;
						'apenas a filial corrente sera afetada.',;
	                    '' }
	aHelpSpa := { 'Selecciona las sucursales deseadas. Si',;
	                    'NO solamente la sucursal actual es',;
	                    'afectado.' }
	aHelpEng := { 'Select desired branch offices. If NO',;
	                    'only current branch office will be',;
	                    'affected.' }
	PutSx1(CPERG,;                //-- 01 - X1_GRUPO
	    '05',;                       //-- 02 - X1_ORDEM
	    'Seleciona filiais?',;       //-- 03 - X1_PERGUNT
	    '¿Selecciona sucursales?',;  //-- 04 - X1_PERSPA
	    'Select branch offices?',;   //-- 05 - X1_PERENG
	    'mv_ch5',;                   //-- 06 - X1_VARIAVL
	    'N',;                        //-- 07 - X1_TIPO
	    1,;                          //-- 08 - X1_TAMANHO
	    0,;                          //-- 09 - X1_DECIMAL
	    2,;                          //-- 10 - X1_PRESEL
	    'C',;                        //-- 11 - X1_GSC
	    '',;                         //-- 12 - X1_VALID
	    '',;                         //-- 13 - X1_F3
	    '',;                         //-- 14 - X1_GRPSXG
	    '',;                         //-- 15 - X1_PYME
	    'mv_par05',;                 //-- 16 - X1_VAR01
	    'Sim',;                      //-- 17 - X1_DEF01
	    'Si',;                       //-- 18 - X1_DEFSPA1
	    'Yes',;                      //-- 19 - X1_DEFENG1
	    '',;                         //-- 20 - X1_CNT01
	    'Nao',;                      //-- 21 - X1_DEF02
	    'No',;                       //-- 22 - X1_DEFSPA2
	    'No',;                       //-- 23 - X1_DEFENG2
	    '',;                         //-- 24 - X1_DEF03
	    '',;                         //-- 25 - X1_DEFSPA3
	    '',;                         //-- 26 - X1_DEFENG3
	    '',;                         //-- 27 - X1_DEF04
	    '',;                         //-- 28 - X1_DEFSPA4
	    '',;                         //-- 29 - X1_DEFENG4
	    '',;                         //-- 30 - X1_DEF05
	    '',;                         //-- 31 - X1_DEFSPA5
	    '',;                         //-- 32 - X1_DEFENG5
	    aHelpPor,;                   //-- 33 - HelpPor
	    aHelpSpa,;                   //-- 34 - HelpSpa
	    aHelpEng,;                   //-- 35 - HelpEng
	    '')                          //-- 36 - X1_HELP  

	aHelpPor := {}	
	aHelpSpa := {}
	aHelpEng := {}
	
	aHelpPor:= {'Aglutina a impressão do relatorio por ' ,;   
			  'CNPJ+IE respeitando a seleção de filiais ' ,;
			  'realizada pelo usuario. Este tratamento'   ,; 
			  'somente sera realizado quando utilizada'   ,;
			  'a pergunta de seleção de filiais.'         ,;
			  'Tratamento disponivel somente para '       ,;
			  'ambientes DBAccess.'         			 }   
	aHelpSpa:= {'Fusiona la impresión del informe de ' 	,;  
			  'CNPJ+IE sobre la selección de las ' 		,;
			  'sucursales que tiene el usuario. Se'     ,;
			  'llevará a cabo este tratamiento sólo se' ,;
			  'utiliza cuando la cuestión de la'  		,;
			  'selección de ramas.'      				,;
			  'El tratamiento disponible sólo para'     ,;
			  'entornos DBAccess.'						}
	aHelpEng:= {'Coalesces printing of the report by ' ,;  
			  'CNPJ+IE respecting the selection of ' 	,;
			  'branches held by the User. This treatment',;
			  'will be performed only used when the' 	,;
			  'question of selecting branches.'   		,;
			  'Treatment available only for DBAccess'   ,;
			  'environments.'                           }
	
	
	PutSx1(CPERG, ;                 //-- 01 - X1_GRUPO
		'06' , ;                       //-- 02 - X1_ORDEM
		 'Aglutina por CNPJ+IE', ;     //-- 03 - X1_PERGUNT
		 'aglutinados  CNPJ+IE', ;     //-- 04 - X1_PERSPA
		 'agglutinated CNPJ+IE', ;     //-- 05 - X1_PERENG
		 'mv_ch6', ;                   //-- 06 - X1_VARIAVL
		 'N', ;                        //-- 07 - X1_TIPO
		 1, ;                          //-- 08 - X1_TAMANHO
		 0, ;                          //-- 09 - X1_DECIMAL
		 2, ;                          //-- 10 - X1_PRESEL
		 'C', ;                        //-- 11 - X1_GSC
		 '', ;                         //-- 12 - X1_VALID
		 '', ;                         //-- 13 - X1_F3
		 '', ;                         //-- 14 - X1_GRPSXG
		 '', ;                         //-- 15 - X1_PYME
		 'mv_par06', ;                 //-- 16 - X1_VAR01
		 'Sim' , ;                     //-- 17 - X1_DEF01
		 'Si', ;                       //-- 18 - X1_DEFSPA1
		 'Yes', ;                      //-- 19 - X1_DEFENG1
		 '', ;                         //-- 20 - X1_CNT01
		 'Nao', ;                      //-- 21 - X1_DEF02
		 'No', ;                       //-- 22 - X1_DEFSPA2
		 'No', ;                       //-- 23 - X1_DEFENG2
		 '', ;                         //-- 24 - X1_DEF03
		 '', ;                         //-- 25 - X1_DEFSPA3
		 '', ;                         //-- 26 - X1_DEFENG3
		 '', ;                         //-- 27 - X1_DEF04
		 '', ;                         //-- 28 - X1_DEFSPA4
		 '', ;                         //-- 29 - X1_DEFENG4
		 '', ;                         //-- 30 - X1_DEF05
		 '', ;                         //-- 31 - X1_DEFSPA5
		 '', ;                         //-- 32 - X1_DEFENG5
		aHelpPor,;   				   //-- 33 - HelpPor
		aHelpSpa,;					   //-- 35 - HelpSpa
		aHelpEng,;					   //-- 35 - HelpEng
		  '')                          //-- 36 - X1_HELP	
		endif
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATR967R3 ºAutor  ³Mary C. Hergert     º Data ³  07/06/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o relatorio com as configuracoes do release 3       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Matr967R3()

Local Titulo    := OemToAnsi(STR0023)  //"Relação de Créditos - Nota Fiscal Eletrônica"
Local cDesc1    := OemToAnsi(STR0024) 	//"Este relatório ira imprimir as movimentacoes de entrada que "
Local cDesc2    := OemToAnsi(STR0025)  //"geraram crédito através da Nota Fiscal Eletrônica"
Local cDesc3    := ""
Local lDic      := .F. 					// Habilita/Desabilita Dicionario
Local lComp     := .F. 					// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro   := .F. 					// Habilita/Desabilita o Filtro
Local wnrel     := "MATR967"  			// Nome do Arquivo utilizado no Spool
Local nomeprog  := "MATR967"  			// nome do programa
Local cString	:= "SF1"
Local nPagina	:= 1

Private Tamanho := "M"					// P/M/G
Private Limite  := 132 					// 80/132/220
Private aReturn := {STR0026,1,STR0027,1,2,1,"",1}	//"Zebrado"###"Administracao"
Private aOrdem	:= {STR0032,STR0033} // "Fornecedor","Nota Fiscal Eletrônica"

Private lEnd    := .F.					// Controle de cancelamento do relatorio
Private m_pag   := 1  					// Contador de Paginas
Private nLastKey:= 0  					// Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrint                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerg   := "MTR967R3"				// Pergunta do Relatorio
AjustaSX1(.t.)
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro,.F.)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif
SetDefault(aReturn,cString)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| Mtr967Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Ambiente                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cString)
dbClearFilter()
Set Device To Screen
Set Printer To

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)
                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Mtr967Imp   ºAutor  ³Mary C. Hergert     º Data ³ 03/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do detalhe do relatorio de conferencia no Release 3 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Matr967                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Static Function Mtr967Imp(lEnd,wnRel,cString,nomeprog,Titulo)

Local cCabec1	:= STR0028  //"NF-Eletr.  Série   Fornecedor Loja  Razão Social                               Número RPS     Cód. Verif.  Valor Crédito"
Local cCabec2	:= ""
Local cAliasSF1	:= "SF1"
Local cNome		:= ""
Local cCliente	:= ""

Local lQuery	:= .F.

Local nLin		:= 60  
Local nOrdem	:= aReturn[8]                                                                             
Local nTotForn	:= 0
Local nTotGer	:= 0

#IFNDEF TOP
	Local cArqInd	:= ""
	Local cChave	:= ""
	Local cCondicao	:= ""
#ELSE
	Local cNumRPS	:= Iif(SF1->(FieldPos("F1_NUMRPS")) > 0,"%,F1_NUMRPS%","%%")
#ENDIF                               

// Variaveis utilizadas no processamento por Filiais
Local aFilsCalc  := MatFilCalc(mv_par05 == 1)
Local cFilBack   := cFilAnt
Local nForFilial := 0
//Local lProc	     := .T.                                

Local nTotFil    := 0
//Local nTotalg    := 0


if Empty(aFilsCalc)
	aadd(aFilsCalc,{.T.,cFilAnt,""})
Endif

If !Empty(aFilsCalc)

	For nForFilial := 1 To Len(aFilsCalc)  
	
		If aFilsCalc[ nForFilial, 1 ]
		
			cFilAnt := aFilsCalc[ nForFilial, 2 ]
            
			SM0->( DbSetOrder(1) )
			SM0->( DbSeek( cEmpAnt + cFilAnt ) )	            
			
    	    if nForFilial <> 1
	    		nLin := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,18)
	    	endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Selecionando as movimentacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			#IFDEF TOP
			
				lQuery := .T.
				         
				cAliasSF1 := GetNextAlias()
						
				If nOrdem == 1
					BeginSql Alias cAliasSF1
					SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE, F1_TIPO %Exp:cNumRPS%
						
					FROM %table:SF1% SF1
						
					WHERE F1_FILIAL = %Exp:cFilAnt% AND 
						F1_DTDIGIT >= %Exp:mv_par01% AND 
						F1_DTDIGIT <= %Exp:mv_par02% AND 
						F1_FORNECE >= %Exp:mv_par03% AND 
						F1_FORNECE <= %Exp:mv_par04% AND
						F1_CREDNFE > 0 AND
						SF1.%NotDel% 
					ORDER BY F1_FORNECE, F1_LOJA, F1_NFELETR
					EndSql
				Else
					BeginSql Alias cAliasSF1
					SELECT F1_DOC, F1_SERIE, F1_DTDIGIT, F1_FORNECE, F1_LOJA, F1_NFELETR, F1_CODNFE, F1_EMINFE, F1_CREDNFE, F1_TIPO %Exp:cNumRPS%
						
					FROM %table:SF1% SF1
						
					WHERE F1_FILIAL = %Exp:cFilAnt% AND 
						F1_DTDIGIT >= %Exp:mv_par01% AND 
						F1_DTDIGIT <= %Exp:mv_par02% AND 
						F1_FORNECE >= %Exp:mv_par03% AND 
						F1_FORNECE <= %Exp:mv_par04% AND
						F1_CREDNFE > 0  AND
						SF1.%NotDel% 
					ORDER BY F1_NFELETR, F1_FORNECE, F1_LOJA
					EndSql
				Endif 
		
			#ELSE                           
			
				cArqInd	:=	CriaTrab(NIL,.F.)
				If nOrdem == 1
					cChave := "F1_FORNECE+F1_LOJA+F1_NFELETR"
				Else
					cChave := "F1_NFELETR+F1_FORNECE+F1_LOJA"
				Endif	
			
				dbSelectArea("SF1")
				cCondicao := 'F1_FILIAL == "' + cFilAnt + '" .And. ' 
				cCondicao += 'Dtos(F1_DTDIGIT) >= "' + Dtos(mv_par01) + '" .And. Dtos(F1_DTDIGIT) <= "' + Dtos(mv_par02) + '" .And. '
				cCondicao += 'F1_FORNECE >= "' + mv_par03 + '" .And. F1_FORNECE <= "' + mv_par04 + '" .And. '
				cCondicao += 'F1_CREDNFE > 0'
				
				IndRegua(cAliasSF1,cArqInd,cChave,,cCondicao,STR0029) //"Selecionando Registros..."
				
			#ENDIF		

			(cAliasSF1)->(dbGoTop())
			dbSelectArea(cAliasSF1)
			SetRegua(LastRec()) 
			            
			nTotFil := 0                
			
			While !lEnd .And. !(cAliasSF1)->(Eof())
			
				If nLin > 55
					nLin := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,18)
				Endif             
				
				nLin++ 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso a ordem escolhida seja por fornecedor, totaliza por fornecedor.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOrdem == 1
					If cCliente <> (cAliasSF1)->F1_FORNECE + (cAliasSF1)->F1_LOJA
						If !Empty(cCliente)
							nLin++
							@nLin,000 Psay Repli("-",Limite)
							nLin++
							@nLin,000 PSay STR0030 // Total do Fornecedor
							@nLin,107 PSay nTotForn Picture PesqPict("SF1","F1_CREDNFE")
							nLin++
							nLin++
							nTotForn := 0
						Endif
					cCliente := (cAliasSF1)->F1_FORNECE + (cAliasSF1)->F1_LOJA 
				Endif
				nTotForn 	+= (cAliasSF1)->F1_CREDNFE
			Endif
	
			nTotGer	+= (cAliasSF1)->F1_CREDNFE
			nTotFil += (cAliasSF1)->F1_CREDNFE
			SA2->(dbSetOrder(1))
			SA1->(dbSetOrder(1))
		    cNome := ""
			If (cAliasSF1)->F1_TIPO $ "DB"
				If SA1->(dbSeek(xFilial("SA1")+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA))
					cNome := Left(SA1->A1_NOME,40)
				Endif
			Else
				If SA2->(dbSeek(xFilial("SA2")+(cAliasSF1)->F1_FORNECE+(cAliasSF1)->F1_LOJA))
					cNome := Left(SA2->A2_NOME,40)
				Endif
			Endif
			
			//0         10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160  
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
			//NF-Eletr.  Série   Fornecedor Loja  Razão Social                               Número RPS     Cód. Verif.       Valor Crédito
			//99999999   99999   99999999   999   9999999999999999999999999999999999999999   999999999999   9999999999   999,999,999,999.99
				@nLin, 000 PSay (cAliasSF1)->F1_NFELETR
				@nLin, 011 PSay (cAliasSF1)->F1_SERIE
				@nLin, 019 PSay (cAliasSF1)->F1_FORNECE
				@nLin, 030 PSay (cAliasSF1)->F1_LOJA
				@nLin, 036 PSay cNome                 
				If SF1->(FieldPos("F1_NUMRPS")) > 0   
					@nLin, 079 PSay (cAliasSF1)->F1_NUMRPS
				Else
					@nLin, 079 PSay (cAliasSF1)->F1_DOC
				Endif
				@nLin, 094 PSay (cAliasSF1)->F1_CODNFE Picture "@R !!!!-!!!!"
				@nLin, 107 PSay (cAliasSF1)->F1_CREDNFE Picture PesqPict("SF1","F1_CREDNFE")
			                                                            
				(cAliasSF1)->(dbSkip())
			
			Enddo             
			If nLin > 55
				nLin := Cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,18)
			Endif             
			
			nLin++ 
		
			// Total do ultimo fornecedor
			If nOrdem == 1
				if nTotForn <> 0
					nLin++
					@nLin,000 Psay Repli("-",Limite)
					nLin++
					@nLin,000 PSay STR0030 // Total do Fornecedor
					@nLin,107 PSay nTotForn Picture PesqPict("SF1","F1_CREDNFE")
					nLin++ 
					cCliente := '' 
					nTotForn := 0
				Endif
			Endif	
			// Total Filial  
			
			if nTotFil <> 0
				nLin++
				@nLin,000 Psay Repli("-",Limite)
				nLin++
				@nLin,000 PSay "Total da Filial " + Alltrim(SM0->M0_FILIAL)
				@nLin,107 PSay nTotFil Picture PesqPict("SF1","F1_CREDNFE") 
				nLin++
				nLin++                                         
			endif
    	Endif                              
	Next nForFilial    
Endif              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os totais do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotGer > 0
	// Total geral
	nLin++
	nLin++
	@nLin,000 Psay Repli("-",Limite)
	nLin++
	@nLin,000 PSay STR0031 // Total Geral
	@nLin,107 PSay nTotGer Picture PesqPict("SF1","F1_CREDNFE")
Endif

cFilAnt := cFilBack
DBSELECTAREA("SM0")
DBSETORDER(1)
DBSEEK(cEmpAnt + CFILANT)	            

If lQuery
	dbSelectArea(cAliasSF1)
	dbCloseArea()
Else	     
	dbSelectArea(cAliasSF1)
	Ferase(cArqInd+OrdBagExt())
	RetIndex("SF1")
Endif

Return(.T.)