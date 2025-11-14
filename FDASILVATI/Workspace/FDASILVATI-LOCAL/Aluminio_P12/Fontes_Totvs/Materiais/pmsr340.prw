#INCLUDE "Protheus.ch"
#INCLUDE "pmsr340.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

//----------------------------RELEASE 4--------------------------------------//

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR340   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Implementação do relatório utilizando TReport              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 8+                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PMSR340()

If PMSBLKINT()
	Return Nil
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	PMSR340R4()
Else
	Return PMSR340R3() // Executa versão anterior do fonte
EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR340   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Implementação do relatório utilizando TReport              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 8+                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR340R4()
Local aArea := GetArea()

// interface de impressao
oReport := ReportDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto de ?                                                ³
//³ MV_PAR02 : Projeto ate ?                                      		     ³
//³ MV_PAR03 : Data Prevista Calculada de ?                                ³
//³ MV_PAR04 : Data Prevista Calculada ate ?                               ³
//³ MV_PAR05 : Data Prevista Informada de ?                       		     ³
//³ MV_PAR06 : Data Prevista Informada ate ?                               ³
//³ MV_PAR07 : Data Realizada de ?                                         ³
//³ MV_PAR08 : Data Realizada ate ?                               		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR340   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Implementação do relatório utilizando TReport              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 8+                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local cPerg			:= "PMR340"
Local cDesc1   := STR0001 //"Este relatorio ira imprimir uma relacao de eventos do projeto"
Local cDesc2   := "" 
Local cDesc3   := ""

Local oReport
Local oProjeto
Local oEdt
Local oTarefa
Local oEvento

Local aOrdem  := {STR0003,; //"PROJETO+EDT+TAREFA+DATA PRV. CALC."
                   STR0004,; //"PROJETO+EDT+TAREFA+DATA REALIZADA"
                   STR0005,; //"DATA PRV. CALC."
                   STR0006} //"DATA REALIZADA"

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

oReport := TReport():New("PMSR340",STR0002, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1 )
oReport:SetLandScape()

oProjeto := TRSection():New(oReport, STR0013, {"AF8", "SA1"}, aOrdem /*{}*/, .F., .F.) //"Projeto"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRCell():New(oProjeto,	"AF8_PROJET","AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_DESCRI","AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oProjeto, "SA1", 1, {|| xFilial("SA1") + AF8->AF8_CLIENT})

oProjeto:SetLineStyle()

//-------------------------------------------------------------
oEdt := TRSection():New(oReport, STR0014, { "AFC" },  /*{aOrdem}*/, .F., .F.) //"EDT"

TRCell():New(oEdt,	"AFC_EDT","AFC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEdt,	"AFC_DESCRI","AFC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

oEdt:SetLineStyle()
oEdt:SetLinesBefore(0)


//-------------------------------------------------------------
oTarefa := TRSection():New(oReport, STR0015, { "AF9"}, /*{aOrdem}*/, .F., .F.) //"Tarefa"

TRCell():New(oTarefa,	"AF9_TAREFA","AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa,	"AF9_DESCRI","AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

oTarefa:SetLineStyle()
oTarefa:SetLinesBefore(0)

//-------------------------------------------------------------
oEvento := TRSection():New(oReport, STR0016, { "AFP"}, /*{aOrdem}*/, .F., .F.)  //"Eventos"
TRCell():New(oEvento,	"AFP_USO", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_DESCRI", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_DTPREV", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_DTCALC", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_DTATU", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_PERC", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_EMAIL", "AFP",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
oEvento:Cell("AFP_EMAIL"):SetLineBreak()
TRCell():New(oEvento,	"AFP_CLIENT", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_LOJA", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_NUM", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_VALOR", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_MOEDA", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_COND", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_PREFIX", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_NATURE", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_CTV", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_CTVITE", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEvento,	"AFP_CTVPER", "AFP",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)


oEvento:SetHeaderPage()
oEvento:SetLineBreak()
oEvento:SetLinesBefore(0)


Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR340   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Implementação do relatório utilizando TReport              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus 8+                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oProjeto := oReport:Section(1)
Local oEdt := oReport:Section(2)
Local oTarefa := oReport:Section(3)
Local oEvento := oReport:Section(4)
Local nOrdem  := oReport:Section(1):GetOrder()

Local aArea := GetArea()
Local dDataAnt := "01/01/1980"
Local lImpProj := .F.

Do Case
	////////////////////////////////////////////////////
	// FILIAL + PROJETO + EDT + TAREFA + DATA PRV. CALC.
	////////////////////////////////////////////////////
	Case nOrdem == 1     

		//////////////////////////////////
		// ler todos os projetos
		//////////////////////////////////		
		dbSelectArea("AF8")
		AF8->(dbSetOrder(1))
		AF8->(MsSeek(xFilial("AF8") + mv_par01, .T.))
		oProjeto:Init()
		oReport:SetMeter(AF8->(RecCount()))
		While !AF8->(Eof()) .And. AF8->AF8_FILIAL==xFilial("AF8") .And. AF8->AF8_PROJET <= mv_par02
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AF8->AF8_REVISA != mv_par09
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			Else
				If AF8->AF8_REVISA != PMSAF8Ver(AF8->AF8_PROJET)
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			EndIf
			
			oReport:IncMeter()
			
			////////////////////////////////////////////
			// ler todas as EDTs do projeto corrente
			////////////////////////////////////////////
			dbSelectArea("AFC")
			AFC->(dbSetOrder(1))
			AFC->(MsSeek(xFilial("AFC") + AF8->AF8_PROJET + AF8->AF8_REVISA))

			oEdt:Init()
			
			While !AFC->(Eof()) .And.;
				AFC->AFC_FILIAL==xFilial("AFC")  .And.;
				AFC->AFC_PROJET==AF8->AF8_PROJET .And.;
				AFC->AFC_REVISA==AF8->AF8_REVISA
				
				lImpProj := .T.
				
				// ler todos os eventos da EDT corrente			
				dbSelectArea("AFP")
				AFP->(dbSetOrder(3))
				AFP->(MsSeek(xFilial("AFP") + AFC->AFC_PROJET + AFC->AFC_REVISA + AFC->AFC_EDT, .T.))
				
				oEvento:Init()
				
				While !AFP->(Eof()) .And.;
					AFP->AFP_FILIAL==AFC->AFC_FILIAL .And.;
					AFP->AFP_PROJET==AFC->AFC_PROJET .And.;
					AFP->AFP_REVISA==AFC->AFC_REVISA .And.;
					AFP->AFP_EDT   ==AFC->AFC_EDT   

					// pula para o proximo evento          
					// se a data prevista calculada esta fora da faixa informada
					If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
					
					// pula para o proximo evento
					// se a data prevista informada esta fora da faixa informada
					If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					// pula para o proximo evento
					// se a data realizada esta fora da faixa informada
					If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
						
					If lImpProj
						
						If ! oProjeto:lPrintHeader
						    oProjeto:PrintHeader()
						EndIf    
						oProjeto:PrintLine()
						
						If ! oEdt:lPrintHeader
							oEdt:PrintHeader()
						EndIf    
						oEdt:PrintLine()
						oReport:SkipLine()
						lImpProj := .F.

					EndIf	
					
					oEvento:PrintLine()

					dbSelectArea("AFP")
					AFP->(dbSkip())
					
				EndDO
			    
			    oEvento:Finish()
			    oReport:SkipLine()
			    
				dbSelectArea("AF9")
				AF9->(dbSetOrder(2))
				AF9->(MsSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + AFC->AFC_EDT, .T.))
				
				oTarefa:Init()
				
				While !AF9->(Eof()) .And.;
					AF9->AF9_FILIAL==xFilial("AF9") .And.;
					AF9->AF9_PROJET==AF8->AF8_PROJET .And.;
					AF9->AF9_REVISA==AF8->AF8_REVISA .And.;
					AF9->AF9_EDTPAI==AFC->AFC_EDT
					
					lImpProj := .T.
					
					// ler todos os eventos da tarefa corrente			
					dbSelectArea("AFP")
					AFP->(dbSetOrder(3))
					AFP->(MsSeek(xFilial("AFP") + AF9->AF9_PROJET + AF9->AF9_REVISA + Space(TamSX3("AFP_EDT")[1]) + AF9->AF9_TAREFA, .T.))
					
					oEvento:Init()
					
					While !AFP->(Eof()) .And.;
						AFP->AFP_FILIAL==AF9->AF9_FILIAL .And.;
						AFP->AFP_PROJET==AF9->AF9_PROJET .And.;
						AFP->AFP_REVISA==AF9->AF9_REVISA .And.;
						AFP->AFP_EDT   ==Space(TamSX3("AFP_EDT")[1]) .And.;
						AFP->AFP_TAREFA==AF9->AF9_TAREFA
	
						// pula para o proximo evento          
						// se a data prevista calculada esta fora da faixa informada
						If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						
						// pula para o proximo evento
						// se a data prevista informada esta fora da faixa informada
						If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf

						// pula para o proximo evento
						// se a data realizada esta fora da faixa informada
						If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						        
						If lImpProj
		
							If ! oProjeto:lPrintHeader
								oProjeto:PrintHeader()
							EndIf    
						    
							oProjeto:PrintLine()

							If ! oTarefa:lPrintHeader
								oTarefa:PrintHeader()
							EndIf    

							oTarefa:PrintLine()
							oReport:SkipLine()
							lImpProj := .F.
							
						EndIf
						
						oEvento:PrintLine()
	
						dbSelectArea("AFP")
						AFP->(dbSkip())
						
					EndDO
					
					oEvento:Finish()
					oReport:SkipLine()
				  
				  dbSelectArea("AF9")
				  AF9->(dbSkip())
				    
				EndDO
                
				oTarefa:Finish()
				
			  dbSelectArea("AFC")
			  AFC->(dbSkip())

			EndDO

			oEdt:Finish()
			oReport:ThinLine()
			
			If oReport:Cancel()
				oReport:SkipLine()
				oReport:PrintText(STR0017) //"*** CANCELADO PELO OPERADOR ***"
				Exit
			EndIf
			
			dbSelectArea("AF8")
			AF8->(dbSkip())
			
		EndDo
        
		oProjeto:Finish()

	//////////////////////////////////////////////////////////////////
	// FILIAL + PROJETO + REVISAO + EDT + TAREFA + DATA PRV. REALIZADA
	//////////////////////////////////////////////////////////////////
	Case nOrdem == 2
		//////////////////////////////////
		// ler todos os projetos
		//////////////////////////////////		
		dbSelectArea("AF8")
		AF8->(dbSetOrder(1))
		AF8->(MsSeek(xFilial("AF8") + mv_par01, .T.))

		oReport:SetMeter(AF8->(RecCount()))
		oProjeto:Init()
		
		While !AF8->(Eof()) .And. AF8->AF8_FILIAL==xFilial("AF8") .And. AF8->AF8_PROJET <= mv_par02
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AF8->AF8_REVISA != mv_par09
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			Else
				If AF8->AF8_REVISA != PMSAF8Ver(AF8->AF8_PROJET)
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			EndIf
			
			oReport:IncMeter()

			////////////////////////////////////////////
			// ler todas as EDTs do projeto corrente
			////////////////////////////////////////////
			dbSelectArea("AFC")
			AFC->(dbSetOrder(1))
			AFC->(MsSeek(xFilial("AFC") + AF8->AF8_PROJET + AF8->AF8_REVISA))

			oReport:SetMeter(AFC->(RecCount()))
			oEdt:Init()
			
			While !AFC->(Eof()) .And.;
				AFC->AFC_FILIAL==xFilial("AFC")  .And.;
				AFC->AFC_PROJET==AF8->AF8_PROJET .And.;
				AFC->AFC_REVISA==AF8->AF8_REVISA
				
				lImpProj := .T.
				
				oReport:IncMeter()
			
				// ler todos os eventos da EDT corrente			
				dbSelectArea("AFP")
				AFP->(dbSetOrder(4))
				AFP->(MsSeek(xFilial("AFP") + AFC->AFC_PROJET + AFC->AFC_REVISA + AFC->AFC_EDT, .T.))
				
				oEvento:Init()
				
				While !AFP->(Eof()) .And.;
					AFP->AFP_FILIAL==AFC->AFC_FILIAL .And.;
					AFP->AFP_PROJET==AFC->AFC_PROJET .And.;
					AFP->AFP_REVISA==AFC->AFC_REVISA .And.;
					AFP->AFP_EDT   ==AFC->AFC_EDT   

					// pula para o proximo evento          
					// se a data prevista calculada esta fora da faixa informada
					If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
					
					// pula para o proximo evento
					// se a data prevista informada esta fora da faixa informada
					If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					// pula para o proximo evento
					// se a data realizada esta fora da faixa informada
					If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					If lImpProj

					    If ! oProjeto:lPrintHeader
						    oProjeto:PrintHeader()
						EndIf    
						oProjeto:PrintLine()

					    If ! oEdt:lPrintHeader
						    oEdt:PrintHeader()
						EndIf    

						oEdt:PrintLine()
						oReport:SkipLine()
						lImpProj := .F.
						
					EndIf	
					
					oEvento:PrintLine()
					
					dbSelectArea("AFP")
					AFP->(dbSkip())
					
				EndDO
				
				oEvento:Finish()
			    oReport:SkipLine()				
			  
				dbSelectArea("AF9")
				AF9->(dbSetOrder(2))
				AF9->(MsSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + AFC->AFC_EDT, .T.))
				
				oTarefa:Init()
				
				While !AF9->(Eof()) .And.;
					AF9->AF9_FILIAL==xFilial("AF9") .And.;
					AF9->AF9_PROJET==AF8->AF8_PROJET .And.;
					AF9->AF9_REVISA==AF8->AF8_REVISA .And.;
					AF9->AF9_EDTPAI==AFC->AFC_EDT
					
					lImpProj := .T.
					
					// ler todos os eventos da tarefa corrente			
					dbSelectArea("AFP")
					AFP->(dbSetOrder(3))
					AFP->(MsSeek(xFilial("AFP") + AF9->AF9_PROJET + AF9->AF9_REVISA + Space(TamSX3("AFP_EDT")[1]) + AF9->AF9_TAREFA, .T.))
					
					oEvento:Init()
					
					While !AFP->(Eof()) .And.;
						AFP->AFP_FILIAL==AF9->AF9_FILIAL .And.;
						AFP->AFP_PROJET==AF9->AF9_PROJET .And.;
						AFP->AFP_REVISA==AF9->AF9_REVISA .And.;
						AFP->AFP_EDT   ==Space(TamSX3("AFP_EDT")[1]) .And.;
						AFP->AFP_TAREFA==AF9->AF9_TAREFA
	
						// pula para o proximo evento          
						// se a data prevista calculada esta fora da faixa informada
						If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						
						// pula para o proximo evento
						// se a data prevista informada esta fora da faixa informada
						If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
	
						// pula para o proximo evento
						// se a data realizada esta fora da faixa informada
						If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
			        
						If lImpProj
						
					    	If ! oProjeto:lPrintHeader
						    	oProjeto:PrintHeader()
						    EndIf	
					    	oProjeto:PrintLine()
					    	
							If ! oTarefa:lPrintHeader
								oTarefa:PrintHeader()
							EndIf	
							oTarefa:PrintLine()
							oReport:SkipLine()
							lImpProj := .F.
							
						EndIf
						
			            oEvento:PrintLine()
			            
						dbSelectArea("AFP")
						AFP->(dbSkip())
						
					EndDO
					oEvento:Finish()
					oReport:SkipLine()
				  
				  dbSelectArea("AF9")
				  AF9->(dbSkip())
				  
				EndDO
				
				oTarefa:Finish()

			  dbSelectArea("AFC")
			  AFC->(dbSkip())
			  
			EndDO
			
			oEdt:Finish()

			oReport:ThinLine()
			If oReport:Cancel()
				oReport:SkipLine()
				oReport:PrintText(STR0017) //"*** CANCELADO PELO OPERADOR ***"
				Exit
			EndIf
			
			dbSelectArea("AF8")
			AF8->(dbSkip())
			
		EndDO
		
		oProjeto:Finish()


	//////////////////////////////////////////////////////////////////
	// DATA PREVISTA CALCULADA
	//////////////////////////////////////////////////////////////////
	Case nOrdem == 3
	
		// ler todos os eventos da EDT corrente			
		dbSelectArea("AFP")
		AFP->(dbSetOrder(5))
		AFP->(MsSeek(xFilial("AFP") + DToS(mv_par03), .T.))
	  	dDataAnt := AFP->AFP_DTCALC
	  	
	  	oProjeto:Cell("AF8_PROJET"):SetBlock({||AFP->AFP_PROJET})
	  	oProjeto:Cell("AF8_DESCRI"):SetBlock({||Substr(GetProjDesc(AFP->AFP_PROJET), 1, 30)})
	  	
	  	oEdt:Cell("AFC_EDT"):SetBlock({||AFP->AFP_EDT})
	  	oEdt:Cell("AFC_DESCRI"):SetBlock({||GetEDTDesc(AFC->AFC_EDT)})


	  	oTarefa:Cell("AF9_TAREFA"):SetBlock({||AFP->AFP_TAREFA})
	  	oTarefa:Cell("AF9_DESCRI"):SetBlock({||GetTaskDesc(AFP->AFP_TAREFA)})

	  	oEvento:Init()
		oReport:SetMeter(AFP->(RecCount()))
			
		While !AFP->(Eof()) .And. AFP->AFP_DTCALC <= mv_par04
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AFP->AFP_REVISA != mv_par09
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			Else
				If AFP->AFP_REVISA != PMSAF8Ver(AFP->AFP_PROJET)
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			EndIf

			// pula para o proximo evento          
			// se a data prevista calculada esta fora da faixa informada
			If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf
			
			// pula para o proximo evento
			// se a data prevista informada esta fora da faixa informada
			If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			// pula para o proximo evento
			// se a data realizada esta fora da faixa informada
			If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			oReport:IncMeter()
			If dDataAnt != AFP->AFP_DTCALC
				oReport:ThinLine()
			EndIf

            oProjeto:Init()
            oProjeto:PrintLine()
            oProjeto:Finish()

			If !Empty(AFP->AFP_EDT)
				oEdt:Init()
				oEdt:PrintLine()
				oEdt:Finish()
				oReport:SkipLine()

			EndIf
			
			If !Empty(AFP->AFP_TAREFA)
				oTarefa:Init()
				oTarefa:PrintLine()
				oTarefa:Finish()
				oReport:SkipLine()
			EndIf
			
			oEvento:PrintLine()
			If oReport:Cancel()
				oReport:SkipLine()
				oReport:PrintText(STR0017) //"*** CANCELADO PELO OPERADOR ***"
				Exit
			EndIf
			
			
			dDataAnt := AFP->AFP_DTCALC
			
			dbSelectArea("AFP")
			AFP->(dbSkip())
			
		EndDO
		
		oEvento:Finish()
	
	//////////////////////////////////////////////////////////////////
	// DATA PREVISTA REALIZADA
	//////////////////////////////////////////////////////////////////
	Case nOrdem == 4	
		dDataAnt := "01/01/1980"
		dbSelectArea("AFP")
		AFP->(dbSetOrder(5))
		AFP->(MsSeek(xFilial("AFP") + DToS(mv_par03), .T.))
		dDataAnt := AFP->AFP_DTATU
		
	  	oProjeto:Cell("AF8_PROJET"):SetBlock({||AFP->AFP_PROJET})
	  	oProjeto:Cell("AF8_DESCRI"):SetBlock({||Substr(GetProjDesc(AFP->AFP_PROJET), 1, 30)})
	  	
	  	oEdt:Cell("AFC_EDT"):SetBlock({||AFP->AFP_EDT})
	  	oEdt:Cell("AFC_DESCRI"):SetBlock({||GetEDTDesc(AFP->AFP_EDT)})
				
	  	oTarefa:Cell("AF9_TAREFA"):SetBlock({||AFP->AFP_TAREFA})
	  	oTarefa:Cell("AF9_DESCRI"):SetBlock({||GetTaskDesc(AFP->AFP_TAREFA)})

	  	oEvento:Init()
		oReport:SetMeter(AFP->(RecCount()))

		While !AFP->(Eof()) .And. AFP->AFP_DTATU <= mv_par04
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AFP->AFP_REVISA != mv_par09
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			Else
				If AFP->AFP_REVISA != PMSAF8Ver(AFP->AFP_PROJET)
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			EndIf		

			// pula para o proximo evento          
			// se a data prevista calculada esta fora da faixa informada
			If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf
			
			// pula para o proximo evento
			// se a data prevista informada esta fora da faixa informada
			If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			// pula para o proximo evento
			// se a data realizada esta fora da faixa informada
			If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			If Empty(AFP->AFP_DTATU)
				dDataAnt := AFP->AFP_DTATU
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			oReport:IncMeter()

			If dDataAnt != AFP->AFP_DTATU .And. !Empty(dDataAnt)
				oReport:ThinLine()
			EndIf
			
			oProjeto:Init()
			oProjeto:PrintLine()
			oProjeto:Finish()
			
			If !Empty(AFP->AFP_EDT)
				oEdt:Init()
				oEdt:PrintLine()
				oEdt:Finish()
				oReport:SkipLine()
			EndIf
			
			If !Empty(AFP->AFP_TAREFA)
				oTarefa:Init()
				oTarefa:PrintLine()
				oTarefa:Finish()
				oReport:SkipLine()
			EndIf
			
			oEvento:PrintLine()
			dDataAnt := AFP->AFP_DTATU
     
			If oReport:Cancel()
				oReport:SkipLine()
				oReport:PrintText(STR0017) //"*** CANCELADO PELO OPERADOR ***"
				Exit
			EndIf
			
			dbSelectArea("AFP")
			AFP->(dbSkip())
			
		EndDO
		
		oEvento:Finish()
	
EndCase	

RestArea(aArea)				

Return

//----------------------------RELEASE 3-------------------------------------//
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR340R3³ Autor ³ Adriano Ueda          ³ Data ³ 11.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos Eventos do Projeto                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR340R3(aArrayFlx,aTotais, nPeriodo)
Local cDesc1   := STR0001 //"Este relatorio ira imprimir uma relacao de eventos do projeto"
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "AFP"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .F.
Local wnrel    := "pmsr340"

Private NomeProg:= "pmsr340"
Private Titulo  := STR0002 //"Eventos"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {STR0003,; //"PROJETO+EDT+TAREFA+DATA PRV. CALC."
                    STR0004,; //"PROJETO+EDT+TAREFA+DATA REALIZADA"
                    STR0005,; //"DATA PRV. CALC."
                    STR0006} //"DATA REALIZADA"
Private cPerg   := "PMR340"  // Pergunta do Relatorio
Private aReturn := { STR0007, 1, STR0008, 1, 2, 1, ,1 } //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto de ?                                                ³
//³ MV_PAR02 : Projeto ate ?                                      		     ³
//³ MV_PAR03 : Data Prevista Calculada de ?                                ³
//³ MV_PAR04 : Data Prevista Calculada ate ?                               ³
//³ MV_PAR05 : Data Prevista Informada de ?                       		     ³
//³ MV_PAR06 : Data Prevista Informada ate ?                               ³
//³ MV_PAR07 : Data Realizada de ?                                         ³
//³ MV_PAR08 : Data Realizada ate ?                               		     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() //Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

RptStatus( {|lEnd| pmr340Proc(@lEnd,wnRel,cString,nomeprog,Titulo,aArrayFlx,aTotais, MV_PAR03, MV_PAR02)},Titulo)

Set Device To Screen

If ( aReturn[5] = 1 )
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³pmr340Proc³ Autor ³ Edson Maricate               ³ Data ³18.04.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Executa o processamento do relatorio.                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function pmr340Proc(lEnd,wnRel,cString,nomeprog,Titulo,aArrayFlx,aTotais, nPeriodo, nDiasTot)
Local aArea := GetArea()
Local lImpProj := .F.
Local dDataAnt := "01/01/1980"

Do Case
	////////////////////////////////////////////////////
	// FILIAL + PROJETO + EDT + TAREFA + DATA PRV. CALC.
	////////////////////////////////////////////////////
	Case aReturn[8] == 1     
		Cabec1 := STR0009 //"USO |DESCRICAO                       |DTA PREV  |DT PRV CAL|DT REALIZ.|  % EXEC|ENVIO EMAIL                     |COD.CLI.|LJ|  NUM.TITULO|     VALOR TITULO|MD|PAG|PREF.|NATUREZA      |PED.VENDA| PED.VEN. ITEM|   %LIB. PV"
		Cabec2 := ""

		If nLi >= 58
			nLi := 0
			nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		EndIf

		//////////////////////////////////
		// ler todos os projetos
		//////////////////////////////////		
		dbSelectArea("AF8")
		AF8->(dbSetOrder(1))
		AF8->(MsSeek(xFilial("AF8") + mv_par01, .T.))
		SetRegua(AF8->(RecCount()))		
		While !AF8->(Eof()) .And. AF8->AF8_FILIAL==xFilial("AF8") .And. AF8->AF8_PROJET <= mv_par02

            IncRegua()
			
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AF8->AF8_REVISA != mv_par09
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			Else
				If AF8->AF8_REVISA != PMSAF8Ver(AF8->AF8_PROJET)
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			EndIf
			
			////////////////////////////////////////////
			// ler todas as EDTs do projeto corrente
			////////////////////////////////////////////
			dbSelectArea("AFC")
			AFC->(dbSetOrder(1))
			AFC->(MsSeek(xFilial("AFC") + AF8->AF8_PROJET + AF8->AF8_REVISA))
			
			While !AFC->(Eof()) .And.;
				AFC->AFC_FILIAL==xFilial("AFC")  .And.;
				AFC->AFC_PROJET==AF8->AF8_PROJET .And.;
				AFC->AFC_REVISA==AF8->AF8_REVISA .and. !lAbortPrint
				
				lImpProj := .T.
				
				// ler todos os eventos da EDT corrente			
				dbSelectArea("AFP")
				AFP->(dbSetOrder(3))
				AFP->(MsSeek(xFilial("AFP") + AFC->AFC_PROJET + AFC->AFC_REVISA + AFC->AFC_EDT, .T.))
				
				While !AFP->(Eof()) .And.;
					AFP->AFP_FILIAL==AFC->AFC_FILIAL .And.;
					AFP->AFP_PROJET==AFC->AFC_PROJET .And.;
					AFP->AFP_REVISA==AFC->AFC_REVISA .And.;
					AFP->AFP_EDT   ==AFC->AFC_EDT   

					// pula para o proximo evento          
					// se a data prevista calculada esta fora da faixa informada
					If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
					
					// pula para o proximo evento
					// se a data prevista informada esta fora da faixa informada
					If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					// pula para o proximo evento
					// se a data realizada esta fora da faixa informada
					If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
						
					If lImpProj
						If nLi > 58
							nLi := 0
							nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						EndIf
	          
						nLi++
						@ nLi, 000 PSay STR0010 //"Projeto:"
						@ nLi, 009 PSay AF8->AF8_PROJET Picture PesqPict("AF8", "AF8_PROJET")
						@ nLi, 020 PSay "-"
						@ nLi, 022 PSay Substr(AF8->AF8_DESCRI, 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
	
						@ nLi, 055 PSay STR0011					 //"EDT:   "
						@ nLi, 063 PSay AFC->AFC_EDT Picture PesqPict("AFC", "AFC_EDT")
						
						If Len(AFC->AFC_EDT ) > 12
							nLi++
						EndIf
						
						@ nLi, 076 PSay "-"
						@ nLi, 078 PSay Substr(AFC->AFC_DESCRI, 1, 30) Picture PesqPict("AFC", "AFC_DESCRI")
						
						nLi++
						
						lImpProj := .F.
					EndIf	
					
					@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
					@ nLi, 004 PSay "|"
					@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
					@ nLi, 037 PSay "|"					
					@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
					@ nLi, 048 PSay "|"					
					@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
					@ nLi, 059 PSay "|"					
					@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
					@ nLi, 070 PSay "|"					
					@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
					@ nLi, 079 PSay "|"
					@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
					@ nLi, 112 PSay "|"
					@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
					@ nLi, 121 PSay "|"
					@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
					@ nLi, 124 PSay "|"
					@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
					@ nLi, 137 PSay "|"
					@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
					@ nLi, 155 PSay "|"
					@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
					@ nLi, 158 PSay "|"
					@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
					@ nLi, 162 PSay "|"
					@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
					@ nLi, 168 PSay "|"
					@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
					@ nLi, 183 PSay "|"
					@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
					@ nLi, 193 PSay "|"
					@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
					@ nLi, 208 PSay "|"
				 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")
					nLi++

					dbSelectArea("AFP")
					AFP->(dbSkip())
				End
			  
				dbSelectArea("AF9")
				AF9->(dbSetOrder(2))
				AF9->(MsSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + AFC->AFC_EDT, .T.))
				
				While !AF9->(Eof()) .And.;
					AF9->AF9_FILIAL==xFilial("AF9") .And.;
					AF9->AF9_PROJET==AF8->AF8_PROJET .And.;
					AF9->AF9_REVISA==AF8->AF8_REVISA .And.;
					AF9->AF9_EDTPAI==AFC->AFC_EDT .AND. !lAbortPrint
					
					lImpProj := .T.
					
					// ler todos os eventos da tarefa corrente			
					dbSelectArea("AFP")
					AFP->(dbSetOrder(3))
					AFP->(MsSeek(xFilial("AFP") + AF9->AF9_PROJET + AF9->AF9_REVISA + Space(TamSX3("AFP_EDT")[1]) + AF9->AF9_TAREFA, .T.))
					
					While !AFP->(Eof()) .And.;
						AFP->AFP_FILIAL==AF9->AF9_FILIAL .And.;
						AFP->AFP_PROJET==AF9->AF9_PROJET .And.;
						AFP->AFP_REVISA==AF9->AF9_REVISA .And.;
						AFP->AFP_EDT   ==Space(TamSX3("AFP_EDT")[1]) .And.;
						AFP->AFP_TAREFA==AF9->AF9_TAREFA
	
						// pula para o proximo evento          
						// se a data prevista calculada esta fora da faixa informada
						If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						
						// pula para o proximo evento
						// se a data prevista informada esta fora da faixa informada
						If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf

						// pula para o proximo evento
						// se a data realizada esta fora da faixa informada
						If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						        
						If lImpProj
							If nLi > 58
								nLi := 0
								nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
							EndIf

							nLi++		
							@ nLi, 000 PSay STR0010 //"Projeto:"
							@ nLi, 009 PSay               AF9->AF9_PROJET Picture PesqPict("AF8", "AF8_PROJET")
							@ nLi, 020 PSay                "-"
							@ nLi, 022 PSay Substr(AF8->AF8_DESCRI, 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
		
							@ nLi, 055 PSay STR0012					 //"Tarefa:"
							@ nLi, 063 PSay AF9->AF9_TAREFA Picture PesqPict("AF9", "AF9_TAREFA")
							
							If Len(AF9->AF9_TAREFA) > 12
								nLi++							
							EndIf
							
							@ nLi, 076 PSay               "-"
							@ nLi, 078 PSay Substr(AF9->AF9_DESCRI, 1, 30) Picture PesqPict("AF9", "AF9_DESCRI")
							
							nLi++
							
							lImpProj := .F.
						EndIf
						
						@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
						@ nLi, 004 PSay "|"
						@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
						@ nLi, 037 PSay "|"					
						@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
						@ nLi, 048 PSay "|"					
						@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
						@ nLi, 059 PSay "|"					
						@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
						@ nLi, 070 PSay "|"					
						@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
						@ nLi, 079 PSay "|"
						@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
						@ nLi, 112 PSay "|"
						@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
						@ nLi, 121 PSay "|"
						@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
						@ nLi, 124 PSay "|"
						@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
						@ nLi, 137 PSay "|"
						@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
						@ nLi, 155 PSay "|"
						@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
						@ nLi, 158 PSay "|"
						@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
						@ nLi, 162 PSay "|"
						@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
						@ nLi, 168 PSay "|"
						@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
						@ nLi, 183 PSay "|"
						@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
						@ nLi, 193 PSay "|"
						@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
						@ nLi, 208 PSay "|"
					 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")
						nLi++
	
						dbSelectArea("AFP")
						AFP->(dbSkip())
					End
				  
				  dbSelectArea("AF9")
				  AF9->(dbSkip())
				End			

			  dbSelectArea("AFC")
			  AFC->(dbSkip())
			End			

			@ nLi, 000 PSay __PrtThinLine()
			nLi++
	
			If lAbortPrint
				@nLi,01 PSAY STR0017  //"*** Cancelado pelo Usuario ***"
				Exit
			EndIf
			dbSelectArea("AF8")
			AF8->(dbSkip())			
		End		


	//////////////////////////////////////////////////////////////////
	// FILIAL + PROJETO + REVISAO + EDT + TAREFA + DATA PRV. REALIZADA
	//////////////////////////////////////////////////////////////////
	Case aReturn[8] == 2
		Cabec1 := STR0009 //"USO |DESCRICAO                       |DTA PREV  |DT PRV CAL|DT REALIZ.|  % EXEC|ENVIO EMAIL                     |COD.CLI.|LJ|  NUM.TITULO|     VALOR TITULO|MD|PAG|PREF.|NATUREZA      |PED.VENDA| PED.VEN. ITEM|   %LIB. PV"
		Cabec2 := ""

		If nLi >= 58
			nLi := 0
			nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		EndIf

		//////////////////////////////////
		// ler todos os projetos
		//////////////////////////////////		
		dbSelectArea("AF8")
		AF8->(dbSetOrder(1))
		AF8->(MsSeek(xFilial("AF8") + mv_par01, .T.))
		SetRegua(AF8->(RecCount()))		
		
		While !AF8->(Eof()) .And. AF8->AF8_FILIAL==xFilial("AF8") .And. AF8->AF8_PROJET <= mv_par02

			IncRegua()

			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AF8->AF8_REVISA != mv_par09
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			Else
				If AF8->AF8_REVISA != PMSAF8Ver(AF8->AF8_PROJET)
					dbSelectArea("AF8")
					AF8->(dbSkip())
					Loop
				EndIf
			EndIf
			
			////////////////////////////////////////////
			// ler todas as EDTs do projeto corrente
			////////////////////////////////////////////
			dbSelectArea("AFC")
			AFC->(dbSetOrder(1))
			AFC->(MsSeek(xFilial("AFC") + AF8->AF8_PROJET + AF8->AF8_REVISA))
			
			While !AFC->(Eof()) .And.;
				AFC->AFC_FILIAL==xFilial("AFC")  .And.;
				AFC->AFC_PROJET==AF8->AF8_PROJET .And.;
				AFC->AFC_REVISA==AF8->AF8_REVISA .AND. !lAbortPrint
				
				lImpProj := .T.
				
				// ler todos os eventos da EDT corrente			
				dbSelectArea("AFP")
				AFP->(dbSetOrder(4))
				AFP->(MsSeek(xFilial("AFP") + AFC->AFC_PROJET + AFC->AFC_REVISA + AFC->AFC_EDT, .T.))
				
				While !AFP->(Eof()) .And.;
					AFP->AFP_FILIAL==AFC->AFC_FILIAL .And.;
					AFP->AFP_PROJET==AFC->AFC_PROJET .And.;
					AFP->AFP_REVISA==AFC->AFC_REVISA .And.;
					AFP->AFP_EDT   ==AFC->AFC_EDT .AND. !lAbortPrint

					// pula para o proximo evento          
					// se a data prevista calculada esta fora da faixa informada
					If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf
					
					// pula para o proximo evento
					// se a data prevista informada esta fora da faixa informada
					If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					// pula para o proximo evento
					// se a data realizada esta fora da faixa informada
					If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
						dbSelectArea("AFP")
						AFP->(dbSkip())
						Loop
					EndIf

					If lImpProj
						If nLi > 58
							nLi := 0
							nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						EndIf
	          
						nLi++
						@ nLi, 000 PSay STR0010 //"Projeto:"
						@ nLi, 009 PSay AF8->AF8_PROJET Picture PesqPict("AF8", "AF8_PROJET")
						@ nLi, 020 PSay "-"
						@ nLi, 022 PSay Substr(AF8->AF8_DESCRI, 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
	
						@ nLi, 055 PSay STR0011					 //"EDT:   "
						@ nLi, 063 PSay AFC->AFC_EDT Picture PesqPict("AFC", "AFC_EDT") 
						
						If Len(AFC->AFC_EDT) > 12
							nLi++
						EndIf
						
						@ nLi, 076 PSay "-"
						@ nLi, 078 PSay Substr(AFC->AFC_DESCRI, 1, 30) Picture PesqPict("AFC", "AFC_DESCRI")
						
						nLi++
						
						lImpProj := .F.
					EndIf	
					
					@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
					@ nLi, 004 PSay "|"
					@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
					@ nLi, 037 PSay "|"					
					@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
					@ nLi, 048 PSay "|"					
					@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
					@ nLi, 059 PSay "|"					
					@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
					@ nLi, 070 PSay "|"					
					@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
					@ nLi, 079 PSay "|"
					@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
					@ nLi, 112 PSay "|"
					@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
					@ nLi, 121 PSay "|"
					@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
					@ nLi, 124 PSay "|"
					@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
					@ nLi, 137 PSay "|"
					@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
					@ nLi, 155 PSay "|"
					@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
					@ nLi, 158 PSay "|"
					@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
					@ nLi, 162 PSay "|"
					@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
					@ nLi, 168 PSay "|"
					@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
					@ nLi, 183 PSay "|"
					@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
					@ nLi, 193 PSay "|"
					@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
					@ nLi, 208 PSay "|"
				 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")
					nLi++

					dbSelectArea("AFP")
					AFP->(dbSkip())
				End
			  
				dbSelectArea("AF9")
				AF9->(dbSetOrder(2))
				AF9->(MsSeek(xFilial("AF9") + AF8->AF8_PROJET + AF8->AF8_REVISA + AFC->AFC_EDT, .T.))
				
				While !AF9->(Eof()) .And.;
					AF9->AF9_FILIAL==xFilial("AF9") .And.;
					AF9->AF9_PROJET==AF8->AF8_PROJET .And.;
					AF9->AF9_REVISA==AF8->AF8_REVISA .And.;
					AF9->AF9_EDTPAI==AFC->AFC_EDT .AND. !lAbortPrint
					
					lImpProj := .T.
					
					// ler todos os eventos da tarefa corrente			
					dbSelectArea("AFP")
					AFP->(dbSetOrder(3))
					AFP->(MsSeek(xFilial("AFP") + AF9->AF9_PROJET + AF9->AF9_REVISA + Space(TamSX3("AFP_EDT")[1]) + AF9->AF9_TAREFA, .T.))
					
					While !AFP->(Eof()) .And.;
						AFP->AFP_FILIAL==AF9->AF9_FILIAL .And.;
						AFP->AFP_PROJET==AF9->AF9_PROJET .And.;
						AFP->AFP_REVISA==AF9->AF9_REVISA .And.;
						AFP->AFP_EDT   ==Space(TamSX3("AFP_EDT")[1]) .And.;
						AFP->AFP_TAREFA==AF9->AF9_TAREFA .AND. !lAbortPrint
	
						// pula para o proximo evento          
						// se a data prevista calculada esta fora da faixa informada
						If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
						
						// pula para o proximo evento
						// se a data prevista informada esta fora da faixa informada
						If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
	
						// pula para o proximo evento
						// se a data realizada esta fora da faixa informada
						If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
							dbSelectArea("AFP")
							AFP->(dbSkip())
							Loop
						EndIf
			        
						If lImpProj
							If nLi > 58
								nLi := 0
								nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
							EndIf

							nLi++		
							@ nLi, 000 PSay STR0010 //"Projeto:"
							@ nLi, 009 PSay               AF9->AF9_PROJET Picture PesqPict("AF8", "AF8_PROJET")
							@ nLi, 020 PSay                "-"
							@ nLi, 022 PSay Substr(AF8->AF8_DESCRI, 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
		
							@ nLi, 055 PSay STR0012					 //"Tarefa:"
							@ nLi, 063 PSay AF9->AF9_TAREFA Picture PesqPict("AF9", "AF9_TAREFA")
							
							If Len(AF9->AF9_TAREFA ) > 12
								nLi++					
							EndIf
							
							@ nLi, 076 PSay               "-"
							@ nLi, 078 PSay Substr(AF9->AF9_DESCRI, 1, 30) Picture PesqPict("AF9", "AF9_DESCRI")
							
							nLi++
							
							lImpProj := .F.
						EndIf
						
						@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
						@ nLi, 004 PSay "|"
						@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
						@ nLi, 037 PSay "|"					
						@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
						@ nLi, 048 PSay "|"					
						@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
						@ nLi, 059 PSay "|"					
						@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
						@ nLi, 070 PSay "|"					
						@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
						@ nLi, 079 PSay "|"
						@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
						@ nLi, 112 PSay "|"
						@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
						@ nLi, 121 PSay "|"
						@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
						@ nLi, 124 PSay "|"
						@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
						@ nLi, 137 PSay "|"
						@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
						@ nLi, 155 PSay "|"
						@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
						@ nLi, 158 PSay "|"
						@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
						@ nLi, 162 PSay "|"
						@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
						@ nLi, 168 PSay "|"
						@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
						@ nLi, 183 PSay "|"
						@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
						@ nLi, 193 PSay "|"
						@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
						@ nLi, 208 PSay "|"
					 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")
						nLi++
	
						dbSelectArea("AFP")
						AFP->(dbSkip())
					End
				  
				  dbSelectArea("AF9")
				  AF9->(dbSkip())
				End			

			  dbSelectArea("AFC")
			  AFC->(dbSkip())
			End			

			@ nLi, 000 PSay __PrtThinLine()
			nLi++
			
			If lAbortPrint
				@nLi,01 PSAY STR0017  //"*** Cancelado pelo Usuario ***"
				Exit
			EndIf
			
			dbSelectArea("AF8")
			AF8->(dbSkip())			
		End		


	//////////////////////////////////////////////////////////////////
	// DATA PREVISTA CALCULADA
	//////////////////////////////////////////////////////////////////
	Case aReturn[8] == 3
		Cabec1 := STR0009 //"USO |DESCRICAO                       |DTA PREV  |DT PRV CAL|DT REALIZ.|  % EXEC|ENVIO EMAIL                     |COD.CLI.|LJ|  NUM.TITULO|     VALOR TITULO|MD|PAG|PREF.|NATUREZA      |PED.VENDA| PED.VEN. ITEM|   %LIB. PV"
		Cabec2 := ""

		If nLi >= 58
			nLi := 0
			nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		EndIf

		// ler todos os eventos da EDT corrente			
		dbSelectArea("AFP")
		AFP->(dbSetOrder(5))
		AFP->(MsSeek(xFilial("AFP") + DToS(mv_par03), .T.))
		dDataAnt := AFP->AFP_DTCALC
		SetRegua(AFP->(RecCount()))		
			
		While !AFP->(Eof()) .And. AFP->AFP_DTCALC <= mv_par04
		
			IncRegua()
		
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AFP->AFP_REVISA != mv_par09
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			Else
				If AFP->AFP_REVISA != PMSAF8Ver(AFP->AFP_PROJET)
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			EndIf

			// pula para o proximo evento          
			// se a data prevista calculada esta fora da faixa informada
			If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf
			
			// pula para o proximo evento
			// se a data prevista informada esta fora da faixa informada
			If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			// pula para o proximo evento
			// se a data realizada esta fora da faixa informada
			If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf

			If dDataAnt != AFP->AFP_DTCALC
				@ nLi, 000 PSay __PrtThinLine()
				nLi++
			EndIf

			nLi++
			@ nLi, 000 PSay STR0010 //"Projeto:"
			@ nLi, 009 PSay AFP->AFP_PROJET Picture PesqPict("AFP", "AFP_PROJET")
			@ nLi, 020 PSay "-"
			@ nLi, 022 PSay Substr(GetProjDesc(AFP->AFP_PROJET), 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
			
			If !Empty(AFP->AFP_EDT)
				@ nLi, 055 PSay STR0011					 //"EDT:   "
				@ nLi, 063 PSay AFP->AFP_EDT Picture PesqPict("AFC", "AFC_EDT")
				
				If Len(AFP->AFP_EDT) > 12
					nLi++
				EndIf
				
				@ nLi, 076 PSay "-"
				@ nLi, 078 PSay GetEDTDesc(AFC->AFC_EDT) Picture PesqPict("AFC", "AFC_DESCRI")
			EndIf
			
			If !Empty(AFP->AFP_TAREFA)
				@ nLi, 055 PSay STR0012					 //"Tarefa:"
				@ nLi, 063 PSay AFP->AFP_TAREFA Picture PesqPict("AF9", "AF9_TAREFA")
				
				If Len(AFP->AFP_TAREFA) > 12
					nLi++
				EndIf
				
				@ nLi, 076 PSay "-"
				@ nLi, 078 PSay GetTaskDesc(AFP->AFP_TAREFA) Picture PesqPict("AF9", "AF9_DESCRI")
			EndIf
			
			nLi++
			
			@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
			@ nLi, 004 PSay "|"
			@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
			@ nLi, 037 PSay "|"					
			@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
			@ nLi, 048 PSay "|"					
			@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
			@ nLi, 059 PSay "|"					
			@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
			@ nLi, 070 PSay "|"					
			@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
			@ nLi, 079 PSay "|"
			@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
			@ nLi, 112 PSay "|"
			@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
			@ nLi, 121 PSay "|"
			@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
			@ nLi, 124 PSay "|"
			@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
			@ nLi, 137 PSay "|"
			@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
			@ nLi, 155 PSay "|"
			@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
			@ nLi, 158 PSay "|"
			@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
			@ nLi, 162 PSay "|"
			@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
			@ nLi, 168 PSay "|"
			@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
			@ nLi, 183 PSay "|"
			@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
			@ nLi, 193 PSay "|"
			@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
			@ nLi, 208 PSay "|"
		 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")
			nLi++
      
			If lAbortPrint
				@nLi,01 PSAY STR0017  //"*** Cancelado pelo Usuario ***"
				Exit
			EndIf
			
			dDataAnt := AFP->AFP_DTCALC
			
			dbSelectArea("AFP")
			AFP->(dbSkip())
		End
	
	//////////////////////////////////////////////////////////////////
	// DATA PREVISTA REALIZADA
	//////////////////////////////////////////////////////////////////
	Case aReturn[8] == 4	
		Cabec1 := STR0009 //"USO |DESCRICAO                       |DTA PREV  |DT PRV CAL|DT REALIZ.|  % EXEC|ENVIO EMAIL                     |COD.CLI.|LJ|  NUM.TITULO|     VALOR TITULO|MD|PAG|PREF.|NATUREZA      |PED.VENDA| PED.VEN. ITEM|   %LIB. PV"
		Cabec2 := ""
		dDataAnt := "01/01/1980"

		If nLi >= 58
			nLi := 0
			nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		EndIf
				
		dbSelectArea("AFP")
		AFP->(dbSetOrder(5))
		AFP->(MsSeek(xFilial("AFP") + DToS(mv_par03), .T.))
		SetRegua(AFP->(RecCount()))		
		dDataAnt := AFP->AFP_DTATU		
		
		While !AFP->(Eof()) .And. AFP->AFP_DTATU <= mv_par04
		
			IncRegua()
			
			// pula para o proximo projeto se foi informada
			// uma versao e esta nao e igual ao do projeto
			If !Empty(mv_par09)
				If AFP->AFP_REVISA != mv_par09
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			Else
				If AFP->AFP_REVISA != PMSAF8Ver(AFP->AFP_PROJET)
					dbSelectArea("AFP")
					AFP->(dbSkip())
					Loop
				EndIf
			EndIf		

			// pula para o proximo evento          
			// se a data prevista calculada esta fora da faixa informada
			If AFP->AFP_DTCALC < mv_par03 .Or. AFP->AFP_DTCALC > mv_par04
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf
			
			// pula para o proximo evento
			// se a data prevista informada esta fora da faixa informada
			If AFP->AFP_DTPREV < mv_par05 .Or. AFP->AFP_DTPREV > mv_par06
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			// pula para o proximo evento
			// se a data realizada esta fora da faixa informada
			If AFP->AFP_DTATU < mv_par07 .Or. AFP->AFP_DTATU > mv_par08
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf

			If Empty(AFP->AFP_DTATU)
				dDataAnt := AFP->AFP_DTATU
				dbSelectArea("AFP")
				AFP->(dbSkip())
				Loop
			EndIf
			
			If nLi > 58
				nLi := 0
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
			EndIf

			If dDataAnt != AFP->AFP_DTATU .And. !Empty(dDataAnt)
				@ nLi, 000 PSay __PrtThinLine()
			EndIf
			
			nLi++			
			@ nLi, 000 PSay STR0010 //"Projeto:"
			@ nLi, 009 PSay AFP->AFP_PROJET Picture PesqPict("AFP", "AFP_PROJET")
			@ nLi, 020 PSay "-"
			@ nLi, 022 PSay Substr(GetProjDesc(AFP->AFP_PROJET), 1, 30) Picture PesqPict("AF8", "AF8_DESCRI")
			
			If !Empty(AFP->AFP_EDT)
				@ nLi, 055 PSay STR0011					 //"EDT:   "
				@ nLi, 063 PSay AFP->AFP_EDT Picture PesqPict("AFC", "AFC_EDT")
				
				If Len(AFP->AFP_EDT) > 12
					nLi++
				EndIf
				
				@ nLi, 076 PSay "-"
				@ nLi, 078 PSay GetEDTDesc(AFC->AFC_EDT) Picture PesqPict("AFC", "AFC_DESCRI")
			EndIf
			
			If !Empty(AFP->AFP_TAREFA)
				@ nLi, 055 PSay STR0012					 //"Tarefa:"
				@ nLi, 063 PSay AFP->AFP_TAREFA Picture PesqPict("AF9", "AF9_TAREFA")
				
				If Len(AFP->AFP_TAREFA) > 12
				  nLi++
				EndIf
				
				@ nLi, 076 PSay "-"
				@ nLi, 078 PSay GetTaskDesc(AFP->AFP_TAREFA) Picture PesqPict("AF9", "AF9_DESCRI")
			EndIf
			
			nLi++
			
			@ nLi, 000 PSay AFP->AFP_USO    Picture PesqPict("AFP", "AFP_USO")
			@ nLi, 004 PSay "|"
			@ nLi, 005 PSay AFP->AFP_DESCRI Picture PesqPict("AFP", "AFP_DESCRI")
			@ nLi, 037 PSay "|"					
			@ nLi, 039 PSay AFP->AFP_DTPREV Picture PesqPict("AFP", "AFP_DTPREV")
			@ nLi, 048 PSay "|"					
			@ nLi, 050 PSay AFP->AFP_DTCALC Picture PesqPict("AFP", "AFP_DTCALC")
			@ nLi, 059 PSay "|"					
			@ nLi, 061 PSay AFP->AFP_DTATU  Picture PesqPict("AFP", "AFP_DTATU")
			@ nLi, 070 PSay "|"					
			@ nLi, 073 PSay AFP->AFP_PERC   Picture PesqPict("AFP", "AFP_PERC")
			@ nLi, 079 PSay "|"
			@ nLi, 080 PSay Substr(AFP->AFP_EMAIL, 1, 30)  Picture PesqPict("AFP", "AFP_EMAIL")
			@ nLi, 112 PSay "|"
			@ nLi, 113 PSay AFP->AFP_CLIENT Picture PesqPict("AFP", "AFP_CLIENT")
			@ nLi, 121 PSay "|"
			@ nLi, 122 PSay AFP->AFP_LOJA   Picture PesqPict("AFP", "AFP_LOJA")
			@ nLi, 124 PSay "|"
			@ nLi, 131 PSay AFP->AFP_NUM    Picture PesqPict("AFP", "AFP_NUM")
			@ nLi, 137 PSay "|"
			@ nLi, 138 PSay AFP->AFP_VALOR  Picture PesqPict("AFP", "AFP_VALOR")
			@ nLi, 155 PSay "|"
			@ nLi, 156 PSay AFP->AFP_MOEDA  Picture PesqPict("AFP", "AFP_MOEDA")
			@ nLi, 158 PSay "|"
			@ nLi, 159 PSay AFP->AFP_COND   Picture PesqPict("AFP", "AFP_COND")
			@ nLi, 162 PSay "|"
			@ nLi, 163 PSay AFP->AFP_PREFIX Picture PesqPict("AFP", "AFP_PREFIX")
			@ nLi, 168 PSay "|"
			@ nLi, 169 PSay AFP->AFP_NATURE Picture PesqPict("AFP", "AFP_NATURE")
			@ nLi, 183 PSay "|"
			@ nLi, 187 PSay AFP->AFP_CTV    Picture PesqPict("AFP", "AFP_CTV")
			@ nLi, 193 PSay "|"
			@ nLi, 200 PSay AFP->AFP_CTVITE Picture PesqPict("AFP", "AFP_CTVITE")
			@ nLi, 208 PSay "|"
		 	@ nLi, 214 PSay AFP->AFP_CTVPER Picture PesqPict("AFP", "AFP_CTVPER")

			dDataAnt := AFP->AFP_DTATU
      
			If lAbortPrint
				nLi++
				@nLi,01 PSAY STR0017  //"*** Cancelado pelo Usuario ***"
				Exit
			EndIf
			
			dbSelectArea("AFP")
			AFP->(dbSkip())
		End	
	
End Case	

RestArea(aArea)				
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetEDTDesc³ Autor ³ Adriano Ueda          ³ Data ³ 15.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao da EDT                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Descricacao da EDT                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCode - codigo da EDT                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GetEDTDesc(cCode)
Local aAreaAFC := GetArea("AFC")
Local cBuffer  := ""

dbSelectArea("AFC")
AFC->(dbSetOrder(1))

If AFC->(MSSeek(xFilial("AFC") + cCode))
	cBuffer := AFC->AFC_DESCRI
EndIf

RestArea(aAreaAFC)
Return cBuffer

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetTaskCod| Autor ³ Adriano Ueda          ³ Data ³ 15.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a descricao da tarefa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Retorna a descricao da tarefa informada via codigo          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCode - codigo da tarefa                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GetTaskDesc(cCode)
	Local aAreaAF9 := GetArea("AF9")
	Local cBuffer  := ""

	dbSelectArea("AF9")
	AF9->(dbSetOrder(1))

	If AF9->(MSSeek(xFilial("AF9") + cCode))
		cBuffer := AF9->AF9_DESCRI
	EndIf

	RestArea(aAreaAF9)
Return cBuffer
