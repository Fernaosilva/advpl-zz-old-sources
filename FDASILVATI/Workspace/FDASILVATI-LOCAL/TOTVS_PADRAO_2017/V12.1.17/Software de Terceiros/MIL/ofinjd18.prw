#include "PROTHEUS.CH"
#include "OFIXDEF.CH"
#include "OFINJD18.CH"

Static cMVGARJD_T := OFNJD15SIMU()

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @type function
    @author Rubens Takahashi
    @since  25/07/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007537_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFINJD18 บAutor  ณ Takahashi          บ Data ณ 01/06/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Solicita็ใo de Garantia da John Deere                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Oficina - John Deere                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function OFINJD18(cSituac , cTipTem , cLibVOO , cStatusTT , aRetWS )

Local aPeca
Local aSrvc
Local nCont
Local nCntFor

Local aPecaPMP

Local nRecVMB
Local cAliasVOO := "ALIASVOO"
Local cAliasREQ := "ALIASREQ"

Local nAuxTotal := 0

Local lNovaSG := .f.

Local cAuxTipTem
Local cAuxLibVOO

Local aAuxIteVO4 := {}
Local aIteVO4    := {}

Local aIteVSJ := {}

Local aIteTemp := {}
Local aCabSGJD := {}
Local aIteSGJD := {}

Local lB1CODFAB := (SB1->(FieldPos("B1_CODFAB")) <> 0)

Local cAliasVX5 := "TVX5"

Local aTpGarCod := {}
Local aTpGarDes := {}

Local aRetParam := {}
Local aParParam := {}

Local cGSerDesloc
Local cCSerDesloc
Local cTSerDesloc

Local cTTSerRev
Local cGSerRev
Local cCodSecRev
Local cDepGarRev
Local cTipSerRev

Local cTTPecPMP
Local cTTSerPMP
Local cGSerPMP
Local cCodSecPMP
Local cDepGarPMP
Local cTipSerPMP
Local cCodServPMP

Local cUM

Local cCodGar := ""

Local nii
Local cTitAviso
Local cMsgPeca

Local cVMBAlias := GetNextAlias()
Local cAliasSG := "TRECVMB"

Local nVMBRecno

Local cMVGRUVEI
Local cAliasAMS := "TAMS"

Local cProbConvPeca

Local oLoginHelper
Local oLogger
Local lErro := .f.

Local cPerg := "OFINJD15"
Pergunte(cPerg,.f.,,,,.f.)

cGSerDesloc  := MV_PAR20	// "02"
cCSerDesloc  := MV_PAR21	// "DESLOC         "
cTSerDesloc  := MV_PAR22	// "DJD"

cTTSerRev	 := MV_PAR23	// "GJD "
cGSerRev     := MV_PAR24	// "01"
cCodSecRev   := MV_PAR25	// "001"
cDepGarRev   := MV_PAR26	// "G"
cTipSerRev   := MV_PAR27	// "MTI"

cTTPecPMP    := MV_PAR28	// "GJDP"
cTTSerPMP    := MV_PAR29	// Tipo de tempo de Servico de PMP
cGSerPMP     := MV_PAR30	// "01"
cCodSecPMP   := MV_PAR31	// Codigo da Secao para servico de PMP
cDepGarPMP   := MV_PAR32	// "G"
cTipSerPMP   := MV_PAR33	// Tipo de Servico de Revisao
cCodServPMP	 := MV_PAR35	// Codigo de Servico PMP

// Conversao de Unidade de Medida
Private aConvUM := {}
If !Empty(MV_PAR38)
	aConvUM := StrTokArr(AllTrim(MV_PAR38),";")
	aSort(aConvUM)
Else
	AADD( aConvUM , "BD/L " )
EndIf
//

//Cancelamento
If cSituac == "C"

	//Otavio - 22/01/2014 - Hแ casos onde a John Deere autoriza valores diferentes dos enviados. Por isso, o OFINJD15 realiza o cancelamento e em seguida a requisi็ใo com os valores retornados da John Deere.
	If FM_PILHA("OFINJD15") //Cancelamento Manual
		Return .t.
	EndIf

	//Otavio -  23/01/2014 - Verifica se para esta libera็ใo (VOO) foi emitida nota e se possui servi็o.
	cSQL := "SELECT VOO.VOO_SERNFI, VOO.VOO_NUMNFI, VOO.VOO_TOTSRV, VOO.VOO_TOTPEC "
	cSQL +=  " FROM " + RetSQLName("VOO") + " VOO "
	cSQL += " WHERE VOO.VOO_FILIAL = '" + xFilial("VOO") + "'"
	cSQL +=   " AND VOO.VOO_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
	cSQL +=   " AND VOO.VOO_TIPTEM = '" + cTipTem + "'"
	cSQL +=   " AND VOO.VOO_LIBVOO = '" + cLibVOO + "'"
	cSQL +=   " AND VOO.D_E_L_E_T_ = ' ' "
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), cAliasVOO, .T., .T. )

	//Nใo encontrou nota fiscal. Portanto, nใo se trata de um cancelamento de nota fiscal e deve ser verificada a garantia JD.
	If Empty(( cAliasVOO )->VOO_SERNFI) .and. Empty(( cAliasVOO )->VOO_NUMNFI) .and. cStatusTT <> "F"

		//Otavio -  11/02/2014 - Se todos os status das SGs deste tipo de tempo da OS nao forem "Nao enviada / Rejeitado / Deletado", serแ barrado o cancelamento da libera็ใo.
		cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRECNO"
		cSQL += " FROM " + RetSQLName("VMB") + " VMB "
		cSQL +=        " JOIN " + RetSQLName("VMC") + " VMC "
		cSQL +=        " ON VMC_FILIAL = VMB_FILIAL AND VMC_CODGAR = VMB_CODGAR AND VMC.D_E_L_E_T_ = ' ' "
		cSQL += " WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
		cSQL +=   " AND VMB.VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
		cSQL +=   " AND ( "
		cSQL +=           " VMB.VMB_STATUS NOT IN ('  ','04','05','03','09','12') " // Nao enviada / Rejeitado / Deletado
		cSQL +=           " OR
		cSQL +=           " ( "
		cSQL +=               " VMB.VMB_STATUS IN ('03','09','12') "
		cSQL +=               " AND ( "
		cSQL +=                 " ( ( VMC.VMC_TIPOPS = 'P' OR ( VMC.VMC_TIPOPS = 'O' AND VMC.VMC_CODITE <> '       ' ) ) AND VMC.VMC_VTPECR <> 0 ) " // Ao menos uma peca foi paga
		cSQL +=                 " OR "
		cSQL +=                 " ( ( VMC.VMC_TIPOPS = 'S' OR ( VMC.VMC_TIPOPS = 'O' AND VMC.VMC_CODITE =  '       ' ) ) AND VMC.VMC_VTSERR <> 0 ) " // Ao menos um servico foi pago
		cSQL +=               " ) "
		cSQL +=           " ) "
		cSQL +=       " ) "
		cSQL +=   " AND VMB.D_E_L_E_T_ = ' ' "
		cSQL +=   " AND VMC.VMC_TIPTEM = '" + cTipTem + "'"
		nRecVMB := FM_SQL(cSQL)

		If nRecVMB <> 0
			MsgAlert(STR0019,STR0018) // "Existem solicita็๕es de garantia para esta ordem de servi็o que foram transmitidas para a John Deere. Nใo serแ possํvel cancelar a libera็ใo deste tipo de tempo se o status destas solicita็๕es estiverem vแlidas na John Deere!"
			( cAliasVOO )->( dbCloseArea() )
			DisarmTransaction()
			RollbackSx8()
			MsUnlockAll()
			Return (.f.)
		EndIf

		// Remove as Pecas/Servicos da Liberacao de Tipo de Tempo que estแ sendo cancelada ...
		cSQL := "SELECT VMC_CODGAR, VMC_SEQGAR "
		cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
		cSQL +=         " JOIN " + RetSQLName("VMC") + " VMC ON VMC.VMC_FILIAL = VMB.VMB_FILIAL AND VMC.VMC_CODGAR = VMB.VMB_CODGAR AND VMC.D_E_L_E_T_ = ' '"
		cSQL += "WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
		cSQL +=  " AND VMB.VMB_NUMOSV = '" +  VO1->VO1_NUMOSV + "'"
		cSQL +=  " AND VMB.VMB_STATUS = '  '" // Remove somente quando a solicitacao nao foi enviada
		cSQL +=  " AND VMB.D_E_L_E_T_ = ' '"
		cSQL +=  " AND VMC.VMC_LIBVOO = '" + cLibVOO + "'"
		cSQL +=  " AND VMC.VMC_ORIGEM <> '1'" // Remove itens que foram importados do webservice (Revisao/PMP)
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasREQ , .F., .T. )
		While !(cAliasREQ)->(Eof())

			cCodGar := (cAliasREQ)->VMC_CODGAR

			aIteTemp := {}
			AADD( aIteTemp , { "LINPOS"    , "VMC_SEQGAR" , (cAliasREQ)->VMC_SEQGAR } )
			AADD( aIteTemp , { "AUTDELETA" , "S" , Nil })

			AADD( aIteSGJD,aClone(aIteTemp))

			(cAliasREQ)->(dbSkip())
		End
		(cAliasREQ)->(dbCloseArea())

		If Len(aIteSGJD) > 0

			VMB->(dbSetOrder(1))
			VMB->(dbSeek(xFilial("VMB") + cCodGar))

			AADD( aCabSGJD , { "VMB_CODGAR" , cCodGar , NIL } )
			AADD( aCabSGJD , { "VMB_TIPGAR" , VMB->VMB_TIPGAR , NIL } )

			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| OFINJD15(x,y,z)},aCabSGJD,aIteSGJD,4)
			If lMsErroAuto
				MsUnlockAll()
				MostraErro()
				Return .f.
			EndIf
			//
		EndIf
		//

	// Encontrou nota fiscal e s้rie para este tipo de tempo.
	// Entใo se trata de um cancelamento da emissใo da NF do tipo de tempo de garantia.
	Else
		// Cancelamento da NF de Servicos
		If ( cAliasVOO )->VOO_TOTSRV <> 0

			lErro := .f.

			cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRECNO"
			cSQL += " FROM " + RetSQLName("VMB") + " VMB JOIN " + RetSQLName("VMC") + " VMC ON VMC.VMC_FILIAL = VMB.VMB_FILIAL AND VMC.VMC_CODGAR = VMB.VMB_CODGAR AND VMC.D_E_L_E_T_ = ' '"
			cSQL += " WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
			cSQL += " AND VMB.VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
			cSQL += " AND "
			cSQL += " ( ( VMB.VMB_SRVNNF = '" + ( cAliasVOO )->VOO_NUMNFI + "'" // Mesma NF da libera็ใo
			cSQL += "     AND VMB.VMB_SRVSNF = '" + ( cAliasVOO )->VOO_SERNFI + "' )" // Mesma s้rie da libera็ใo
			cSQL += "   OR VMC.VMC_LIBVOO = '" + cLibVOO + "' ) "
			cSQL += " AND VMB.D_E_L_E_T_ = ' ' "
			cSQL += " AND VMC.VMC_TIPTEM = '" + cTipTem + "'"
			nRecVMB := FM_SQL(cSQL)
			If nRecVMB <> 0
				VMB->(dbGoTo(nRecVMB))
				 // VMB_STATSG DIFERENTE DE 2=NF Enviada / 5=Pagto Efetuado
				 // OU
				 // VMB_STATUS IGUAL A 04=Rejeitado/05=Deletado/07=Retornado
				If (!(VMB->VMB_STATSG $ "2/5") .or. VMB->VMB_STATUS $ "04/05/07") .OR. OFNJD15SERIE5000()
					If !RecLock("VMB",.f.)
						lErro := .t.
					Else
						VMB->VMB_SRVSNF := " "
						VMB->VMB_SRVNNF := " "
						VMB->VMB_STATSG := "1" //Pendente NF
						VMB->(MsUnLock())
					EndIf
				Else
					// --------------------------------------------------------------------------------------------------------------------------------------- //
					// Rubens - 16/03/2016                                                                                                                     //
					// De acordo com instru็ใo da Neusa Fensterseifer atrav้s de email enviado em 19/01/2015, quando o n๚mero da nota fiscal de servico        //
					// jแ foi enviada a John Deere atrav้s do WebService, somente o usuแrio administrador deve ter permissใo para cancelamento da nota fiscal. //
					// --------------------------------------------------------------------------------------------------------------------------------------- //
					MsgInfo(STR0022 + CHR(13) + CHR(10) + STR0023 , STR0018 ) // "N๚mero da nota fiscal jแ foi enviada a John Deere." / "Para cancelamento serแ necessแrio informar o usuแrio e senha de administrador."
					oLoginHelper := DMS_LoginHelper():New()
					While .t.
						If (lErro := !oLoginHelper:GetUserPass())
							Exit
						Else
							If (lErro := !oLoginHelper:IsAdmin())
								MsgStop( STR0024 , STR0018 ) // "Somente o usuแrio administrador do sistema pode cancelar a nota fiscal de servi็o."
								Loop
							Else
								MsgInfo( STR0025 , STR0018 ) // "Ao final da gera็ใo da nova nota fiscal de servi็o, ้ necessแrio abrir um DTAC na John Deere informando o novo n๚mero de nota fiscal gerada."

								oLogger := DMS_Logger():New()
								oLogger:LogToTable({ ;
									{'VQL_AGROUP'     , 'OFINJD15'        },;
									{'VQL_TIPO'       , 'CANC_NFS_TRANSR' },;
									{'VQL_DADOS'      , '{ "USERID" : "' + __cUserID + '" , "USERNAME" : "' + Upper(cUserName) + '", "ENV_SERIE" : "' + VMB->VMB_SRVSNF + '" , "ENV_NF" : "' + VMB->VMB_SRVNNF + '" , "CANC_SERIE" : "' + ( cAliasVOO )->VOO_SERNFI + '" , "CANC_NF" : "' + ( cAliasVOO )->VOO_NUMNFI + '" }' } ,;
									{'VQL_FILORI'     , xFilial("VMB")    } ;
									})
								Exit
							EndIf
						EndIf
					End
				EndIf
			Else
				MsgStop(STR0021,STR0018) // "A nota fiscal deste tipo de tempo nใo foi encontrada em nenhuma solicita็ใo de garantia pertencente a esta ordem de servi็o! Verifique!"
				lErro := .t.
			EndIf

			If lErro
				( cAliasVOO )->( dbCloseArea() )
				DisarmTransaction()
				RollbackSx8()
				MsUnlockAll()
				Return(.f.)
			EndIf

		// Cancelamento da NF de Pecas/Servicos
		Else//If ( cAliasVOO )->VOO_TOTPEC <> 0
			cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRENO"
			cSQL +=  " FROM " + RetSQLName("VMB") + " VMB JOIN " + RetSQLName("VMC") + " VMC ON VMC_FILIAL = VMB_FILIAL AND VMC_CODGAR = VMB_CODGAR AND VMC.D_E_L_E_T_ = ' '"
			cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
			cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
			cSQL +=   " AND VMB_MEMTYP = '1'" // Pagamento Efetuado
			cSQL +=   " AND VMB.D_E_L_E_T_ = ' '"
			cSQL +=   " AND VMC.VMC_TIPTEM = '" + cTipTem + "'"
			cSQL +=   " AND VMC.VMC_LIBVOO = '" + cLibVOO + "'"
			nAuxRecno := FM_SQL(cSQL)
			//
			If nAuxRecno <> 0
				VMB->(dbGoTo(nAuxRecno))

				// Verifica se a SG possui somente pecas ...
				If (( cAliasVOO )->VOO_TOTPEC <> 0 .AND. OFNJD18SOPECA( VMB->VMB_CODGAR )) .OR. OFNJD15SERIE5000()
					If !RecLock("VMB",.f.)
						( cAliasVOO )->( dbCloseArea() )
						DisarmTransaction()
						RollbackSx8()
						MsUnlockAll()
						Help("  ",1,"REGNLOCK")
						Return(.f.)
					EndIf
					VMB->VMB_STATSG := "1" //Pendente NF
					VMB->(MsUnLock())
				EndIf
			EndIf
		EndIf
	EndIf

	( cAliasVOO )->( dbCloseArea() )

EndIf

// Abertura de OS
If cSituac == "A"

	If Len(aRetWS) == 0
		Return .t.
	EndIf

	// Verifica se ja foi criada uma OS para a mesma Revisao / PMP
	cSQL := "SELECT VMB_CODGAR, VMB_NUMOSV "
	cSQL +=  " FROM " + RetSQLName("VMB")
	cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
	cSQL +=   " AND VMB_CHASSI = '" + AllTrim(VV1->VV1_CHASSI) + "'"
	If aRetWS[1] == 1
		cSQL +=   " AND VMB_TIPGAR = 'ZZMK'"
		cSQL +=   " AND VMB_SUBGAR = 'MTC'"
		cSQL +=   " AND VMB_PLAMAN = '" + AllTrim(aRetWS[2,1]) + "'"
		cSQL +=   " AND VMB_INTSRV = '" + AllTrim(aRetWS[2,8]) + "'"
	Else
		cSQL +=   " AND VMB_TIPGAR = 'ZPIP'"
		cSQL +=   " AND VMB_NROPIP = '" + aRetWS[2,1] + "'"
	EndIf
	cSQL +=   " AND VMB_STATUS NOT IN ('04','05')" // 04=REJEITADO ou 05=DELETADO
	cSQL +=   " AND D_E_L_E_T_ = ' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cVMBAlias , .F., .T. )
	If !(cVMBAlias)->(Eof())
		MsgStop(STR0014 +chr(13)+chr(10)+chr(13)+chr(10)+; // "Jแ existe uma solicita็ใo de garantia o programa selecionado."
				STR0015 + ": " + (cVMBAlias)->(VMB_CODGAR)+chr(13)+chr(10)+; // "Solicita็ใo de Garantia
				STR0016 + ": " + (cVMBAlias)->(VMB_NUMOSV)) // "Ordem de Servi็o

		(cVMBAlias)->(dbCloseArea())
		lRetorno := .f.
		Return .f.
	EndIf
	(cVMBAlias)->(dbCloseArea())
	//

	// PMP, valida se todas as pe็as possuem um  TES para exportar para a OS
	If aRetWS[1] == 2 .and. Len(aRetWS[4]) > 0

		VOI->(dbSetOrder(1))
		VOI->(dbSeek(xFilial("VOI") + cTTPecPMP ))

		aImpFatPar := {"","",""}
		cCodMarca := FMX_RETMAR("JD ")
		FG_TIPTPFAT(cTTPecPMP,"aImpFatPar[1]","aImpFatPar[2]","aImpFatPar[3]",cCodMarca,,,.F.,.f.)

		SB1->(dbSetOrder(1))

		// Gera VSJ das pe็as ...
		For nCntFor := 1 to Len(aRetWS[4])
			SB1->(dbSeek(xFilial("SB1") + aRetWS[4,nCntFor,2] ))
			cAuxTES := ""
			If !Empty(VOI->VOI_CODOPE)
				cAuxTES := MaTesInt(2,VOI->VOI_CODOPE,aImpFatPar[1],aImpFatPar[2],"C",SB1->B1_COD)
				SF4->(dbSetOrder(1))
				If !Empty(cAuxTES)
					If !SF4->(MsSeek(xFilial("SF4") + cAuxTES))
						cAuxTES := ""
					EndIf
				EndIf
			EndIf
			If Empty(cAuxTES)
				cAuxTES := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_TS")
				If !Empty(cAuxTES)
					If !SF4->(MsSeek(xFilial("SF4") + cAuxTES))
						cAuxTES := ""
					EndIf
				EndIf
			Endif

			If Empty(cAuxTES)
				MsgStop(STR0026 + CHR(13) + CHR(10) + CHR(13) + CHR(10) + ;
						AllTrim(RetTitle("C6_PRODUTO")) + ": " + SB1->B1_GRUPO + " - " + SB1->B1_CODITE + CHR(13) + CHR(10) +;
						AllTrim(RetTitle("VV0_CODCLI")) + ": " + aImpFatPar[1] + " - " + aImpFatPar[2] + CHR(13) + CHR(10) +;
						AllTrim(RetTitle("VV0_OPEMOV")) + ": " + VOI->VOI_CODOPE + CHR(13) + CHR(10) +;
						AllTrim(RetTitle("VOI_TIPTEM")) + ": " + VOI->VOI_TIPTEM ) // "Nใo ้ possํvel continuar, pe็a nใo possui um TES vแlido."
				lRetorno := .f.
				Return .f.
			EndIf

		Next nCntFor
	EndIf
	//

	Do Case
		// REVISAO
		Case aRetWS[1] == 1

			// Requisita servicos ...
			For nCntFor := 1 to Len(aRetWS[4])

				aAuxIteVO4 := {}
				AADD(aAuxIteVO4, { "VO4_NUMOSV" , VO1->VO1_NUMOSV , nil } )
				AADD(aAuxIteVO4, { "VO4_TIPTEM" , cTTSerRev , nil } )

				If aRetWS[4,nCntFor,3] == "WTYLABORA"
					AADD(aAuxIteVO4, { "VO4_GRUSER" , cGSerRev, nil } )
					AADD(aAuxIteVO4, { "VO4_CODSER" , aRetWS[4,nCntFor,9], nil } )
				EndIf

				AADD(aAuxIteVO4, { "VO4_TIPSER" , cTipSerRev , nil } )
				AADD(aAuxIteVO4, { "VO4_TEMPAD" , OFNJD18TEMPAD( "VO4" , aRetWS[4,nCntFor,7] ) , nil } )
				AADD(aAuxIteVO4, { "VO4_CODSEC" , cCodSecRev , nil } )
				AADD(aAuxIteVO4, { "VO4_DEPGAR" , cDepGarRev , nil } )
				AADD( aIteVO4 , aClone( aAuxIteVO4 ) )

			Next nCntFor
			//

			// Outros Creditos (Deslocamento) ...
			For nCntFor := 1 to Len(aRetWS[5])
				// Deslocamento
				If aRetWS[5,nCntFor,4] <> "WTYSUBL8"
					Loop
				EndIf
				//
				If nCntFor == 1
					aAuxIteVO4 := {}
					AADD(aAuxIteVO4, { "VO4_NUMOSV" , VO1->VO1_NUMOSV , nil } )
					AADD(aAuxIteVO4, { "VO4_TIPTEM" , cTTSerRev , nil } )
					AADD(aAuxIteVO4, { "VO4_GRUSER" , cGSerDesloc , nil } )
					AADD(aAuxIteVO4, { "VO4_CODSER" , cCSerDesloc , nil } )
					AADD(aAuxIteVO4, { "VO4_TIPSER" , cTSerDesloc , nil } )
					AADD(aAuxIteVO4, { "VO4_KILROD" , 0 , nil } )
					AADD(aAuxIteVO4, { "VO4_CODSEC" , cCodSecRev , nil } )
					AADD(aAuxIteVO4, { "VO4_DEPGAR" , cDepGarRev , nil } )
					AADD( aIteVO4 , aClone( aAuxIteVO4 ) )
				EndIf
				aIteVO4[ Len(aIteVO4) , aScan(aIteVO4[Len(aIteVO4)], { |x| x[1] == "VO4_KILROD"}) ,2 ] += aRetWS[5,nCntFor,3]

				If aRetWS[5,nCntFor,3] == 0 //Quilometragem zerada.
					MsgStop(STR0017,STR0018) // "Existe(m) servi็o(s) de Outros Cr้dito (Deslocamento) com quilometragem zerada. Entre em contato com a John Deere!"
					lRetorno := .f.
					Return .f.
				EndIf

			Next nCntFor
			//

			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| OFIOM030(,,x,y,z)},{},aIteVO4,2)

			If lMsErroAuto
				MsUnlockAll()
				MostraErro()
				lRetorno := .f.
				Return .f.
			Endif
			//

			// Gera solicita็ใo de garantia
			AADD( aCabSGJD , { "VMB_TIPGAR" , "ZZMK" , NIL } )
			AADD( aCabSGJD , { "VMB_SUBGAR" , "MTC" , NIL } )
			AADD( aCabSGJD , { "VMB_NUMOSV" , VO1->VO1_NUMOSV , NIL } )
			AADD( aCabSGJD , { "VMB_CHASSI" , VO1->VO1_CHASSI , NIL } )
			AADD( aCabSGJD , { "VMB_CHAINT" , VO1->VO1_CHAINT , NIL } )
			AADD( aCabSGJD , { "VMB_TIPMAQ" , aRetWS[2,2] , NIL } )
			AADD( aCabSGJD , { "VMB_DTFALH" , dDataBase , NIL } )
			AADD( aCabSGJD , { "VMB_PLAMAN" , AllTrim(aRetWS[2,1])  , NIL } )
			AADD( aCabSGJD , { "VMB_INTSRV" , AllTrim(aRetWS[2,8])  , NIL } )
			//		AADD( aCabSGJD , { "VMB_DATMAN" , dDataBase , NIL } )
			If AllTrim(aRetWS[2,1]) == "PDI"
				AADD( aCabSGJD , { "VMB_NOTRAV" , "0" , NIL } )
			EndIf
			AADD( aCabSGJD , { "VMB_QTDUTI" , VO1->VO1_KILOME , NIL } )
			AADD( aCabSGJD , { "VMB_UNIMED" , "H" , NIL } )
			//

			For nCntFor := 1 to Len(aRetWS[4])
				aIteTemp := {}
				AADD( aIteTemp , { "VMC_TIPOPS" , "S" , NIL } )
				AADD( aIteTemp , { "VMC_TIPTEM" , cTTSerRev , nil } )	// definir como encontrar o tipo de tempo correto
				AADD( aIteTemp , { "VMC_TIPTRA" , aRetWS[4,nCntFor,3] , NIL } )

				If aRetWS[4,nCntFor,3] == "WTYLABORA"
					AADD(aIteTemp, { "VMC_GRUSER" , cGSerRev, nil } )
					AADD(aIteTemp, { "VMC_CODSER" , aRetWS[4,nCntFor,9], nil } )
				EndIf

				AADD( aIteTemp , { "VMC_QTDTRA" , OFNJD18TEMPAD( "VMC" , aRetWS[4,nCntFor,7] ) , NIL } )
				AADD( aIteTemp , { "VMC_LOCTRA" , aRetWS[4,nCntFor,5]  , NIL } )
				AADD( aIteTemp , { "VMC_TECHID" , "0" , NIL } )
				AADD( aIteTemp , { "VMC_ORIGEM" , "1" , NIL } )
				AADD(aIteSGJD,aClone(aIteTemp))
			Next nCntFor

			For nCntFor := 1 to Len(aRetWS[5])
				aIteTemp := {}
				AADD( aIteTemp , { "VMC_TIPOPS" , "O" , NIL } )
				AADD( aIteTemp , { "VMC_TIPTEM" , cTTSerRev , nil } )	// definir como encontrar o tipo de tempo correto

				// Deslocamento
				If aRetWS[5,nCntFor,4] == "WTYSUBL8"
					AADD(aIteTemp, { "VMC_GRUSER" , cGSerDesloc , nil } )
					AADD(aIteTemp, { "VMC_CODSER" , cCSerDesloc , nil } )
				EndIf

				AADD( aIteTemp , { "VMC_CODMAT" , aRetWS[5,nCntFor,4] , NIL } )
				If aRetWS[5,nCntFor,4] <> "WTYSUBL7"
					AADD( aIteTemp , { "VMC_CUSMAT" , aRetWS[5,nCntFor,3] , NIL } )
				Endif
				AADD( aIteTemp , { "VMC_ORIGEM" , "1" , NIL } )
				AADD(aIteSGJD,aClone(aIteTemp))
			Next nCntFor

			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| OFINJD15(x,y,z)},aCabSGJD,aIteSGJD,3)
			If lMsErroAuto
				MsUnlockAll()
				MostraErro()
				lRetorno := .f.
				Return .f.
			Endif
			//

		// Campanha (PMP/PIP)
		Case aRetWS[1] == 2

			// Requisita servicos ...
			For nCntFor := 1 to Len(aRetWS[3])
				AADD(aAuxIteVO4, { "VO4_NUMOSV" , VO1->VO1_NUMOSV , nil } )
				AADD(aAuxIteVO4, { "VO4_TIPTEM" , cTTSerPMP , nil } )	// definir como encontrar o tipo de tempo correto
				AADD(aAuxIteVO4, { "VO4_GRUSER" , cGSerPMP, nil } )		// Definir onde vem o grupo de servico
				AADD(aAuxIteVO4, { "VO4_CODSER" , cCodServPMP , nil } )
				AADD(aAuxIteVO4, { "VO4_TIPSER" , cTipSerPMP , nil } )
				AADD(aAuxIteVO4, { "VO4_TEMPAD" , OFNJD18TEMPAD( "VO4" , aRetWS[3,nCntFor,7]) , nil } )
				AADD(aAuxIteVO4, { "VO4_CODSEC" , cCodSecPMP , nil } )
				AADD(aAuxIteVO4, { "VO4_DEPGAR" , cDepGarPMP , nil } )
				AADD( aIteVO4 , aClone( aAuxIteVO4 ) )
			Next nCntFor

			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			//MSExecAuto({|x,y,z| OFIOM030(,,x,y,z)},aIteVO4,3)
			MSExecAuto({|x,y,z| OFIOM030(,,x,y,z)},{},aIteVO4,2)
			If lMsErroAuto
				MsUnlockAll()
				MostraErro()
				lRetorno := .f.
				Return .f.
			Endif
			//

			VOI->(dbSetOrder(1))
			VOI->(dbSeek(xFilial("VOI") + cTTPecPMP ))

			SB1->(dbSetOrder(1))

			SF4->(dbSetOrder(1))

			aImpFatPar := {"","",""}
			cCodMarca := FMX_RETMAR("JD ")
			FG_TIPTPFAT(cTTPecPMP,"aImpFatPar[1]","aImpFatPar[2]","aImpFatPar[3]",cCodMarca,,,.F.,.f.)

			// Gera VSJ das pe็as ...
			For nCntFor := 1 to Len(aRetWS[4])

				SB1->(dbSeek(xFilial("SB1") + aRetWS[4,nCntFor,2] ))

				cAuxTES := ""
				If !Empty(VOI->VOI_CODOPE)
					cAuxTES := MaTesInt(2,VOI->VOI_CODOPE,aImpFatPar[1],aImpFatPar[2],"C",SB1->B1_COD)
					SF4->(dbSetOrder(1))
					If !Empty(cAuxTES)
						If !SF4->(MsSeek(xFilial("SF4") + cAuxTES))
							cAuxTES := ""
						EndIf
					EndIf
				EndIf
				If Empty(cAuxTES)
					cAuxTES := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_TS")
					If !Empty(cAuxTES)
						If !SF4->(MsSeek(xFilial("SF4") + cAuxTES))
							cAuxTES := ""
						EndIf
					EndIf
				Endif

				nValPec := FG_VALPEC(cTTPecPMP,,SB1->B1_GRUPO,SB1->B1_CODITE,,.f.,.t.)

				// Verifica se deve fazer conversao de UM ...
				nQtde := aRetWS[4,nCntFor,7]
				cUM   := SB1->B1_SEGUM
				OFNJD18CONV( SB1->B1_COD , SB1->B1_UM , SB1->B1_SEGUM , @nQtde , @cUM )
				//

				AADD(aIteVSJ, Array(21))
				aIteVSJ[nCntFor,01] := SB1->B1_GRUPO       // 01 - Grupo do Item
				aIteVSJ[nCntFor,02] := SB1->B1_CODITE      // 02 - Codigo do Item
				aIteVSJ[nCntFor,03] := nQtde               // 03 - Qtde
				aIteVSJ[nCntFor,04] := FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") // 04
				aIteVSJ[nCntFor,05] := " "                 // 05 - Grupo do Inconveniente
				aIteVSJ[nCntFor,06] := " "                 // 06 - Codigo do Inconveniente
				aIteVSJ[nCntFor,07] := cTTPecPMP           // 07 - Tipo de Tempo
				aIteVSJ[nCntFor,08] := aImpFatPar[1]       // 08 - Cliente Faturar Para
				aIteVSJ[nCntFor,09] := aImpFatPar[2]       // 09 - Loja Faturar Para
				aIteVSJ[nCntFor,10] := " "                 // 10 - Seq. do Inconveniente
				aIteVSJ[nCntFor,11] := " "                 // 11 - Numero do Orcamento
				aIteVSJ[nCntFor,12] := cAuxTES             // 12 - TES
				aIteVSJ[nCntFor,13] := SF4->F4_ESTOQUE     // 13 - TES Mov. Estoque ??? (F4_ESTOQUE)
				aIteVSJ[nCntFor,14] := nValPec             // 14 - Valor da Peca
				aIteVSJ[nCntFor,15] := cDepGarPMP          // 15 - Depto Garantia
				aIteVSJ[nCntFor,16] := ""                  // 16 - Depto Interno
				aIteVSJ[nCntFor,17] := ""                  // 17 - Lote
				aIteVSJ[nCntFor,18] := ""                  // 18 - Sub-Lote
				aIteVSJ[nCntFor,19] := IIf(Localiza(SB1->B1_COD),FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALI2"),Space(15)) // 19 - Endereco DMS
				aIteVSJ[ncntFor,20] := "3"                 // 20 - Origem do registro
				aIteVSJ[ncntFor,21] := CtoD(" ")                 // 21 - Validade do Lote


				// Registra Pe็as / Kits
				aIteTemp := {}
				AADD( aIteTemp , { "VMC_TIPOPS" , "P" , NIL } )
				AADD( aIteTemp , { "VMC_TIPTEM" , cTTPecPMP , nil } )	// definir como encontrar o tipo de tempo correto
				AADD( aIteTemp , { "VMC_GRUITE" , SB1->B1_GRUPO  , NIL } )
				AADD( aIteTemp , { "VMC_CODITE" , SB1->B1_CODITE , NIL } )
				AADD( aIteTemp , { "VMC_PARTNO" , IIf(lB1CODFAB .and. !Empty(SB1->B1_CODFAB),SB1->B1_CODFAB,SB1->B1_CODITE) , NIL } )
				AADD( aIteTemp , { "VMC_QTDPEC" , aRetWS[4,nCntFor,7] , NIL } )
				AADD( aIteTemp , { "VMC_UM"     , IIf( nQtde <> aRetWS[4,nCntFor,7] .AND. !Empty(SB1->B1_SEGUM) , SB1->B1_SEGUM , SB1->B1_UM ) , NIL } )
				AADD( aIteTemp , { "VMC_ORIGEM" , "1" , NIL } )
				AADD(aIteSGJD,aClone(aIteTemp))
				//

			Next nCntFor

			If Len(aIteVSJ) > 0
				aItensNImp := {}
				If FM_IMPVSJ( @aItensNImp , , VO1->VO1_NUMOSV , aIteVSJ , 2 )
					If Len(aItensNImp[2]) > 0
						cTitAviso := STR0028 // "Pe็a(s) sem saldo em estoque!"
						cMsgPeca  := STR0029 // "A(s) pe็a(s) abaixo estแ(ใo) com saldo em estoque insuficiente para realizar a requisi็ใo! Verifique:"+CHR(13)+CHR(10)
						For nii := 1 to Len(aItensNImp[2])
							cMsgPeca += STR0030 + ": " + AllTrim(aItensNImp[2,nii,4]) + ; // "Grupo da Pe็a"
								" / " + STR0031 + ": " + AllTrim(aItensNImp[2,nii,5]) + ; // "C๓digo da Pe็a"
								" / " + STR0032 + ": " + CValtoChar(aItensNImp[2,nii,10]) + CHR(13)+CHR(10) // "Quantidade a requisitar"
						Next nCntFor
						MsgStop(cMsgPeca,cTitAviso)
						lRetorno := .f.
						Return .f.
					EndIf
				Else
					lRetorno := .f.
					Return .f.
				EndIf
			EndIf
			//

			AADD( aCabSGJD , { "VMB_NUMOSV" , VO1->VO1_NUMOSV , NIL } )
			AADD( aCabSGJD , { "VMB_TIPGAR" , "ZPIP" , NIL } )
			AADD( aCabSGJD , { "VMB_CHASSI" , VO1->VO1_CHASSI , NIL } )
			AADD( aCabSGJD , { "VMB_CHAINT" , VO1->VO1_CHAINT , NIL } )
			AADD( aCabSGJD , { "VMB_DTABER" , , NIL } )
			AADD( aCabSGJD , { "VMB_NROPIP" , aRetWS[2,1] , NIL } )
			AADD( aCabSGJD , { "VMB_KEYPAR" , aRetWS[2,1] , NIL } )
			AADD( aCabSGJD , { "VMB_QTDUTI" , VO1->VO1_KILOME , NIL } )
			AADD( aCabSGJD , { "VMB_UNIMED" , "H" , NIL } )
			AADD( aCabSGJD , { "VMB_DTFALH" , dDataBase , NIL } )

			// Registra Servicos ...
			For nCntFor := 1 to Len(aRetWS[3])
				aIteTemp := {}
				AADD( aIteTemp , { "VMC_TIPOPS" , "S" , NIL } )
				AADD( aIteTemp , { "VMC_TIPTEM" , cTTSerPMP , nil } )	// definir como encontrar o tipo de tempo correto
				AADD( aIteTemp , { "VMC_TIPTRA" , aRetWS[3,nCntFor,4] , NIL } )
				AADD( aIteTemp , { "VMC_GRUSER" , cGSerPMP , nil } )		// Definir onde vem o grupo de servico
				AADD( aIteTemp , { "VMC_CODSER" , cCodServPMP , nil } )
				AADD( aIteTemp , { "VMC_QTDTRA" , OFNJD18TEMPAD( "VMC" , aRetWS[3,nCntFor,7] ) , NIL } )
				AADD( aIteTemp , { "VMC_LOCTRA" , aRetWS[3,nCntFor,5]  , NIL } )
				AADD( aIteTemp , { "VMC_ORIGEM" , "1" , NIL } )
				AADD(aIteSGJD,aClone(aIteTemp))
			Next nCntFor
			//

			lMSHelpAuto := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| OFINJD15(x,y,z)},aCabSGJD,aIteSGJD,3)
			If lMsErroAuto
				MsUnlockAll()
				MostraErro()
				lRetorno := .f.
				Return .f.
			EndIf
			//
	EndCase
EndIf

// Libera็ใo do Tipo de Tempo
If cSituac == "D"

	// Liberacao no momento da atualizacao da OS
	If FM_PILHA("OFINJD15") //Cancelamento Manual
		Return .t.
	EndIf

	// Esta Atualizando a O.S.
	cSQL := "SELECT VMB_STATSG "
	cSQL += " FROM " + RetSQLName("VMB") + " VMB "
	cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
	cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
	cSQL +=   " AND VMB_STATUS NOT IN ('  ','04','05') " // Nao enviada / Rejeitado / Deletado
	cSQL +=   " AND D_E_L_E_T_ = ' '"
	If FM_SQL(cSQL) == "4" // 4=Warranty Memo Proc.
		Return .t.
	EndIf
	//

	cCodGar := ""

	// Se encontrar alguma SG adiciona os itens nela
	cSQL := "SELECT R_E_C_N_O_ VMBREC "
	cSQL += " FROM " + RetSQLName("VMB") + " VMB "
	cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
	cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
	cSQL +=   " AND VMB_STATUS IN ('  ') " // Somente garantias que nใo foram transmitidas podem ser liberadas. A libera็ใo do tipo de tempo deve ocorrer antes da transmissใo da garantia.
	cSQL +=   " AND D_E_L_E_T_ = ' '"
	nRecVMB := FM_SQL(cSQL)

	If nRecVMB <> 0
		VMB->(dbGoTo(nRecVMB))

		lNovaSG := .f.

		AADD( aCabSGJD , { "VMB_CODGAR" , VMB->VMB_CODGAR , NIL } )
		cTipoGar := VMB->VMB_TIPGAR
		cCodGar := VMB->VMB_CODGAR
	Else

		cWhenParambox := ".t."

		// Verifica se ้ um caso de SG de Revisao/PMP
		// Pesquisa considera os registros deletados, pois o usuario pode excluir a SG depois que ela foi deletada do portal da John Deere
		cSQL := "SELECT VMB_CODGAR, VMB_TIPGAR , VX5_DESCRI "
		cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
		cSQL +=  " JOIN " + RetSQLName("VX5") + " VX5 ON VX5.VX5_FILIAL = '" + xFilial("VX5") + "' AND VX5_CODIGO = VMB_TIPGAR AND VX5_CHAVE = '006' AND VX5.D_E_L_E_T_ = ' ' "
		cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
		cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
		cSQL +=   " AND VMB_TIPGAR IN ('ZPIP','ZZMK')"
		cSQL +=   " AND VMB_REPARO = '00' "
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasVX5 , .F., .T. )
		If !(cAliasVX5)->(Eof())
			cWhenParambox := ".f."
			cCodGar := (cAliasVX5)->VMB_CODGAR
			AADD(aTpGarCod , AllTrim((cAliasVX5)->VMB_TIPGAR) )
			AADD(aTpGarDes , (cAliasVX5)->VX5_DESCRI )
		EndIf
		(cAliasVX5)->(dbCloseArea())
		//

		// Parambox para solicitar o tipo de garantia que sera gerado
		cSQL := "SELECT VX5_CODIGO , VX5_DESCRI FROM " + RetSQLName("VX5") + " VX5 "
		cSQL += " WHERE VX5.VX5_FILIAL = '" + xFilial("VX5") + "'"
		cSQL +=   " AND VX5.VX5_CHAVE = '006'"
		If !cMVGARJD_T
			cSQL +=   " AND VX5.VX5_CODIGO NOT IN ('ZPIP','ZZMK') " // Nใo pode ser PMP ou Revisao
		EndIf
		cSQL +=   " AND VX5.D_E_L_E_T_ = ' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasVX5 , .F., .T. )
		While !(cAliasVX5)->(Eof())
			AADD(aTpGarCod , AllTrim((cAliasVX5)->VX5_CODIGO) )
			AADD(aTpGarDes , (cAliasVX5)->VX5_DESCRI )
			(cAliasVX5)->(dbSkip())
		End
		(cAliasVX5)->(dbCloseArea())

		aRetParam := {}
		// Paramebox para selecionar o tipo de garantia que serแ criado
		aParParam := {{3,STR0004,1,aTpGarDes,90,,.T.,cWhenParambox}} // "Tipo de Garantia"
		If !ParamBox(aParParam,STR0004,aRetParam) // "Tipo de Garantia"
			lRetorno := .f.
			Return .f.
		EndIf
		cTipoGar := aTpGarCod[aRetParam[1]]
		//

		AADD( aCabSGJD , { "VMB_TIPGAR" , cTipoGar , NIL } )
		AADD( aCabSGJD , { "VMB_NUMOSV" , VO1->VO1_NUMOSV , NIL } )

		lAddChassi := .t.
		If cTipoGar $ "ZPAR/ZZBT"
			VV1->(dbSetOrder(1))
			VV1->(dbSeek(xFilial("VV1") + VO1->VO1_CHAINT))

			cSQL := "SELECT VE1_MARFAB "
			cSQL +=  " FROM " + RetSQLName("VE1")
			cSQL += " WHERE VE1_FILIAL = '" + xFilial("VE1")+"'"
			cSQL +=   " AND VE1_CODMAR = '" + VV1->VV1_CODMAR + "'"
			cSQL +=   " AND D_E_L_E_T_ = ' '"
			If FM_SQL(cSQL) <> "JD "
				lAddChassi := .f.
			EndIf
		EndIf

		// Registro de Revisao ...
		If cTipoGar $ "ZZMK/ZPIP"
			cSQL := "SELECT VMB_TIPMAQ, VMB_PLAMAN, VMB_INTSRV, VMB_NOTRAV, VMB_UNIMED, VMB_NROPIP, VMB_KEYPAR"
			cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
			cSQL += " WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
			cSQL +=   " AND VMB.VMB_CODGAR = '" + cCodGar + "'"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasSG , .F., .T. )
			If !(cAliasSG)->(Eof())
				If cTipoGar == "ZZMK"
					AADD( aCabSGJD , { "VMB_SUBGAR" , "MTC" , NIL } )
					AADD( aCabSGJD , { "VMB_TIPMAQ" , (cAliasSG)->VMB_TIPMAQ , NIL } )
					AADD( aCabSGJD , { "VMB_PLAMAN" , (cAliasSG)->VMB_PLAMAN , NIL } )
					AADD( aCabSGJD , { "VMB_INTSRV" , (cAliasSG)->VMB_INTSRV , NIL } )
					AADD( aCabSGJD , { "VMB_NOTRAV" , (cAliasSG)->VMB_NOTRAV , NIL } )
					AADD( aCabSGJD , { "VMB_UNIMED" , (cAliasSG)->VMB_UNIMED , NIL } )
				Else
					AADD( aCabSGJD , { "VMB_NROPIP" , (cAliasSG)->VMB_NROPIP , NIL } )
					AADD( aCabSGJD , { "VMB_KEYPAR" , (cAliasSG)->VMB_KEYPAR , NIL } )
				EndIf
			End
			(cAliasSG)->(dbCloseArea())

			AADD( aCabSGJD , { "VMB_QTDUTI" , VO1->VO1_KILOME , NIL } )
		EndIf
		//

		If lAddChassi
			AADD( aCabSGJD , { "VMB_CHASSI" , VO1->VO1_CHASSI , NIL } )
			AADD( aCabSGJD , { "VMB_CHAINT" , VO1->VO1_CHAINT , NIL } )
		Else
			AADD( aCabSGJD , { "VMB_CHASSI" , Space(TamSX3("VMB_CHASSI")[1]) , NIL } )
			AADD( aCabSGJD , { "VMB_CHAINT" , Space(TamSX3("VMB_CHAINT")[1]) , NIL } )
		EndIf
		AADD( aCabSGJD , { "VMB_QTDUTI" , VO1->VO1_KILOME , NIL } )
		AADD( aCabSGJD , { "VMB_UNIMED" , "H" , NIL } )
		AADD( aCabSGJD , { "VMB_DTFALH" , VO1->VO1_DATABE , NIL } )

		lNovaSG := .t.

	EndIf

	SB1->(dbSetOrder(7))

	aPeca := FMX_CALPEC( VO1->VO1_NUMOSV , cTipTem , , , .f. , .f. , .t. , .t. , .t. , .f. , .f. , cLibVOO , )
	aSrvc := FMX_CALSER( VO1->VO1_NUMOSV , cTipTem , , , .f. , .f. , .t. , .t. , .t. , .f. , cLibVOO , )

	// Se nใo for garantia do tipo bateria, verifica se foi utilizado produto bateria
	cCodBateria := "DQ68477                    /DQ68477                    /DQ68478                    /AH232902                   /CB11480232                 /CQM14168                   /CQM14169                   /SJ10989                    /SJ10990                    /AKK11390                   /"
	cCodBateria += "TY21754                    /TY23020                    /TY25221                    /TY25803                    /TY25866                    /TY25876                    /TY25878                    /TY25879                    /TY25881                    /TY26442                    /TY26783                    /TY6128                     /"
	If cTipoGar <> "ZZBT"
		If aScan(aPeca,{ |x| x[PECA_CODITE] $ cCodBateria } ) <> 0
			MsgStop(STR0001) // "Foi utilizado um c๓digo de produto de bateria para uma solicita็ใo de garantia diferente de bateria"
			lRetorno := .f.
			Return .f.
		EndIf
		If lB1CODFAB
			SB1->(dbSetOrder(7))
			For nCont := 1 to Len(aPeca)
				If SB1->(dbSeek(xFilial("SB1") + aPeca[nCont,PECA_GRUITE] + aPeca[nCont,PECA_CODITE] ))
					If !Empty(SB1->B1_CODFAB) .and. SB1->B1_CODFAB $ cCodBateria
						MsgStop(STR0001) // "Foi utilizado um c๓digo de produto de bateria para uma solicita็ใo de garantia diferente de bateria"
						lRetorno := .f.
						Return .f.
					EndIf
				EndIf
			Next nCont
		EndIf
	EndIf
	//

	// Verifica se existe algum produto que deve ter sua unidade de medida alterada ...
	// Verifica se ้ Balde de Oleo ou Mangueira ...
	cProbConvPeca := ""
	SB1->(dbSetOrder(7))
	For nCont := 1 to Len(aPeca)
		SB1->(dbSeek( xFilial("SB1") + aPeca[nCont, PECA_GRUITE ] + aPeca[nCont, PECA_CODITE ] ))
		If SB1->B1_UM $ "BD/" .and. ( Empty(SB1->B1_SEGUM) .or. Empty(SB1->B1_TIPCONV) .or. SB1->B1_CONV == 0 )
			cProbConvPeca += aPeca[nCont, PECA_GRUITE ] + " - " + aPeca[nCont, PECA_CODITE ] + " - " + AllTrim(SB1->B1_DESC) + chr(13) + chr(10)
		EndIf
	Next nCont
	If !Empty(cProbConvPeca)
		cProbConvPeca := STR0033 + ; // "As pe็as abaixo nใo possuem configura็ใo para conversใo de unidade de medida. A nใo conversใo de unidade de alguns produtos pode ocasionar problemas no retorno da solicita็ใo de garantia. Deseja continuar com a libera็ใo do tipo de tempo e gera็ใo da solicita็ใo de garantia ?"
			chr(13) + chr(10) + chr(13) + chr(10) + cProbConvPeca
		If !MsgNoYes(cProbConvPeca, STR0006)
			lRetorno := .f.
			Return .f.
		EndIf
	EndIf
	//

	cMVGRUVEI := PadR(GetMv("MV_GRUVEI"),TamSX3("B1_GRUPO")[1])

	SBM->(dbSetOrder(1))
	SB1->(dbSetOrder(7))

	VMC->(dbSetOrder(3))

	// Verifica por alguma regra da FMX_CALPEC, uma peca foi duplicada no retorno da funcao
	// Ajusta para enviar somente uma linha com todas as pecas
	aProcPeca := {}
	For nCont := 1 to Len(aPeca)
		nPosProcPeca := aScan( aProcPeca , { |x| x[PECA_GRUITE] == aPeca[nCont,PECA_GRUITE] .and. ;
		                                         x[PECA_CODITE] == aPeca[nCont,PECA_CODITE] } )
		If nPosProcPeca == 0
			AADD( aProcPeca , aClone( aPeca[nCont] ) )
			Loop
		EndIf

		aProcPeca[ nPosProcPeca , PECA_QTDREQ ] += aPeca[ nCont, PECA_QTDREQ ]
		aProcPeca[ nPosProcPeca , PECA_VALBRU ] += aPeca[ nCont, PECA_VALBRU ]
		aProcPeca[ nPosProcPeca , PECA_VALDES ] += aPeca[ nCont, PECA_VALDES ]
	Next nCont

	aSX3ValUni := TamSX3("VMC_VUPECE")
	aEval( aProcPeca , { |x| x[ PECA_VALOR] := Round( ( x[ PECA_VALBRU ] - x[ PECA_VALDES ] ) / x[ PECA_QTDREQ ] , aSX3ValUni[2] ) } )
	aPeca := aClone(aProcPeca)

	For nCont := 1 to Len(aPeca)

		aIteTemp := {}

		SB1->(dbSeek( xFilial("SB1") + aPeca[nCont, PECA_GRUITE ] + aPeca[nCont, PECA_CODITE ] ))
		SBM->(MsSeek( xFilial("SBM") + aPeca[nCont, PECA_GRUITE ] ))

		nAuxTotal += aPeca[nCont,PECA_VALBRU] - aPeca[nCont,PECA_VALDES]

		// Verifica se deve fazer conversao de UM ...
		nQtde := aPeca[nCont, PECA_QTDREQ ]
		cUM   := SB1->B1_UM
		OFNJD18CONV( SB1->B1_COD , SB1->B1_UM , SB1->B1_SEGUM , @nQtde , @cUM )
		//

		// So adiciona pecas que nใo estao na SG ...
		If !lNovaSG
			If VMC->(dbSeek(xFilial("VMC") + aCabSGJD[1,2] + "P" + aPeca[nCont, PECA_GRUITE ] + aPeca[nCont, PECA_CODITE ] ))

				AADD( aIteTemp, { "LINPOS" , "VMC_SEQGAR", VMC->VMC_SEQGAR })

				// Se for PMP e a origem for FABRICA, so a certa o numero da liberacao do VOO
				//Otแvio - 11/04/2014 - De acordo com o Gilberto, existe a op็ใo de requisitar mais kits de PMP (como por exemplo, um para cada cubo da roda do pulverizado).
				//Por isso, precisamos atualizar a quantidade de acordo com a requisi็ใo.
				If VMB->VMB_TIPGAR == "ZPIP" .and. VMC->VMC_ORIGEM == "1"
					AADD( aIteTemp , { "VMC_QTDPEC" , nQtde   , NIL } )
					AADD( aIteTemp , { "VMC_UM"     , cUM     , NIL } )
					AADD( aIteTemp , { "VMC_LIBVOO" , cLibVOO , NIL } )
					AADD(aIteSGJD,aClone(aIteTemp))
					Loop
				EndIf
				//
			EndIf
		EndIf
		//

		// Registra Pe็as / Kits
		// Se for Pe็a Original adiciona como pe็as...
		If SBM->BM_PROORI == "1" .or. SB1->B1_GRUPO == cMVGRUVEI
			AADD( aIteTemp , { "VMC_TIPOPS" , "P" , NIL } )
		// Do Contrario, envia como outros creditos ...
		Else
			AADD( aIteTemp , { "VMC_TIPOPS" , "O" , NIL } )
			AADD( aIteTemp , { "VMC_CUSMAT" , aPeca[nCont, PECA_VALBRU ] , NIL } )
		EndIf
		//

		AADD( aIteTemp , { "VMC_TIPTEM" , cTipTem , NIL } )
		AADD( aIteTemp , { "VMC_LIBVOO" , cLibVOO , NIL } )

		AADD( aIteTemp , { "VMC_GRUITE" , aPeca[nCont, PECA_GRUITE ] , NIL } )
		AADD( aIteTemp , { "VMC_CODITE" , aPeca[nCont, PECA_CODITE ] , NIL } )

		// Requisicao de AMS com Chassi - Equipamento
		If SB1->B1_GRUPO == cMVGRUVEI
			cSQL := "SELECT VV1_MODVEI, VV2_MODFAB "
			cSQL += " FROM " + RetSQLName("VV1") + " VV1 "
			cSQL += " JOIN " + RetSQLName("VV2") + " VV2 ON VV2.VV2_FILIAL = '" + xFilial("VV2") + "'"
			cSQL +=                                   " AND VV2.VV2_CODMAR = VV1.VV1_CODMAR "
			cSQL +=                                   " AND VV2.VV2_MODVEI = VV1.VV1_MODVEI "
			cSQL +=                                   " AND VV2.D_E_L_E_T_ = ' ' "
			cSQL += "WHERE VV1.VV1_FILIAL = '" + xFilial("VV1") + "'"
			cSQL +=  " AND VV1.VV1_CHAINT = '" + PadR(SB1->B1_CODITE,Len(VV1->VV1_CHAINT)) + "'"
			cSQL +=  " AND VV1.D_E_L_E_T_=' ' "
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasAMS , .F., .T. )
			If !(cAliasAMS)->(Eof())
				AADD( aIteTemp , { "VMC_PARTNO" , IIf( !Empty((cAliasAMS)->VV2_MODFAB) , (cAliasAMS)->VV2_MODFAB , (cAliasAMS)->VV1_MODVEI ) , NIL } )
			EndIf
			(cAliasAMS)->(dbCloseArea())
		Else
			AADD( aIteTemp , { "VMC_PARTNO" , IIf(lB1CODFAB .and. !Empty(SB1->B1_CODFAB),SB1->B1_CODFAB,SB1->B1_CODITE) , NIL } )
		EndIf

		AADD( aIteTemp , { "VMC_QTDPEC" , nQtde , NIL } )
		AADD( aIteTemp , { "VMC_UM"     , cUM   , NIL } )

		AADD( aIteTemp , { "VMC_VUPECE" , aPeca[nCont, PECA_VALOR  ] , NIL } )
		AADD( aIteTemp , { "VMC_VTPECE" , aPeca[nCont, PECA_VALBRU ] , NIL } )

		AADD(aIteSGJD,aClone(aIteTemp))
		//

	Next nCont

	VMC->(dbSetOrder(4))

	For nCont := 1 to Len(aSrvc)

		aIteTemp := {}

		//cTipOps := aSrvc[nCont,SRVC_INCMOB]
		If aSrvc[nCont,SRVC_INCMOB] $ "2/5"
			cTipOps := "O"
		Else
			cTipOps := "S"
		EndIf

		nAuxTotal += aSrvc[nCont,09]

		// So adiciona pecas que nใo estao na SG ...
		If !lNovaSG
			If VMC->(dbSeek(xFilial("VMC") + aCabSGJD[1,2] + cTipOps + aSrvc[nCont,SRVC_CODSER] ))
				AADD( aIteTemp, { "LINPOS" , "VMC_SEQGAR", VMC->VMC_SEQGAR })

				// Se for PMP e a origem for FABRICA ou Revisao, so a certa o numero da liberacao do VOO
				If (VMB->VMB_TIPGAR == "ZPIP" .and. VMC->VMC_ORIGEM == "1") .or. VMB->VMB_TIPGAR == "ZZMK"
					AADD( aIteTemp , { "VMC_LIBVOO" , cLibVOO , NIL } )
					AADD( aIteTemp , { "VMC_VALHRE" , aSrvc[nCont,SRVC_VALHOR] , NIL } )
					AADD( aIteTemp , { "VMC_VTSERE" , aSrvc[nCont,SRVC_VALBRU] , NIL } )
					AADD( aIteTemp , { "VMC_QTDTRA" , aSrvc[nCont,SRVC_TEMCOB] / 100 , NIL } )
					AADD(aIteSGJD,aClone(aIteTemp))
					Loop
				EndIf
				//
			EndIf
		EndIf
		//

		AADD( aIteTemp , { "VMC_TIPOPS" , cTipOps , NIL } )
		AADD( aIteTemp , { "VMC_TIPTEM" , cTipTem , NIL } )
		AADD( aIteTemp , { "VMC_LIBVOO" , cLibVOO , NIL } )

		AADD( aIteTemp , { "VMC_GRUSER" , aSrvc[nCont,SRVC_GRUSER] , NIL } )
		AADD( aIteTemp , { "VMC_CODSER" , aSrvc[nCont,SRVC_CODSER] , NIL } )

		If cTipOps == "S"
			AADD( aIteTemp , { "VMC_QTDTRA" , aSrvc[nCont,SRVC_TEMCOB] / 100 , NIL } )
			AADD( aIteTemp , { "VMC_VALHRE" , aSrvc[nCont,SRVC_VALHOR] , NIL } )
			AADD( aIteTemp , { "VMC_VTSERE" , aSrvc[nCont,SRVC_VALBRU] , NIL } )
		Else
			AADD( aIteTemp , { "VMC_CUSMAT" , aSrvc[nCont,SRVC_VALBRU] , NIL } )
		EndIf

		// Verifica se este servico estava no outro registro de garantia
		If cTipoGar == "ZZMK" //.and. !Empty(cCodGar)
			cSQL := "SELECT VMC_TIPTRA, VMC_LOCTRA, VMC_CODMAT"
			cSQL +=  " FROM " + RetSQLName("VMC") + " VMC "
			cSQL += " WHERE VMC.VMC_FILIAL = '" + xFilial("VMC") + "'"
			cSQL +=   " AND VMC.VMC_CODGAR IN ("
			cSQL += "SELECT VMB_CODGAR "
			cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
			cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
			cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
			cSQL +=   " AND VMB_TIPGAR = '" + cTipoGar + "'"
			cSQL +=   " AND VMB_REPARO = '00' "
			cSQL += " ) "
			cSQL +=   " AND VMC.VMC_TIPOPS = '" + cTipOps + "'"
			cSQL +=   " AND VMC.VMC_CODSER = '" + aSrvc[nCont,SRVC_CODSER] + "'"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSQL ), cAliasSG , .F., .T. )
			If !(cAliasSG)->(Eof())
				If cTipOps == "S"
					AADD( aIteTemp , { "VMC_TIPTRA" , (cAliasSG)->VMC_TIPTRA , NIL } )
					AADD( aIteTemp , { "VMC_LOCTRA" , (cAliasSG)->VMC_LOCTRA , NIL } )
				Else
					AADD( aIteTemp , { "VMC_CODMAT" , (cAliasSG)->VMC_CODMAT , NIL } )
				EndIf
			EndIf
			(cAliasSG)->(dbCloseArea())
		EndIf
		//

		AADD(aIteSGJD,aClone(aIteTemp))

	Next nCont

	dbSelectArea("VMB")

	lMSHelpAuto := .t.
	lMsErroAuto := .f.
	MSExecAuto({|x,y,z| OFINJD15(x,y,z)},aCabSGJD,aIteSGJD, IIf( nRecVMB == 0 , 3 , 4 ))
	If lMsErroAuto
		MsUnlockAll()
		MostraErro()
		lRetorno := .f.
		Return .f.
	EndIf


EndIf

// Verifica se ้ possํvel gerar NF de Garantia ...
If cSituac == "VF"

	cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRECNO "
	cSQL +=  " FROM " + RetSQLName("VMB") + " VMB JOIN " + RetSQLName("VMC") + " VMC ON VMC_FILIAL = VMB_FILIAL AND VMC_CODGAR = VMB_CODGAR AND VMC.D_E_L_E_T_ = ' '"
	cSQL += " WHERE VMB_FILIAL = '" + xFilial("VMB") + "'"
	cSQL +=   " AND VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
	cSQL +=   " AND VMB_STATUS NOT IN ('04','05') " // Nao esta com status RETORNADO / DELETADO
	cSQL +=   " AND VMB.D_E_L_E_T_ = ' '"
	cSQL +=   " AND VMC_TIPTEM = '" + cTipTem + "'"
	cSQL +=   " AND VMC_LIBVOO = '" + cLibVOO + "'"
	nVMBRecno := FM_SQL(cSQL)

	If nVMBRecno == 0

		// Procura o codigo da Marca John Deere
		cCodMarJD := FMX_RETMAR("JD ")

		// Se o chassi for John Deere e o tipo de tempo de garantia, deve existir um registro de Solicitacao de garantia ...
		If aRetWS[1] == cCodMarJD
			MsgStop(STR0005,STR0006) // "Registro de solicita็ใo de garantia nใo encontrado."
			lRetorno := .f. // a funcao FG_VERFORGAR considera o conteudo da variavel private lRetorno
			Return .f.
		EndIf

	EndIf

	VMB->(dbGoTo(nVMBRecno))

	If Empty(VMB->VMB_STATUS)
		MsgStop(STR0013,STR0006) // "Solicita็ใo de Garantia nใo foi transmitida."
		lRetorno := .f.
		Return .f.
	EndIf

	If !VMB->VMB_STATSG $ "1/2/3/5"
		MsgStop(STR0007,STR0006) // "Solicita็ใo de garantia nใo aprovada para faturamento."
		lRetorno := .f. // a funcao FG_VERFORGAR considera o conteudo da variavel private lRetorno
		Return .f.
	EndIf

	If !VMB->VMB_MEMTYP $ "1/4"
		MsgStop(STR0008,STR0006) // "Nใo foi processado retorno da Solicita็ใo de Garantia."
		lRetorno := .f. // a funcao FG_VERFORGAR considera o conteudo da variavel private lRetorno
		Return .f.
	EndIf

	nValPecGar := aRetWS[2]
	nValSerGar := aRetWS[3]

	// Valida total de pecas com total do requisitado ...
	cSQL := "SELECT SUM(VMC_VTPECR + VMC_CUSMAR) TOTAL, COUNT(*) QREG "
	cSQL +=  " FROM " + RetSQLName("VMC")
	cSQL += " WHERE VMC_FILIAL = '" + xFilial("VMC") + "'"
	cSQL +=   " AND VMC_CODGAR = '" + VMB->VMB_CODGAR + "'"
	cSQL +=   " AND ( VMC_TIPOPS = 'P' OR ( VMC_TIPOPS = 'O' AND VMC_CODITE <> '  '))" // Outros creditos com codigo de peca, ้ uma PECA de outra marca enviada na garantia ...
	cSQL +=   " AND VMC_TIPTEM = '" + cTipTem + "'"
	cSQL +=   " AND VMC_LIBVOO = '" + cLibVOO + "'"
	cSQL +=   " AND D_E_L_E_T_ = ' '"
	nTotal := FM_SQL(cSQL)
	If nTotal <> nValPecGar
		MsgStop(STR0009 + CHR(13) + CHR(10) + CHR(13) + CHR(10) + ;
				STR0010 + ": " + Transform(nTotal,"@E 9,999,999.99") + chr(13) + chr(10) +;
				STR0011 + ": " + Transform(nValPecGar,"@E 9,999,999.99"),STR0006) // "Valor total de pe็as da solicita็ใo de garantia estแ divergente com o valor total do tipo de tempo."
		lRetorno := .f. // a funcao FG_VERFORGAR considera o conteudo da variavel private lRetorno
		Return .f.
	EndIf

	// Valida total de servicos com total do requisitado ...
	// Desconsidera as garantias da s้rie 5000, para isso verifica se ้ uma REVISAO e o valor ้ menor que R$ 1,00
	If  !OFNJD15SERIE5000()
		cSQL := "SELECT SUM(VMC_VTSERR + VMC_CUSMAR) TOTAL, COUNT(*) QREG "
		cSQL +=  " FROM " + RetSQLName("VMC")
		cSQL += " WHERE VMC_FILIAL = '" + xFilial("VMC") + "'"
		cSQL +=   " AND VMC_CODGAR = '" + VMB->VMB_CODGAR + "'"
		cSQL +=   " AND ( VMC_TIPOPS = 'S' OR ( VMC_TIPOPS = 'O' AND VMC_CODITE = '  '))" // Outros creditos nao pode possuir codigo de peca
		cSQL +=   " AND VMC_TIPTEM = '" + cTipTem + "'"
		cSQL +=   " AND VMC_LIBVOO = '" + cLibVOO + "'"
		cSQL +=   " AND D_E_L_E_T_ = ' '"
		nTotal := FM_SQL(cSQL)
		If nTotal <> nValSerGar
			MsgStop(STR0012 + CHR(13) + CHR(10) + CHR(13) + CHR(10) + ;
					STR0010 + ": " + Transform(nTotal,"@E 9,999,999.99") + chr(13) + chr(10) +;
					STR0011 + ": " + Transform(nValSerGar,"@E 9,999,999.99"),STR0006) // "Valor total de servi็os da solicita็ใo de garantia estแ divergente com o valor total do tipo de tempo."
			lRetorno := .f. // a funcao FG_VERFORGAR considera o conteudo da variavel private lRetorno
			Return .f.
		EndIf
	EndIf
EndIf

// Se gerou nota fiscal de servico, atualizar a serie e numero da NF gerada ...
If cSituac == "F"

	VOO->(dbSetOrder(1))
	VOO->(MsSeek(xFilial("VOO") + VO1->VO1_NUMOSV + cTipTem + cLibVOO ))
	If VOO->VOO_TOTSRV <> 0
		cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRENO"
		cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
		cSQL +=         " JOIN " + RetSQLName("VMC") + " VMC "
		cSQL +=                 " ON VMC.VMC_FILIAL = VMB_FILIAL "
		cSQL +=                " AND VMC.VMC_CODGAR = VMB_CODGAR "
		cSQL +=                " AND VMC.D_E_L_E_T_ = ' '"
		cSQL += " WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
		cSQL +=   " AND VMB.VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
		cSQL +=   " AND ( VMB.VMB_MEMTYP = '4'" // Garantia esperando Nota Fiscal
		cSQL +=         " OR "
		cSQL +=         " ( VMB.VMB_MEMTYP = '1' AND VMB.VMB_TOTALW < 1 AND VMB.VMB_TIPGAR = 'ZZMK' AND VMB.VMB_SUBGAR = 'MTC' ) )" // Garantia Serie 5000
		cSQL +=   " AND VMB.VMB_STATUS NOT IN ('04','05') " // Nao esta com status RETORNADO / DELETADO
		cSQL +=   " AND VMB.D_E_L_E_T_ = ' '"
		cSQL +=   " AND VMC_TIPTEM = '" + cTipTem + "'"
		nAuxRecno := FM_SQL(cSQL)
		If nAuxRecno <> 0
			VMB->(dbGoTo(nAuxRecno))
			If VMB->VMB_STATSG == "2" .and. !Empty(VMB->VMB_SRVNNF)
				If (VMB->VMB_SRVNNF <> VOO->VOO_NUMNFI .or. VMB->VMB_SRVSNF <> VOO->VOO_SERNFI) .and. !OFNJD15SERIE5000() // Nao exibir msg para garantia da serie 5000
					MsgInfo(STR0027 ,STR0018) // "Se a nota fiscal de servi็o foi cancelada e gerada outra nota com novo n๚mero, nใo esquecer de abrir um DTAC no portal informando o novo n๚mero de nota gerada e anexar a nota fiscal errada e a correta."
				EndIf
			Else
				If !RecLock("VMB",.f.)
					DisarmTransaction()
					RollbackSx8()
					MsUnlockAll()
					Help("  ",1,"REGNLOCK")
					Return(.f.)
				EndIf
				VMB->VMB_SRVSNF := VOO->VOO_SERNFI
				VMB->VMB_SRVNNF := VOO->VOO_NUMNFI
				If OFNJD15SERIE5000()
					VMB->VMB_STATSG := "5" // Pagamento Efetuado
				Else
					VMB->VMB_STATSG := "3" // Pendente Atualizacao NF
				EndIf
				VMB->(MsUnLock())
			EndIf
		EndIf
	Else
			// Verifica se o warrmemo processado jแ ้ o de Pagamento Efetuado
		cSQL := "SELECT DISTINCT(VMB.R_E_C_N_O_) VMBRENO"
		cSQL +=  " FROM " + RetSQLName("VMB") + " VMB "
		cSQL +=         " JOIN " + RetSQLName("VMC") + " VMC "
		cSQL +=                 " ON VMC.VMC_FILIAL = VMB_FILIAL "
		cSQL +=                " AND VMC.VMC_CODGAR = VMB_CODGAR "
		cSQL +=                " AND VMC.D_E_L_E_T_ = ' '"
		cSQL += " WHERE VMB.VMB_FILIAL = '" + xFilial("VMB") + "'"
		cSQL +=   " AND VMB.VMB_NUMOSV = '" + VO1->VO1_NUMOSV + "'"
		cSQL +=   " AND VMB.VMB_MEMTYP = '1'" // Pagamento Efetuado
		cSQL +=   " AND VMB_STATUS NOT IN ('04','05') " // Nao esta com status RETORNADO / DELETADO
		cSQL +=   " AND VMB.D_E_L_E_T_ = ' '"
		cSQL +=   " AND VMC_TIPTEM = '" + cTipTem + "'"
		nAuxRecno := FM_SQL(cSQL)
		//
		If nAuxRecno <> 0

			VMB->(dbGoTo(nAuxRecno))

			// Verifica se a SG possui somente pecas ...
			// Se possuir somente pecas ja ajusta o Status para PAGAMENTO EFETUADO ...
			If OFNJD18SOPECA( VMB->VMB_CODGAR ) .or. OFNJD15SERIE5000()
				If !RecLock("VMB",.f.)
					DisarmTransaction()
					RollbackSx8()
					MsUnlockAll()
					Help("  ",1,"REGNLOCK")
					Return(.f.)
				EndIf
				VMB->VMB_STATSG := "5" // Pagamento Efetuado
				VMB->(MsUnLock())
			EndIf
		EndIf
	EndIf

EndIf

RETURN .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ OFNJD18SOPECA บ Autor ณ Rubens Takahashi บ Data ณ 29/09/15 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se a SG possui somente pecas                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OFNJD18SOPECA( cCodGar )

Local cSQL

cSQL := "SELECT COUNT(*) "
cSQL +=  " FROM " + RetSQLName("VMC") + " VMC "
cSQL += " WHERE VMC.VMC_FILIAL = '" + xFilial("VMC") + "' "
cSQL +=   " AND VMC.VMC_CODGAR = '" + cCodGar + "'"
cSQL +=   " AND (VMC.VMC_TIPOPS = 'S' OR (VMC.VMC_TIPOPS = 'O' AND VMC.VMC_PARTNO = '                  ' )) "
cSQL +=   " AND VMC.D_E_L_E_T_ = ' '"

Return (FM_SQL(cSQL) == 0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบFuncao    ณ OFNJD18CONV   บ Autor ณ Rubens Takahashi บ Data ณ 18/03/16 บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se deve converter a quantidade de acordo com a    บฑฑ
ฑฑบ          ณ unidade de medida                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function OFNJD18CONV( cCodProduto , cCodB1UM , cCodB1SEGUM , nQtde , cUM )

Local nPosConvUM := 0
Local nPos := 0

If Empty(cCodB1SEGUM)
	Return
EndIf

If (nPos := aScan(aConvUM,{ |x| cCodB1UM $ AllTrim(x) })) <> 0
	For nPosConvUM := nPos to Len(aConvUM)
		nPos := At("/",aConvUM[nPosConvUM])
		cUMDe   := AllTrim(SubStr(aConvUM[nPosConvUM],1,nPos-1))
		cUMPara := AllTrim(SubStr(aConvUM[nPosConvUM],nPos+1))

		If cUMDe == AllTrim(cCodB1UM) .and. cUMPara == AllTrim(cCodB1SEGUM)
			If AllTrim(cUM) == cUMDe
				nQtde := Round( ConvUm(cCodProduto,nQtde,1,2) , TamSX3( "VMC_QTDPEC" )[2] )
				cUM   := cCodB1SEGUM
				Exit
			EndIf
			If AllTrim(cUM) == cUMPara
				nQtde := Round( ConvUm(cCodProduto,1,nQtde,1) , TamSX3( "VMC_QTDPEC" )[2] )
				cUM   := cCodB1UM
				Exit
			EndIf
		EndIf

	Next nPosConvUM
EndIf

Return


/*/{Protheus.doc} OFNJD18TEMPAD
Retorna o tempo convertido para ser utilizando pelas tabelas do DMS
@author Rubens
@since 26/12/2017
@version 1.0
@return nTempoRet, Tempo padrao utilizado nas tabelas do DMS
@param cTabUtil, character, descricao
@param nTempo, numeric, descricao
@type function
/*/
Static Function OFNJD18TEMPAD( cTabUtil , nTempo )

	Local nTempoRet := 0

	// Na garantia 5000 a John Deere esta enviando a quantidade de hora igual a 0.001
	If nTempo == 0.001
		nTempo := 0.01
	EndIf

	Do Case
	Case cTabUtil == "VO4"
		nTempoRet := (nTempo * 100 )
	Case cTabUtil == "VMC"
		nTempoRet := nTempo
	EndCase

Return nTempoRet