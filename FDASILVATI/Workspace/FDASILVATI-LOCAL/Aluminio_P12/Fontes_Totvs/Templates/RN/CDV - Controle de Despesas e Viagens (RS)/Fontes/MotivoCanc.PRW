#INCLUDE "Protheus.ch"
#INCLUDE "MotivoCanc.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MotivoCancºAutor  ³Itamar				 º Data ³  13/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Motivo do cancelamento da viagem							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CDV - Controle de Despesas de viagens						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function MotivoCanc()
Private cMotivo:=Space(50)

ChkTemplate("CDV")

If AllTrim(PtGetTheme()) $ "MDI/TEMAP10"
	DEFINE MSDIALOG oPrincipal FROM  000,000 TO 170,400 TITLE STR0001 PIXEL //'Motivo do Cancelamento da Viagem'
Else 
	DEFINE MSDIALOG oPrincipal FROM  000,000 TO 140,400 TITLE STR0001 PIXEL //'Motivo do Cancelamento da Viagem'
Endif

@ 20,05 SAY STR0002 OF oPrincipal PIXEL //'Informe o Motivo do Cancelamento'
oGet := TMultiGet():New(027, 05, bSETGET(cMotivo), oPrincipal, 190, 40,,,,,,.T.)

ACTIVATE MSDIALOG oPrincipal CENTERED ON INIT EnchoiceBar(oPrincipal, {|| OKT()}, {|| oPrincipal:End()}, , )

Return cMotivo

Static Function OKT()
	If AllTrim(cMotivo) == "" 
		MsgInfo(STR0003) //"A Rotina não poderá ser cancelada sem o motivo estar digitado."
	Else
		oPrincipal:End()
	EndIf                   
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AE_VisMotCancºAutor  ³Pablo S.G. Carreras º Data ³  14/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para visualizacao do motivo de cancelamento de solicita.º±±
±±º          ³de viagens.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAFIN-CDV-FNC 00000028861/2009                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function AE_VisMotCanc(cProc)

Local	aArea		:= GetArea()
Private cMotivo	:= Space(50)

ChkTemplate("CDV")

dbSelectArea("LJH")
LJH->(dbSetOrder(1))
If LJH->(dbSeek(xFilial("LJH") + cProc))
	cMotivo := Upper(LJH->LJH_MOTIVO)
	If AllTrim(PtGetTheme()) $ "MDI/TEMAP10"	
		DEFINE MSDIALOG oPrincipal FROM  000,000 TO 170,400 TITLE STR0001 PIXEL //'Motivo do Cancelamento da Viagem'
	Else
		DEFINE MSDIALOG oPrincipal FROM  000,000 TO 140,400 TITLE STR0001 PIXEL	 //'Motivo do Cancelamento da Viagem'
	Endif

	@ 20,05 SAY OemToAnsi(STR0004) + LTrim(LJH->LJH_CODSOL) OF oPrincipal PIXEL //"Motivo do cancelamento da solicitação "
	oGet := TMultiGet():New(028,05, bSETGET(cMotivo), oPrincipal,190,40,,,,,,.T.,,,{|u|.F.})
	oGet:EnableVScroll(.T.)                                     

	ACTIVATE MSDIALOG oPrincipal CENTERED ON INIT EnchoiceBar(oPrincipal, {||oPrincipal:End()}, {|| oPrincipal:End()}, , )
Else 
	MsgAlert(STR0005) //"Motivo de cancelamento nao encontrado!"
Endif
RestArea(aArea)

Return cMotivo
