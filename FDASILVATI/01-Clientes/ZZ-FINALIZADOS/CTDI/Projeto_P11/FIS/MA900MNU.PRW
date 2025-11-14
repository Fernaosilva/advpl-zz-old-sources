#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"


//*************************************************************************//
// Programa  ³ MA900MNU ³ Autor ³ Wesley Justiniano      Data ³ 28/03/2012 //
//*************************************************************************//
// Descricao ³ Adiciona opcao no menu da rotina de acertos fiscais.        //
//           ³ para permitir editar a chave da nf-e.                       //
//*************************************************************************//
// Empresa ³ Empresa CTDI                                                 //
//*************************************************************************//
// Rotina para gravar a chave da NFe nas tabelas SF1 e SFT para atender os Sped´s [Fiscal e Pis/Cofins]

User Function MA900MNU()

aAdd(aRotina,{"Chave NF-e","u_ChvNFSFT()" , 0 , 3,0,NIL}) 

Return(aRotina)



User Function ChvNFSFT()

Local _aArea	 := GetArea()
Local _aAreaSF3  := SF3->(GetArea())
Local _aAreaSFT  := SFT->(GetArea())
Local _aAreaSF1  := SF1->(GetArea())

//+-----------------------------------------------------------------+
//| Preencher o campo F3_CHVNFE na rotina de Acertos Fiscais        |
//+-----------------------------------------------------------------+

If (ALLTRIM(SF3->F3_ESPECIE) == "NFE") .OR. (ALLTRIM(SF3->F3_ESPECIE) == "CTE") .OR. ;
	((ALLTRIM(SF3->F3_ESPECIE) == "SPED") .AND. (SF3->F3_FORMUL <> "S"))

	cChvNfe := SF3->F3_CHVNFE
	
	@ 0,0 TO 300,850 dialog oDlg TITLE "Atualizar Chave da NF-e(Nota Fiscal Eletronica) e CT-e(Conhecimento Eletronico)"
			
	@ 05,10 say "Chave da NFe ou CTe: "
	@ 05,15 GET cChvNfe picture "@R 99999999999999999999999999999999999999999999" size 140,10
	
		
	@ 08,15 BUTTON "Confirmar" SIZE 40,10 ACTION F_AQGRVNFE()
				
	ACTIVATE DIALOG oDlg CENTER

Else
	MsgAlert("Espécie diferente de SPED, CTE ou NFE","Espécie Invalida")
EndIf

RestArea( _aAreaSF1 )
RestArea( _aAreaSFT )
RestArea( _aAreaSF3 )
RestArea( _aArea )
RETURN(.T.)

//|-------------------------------------------------------------------------------------+
//| Efetua a gravacao no campo F1_CHVNFE                                                |
//|-------------------------------------------------------------------------------------+

STATIC FUNCTION F_AQGRVNFE()

If VAZIO(cChvNfe) .OR. LEN(ALLTRIM(cChvNfe)) < 44
	MsgAlert("Espécie = "+AllTrim(SF3->F3_ESPECIE)+" e Chave da NFe/CTe vazia ou Incompleta!!!","Chave Vazia ou Incompleta")
	Return Nil
EndIf

RecLock( "SF3", .F. )
SF3->F3_CHVNFE:= cChvNfe
SF3->( MsUnLock() )

dbSelectArea("SFT")
dbSetOrder(3)
If DBSeek(xFilial("SFT") + SF3->(IIF(LEFT(F3_CFO,1) $ "123", "E", "S") + F3_CLIEFOR + F3_LOJA + F3_SERIE + F3_NFISCAL) )
	While !EOF() .AND. SFT->FT_TIPOMOV == IIF(LEFT(SF3->F3_CFO,1) $ "123", "E", "S") .AND. ;
		SFT->FT_CLIEFOR == SF3->F3_CLIEFOR .AND. SFT->FT_LOJA == SF3->F3_LOJA .AND. ;
		SFT->FT_SERIE == SF3->F3_SERIE .AND. SFT->FT_NFISCAL == SF3->F3_NFISCAL

		RecLock( "SFT", .F. )
		SFT->FT_CHVNFE:= cChvNfe
		SFT->( MsUnLock() )

		dbSelectArea("SFT")
		dbSetOrder(3)
		dbSkip()
	End
EndIf

If SF3->(LEFT(F3_CFO,1) $ "123")
	dbSelectArea("SF1")
	dbSetOrder(1)
	If MsSeek(xFilial("SF1") + SF3->(F3_NFISCAL + F3_SERIE + F3_CLIEFOR + F3_LOJA))
		RecLock( "SF1", .F. )
		SF1->F1_CHVNFE:= cChvNfe
		SF1->( MsUnLock() )
	EndIf
EndIf

Close(Odlg)

Return(.T.)