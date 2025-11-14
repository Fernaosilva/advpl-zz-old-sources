#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                 
±±ºPrograma    ³AjSXRSP    ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista    ³ DATA      ³ Ticket/Issue³  MOTIVO DA ALTERACAO                ³±±
±±º            ³           ³             ³                                     ³±±
±±ºMarcelo F   ³20/01/2017 ³ #375145     ³Ajuste na função RSPLoad para inclus.³±±
±±º            ³           ³ MRH-5681    ³do campo responsável no perg. RSR004 ³±±
±±³            ³           ³             ³                                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍ±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Main function RSPLoad()
Local lRet := .T.
Local aSXBDados := {}
Local aDadosSX3	:= {}

lRet := fChkConv12()
If !lRet
 	Return
Endif

SX1->(dbSetOrder(1))

//----------------------------- RSR004 - AJUSTE ----------------------------//
//Atualização de duas novas perguntas para o relatório de vagas RSPR004 
//Não existe tratamento de pais, pois o campo Responsável é 'ALL'
//CheckSX1 (ENGXFUN.PRW)
CheckSX1("RSR004","16","Responsável ?","¿Responsable ?","Responsible ?",;
		"MV_CHG","C",99,0,0,"G","","SRA","","S", "MV_PAR16",;
		"","","","","","","","","","","","","","","","",,,,"")
CheckSX1("RSR004","17","Analitico/Sintetico ?","¿Analitico/Sintetico ?","Detailed/Summarized ?",;
		"MV_CHH","N",1,0,2,"C","","","","S", "MV_PAR17",;
		"Analítico","Analitico","Detailed","","Sintético","Sintetico","Summarized","","","","","","","","","",,,,".RHTPREL.")

//De acordo com documentação, XB_COLUNA não é alterado pelo EngSXBxxx
If SXB->(DbSeek( "SRAPT3201" ) ) .And. SXB->XB_COLUNA != "13"
	SXB->( Reclock("SXB", .F.) )
		SXB->XB_COLUNA   := "13"
	SXB->( MsUnlock() )
EndIf
If SXB->(DbSeek( "SRAPT3202" ) ) .And. SXB->XB_COLUNA != "14"
	SXB->( Reclock("SXB", .F.) )
		SXB->XB_COLUNA   := "14"
	SXB->( MsUnlock() )
EndIf

aAdd( aSXBDados, { {"SRAPT3", "6", "01", "  "}, { {"XB_CONTEM", ""} } } )
aAdd( aSXBDados, { {"SRAPT3", "7", "01", "  "}, { {"XB_CONTEM", "Space(FWSizeFilial())"} } } )
aAdd( aSXBDados, { {"SRAPT3", "7", "02", "  "}, { {"XB_CONTEM", "Replicate('Z', FWSizeFilial())"} } } )

If FindFUnction("EngSXB117")
	EngSXB117( aSXBDados )
EndIf

//nao usado
Aadd ( aDadosSX3, { { 'QP_AREA' }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       ") } , { 'X3_RESERV',  X3TreatUso("x  x xxxx       ")} } } )
Aadd ( aDadosSX3, { { 'QP_TOPICO' }, { { 'X3_USADO',  X3TreatUso("x       x       x       x       x       x       x       x       x       x       x       x       x       x       x       ") } , { 'X3_RESERV',  X3TreatUso("x  x xxxx       ")} } } )


If FindFUnction("ENGSX3117")
	EngSX3117(aDadosSX3)
Endif


Return (.T.)
