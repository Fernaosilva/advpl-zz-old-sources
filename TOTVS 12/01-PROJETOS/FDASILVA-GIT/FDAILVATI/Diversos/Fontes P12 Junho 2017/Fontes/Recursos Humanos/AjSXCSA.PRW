#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "AJSXCSA.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ±±
±±ºPrograma    ³AjSXACSA   ºAutor    ³Inovação - RH       º Data ³  29/06/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.       ³ Fonte responsávels pelos ajustas na versão p12.               º±±
±±º            ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ DATA      ³ Chamado     ³  MOTIVO DA ALTERACAO                ³±±
±±³Gabriel A.  ³10/08/2016 ³TVTQ84       ³Ajuste no inicializador padrão do    ³±±
±±³            ³           ³             ³campo RBH_DIMPOR.                    ³±±
±±³Esther V.   ³30/10/2016 ³TVOH80       ³Ajuste no usado dos campos RBD_FILIAL³±±
±±³            ³           ³             ³e RB8_FILIAL.                        ³±±
±±³Oswaldo L   ³27-04-17   ³DRHPONTP300  ³Entre os dias 24-04-17 e 26-04-17    ³±±
±±³            ³           ³             ³baixamos os fontes do TFS das pastas ³±±
±±³            ³           ³             ³MAIN, 12.1.14 e 12.1.16. Conforme    ³±±
±±³            ³           ³             ³solicitado fizemos merge delas,depois³±±
±±³            ³           ³             ³removemos alteracoes em SX           ³±±
±±³Esther V.   ³08/05/2017 ³DRHPONTP-330 ³Incluida validacao de compartilhamen-³±±
±±³            ³           ³             ³to p/ tabelas envolvendo campo _MAT. ³±±
±±³M. Silveira ³09/05/2017 ³DRHPONTP-444 ³Ajuste p/ permitir alterar o tamanho ³±±
±±³            ³           ³             ³do campo RB6_COEFIC.                 ³±±
±±ÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Main function CSALoad()

	Local lRet		:= .T.
	Local aArea		:= GetArea()
	Local lDicDB	:= MPDicInDB()

	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	
	If SX3->( DbSeek("RBH_DIMPOR") )
		If SX3->X3_RELACAO <> 'If(!Inclui, FDesc("RBK",RBH->RBH_IMPORT,"RBK_DESCRI"),"")'
			RecLock('SX3', .F.)
				SX3->X3_RELACAO := 'If(!Inclui, FDesc("RBK",RBH->RBH_IMPORT,"RBK_DESCRI"),"")'
			MsUnlock()
		EndIf
	EndIf
	
	If SX3->( DbSeek("RB8_FILIAL") ) .AND. !(X3USO(SX3->X3_USADO))
		RecLock('SX3', .F.)
			If lDicDB
				SX3->X3_USADO := "x       x x x x x    x  x       x    x  x       x       x    x  x       x       x       x x     x       x         x     "
			Else
				SX3->X3_USADO := "€ª„€„€€„€€€ €€"
			EndIf
		MsUnlock()
	EndIf
	If SX3->( DbSeek("RBD_FILIAL") ) .AND. !(X3USO(SX3->X3_USADO))
		RecLock('SX3', .F.)
			If lDicDB
				SX3->X3_USADO := "x       x x x x x    x  x       x    x  x       x       x    x  x       x       x       x x     x       x         x     "
			Else
				SX3->X3_USADO := "€ª„€„€€„€€€ €€"
			EndIf
		MsUnlock()
	EndIf
	If SX3->(DbSeek("RB6_NIVEL")) .AND. SX3->X3_RESERV <> '“€'
		RecLock("SX3",.F.)
			SX3->X3_RESERV := '“€'
		MsUnLock()
	EndIf

	If SX3->(dbSeek("RB6_COEFIC"))
		If X3TreatUso(SX3->X3_USADO) != "x       x       x       x       x       x    x  x       x       x    x  x      xx       x       x x     x       x       " .Or. ;
			X3TreatUso(SX3->X3_RESERV) != X3TreatUso("  xxxxxx  xxxxxx")
			RecLock("SX3",.F.)
				SX3->X3_USADO := X3TreatUso("x       x       x       x       x       x    x  x       x       x    x  x      xx       x       x x     x       x       ")
				SX3->X3_RESERV := X3TreatUso("  xxxxxx  xxxxxx")
			SX3->(msUnlock())
		EndIf
	EndIf	

	RestArea(aArea)
	
	lRet := fChkConv12()
	If !lRet
		Return
	EndIf

	ValCompSRA() //valida compartilhamento entre tabelas

Return (.T.)


/*/{Protheus.doc} ValCompSRA
Valida compartilhamento das tabelas que envolvem o campo Matrícula.
@author esther.viveiro
@since 08/05/2017
@version P12
@return logico, .T. para validação OK; .F. para inconsistência no compartilhamento.
/*/
Function ValCompSRA()

Local aCompart:= {}	//Varivael para verificar compartilhamento entre tabelas
Local cTabelas := ""
Local nX := 0

	//VERIFICA COMPARTILHAMENTO ENTRE AS TABELAS SRA/SQ8/SQC/SQ9/RAF/RBI/RBN/SR7/SR3/SR9/RAS
	aAdd(aCompart,{"SRA",FWModeAccess( "SRA", 1) + FWModeAccess( "SRA", 2) + FWModeAccess( "SRA", 3)})
	aAdd(aCompart,{"SQ8",FWModeAccess( "SQ8", 1) + FWModeAccess( "SQ8", 2) + FWModeAccess( "SQ8", 3)})
	aAdd(aCompart,{"SQC",FWModeAccess( "SQC", 1) + FWModeAccess( "SQC", 2) + FWModeAccess( "SQC", 3)})
	aAdd(aCompart,{"SQ9",FWModeAccess( "SQ9", 1) + FWModeAccess( "SQ9", 2) + FWModeAccess( "SQ9", 3)})
	aAdd(aCompart,{"RAF",FWModeAccess( "RAF", 1) + FWModeAccess( "RAF", 2) + FWModeAccess( "RAF", 3)})
	aAdd(aCompart,{"RBI",FWModeAccess( "RBI", 1) + FWModeAccess( "RBI", 2) + FWModeAccess( "RBI", 3)})
	aAdd(aCompart,{"RBN",FWModeAccess( "RBN", 1) + FWModeAccess( "RBN", 2) + FWModeAccess( "RBN", 3)})
	aAdd(aCompart,{"SR7",FWModeAccess( "SR7", 1) + FWModeAccess( "SR7", 2) + FWModeAccess( "SR7", 3)})
	aAdd(aCompart,{"SR3",FWModeAccess( "SR3", 1) + FWModeAccess( "SR3", 2) + FWModeAccess( "SR3", 3)})
	aAdd(aCompart,{"SR9",FWModeAccess( "SR9", 1) + FWModeAccess( "SR9", 2) + FWModeAccess( "SR9", 3)})
	aAdd(aCompart,{"RAS",FWModeAccess( "RAS", 1) + FWModeAccess( "RAS", 2) + FWModeAccess( "RAS", 3)})

	For nX := 2 to Len(aCompart)
		If aCompart[nX,2] != aCompart[1,2]
			cTabelas += aCompart[nX,1] + " ; "
		EndIf
	Next nX

	If !Empty(cTabelas)
		cTabelas := SUBSTR(cTabelas,1,(len(cTabelas)-2))
		//"O Modo de Acesso do relacionamento para as tabelas que envolvem o campo Matricula devem possuir um compartilhamento igual ao cadastro de Funcionários!"
		//"Altere o modo de acesso através do Configurador dos arquivos a seguir:"
		MsgInfo( oEmToAnsi( STR0001 );
		+ CRLF + CRLF + oEmToAnsi( STR0002 ) + CRLF + CRLF + oEmToAnsi( cTabelas ) )
		Return (.F.)
	EndIf

Return (.T.)
