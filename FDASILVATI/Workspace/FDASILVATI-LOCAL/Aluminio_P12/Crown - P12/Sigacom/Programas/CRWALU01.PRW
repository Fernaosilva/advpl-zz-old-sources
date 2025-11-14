#include "RwMake.ch"    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWALU01  ³AUTOR: ³Cristiane              ³DATA: ³ 06/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Tela para consulta e alteracoes das divergencias.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro / Compras                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³24/10/11³ Chamado 229985 - Substituicao do axcadastro  ³±±
±±³               ³        ³ por mbrowse para impedir a alteracao/exclusao³±±
±±³               ³        ³ da divergencia  							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³11/02/15³315190 ³Adaptacao da rotina para reenvio de WF³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function CRWALU01()

//Felipe - 24/10/11 - Substituicao do AxCadastro pela MBrowse
//AxCadastro("SZD"," Divergencias" )

Private cCadastro := "Consulta Divergencias"
Private aRotina   := { { "Pesquisar"  ,"AxPesqui" , 0 , 1 , ,.F. }	,;
					   { "Visualizar" ,"AxVisual" , 0 , 2 } ,;
					   { "Reenvia WF" ,"u_EnvWFDiv" , 0 , 4 } }
					   
dbSelectArea("SZD")
dbSetOrder(1)
dbGoTop()
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endere‡a a Fun‡„o de BROWSE			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6,1,22,75,"SZD",,,,,2)

Return 


User Function EnvWFDiv                          

Private _lContAlc := GetNewPar("CE_CONTALC",.T.)
Private _cGrpSX6  := Alltrim(GetNewPar("MV_PCAPROV","000001"))

If _lContAlc .AND. SZD->ZD_A_GAPR <> _cGrpSX6

	If !Empty(SZD->ZD_SOLUCAO) .AND. Empty(SZD->ZD_A_CDUS1)  // Aprovação N1
		If !Empty(SZD->ZD_A_WFID)
			U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo
		EndIf
		//Manda email ao aprovador N1  
		MsgRun("Processando Workflow ao aprovador N1. Aguarde...","",{|| CursorWait(), U_COM46APR(4,"01",U_COM44RID(SZD->ZD_USUAR),,,,.F.) ,CursorArrow()})	
		WFSendMail({cEmpAnt,cFilAnt}) 
		Return
	EndIf
	
	If !Empty(SZD->ZD_A_CDUS1) .AND. Empty(SZD->ZD_A_CDUS2) // Aprovação N2
		U_COM44ENC( "100003" , SZD->ZD_A_WFID) //Encerra o processo	
		//Manda email ao aprovador N2   	
		MsgRun("Processando Workflow ao aprovador N2. Aguarde...","",{|| CursorWait(), U_COM46APR(5,"02",SZD->ZD_A_CDUS1,,,,.F.) ,CursorArrow()})	
		WFSendMail({cEmpAnt,cFilAnt})	
		Return
	EndIf
	
	If !Empty(SZD->ZD_A_CDUS1) .AND. !Empty(SZD->ZD_A_CDUS1) // Aprovação N2
		MsgInfo("Esta divergencia já esta liberada N1 e N2")
		Return
	EndIf
Else
	MsgInfo("O grupo de aprovação "+SZD->ZD_A_GAPR+" não envia WF.")
EndIf
	
Return
