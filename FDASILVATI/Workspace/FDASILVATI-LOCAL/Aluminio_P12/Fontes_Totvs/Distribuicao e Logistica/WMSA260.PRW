#INCLUDE "WMSA260.CH"  
#Include "Protheus.ch"

#DEFINE WMSA26001 "WMSA26001"
#DEFINE WMSA26002 "WMSA26002"

//-------------------------------------
/*/{Protheus.doc} WMSA260
Exclusao de uma faixa de enderecos no SBE.
@author Alex Egydio
@since 12/06/2001
@version 2.0                   
/*/
//-------------------------------------
Function WMSA260()
Local cFilBrow	:= ""
Local aAreaAnt	:= GetArea()

Private cCadastro	:= OemToAnsi(STR0001) // Exclusao de Enderecos
Private aRotina	:= { {OemToAnsi(STR0002),"WMA260Proc",0,1} } // Excluir
Private lInverte	:= .F.
Private cMarca	:= GetMark()

	DbSelectArea("SBE")
	// Variaveis Utilizadas como Parametros
	//---------------------------------------
	// MV_PAR01 - Armazem          De?
	// MV_PAR02                    Ate?
	// MV_PAR03 - Zona Armazenagem De?
	// MV_PAR04                    Ate?
	// MV_PAR05 - Estrutura Fisica De?
	// MV_PAR06                    Ate?
	// MV_PAR07 - Endereco         De?
	// MV_PAR08                    Ate?
	If	!Pergunte("DLA260", .T.)
		Return NIL
	EndIf
	// Seleciona os Registros Parametrizados
	cFilBrow := "BE_FILIAL   ='"+xFilial("SBE")                          +"' AND "
	cFilBrow += "BE_LOCAL   >='"+mv_par01+"' AND BE_LOCAL   <='"+mv_par02+"' AND "
	cFilBrow += "BE_CODZON  >='"+mv_par03+"' AND BE_CODZON  <='"+mv_par04+"' AND "
	cFilBrow += "BE_ESTFIS  >='"+mv_par05+"' AND BE_ESTFIS  <='"+mv_par06+"' AND "
	cFilBrow += "BE_LOCALIZ >='"+mv_par07+"' AND BE_LOCALIZ <='"+mv_par08+"'"
	// Browse padrao do sistema permitindo marcar e desmarcar linhas.
	FWMarkBrowse('SBE','BE_OK',,,lInverte,cMarca,'WMA260TudMk()',,,,,,cFilBrow,,,.F.)
	
	RestArea(aAreaAnt)
Return NIL
/*---------------------------------------------------------------------------
---WMA260Proc
---Inicia o Processo de Exclusao de Enderecos
---Alex Egydio 12/06/2001
---cAlias, Chracter, (Alias do arquivo)
---nReg, Numerico, (Numero do registro)
---nOpcx, Numerico, (Opcao selecionada)
---------------------------------------------------------------------------*/
Function WMA260Proc( cAlias, nReg, nOpcx )
	Processa({|lEnd| WMA260Manut(,,@lEnd)},cCadastro,OemToAnsi(STR0003),.T.) // Excluindo Enderecos
Return NIL
/*---------------------------------------------------------------------------
---WMA260Manut
---Exclui enderecos
---Alex Egydio 12/06/2001
---aRotAuto, Record, (Vetor utilizado na rotina automatica)
---nOpcAuto, Numerico, (Opção utilizada na rotina automatica)
---lEnd, Logico, (lEnd)
---------------------------------------------------------------------------*/
Function WMA260Manut(aRotAuto, nOpcAuto, lEnd)
Local aAreaAnt   := GetArea()
Local cArmazem   := ""
Local cEndereco  := ""
Local cEstFis    := ""
Local cAliasNew  := ""
Local cQuery     := ""
Local l260Auto   := .F.
Local l260Erro   := .F.
Local nX         := 0
Local nY         := 0
Local nOpca	     := 0
Local nRecGo     := 0

Default aRotAuto := {}
Default nOpcAuto := 5
Default lEnd     := .F.

	// Execucao via Rotina Automatica
	If Len(aRotAuto) > 0
		l260Auto := .T.
	EndIf
	
	If l260Auto
		// Valida o Array da Rotina Automatica
		For nX := 1 To Len(aRotAuto)
			If	!(Len(aRotAuto[nX])==4)
				l260Erro := .T.
				Exit
			EndIf
			For nY := 1 To 4
				If	!(ValType(aRotAuto[nX,nY])=='C').Or.Empty(aRotAuto[nX,nY])
					l260Erro := .T.
					Exit
				EndIf
			Next nY
		Next nX
	Else
		// Preenche vetor aRotAuto com os enderecos selecionados para exclusao
		dbSelectArea("SBE")
		cAliasNew := GetNextAlias()
		cQuery := "SELECT SBE.R_E_C_N_O_ RECNOSBE"
		cQuery +=  " FROM "+RetSqlName("SBE")+" SBE"
		cQuery += " WHERE SBE.BE_FILIAL ='"+xFilial("SBE")+"'"
		cQuery +=   " AND SBE.BE_LOCAL >='"+mv_par01+"'"
		cQuery +=   " AND SBE.BE_LOCAL <='"+mv_par02+"'"
		cQuery +=   " AND SBE.BE_CODZON >='"+mv_par03+"'"
		cQuery +=   " AND SBE.BE_CODZON <='"+mv_par04+"'"
		cQuery +=   " AND SBE.BE_ESTFIS >='"+mv_par05+"'"
		cQuery +=   " AND SBE.BE_ESTFIS <='"+mv_par06+"'"
		cQuery +=   " AND SBE.BE_LOCALIZ >='"+mv_par07+"'" 
		cQuery +=   " AND SBE.BE_LOCALIZ <='"+mv_par08+"'"
		cQuery +=   " AND SBE.D_E_L_E_T_ =' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
		While (cAliasNew)->(!Eof())
			SBE->(MsGoTo((cAliasNew)->RECNOSBE))
			dbSelectArea("SBE")
			If	IsMark("BE_OK",cMarca,lInverte)
				aAdd(aRotAuto, Array(5) )
				aRotAuto[Len(aRotAuto),1] := xFilial('SBE')
				aRotAuto[Len(aRotAuto),2] := SBE->BE_LOCAL
				aRotAuto[Len(aRotAuto),3] := SBE->BE_LOCALIZ
				aRotAuto[Len(aRotAuto),4] := SBE->BE_ESTFIS
				aRotAuto[Len(aRotAuto),5] := SBE->(Recno())
			EndIf
			(cAliasNew)->(dbSkip())
		EndDo
		(cAliasNew)->(dbCloseArea())
	EndIf
	
	If	l260Erro
		WmsMessage(STR0007,WMSA26002,,,,STR0008) // Um ou mais campos obrigatórios não foram preenchidos. // Preencha os campos cujos títulos possuem o símbolo '*' (asterisco).
	ElseIf Len(aRotAuto)>0
		If !l260Auto
			dbSelectArea("SBE")
			ProcRegua(Len(aRotAuto))
		EndIf
		For nX := 1 To Len(aRotAuto)
			cArmazem  := If(Len(aRotAuto[nX])>=2,aRotAuto[nX,2],Space(Len(BE_LOCAL)))
			cEndereco := If(Len(aRotAuto[nX])>=3,aRotAuto[nX,3],Space(Len(BE_LOCALIZ)))
			cEstFis   := If(Len(aRotAuto[nX])>=4,aRotAuto[nX,4],Space(Len(BE_ESTFIS)))
			nRecGo    := If(Len(aRotAuto[nX])>=5,aRotAuto[nX,5],0)
			If !l260Auto
				IncProc()
				If	lEnd
					Exit
				EndIf
			EndIf
			// Verifica se a saldo no endereco
			dbSelectArea("SBF")
			dbSetOrder(6)	// BF_FILIAL + BF_LOCAL + BF_LOCALIZ + BF_ESTFIS
			nOpca := 0		// se nOpca diferente de zero, nao excluir o endereco pois ha saldo em estoque
			If dbSeek(xFilial("SBF")+cArmazem+cEndereco+cEstFis,.F.) .And. (QtdComp(SBFSaldo(.F.))>QtdComp(0))
				If !l260Auto
					If (nOpca := WmsMessage(WmsFmtMsg(STR0004,{{"[VAR01]",SBF->BF_LOCAL},{"[VAR02]",SBF->BF_LOCALIZ},{"[VAR03]",SBF->BF_ESTFIS}}),WMSA26001,10,,{STR0005,STR0006})) == 2 // Existe saldo em estoque no armazém/endereço/estrutura [VAR01]/[VAR02]/[VAR03]. Este endereço não será excluído. // Continuar // Cancelar
						Exit
					EndIf
				Else
					nOpcA := 1
				EndIf
			EndIf
			// Exclui os Enderecos Selecionados
			dbSelectArea("SBE")
			If nRecGo > 0
				dbGoto(nRecGo)
			Else
				dbSetOrder(7)	// BE_FILIAL + BE_LOCAL + BE_LOCALIZ + BE_ESTFIS
				dbSeek(xFilial("SBE")+cArmazem+cEndereco+cEstFis, .F.)
			EndIf
			If	nOpca==0 .And. !Eof()
				RecLock("SBE",.F.)
				dbDelete()
				MsUnLock()
			EndIf
		Next nX
		MarkBRefresh()
	EndIf
	RestArea(aAreaAnt)
Return Nil
/*---------------------------------------------------------------------------
---WMA260TudMk
---Marca todos os Registros da MarkBrowse()
---Alex Egydio 12/06/2000
---------------------------------------------------------------------------*/
Function WMA260TudMk()
Local aAreaAnt	:= GetArea()
Local lMarca	:=  NIL
	DbSelectArea("SBE")
	SBE->(DbSetOrder(1))
	SBE->(DbSeek(xFilial("SBE")))
	While SBE->(!Eof()) .And. SBE->BE_FILIAL == xFilial("SBE")
		If	(lMarca == NIL)
			lMarca := (SBE->BE_OK == cMarca)
		EndIf
		RecLock("SBE",.F.)
		SBE->BE_OK := If( lMarca," ",cMarca )
		MsUnLock()
		SBE->(DbSkip())
	EndDo
	RestArea(aAreaAnt)
Return NIL