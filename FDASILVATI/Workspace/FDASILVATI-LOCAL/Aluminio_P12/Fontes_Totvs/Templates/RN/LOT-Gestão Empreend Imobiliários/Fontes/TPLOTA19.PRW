#include "rwmake.ch"
#include "COLORS.CH"
#include "FONT.CH"
#include "FOLDER.CH"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA19  ºAutor  ³Carlos A. Gomes Jr. º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Parcela de Residuo                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYINVA19(_cProposta,_cContrato)

Local x:=0,y:=0

Private aArea   := GetArea()
Private cTitulo := "Parcela de Residuo do Contrato No. " + _cContrato
Private oDlg19
Private aVetor  := {}
Private oListResid

Private _nResiduo  := 0
Private _nResiduoP := 0
Private _nResiduoJ := 0
Private _dVencto   := dDataBase + 10
Private _cPrefixo  := space(3)

If LFG->(DbSeek(xFilial("LFG")+LEB->LEB_CONTRA))
	
	While !LFG->(Eof()) .and. LFG->LFG_CONTRA == LEB->LEB_CONTRA
		LFD->(DbSeek(xFilial("LFD")+LFG->LFG_TIPO))
		Aadd(aVetor,{	Alltrim(LFD->LFD_DESC),;
		LFG->LFG_BASECO,;
		LFG->LFG_INDICE,;
		LFG->LFG_VALIND,;
		LFG->LFG_CORRME,;
		LFG->LFG_CORRAC,;
		LFG->LFG_RESIAC,;
		LFG->LFG_PARCEL})
		LFG->(DbSkip())
	End
	
	
	DEFINE MSDIALOG oDlg19 TITLE cTitulo FROM 000,000 TO 340,760 PIXEL
	
	@005,005 LISTBOX oListResid FIELDS HEADER 	"Parcela",;
												"Tipo",;
												"Data",;
												"Indice",;
												"%",;
												"Residuo Mes",;
												"Residuo Acum.",;
												"Corr. Anterior";
			SIZE 370,140 OF oDlg19 PIXEL
	
	oListResid:SetArray( aVetor )
	oListResid:bLine := {|| {	aVetor[oListResid:nAt,8],;
	aVetor[oListResid:nAt,1],;
	aVetor[oListResid:nAt,2],;
	aVetor[oListResid:nAt,3],;
	Transform(	aVetor[oListResid:nAt,4],"@e 999.999"),;
	Transform(	aVetor[oListResid:nAt,5],"@e 9,999,999.99"),;
	Transform(	aVetor[oListResid:nAt,7],"@e 9,999,999.99"),;
	Transform(	aVetor[oListResid:nAt,6],"@e 9,999,999.99")}}
	
	@154,260 BUTTON "&Gerar Parcela" 	SIZE 55,12 ACTION Gerar(_cProposta,_cContrato)
	@154,322 BUTTON "&Sair"  	   		SIZE 55,12 ACTION oDlg19:End()
	
	//	Busca o Valor do Residuo que foi negociado
	
	_nResiduo  := 0
	_nResiduoP := 0
	_nResiduoJ := 0
	
	LF8->(DbSetOrder(1))
	If LF8->(DbSeek(xFilial("LF8")+_cProposta))
		While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta
			_nResiduo  += LF8->LF8_RESTOT
			_nResiduoP += LF8->LF8_RESTTP
			_nResiduoJ += LF8->LF8_RESTTJ
			LF8->(DbSkip())
		End
	EndIf
	
	@150,180 SAY "Vencimento:"
	@157,180 GET _dVencto  PICTURE "@!"  SIZE 45,010

	@150,05  SAY "Residuo:"
	@157,05  GET _nResiduo	PICTURE "@e 9,999,999.99"  SIZE 045,010 WHEN .F.

	If _nResiduo <= 0
		Aviso(cTitulo, "Nao ha residuo para gerar parcela...", {"Ok"} )
	EndIf
	
	ACTIVATE MSDIALOG oDlg19 CENTER
Else
	Alert("Nao ha registro de residuo para esse contrato!")
Endif

RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gerar     ºAutor  ³Microsiga           º Data ³  05/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetiva a Negociacao.                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gerar(_cProposta,_cContrato)

If _nResiduo <= 0
	Aviso(cTitulo, "Nao pode ser gerada parcela, porque nao foi encontrado nenhum residuo paro o contrato!", {"Ok"} )
	Return
EndIf


If MsgYesNo("Confirma a Geracao da Parcela de Residuo?")
	
	DbSelectArea("LF7")
	LF7->(DbSetOrder(1))
	If LF7->(DbSeek(xFilial("LF7")+_cProposta))
		_cPrefixo := LF7->LF7_PREFIX
		lMsErroAuto := .F.
		
		LF8->(DbSetOrder(1))
		If LF8->(DbSeek(xFilial("LF8")+_cProposta))
			While !LF8->(Eof()) .and. LF8->LF8_FILIAL == xFilial("LF8") .and. LF8->LF8_PROPOS == _cProposta
				If LF8->LF8_RESTOT > 0
					T_GeraResiduo(_cPrefixo, _cProposta, _cContrato, LF8->LF8_RESTOT,LF8->LF8_RESTTP,LF8->LF8_RESTTJ, dDataBase, _dVencto, "GERA RESIDUO", .F., "","","",LF8->LF8_TIPO,LF8->LF8_SEQ)
					RecLock("LF8",.F.)
					LF8->LF8_RESTOT := 0
					LF8->LF8_RESACU := 0
					LF8->LF8_RESTTP := 0
					LF8->LF8_RESTTJ := 0
					LF8->LF8_RESACP := 0
					LF8->LF8_RESACJ := 0
					MsUnLock()
				EndIf
				LF8->(DbSkip())
			End
		EndIf
		
		//+-------------------------------------+
		//| GERA E1 DO RESIDUO, CASO NECESSARIO |
		//+-------------------------------------+
	Else
		Aviso(cTitulo, "Informação sobre o contrato nao pode ser localizada, parcela nao gerada. Verifique!", {"Ok"} )
	EndIf
	
	Aviso(cTitulo, "Parcela Gerada com Sucesso!", {"Ok"} )
	oDlg19:End()
EndIf

Return


