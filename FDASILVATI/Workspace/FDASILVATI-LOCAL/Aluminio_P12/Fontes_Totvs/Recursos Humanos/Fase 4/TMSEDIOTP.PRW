#INCLUDE "rwmake.ch"

Static cOption := ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa    ³TMSEDIOTP ³ Autor ³ R.H.                   ³ Data ³  28/10/03   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao   ³ Funcao para tratar qual o grupo de pergunta sera apresen-      ³±±
±±³            ³tado na tela(GPEM01 - IMSS) (GPEM02 - S.U.A.).                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ AP6 IDE                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Igor Franzoi³01/08/09³	         ³Alterações efetuadas conforme visita ao   ³±±
±±³			   ³01/08/09³	         ³nas datas de 21/07/2009 - 01/08/2009	    ³±±
±±³			   ³01/08/09³	         ³solicitadas por Concepcion Carrillo e 	³±±
±±³			   ³01/08/09³	         ³Jose Manuel - Equipe México RH			³±±
±±³Marcelo     ³15/12/10³0022804/2010³Ajuste p/ limpar as variaveis MV_PAR antes³±±
±±³            ³	    ³            ³de cada processamento.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
cOpcao:= "GPEM01"	// IMSS
cOpcao:= "GPEM02"	// SUA
/*/
User Function TMSEDIOTP()
Local cOpcao	:= ""
Local cVarPar	:= ""
Local cPerg		:= "PEREDI"
Local aAreaWork	:= GetArea()
Local nX		:= 0

//Static cOption := ""
//Private cOption	:= ""

If nModulo = 7

	//Limpa as variaveis
	For nX := 1 To 11
		cVarPar  := If( nX > 10, "MV_PAR"+cValToChar(nX), "MV_PAR0"+cValToChar(nX) )
		&cVarPar := ""
	Next
	
	If Pergunte(cPerg,.T.)	
		//As funções abaixo foram retiradas, pois a configuração 
		//de layouts foi alterada para gerar apenas um arquivo por vez
		//U_fCarre1Var(MV_PAR01) - Desnecessario (Igor - 27/07/2009)
		//U_fCarre2Var(MV_PAR01) - Desnecessario (Igor - 27/07/2009)
		dbSelectArea("DE9")
		dbSetOrder(1)   //DE9_FILIAL+DE9_CODLAY
		cOption	:= AllTrim(MV_PAR01)
		//Carregar a Static cOption - Validacao do Layout
		U_fValCliLay( 1, cOption )
	   	If dbSeek(xFilial("DE9")+Alltrim(MV_PAR01),.f.)
			cOpcao	:= DE9->DE9_PERG
			AjustEDIGPE( cOpcao )
			If Alltrim(cOpcao) == "GPEM02"
				// função para analisar se possui arquivo gerado
				U_fClearFiles()
			Endif
		Endif
	Endif	
Endif
//Retirado - 27/07/2009 Igor
//Quando a função retornava cOpcao = "PEREDI - Seleção de Layout", em caso do usuário cancelar a 
//geração dos arquivos a tela de perguntas "PEREDI - Seleção de Layout", se apresentava duas vezes
//O tratamento deve ser efetuado pela função do EDI - Rotina TMSEME05
/*If Empty(cOpcao)
	cOpcao :=  "PEREDI"
Endif*/

RestArea(aAreaWork)
Return(cOpcao)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSEDIOTP º Autor ³ Igor Franzoi       º Data ³  26/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta dicionario de dados para geração dos arquivos 	  º±±
±±º          ³ IMSS														  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ EDI - TMSEDIOTP											  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustEDIGPE( cPerg )

Local aArea	:= GetArea()

//Para gerar os arquivo do IMSS (Avisos - Alta/Modificação/Baixa), existiam três perguntas,
//foram retiradas essas perguntas pois a geração dos arquivos foi separada, ou seja, 
//será gerado apenas um arquivo por vez conforme seleção de layout do usuário
If ( cPerg == "GPEM01" )

	dbSelectArea("SX1")
	dbSetOrder(1)
	
	If ( dbSeek("GPEM01    "+"12") )
		RecLock("SX1",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	
	If ( dbSeek("GPEM01    "+"13") )
		RecLock("SX1",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	
	If ( dbSeek("GPEM01    "+"14") )
		RecLock("SX1",.F.)
			dbDelete()
		MsUnlock()
	EndIf	

EndIf

RestArea( aArea )

Return (Nil)
