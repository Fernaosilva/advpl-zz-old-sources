#Include "Protheus.ch"

//-------------------------------------------------------------------
/*{Protheus.doc} RUP_COM
Função de compatibilização do release incremental. Esta função é relativa ao módulo Compras
@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA

@Author Jose Delmondes
@since 19/05/2015
@version P12
*/

//-------------------------------------------------------------------
Function RUP_COM( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local cRelLoop	:= ""
Local nRelease	:= 0
Local aProcessos	:= {"SC","PC","IP"}
Local nI			:= 0

//-- Regra geral : só executar atualização quando release de partida diferente do release de chegada
If !( cRelStart == cRelFinish )
	//-- Através do controle de cModo, é possível escolher entre processos que devem rodar para
	//-- todo o grupo de empresa ( cModo = 1 ) ou processos que serão disparados por grupo + filial
	If cMode == "2"
		For nRelease := Val( cRelStart ) + 1 to Val( cRelFinish )
			//-- Aqui é criado o código de release que está processando "no momento"
			cRelLoop := StrZero( nRelease, 3 )

		Next nRelease
		
		// Verifica se os Workflows de Compras estão Ok
		For nI := 1 To Len(aProcessos)
			If !WfMatOk(aProcessos[nI])
				// Caso não estejam Ok, realizar o ajuste
				WfMatDel(aProcessos[nI]) // Deleta workflow antigo
				WfMatInc(aProcessos[nI]) // Recria o workflow corretamente
			Endif
		Next nI
	EndIf
EndIf

If cVersion == "12" .And. Val(cRelFinish) > 6 
	//Ajuste no campo CR_GRUPO para gravar o grupo de aprovação
	//assim não ocorrendo erro ao tentar liberar o documento
	MATLIBDOC()

	//Ajuste campos na SX3: AK_TIPO/D1_QUANT/D1_VUNIT/CKO_FILPRO
	COM_X3()
	
	//Roop Aprovador (SAK) X Perfis de Aprovação(DHL) x Grupo de Aprovação (SAL)
	C210RUP( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

	//Revisa/Ajusta parâmetro MV_HORARMT
	COM005Ajus()
		
	//Revisa/Ajusta gatilhos AI_PRODUTO (Regra A084Gatilh()) e AI_GRUPO (Regra A084GatGrp())
	MAT84UP()
	
	//Ajusta ordem da SD1 no SX3
	AjusX3D1()
	
	AtuComSx9(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
	
	//Ajusta consulta padrão SA2 - linha XB_TIPO = 3
	AtuComSxb()
	
	//Ajusta parametros relatorio de pedidode compras
	ATUMTR110()
	
Endif

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} COM005Ajus()
Ajuste MV_HORARMT a partir da release 12.5

@author Leonardo Quintania
@since 29/08/2015
@version P12
/*/
//--------------------------------------------------------------------
Static Function COM005Ajus()
Local lHoraRMT	:= SuperGetMv("MV_HORARMT",.F.,.F.)
Local lDicInDB 	:= MPDicInDB()
Local lAltBco	:= .F.
//Verifica de dicionario esta no banco de dados ou system
// .T. = Banco de dados
// .F. = System
	
dbSelectArea("SX6")
dbSetOrder(1)

//Previsão de tratamentos separados em blocos devido possibilidade de existência do parâmetro para empresas e filiais distintas.

//Tratamento Referente Filial Em Branco
If 	SX6->(MsSeek(Replicate(" ", FwSizeFilial())+"MV_HORARMT"))
   	If SX6->X6_TIPO != "C"
		If !lDicInDB
			RecLock("SX6",.F.)
			SX6->X6_TIPO	:= "C"
			SX6->X6_DESCRIC	:= "Horário gravado nos campos F1_HORA/F2_HORA."
			SX6->X6_DESC1 	:= "1=Horario do SmartClient; 2=Horario do servidor;"
			SX6->X6_DESC2	:= "3=Fuso horário da filial corrente;"
			SX6->X6_DSCSPA 	:= "Tiempo para grabarse con campos F1_HORA / F2_HORA"
			SX6->X6_DSCSPA1	:= "1=Tiempo de SmartClient; 2=Tiempo de servidor;"
			SX6->X6_DSCSPA2	:= "3=Zona horaria de la rama actual;"
			SX6->X6_DSCENG 	:= "Time to be recorded with F1_HORA / F2_HORA fields"
			SX6->X6_DSCENG1	:= "1=Time of SmartClient; 2=Server hours;"
			SX6->X6_DSCENG2	:= "3=Time zone of the current branch;"
			If lHoraRMT
				SX6->X6_CONTEUD 	:= "1"
				SX6->X6_CONTSPA 	:= "1"
				SX6->X6_CONTENG 	:= "1"
			Else
				SX6->X6_CONTEUD 	:= "2"
				SX6->X6_CONTSPA 	:= "2"
				SX6->X6_CONTENG 	:= "2"
			EndIf
			MsUnlock()
		Else
			lAltBco := .T.
		Endif
	EndIf
EndIf

//Tratamento Referente Empresa
If 	SX6->(MsSeek(PadR(FwCompany(),FwSizeFilial())+"MV_HORARMT"))
	If SX6->X6_TIPO != "C"
		If !lDicInDB
			RecLock("SX6",.F.)
			SX6->X6_TIPO	:= "C"
			SX6->X6_DESCRIC	:= "Horário gravado nos campos F1_HORA/F2_HORA."
			SX6->X6_DESC1 	:= "1=Horario do SmartClient; 2=Horario do servidor;"
			SX6->X6_DESC2	:= "3=Fuso horário da filial corrente;"
			SX6->X6_DSCSPA 	:= "Tiempo para grabarse con campos F1_HORA / F2_HORA"
			SX6->X6_DSCSPA1	:= "1=Tiempo de SmartClient; 2=Tiempo de servidor;"
			SX6->X6_DSCSPA2	:= "3=Zona horaria de la rama actual;"
			SX6->X6_DSCENG 	:= "Time to be recorded with F1_HORA / F2_HORA fields"
			SX6->X6_DSCENG1	:= "1=Time of SmartClient; 2=Server hours;"
			SX6->X6_DSCENG2	:= "3=Time zone of the current branch;"
			If lHoraRMT
				SX6->X6_CONTEUD 	:= "1"
				SX6->X6_CONTSPA 	:= "1"
				SX6->X6_CONTENG 	:= "1"
			Else
				SX6->X6_CONTEUD 	:= "2"
				SX6->X6_CONTSPA 	:= "2"
				SX6->X6_CONTENG 	:= "2"
			EndIf
			MsUnlock()
		Else
			lAltBco := .T.
		Endif
	EndIf
EndIf

//Tratamento Referente Empresa + Filial
If 	SX6->(MsSeek(PadR(FwCompany()+FwUnitBusiness(),FwSizeFilial())+"MV_HORARMT"))
	If SX6->X6_TIPO != "C"
		If !lDicInDB
			RecLock("SX6",.F.)
			SX6->X6_TIPO	:= "C"
			SX6->X6_DESCRIC	:= "Horário gravado nos campos F1_HORA/F2_HORA."
			SX6->X6_DESC1 	:= "1=Horario do SmartClient; 2=Horario do servidor;"
			SX6->X6_DESC2	:= "3=Fuso horário da filial corrente;"
			SX6->X6_DSCSPA 	:= "Tiempo para grabarse con campos F1_HORA / F2_HORA"
			SX6->X6_DSCSPA1	:= "1=Tiempo de SmartClient; 2=Tiempo de servidor;"
			SX6->X6_DSCSPA2	:= "3=Zona horaria de la rama actual;"
			SX6->X6_DSCENG 	:= "Time to be recorded with F1_HORA / F2_HORA fields"
			SX6->X6_DSCENG1	:= "1=Time of SmartClient; 2=Server hours;"
			SX6->X6_DSCENG2	:= "3=Time zone of the current branch;"
			If lHoraRMT
				SX6->X6_CONTEUD 	:= "1"
				SX6->X6_CONTSPA 	:= "1"
				SX6->X6_CONTENG 	:= "1"
			Else
				SX6->X6_CONTEUD 	:= "2"
				SX6->X6_CONTSPA 	:= "2"
				SX6->X6_CONTENG 	:= "2"
			EndIf
			MsUnlock()
		Else
			lAltBco := .T.
		Endif
	EndIf
EndIf
   	
//Código Completo da Filial Atual
If 	SX6->(MsSeek(FwCodFil()+"MV_HORARMT"))
	If SX6->X6_TIPO != "C"
		If !lDicInDB
			RecLock("SX6",.F.)
			SX6->X6_TIPO	:= "C"
			SX6->X6_DESCRIC	:= "Horário gravado nos campos F1_HORA/F2_HORA."
			SX6->X6_DESC1 	:= "1=Horario do SmartClient; 2=Horario do servidor;"
			SX6->X6_DESC2	:= "3=Fuso horário da filial corrente;"
			SX6->X6_DSCSPA 	:= "Tiempo para grabarse con campos F1_HORA / F2_HORA"
			SX6->X6_DSCSPA1	:= "1=Tiempo de SmartClient; 2=Tiempo de servidor;"
			SX6->X6_DSCSPA2	:= "3=Zona horaria de la rama actual;"
			SX6->X6_DSCENG 	:= "Time to be recorded with F1_HORA / F2_HORA fields"
			SX6->X6_DSCENG1	:= "1=Time of SmartClient; 2=Server hours;"
			SX6->X6_DSCENG2	:= "3=Time zone of the current branch;"
			If lHoraRMT
				SX6->X6_CONTEUD 	:= "1"
				SX6->X6_CONTSPA 	:= "1"
				SX6->X6_CONTENG 	:= "1"
			Else
				SX6->X6_CONTEUD 	:= "2"
				SX6->X6_CONTSPA 	:= "2"
				SX6->X6_CONTENG 	:= "2"
			EndIf
			MsUnlock()
		Else
			lAltBco := .T.
		Endif
	EndIf
EndIf

If lAltBco
	cUpd := " UPDATE " + MPSysSqlName("SX6")
	cUpd += " SET X6_TIPO 		= 'C', "
	cUpd += "     X6_DESCRIC 	= 'Horário gravado nos campos F1_HORA/F2_HORA.', "
	cUpd += "     X6_DESC1 		= '1=Horario do SmartClient; 2=Horario do servidor;', "
	cUpd += "     X6_DESC2 		= '3=Fuso horário da filial corrente;', "
	cUpd += "     X6_DSCSPA 	= 'Tiempo para grabarse con campos F1_HORA / F2_HORA', "
	cUpd += "     X6_DSCSPA1 	= '1=Tiempo de SmartClient; 2=Tiempo de servidor;', "
	cUpd += "     X6_DSCSPA2 	= '3=Zona horaria de la rama actual;', "
	cUpd += "     X6_DSCENG 	= 'Time to be recorded with F1_HORA / F2_HORA fields', "
	cUpd += "     X6_DSCENG1 	= '1=Time of SmartClient; 2=Server hours;', "
	cUpd += "     X6_DSCENG2 	= '3=Time zone of the current branch;', "
	cUpd += " 	  X6_CONTEUD 	= (CASE WHEN RTRIM(LTRIM(UPPER(X6_CONTEUD))) LIKE '%T%' THEN '1' ELSE '2' END), "
	cUpd += " 	  X6_CONTSPA 	= (CASE WHEN RTRIM(LTRIM(UPPER(X6_CONTSPA))) LIKE '%T%' THEN '1' ELSE '2' END), "
	cUpd += " 	  X6_CONTENG 	= (CASE WHEN RTRIM(LTRIM(UPPER(X6_CONTENG))) LIKE '%T%' THEN '1' ELSE '2' END) "
	cUpd += " WHERE X6_VAR 		= 'MV_HORARMT' "
	cUpd += " 	AND X6_TIPO 	!= 'C' "
	cUpd += " 	AND D_E_L_E_T_ 	= '' "
	TCSqlExec(cUpd)
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} C210RUP
Roop Aprovador (SAK) X Perfis de Aprovação(DHL) x Grupo de Aprovação (SAL)
@author Raphael Augustos
@since 29/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function C210RUP( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

Local cCodigo	
Local cAliasSAL := GetNextAlias()
Local cQuery	:= ""
Local cDescri	:= ""
Local lIncluiDHL:= .F.
Local cUlFilial	:= ""
Local lDicInDB 	:= MPDicInDB()
Local cCompModoF:= ""
Local cCompModoU:= ""
Local cCompModoE:= ""

If ChkFile("DHL") .AND. ChkFile("SAL") .AND. ChkFile("SAK") //Verifica Existência da tabela DHL, SAL e SAK no ambiente

	cCodigo	:= Padl("",TamSX3("AL_PERFIL")[1],"0")
	DbSelectArea("SAL")	
	DbSelectArea("DHL")
	DHL->(DbGoTop())
	If DHL->(Eof())//Se não há dados na DHL, corrige compartilhamento para ser igual ao da SAK
		DHL->(DbCloseArea())
		DbSelectArea("SX2")
		if SX2->(DbSeek("SAK"))
			cCompModoF	:= SX2->X2_MODO
			cCompModoU	:= SX2->X2_MODOUN
			cCompModoE	:= SX2->X2_MODOEMP
			If lDicInDB
				cUpd := " UPDATE " + MPSysSqlName("SX2")
				cUpd += " SET X2_MODO 		= '"+cCompModoF+"', "
				cUpd += "     X2_MODOUN 	= '"+cCompModoU+"', "
				cUpd += "     X2_MODOEMP 	= '"+cCompModoE+"' "
				cUpd += " WHERE X2_CHAVE 	= 'DHL' "
				cUpd += " 	AND D_E_L_E_T_ 	= '' "
				TCSqlExec(cUpd)
			Else
				if SX2->(DbSeek("DHL"))
					RecLock("SX2",.F.)
					cCompModoF	:= SX2->X2_MODO
					cCompModoU	:= SX2->X2_MODOUN
					cCompModoE	:= SX2->X2_MODOEMP
					SX2->(MsUnlock())
				EndIf
			EndIf
		EndIf
		DbSelectArea("DHL")
	EndIf
	
	// Varre os Aprovadores (SAK)
	DbSelectArea("SAK")
	SAK->(DbGoTop())
	While SAK->(!Eof())
		if cUlFilial != SAK->AK_FILIAL
			cUlFilial := SAK->AK_FILIAL
			cCodigo	:= Padl("",TamSX3("AL_PERFIL")[1],"0")
		EndIf
		cQuery := "SELECT R_E_C_N_O_ REC"
		cQuery += " FROM "+RetSqlName("SAL")+" SAL"
		cQuery += " WHERE (SAL.AL_FILIAL = '" + FWUpFunFil("SAL",SAK->AK_FILIAL) + "')"//Função similar a xFilial preparada para utilização via RUP
		cQuery += " AND (SAL.AL_APROV = '" + SAK->AK_COD  + "') "
		cQuery += " AND (SAL.AL_USER = '"  + SAK->AK_USER + "') "
		cQuery += " AND (SAL.AL_PERFIL = ' ') "
		cQuery += " AND (SAL.D_E_L_E_T_ <> '*')"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSAL,.T.,.T.)
	
		(cAliasSAL)->(DbGoTop())		
		IF (cAliasSAL)->(!Eof())//Existe Grupo de Aprovação Sem Perfil
			
			//Atribui Próximo Código Não Utilizado Nesta Filial
			cCodigo	:= Soma1(cCodigo)
			While DHL->(DbSeek( FWUpFunFil("DHL",SAK->AK_FILIAL) + cCodigo ))
				cCodigo	:= Soma1(cCodigo)
			EndDo
			
			// Insere Perfil
			cDescri	:= SubStr( AllTrim(SAK->AK_COD) + " " +  AllTrim(SAK->AK_NOME) , 1 , TamSX3("DHL_DESCRI")[1] )
			RecLock("DHL",.T.)
				DHL->DHL_FILIAL	:= FWUpFunFil("DHL",SAK->AK_FILIAL)
				DHL->DHL_COD	:= cCodigo
				DHL->DHL_DESCRI	:= cDescri
				DHL->DHL_LIMMIN	:= SAK->AK_LIMMIN
				DHL->DHL_LIMMAX	:= SAK->AK_LIMMAX
			MsUnlock()
			
			//Atualiza Perfil no Grupo de Aprovação
			While (cAliasSAL)->(!Eof())
				SAL->(DbGoTo( (cAliasSAL)->REC ))
				RecLock("SAL",.F.)
					SAL->AL_PERFIL := cCodigo
				SAL->(MsUnlock())
				(cAliasSAL)->(DbSkip())
			End
		EndIf
		(cAliasSAL)->(DbCloseArea())
		
		SAK->(DbSkip())
	End
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MAT84UP
RUP Solicitante de Compras.
@author Bruno Melo
@since 25/04/2016
@version 1.0
/*/
//-------------------------------------------------------------------

Function MAT84UP()

Local lDicInDB := MPDicInDB()
//Verifica de dicionario esta no banco de dados ou system
// .T. = Banco de dados
// .F. = System

DbSelectArea("SX7")
DbSetOrder(1)

If dbSeek("AI_PRODUTO")
	If !"A084Gatilh" $ SX7->X7_REGRA
		If !lDicInDB
			Reclock("SX7",.F.)
			SX7->X7_REGRA := "A084Gatilh()"
			MsUnlock()
		Else
			cUpd := " UPDATE " + MPSysSqlName("SX7")
			cUpd += " SET X7_REGRA 		= 'A084Gatilh()' "
			cUpd += " WHERE X7_CAMPO	= 'AI_PRODUTO' "
			cUpd += " 	AND D_E_L_E_T_ 	= '' "
			TCSqlExec(cUpd)
		Endif
	EndIf	
EndIf

If dbSeek("AI_GRUPO")
	If !"A084GatGrp" $ SX7->X7_REGRA
		If !lDicInDB
			Reclock("SX7",.F.)
			SX7->X7_REGRA := "A084GatGrp()"
			MsUnlock()
		Else
			cUpd := " UPDATE " + MPSysSqlName("SX7")
			cUpd += " SET X7_REGRA 		= 'A084GatGrp()' "
			cUpd += " WHERE X7_CAMPO	= 'AI_GRUPO' "
			cUpd += " 	AND D_E_L_E_T_ 	= '' "
			TCSqlExec(cUpd)
		Endif
		
	EndIf	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RUP_EST
Função de compatibilização do release incremental.
Esta função é relativa ao módulo Estoque

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução.
					1=Por grupo de empresas
					2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA

@author Flavio Lopes Rasta
@since 22/03/2016
@version P12
/*/
//-------------------------------------------------------------------
Function RUP_EST(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aProcessos	:= {"SA","ST"}
Local nI			:= 0

//Atualiza SX3
AtuEstSx3(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

If cRelFinish >= "017"
	FS2DBH7H9()
	//-- Atualiza SX9
	AtuEstSx9(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
EndIf

If !( cRelStart == cRelFinish )
	If cMode == "2"
		If cVersion < "12" //-- Migração da 11 para 12
			#IFDEF TOP
				BeginSQL Alias "SB2TMP"
					SELECT
						DISTINCT B2_FILIAL, B2_LOCAL
					FROM
						%Table:SB2% SB2
					WHERE
						SB2.B2_FILIAL=%xFilial:SB2% AND
						SB2.%NotDel%
				EndSQL
	
				SB2->(dbSetOrder(2))
				While SB2TMP->(!Eof())
					If !(NNR->(dbSeek(xFilial("NNR")+SB2TMP->B2_LOCAL)))
						SB2->(dbSeek(xFilial("SB2")+SB2TMP->B2_LOCAL))
						RecLock("NNR",.T.)   // Inclusao dos armazens encontrados na Tabela SB2, Conforme a filial cadastrada.
						NNR->NNR_FILIAL	:= xFilial("NNR")
						NNR->NNR_CODIGO	:= SB2->B2_LOCAL
						NNR->NNR_TIPO	:= If(Empty(SB2->B2_TIPO),"1",SB2->B2_TIPO)
						NNR->NNR_DESCRI	:= If(Empty(SB2->B2_LOCALIZ),"Armazém " +SB2->B2_LOCAL,SB2->B2_LOCALIZ)
						MsUnlock()
					EndIf
					SB2TMP->(dbSkip())
				EndDo
				SB2TMP->(dbCloseArea())
			#ENDIF
		Endif
		// Verifica se os Workflows de Estoque/Custos estão Ok
		For nI := 1 To Len(aProcessos)
			If !WfMatOk(aProcessos[nI])
				// Caso não estejam Ok, realizar o ajuste
				WfMatDel(aProcessos[nI]) // Deleta workflow antigo
				WfMatInc(aProcessos[nI]) // Recria o workflow corretamente
			Endif
		Next nI
		
		//Atualiza documentos SC e AE gerados por SA para versões acima da 12.1.14
		If cVersion == "12" .And. Val(cRelFinish) > 14 .And. Val(cRelFinish) < 18
			
			//Executa comando para criar tabela, caso não exista
			DbSelectArea("DHN")
			
			If TableInDic( "DHN", .F. )
			
				//Atualiza SCs na DHN
				AtuSCnaDhn()
				
				//Atualiza AEs na DHN
				AtuAEnaDhn()
			EndIf
			
		EndIf
		
	Endif

	//Atualiza perguntas
	AtuEstSX1(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)

Endif

Return NIL

//-------------------------------------------------------------------


//-------------------------------------------------------------------
/*/{Protheus.doc} WFMATOK
Verifica se os Workflow de Materiais estão Ok
@author Rafael Duram
@since 09/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function WFMATOK(cProcesso)
Local lRet := .F.
Local cAlias := GetNextAlias()

#IFDEF TOP
	BeginSQL Alias cAlias
		SELECT
			CPS_FILIAL, CPS_CODPRC, CPS_ITEM, CPS_IDBOX
		FROM
			%Table:CPS% CPS	
		WHERE
			CPS.CPS_CODPRC = %Exp:cProcesso% AND
			CPS.CPS_ITEM 	 = %Exp:'001'% AND
			CPS.CPS_IDBOX  = %Exp:'VIEW_WF4'% AND
			CPS.CPS_FILIAL = %xFilial:CPS% AND
			CPS.%NotDel%
	EndSQL
	
	If !(cAlias)->(Eof())
		lRet := .T.
	Endif
	
	(cAlias)->(dbCloseArea())
#ENDIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} WFMATDEL
Deleta os processos de Workflow de Materiais que estiverem desatualizados
@author Rafael Duram
@since 09/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function WFMATDEL(cProcesso)
Local cAlias := GetNextAlias()

DbSelectArea("CPF") // Se a tabela nao existe cria antes do select

#IFDEF TOP
	// Deleta processo da tabela CPF
	BeginSQL Alias cAlias
		SELECT
			CPF_FILIAL, CPF_CODPRC, R_E_C_N_O_
		FROM
			%Table:CPF% CPF	
		WHERE
			CPF.CPF_CODPRC = %Exp:cProcesso% AND
			CPF.CPF_FILIAL = %xFilial:CPF% AND
			CPF.%NotDel%
	EndSQL
	
	While !(cAlias)->(Eof())
		CPF->(DbGoTo((cAlias)->R_E_C_N_O_))
		Reclock("CPF",.F.)
		CPF->(DbDelete())
		CPF->(MsUnlock()) 
		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
	cAlias := GetNextAlias()
	
	DbSelectArea("CPG")
	
	// Deleta processo da tabela CPG
	BeginSQL Alias cAlias
		SELECT
			CPG_FILIAL, CPG_CODPRC, R_E_C_N_O_
		FROM
			%Table:CPG% CPG	
		WHERE
			CPG.CPG_CODPRC = %Exp:cProcesso% AND
			CPG.CPG_FILIAL = %xFilial:CPG% AND
			CPG.%NotDel%
	EndSQL
	
	While !(cAlias)->(Eof())
		CPG->(DbGoTo((cAlias)->R_E_C_N_O_))
		Reclock("CPG",.F.)
		CPG->(DbDelete())
		CPG->(MsUnlock()) 
		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
	cAlias := GetNextAlias()
	
	DbSelectArea("CPS")
	
	// Deleta processo da tabela CPS
	BeginSQL Alias cAlias
		SELECT
			CPS_FILIAL, CPS_CODPRC, R_E_C_N_O_
		FROM
			%Table:CPS% CPS	
		WHERE
			CPS.CPS_CODPRC = %Exp:cProcesso% AND
			CPS.CPS_FILIAL = %xFilial:CPS% AND
			CPS.%NotDel%
	EndSQL
	
	While !(cAlias)->(Eof())
		CPS->(DbGoTo((cAlias)->R_E_C_N_O_))
		Reclock("CPS",.F.)
		CPS->(DbDelete())
		CPS->(MsUnlock()) 
		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
	cAlias := GetNextAlias()
	
	DbSelectArea("CPU")
	
	// Deleta processo da tabela CPU
	BeginSQL Alias cAlias
		SELECT
			CPU_FILIAL, CPU_CODPRC, R_E_C_N_O_
		FROM
			%Table:CPU% CPU	
		WHERE
			CPU.CPU_CODPRC = %Exp:cProcesso% AND
			CPU.CPU_FILIAL = %xFilial:CPU% AND
			CPU.%NotDel%
	EndSQL
	
	While !(cAlias)->(Eof())
		CPU->(DbGoTo((cAlias)->R_E_C_N_O_))
		Reclock("CPU",.F.)
		CPU->(DbDelete())
		CPU->(MsUnlock()) 
		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
#ENDIF

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} WFMATINC
Cria/Recria os processos de Workflow de Materiais
@author Rafael Duram
@since 09/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function WFMATINC(cProcesso)
Local aStruCPF := {"CPF_DESPRC","CPF_PROPRI","CPF_MODULO","CPF_MODEL","CPF_VIEW","CPF_STATUS","CPF_MODO","CPF_ATUFOR","CPF_AFLUIG"}
Local aStruCPG := {"CPG_ITEM","CPG_EVENTO","CPG_DESATV","CPG_MECAT","CPG_ATVCOM","CPG_CONSEN","CPG_ATUPRT","CPG_MCPO"}
Local aStruCPS := {"CPS_ITEM","CPS_IDBOX","CPS_NOME","CPS_VISUAL"}
Local aStruCPU := {"CPU_ITEM","CPU_SEQ","CPU_DESATV","CPU_PERRET"}
Local aDadosCPF	:= {}
Local aDadosCPG	:= {}
Local aDadosCPS	:= {}
Local aDadosCPU	:= {}
Local nI	    := 0
Local nJ		:= 0
Local cFilCPF	:= xFilial("CPF")
Local cFilCPG	:= xFilial("CPG")
Local cFilCPS	:= xFilial("CPS")
Local cFilCPU	:= xFilial("CPU")

If cProcesso == "SC"
	Aadd(aDadosCPF,{"Solicitação de Compras","2","02","WFMATA110","WFMATA110","1","1",.F.,"2"})
ElseIf cProcesso == "PC"
	Aadd(aDadosCPF,{"Pedido de Compras","2","02","WFMATA120","WFMATA120","1","1",.F.,"2"})
ElseIf cProcesso == "IP"
	Aadd(aDadosCPF,{"Item de Pedido","2","02","WFMATA120","WFMATA120","1","1",.F.,"2"})
ElseIf cProcesso == "SA"
	Aadd(aDadosCPF,{"Solicitação ao Armazém","2","04","WFMATA105","WFMATA105","1","1",.F.,"2"})
ElseIf cProcesso == "ST"
	Aadd(aDadosCPF,{"Solicitação de Transferência","2","04","WFMATA311","WFMATA311","1","1",.F.,"2"})					
Endif

Aadd(aDadosCPG,{"001","1","Início","0",.F.,0,.F.,""})
Aadd(aDadosCPG,{"002","1","Aprovação","3",.F.,0,.F.,"CR_CODAPR"})
Aadd(aDadosCPG,{"003","1","Sol. Info","0",.F.,0,.F.,""})
Aadd(aDadosCPG,{"004","1","Aprovado","0",.F.,0,.T.,""})
Aadd(aDadosCPG,{"005","1","Rejeitado","0",.F.,0,.T.,""})

Aadd(aDadosCPS,{"001","VIEW_SCR","Alçada","3"})
Aadd(aDadosCPS,{"001","VIEW_WF1","Decisão","2"})
Aadd(aDadosCPS,{"001","VIEW_WF2","Informações do Documento","2"})
Aadd(aDadosCPS,{"001","VIEW_WF3","Itens","2"})
Aadd(aDadosCPS,{"001","VIEW_WF4","Histórico Niv.Anterior","2"})
Aadd(aDadosCPS,{"002","VIEW_SCR","Alçada","3"})
Aadd(aDadosCPS,{"002","VIEW_WF1","Decisão","1"})
Aadd(aDadosCPS,{"002","VIEW_WF2","Informações do Documento","2"})
Aadd(aDadosCPS,{"002","VIEW_WF3","Itens","2"})
Aadd(aDadosCPS,{"002","VIEW_WF4","Histórico Niv.Anterior","2"})
Aadd(aDadosCPS,{"003","VIEW_SCR","Alçada","3"})
Aadd(aDadosCPS,{"003","VIEW_WF1","Decisão","2"})
Aadd(aDadosCPS,{"003","VIEW_WF2","Informações do Documento","2"})
Aadd(aDadosCPS,{"003","VIEW_WF3","Itens","2"})
Aadd(aDadosCPS,{"003","VIEW_WF4","Histórico Niv.Anterior","2"})
Aadd(aDadosCPS,{"004","VIEW_SCR","Alçada","3"})
Aadd(aDadosCPS,{"004","VIEW_WF1","Decisão","2"})
Aadd(aDadosCPS,{"004","VIEW_WF2","Informações do Documento","2"})
Aadd(aDadosCPS,{"004","VIEW_WF3","Itens","2"})
Aadd(aDadosCPS,{"004","VIEW_WF4","Histórico Niv.Anterior","2"})
Aadd(aDadosCPS,{"005","VIEW_SCR","Alçada","3"})
Aadd(aDadosCPS,{"005","VIEW_WF1","Decisão","2"})
Aadd(aDadosCPS,{"005","VIEW_WF2","Informações do Documento","2"})
Aadd(aDadosCPS,{"005","VIEW_WF3","Itens","2"})
Aadd(aDadosCPS,{"005","VIEW_WF4","Histórico Niv.Anterior","2"})

Aadd(aDadosCPU,{"001","002","Aprovação",.F.})
Aadd(aDadosCPU,{"002","003","Sol. Info",.F.})
Aadd(aDadosCPU,{"002","004","Aprovado",.F.})
Aadd(aDadosCPU,{"002","005","Rejeitado",.F.})
Aadd(aDadosCPU,{"003","002","Aprovação",.F.})

CPF->(DbSetOrder(1))
If !(CPF->(DBSeek(cFilCPF+cProcesso)))
	For nI:=1 To Len(aDadosCPF)
		Reclock("CPF",.T.)
		CPF->CPF_FILIAL := cFilCPF
		CPF->CPF_CODPRC := cProcesso
		For nJ:=1 To Len(aStruCPF)
			CPF->(Fieldput(FieldPos(aStruCPF[nJ]),aDadosCPF[nI,nJ]))
		Next nJ
		CPF->(MsUnlock())
	Next nI
	
	For nI:=1 To Len(aDadosCPG)
		CPG->(DbSetOrder(1))
		If !(CPG->(DBSeek(cFilCPG+cProcesso+aDadosCPG[nI,1])))
			Reclock("CPG",.T.)
		Else
			Reclock("CPG",.F.)
		EndIf
		CPG->CPG_FILIAL := cFilCPG
		CPG->CPG_CODPRC := cProcesso
		For nJ:=1 To Len(aStruCPG)
			CPG->(Fieldput(FieldPos(aStruCPG[nJ]),aDadosCPG[nI,nJ]))
		Next nJ
		CPG->(MsUnlock())
	Next nI
		
	For nI:=1 To Len(aDadosCPS)
		CPS->(DbSetOrder(1))
		If !(CPS->(DBSeek(cFilCPS+cProcesso+aDadosCPS[nI,1]+aDadosCPS[nI,2])))
			Reclock("CPS",.T.)
		Else
			Reclock("CPS",.F.)
		EndIf
		CPS->CPS_FILIAL := cFilCPS
		CPS->CPS_CODPRC := cProcesso
		For nJ:=1 To Len(aStruCPS)
			CPS->(Fieldput(FieldPos(aStruCPS[nJ]),aDadosCPS[nI,nJ]))
		Next nJ
		CPS->(MsUnlock())
	Next nI
	
	For nI:=1 To Len(aDadosCPU)
		CPU->(DbSetOrder(1))
		If !(CPU->(DBSeek(cFilCPU+cProcesso+aDadosCPU[nI,1]+aDadosCPU[nI,2])))
			Reclock("CPU",.T.)
		Else
			Reclock("CPU",.F.)
		EndIf
		CPU->CPU_FILIAL := cFilCPU
		CPU->CPU_CODPRC := cProcesso
		For nJ:=1 To Len(aStruCPU)
			CPU->(Fieldput(FieldPos(aStruCPU[nJ]),aDadosCPU[nI,nJ]))
		Next nJ
		CPU->(MsUnlock())
	Next nI
EndIf

Return NIL

/*/{Protheus.doc} MATLIBDOC
Ajuste no campo CR_GRUPO para gravar o grupo de aprovação
assim não ocorrendo erro ao tentar liberar o documento

@author Rodrigo M Pontes
@since 21/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------

Function MATLIBDOC()

Local cQuery	:= ""
Local cUpd		:= ""

#IFDEF TOP
	If Select("LIBPC") > 0
		LIBPC->(DbCloseArea())
	Endif

	//Ajuste nos documentos (Pedido de compra)
	cQuery := " SELECT C7.C7_APROV,"
	cQuery += "        CR.CR_NUM,"
	cQuery += "        CR.CR_FILIAL"
	cQuery += " FROM " + RetSqlName("SCR") + " CR"
	cQuery += "        JOIN " + RetSqlName("SC7") + " C7"
	cQuery += "          ON C7.D_E_L_E_T_ = ''"
	cQuery += "             AND C7.C7_NUM = CR.CR_NUM"
	cQuery += "             AND C7.C7_FILIAL = '" + xFilial("SC7") + "'"
	cQuery += "             AND C7.C7_APROV <> ''"
	cQuery += " WHERE  CR.D_E_L_E_T_ = ''"
	cQuery += "        AND CR.CR_GRUPO = ''"
	cQuery += "        AND CR.CR_TIPO = 'PC'"
	cQuery += "        AND CR.CR_FILIAL = '" + xFilial("SCR") + "'"
	cQuery += " GROUP  BY C7.C7_APROV,"
	cQuery += "           CR.CR_NUM,"
	cQuery += "           CR.CR_FILIAL"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),"LIBPC", .F., .T.)

	DbSelectArea("LIBPC")
	While LIBPC->(!EOF())
		cUpd := " UPDATE " + RetSqlName("SCR")
		cUpd += " SET CR_GRUPO = '" + LIBPC->C7_APROV + "'"
		cUpd += " WHERE CR_NUM = '" + LIBPC->CR_NUM + "'"
		cUpd += " AND CR_FILIAL = '" + LIBPC->CR_FILIAL + "'"
	
		TCSqlExec(cUpd)
		LIBPC->(DbSkip())
	Enddo

	LIBPC->(DbCloseArea())
#ENDIF

Return	   

//-------------------------------------------------------------------
/*/{Protheus.doc} FS2DBH7H9
Função para migrar os dados das tabelas SH7 e SH9 do FileSystem para o Banco
@author Alexandre Gimenez
@since 26/06/2017
@version 1.0
/*/
//------------------------------------------------------------------
Static Function FS2DBH7H9()

FS2DBCalen("SH7")
FS2DBCalen("SH9")

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FS2DBH7H9
Função para migrar os dados das tabelas SH7 e SH9 do FileSystem para o Banco
@author Alexandre Gimenez
@since 26/06/2017
@version 1.0
/*/
//------------------------------------------------------------------
Static Function FS2DBCalen(cTabela)
Local cPath		:= ""
Local cArq		:= ""
Local cExt		:= GetDBExtension()
Local cAliasOld	:= GetNextAlias()
Local aStru		:= {}
Local nX		:= 0

//Identificar Local da tabela em arquivo.
DbSelectArea("SX2")
DbSetOrder(1)
If SX2->(dbSeek(cTabela))
	cPath := Alltrim(SX2->X2_PATH)
	cArq  := Alltrim(SX2->X2_ARQUIVO)
EndIf

If File(cPath+cArq+cExt) .And. ChkFile(cTabela)
	//Conecta a tabela em disco	
	DBUseArea( .T. , __LocalDriver , cPath+cArq , cAliasOld , , .T. )
	aStru := (cTabela)->(dbStruct())
	(cTabela)->(DbGoTop())
	If (cTabela)->(EOF())
		//Grava dados do Arquivo local no tabela nova no banco
		While !((cAliasOld)->(EOF()))
			RecLock(cTabela,.T.)
				For nX := 1 To Len(aStru)
					IF (aStru[nX,1]) == "H7_ALOC" 
						(cTabela)->H7_ALOC := Bin2Str((cAliasOld)->H7_ALOC)
					ElseIf (aStru[nX,1]) == "H9_ALOC"
						(cTabela)->H9_ALOC := Bin2Str((cAliasOld)->H9_ALOC)
					Else
						(cTabela)->&(aStru[nX,1]) := (cAliasOld)->&(aStru[nX,1])
					EndIf			
				Next nX	
			(cTabela)->(MsUnlock())
			(cAliasOld)->(DbSkip())
		End
	EndIf
EndIf

Return

/*/{Protheus.doc} AtuSCnaDhn
//Atualiza registros das Solicitações de Compras (SC1)
no Documentos da Biblioteca (DHN)

@author José Eulálio
@since 30/08/2017
@version 1.0
/*/
Static Function AtuSCnaDhn()
Local cQryDHN := GetNextAlias()

#IFDEF TOP
	BeginSQL Alias cQryDHN
	
		SELECT 
			CQ_FILIAL	,
			CQ_NUM		,
			CQ_ITEM		,
			C1_FILIAL	,	
			CQ_NUMSC	,
			C1_ITEM		,
			CQ_QUANT	,
			C1_QUANT	
		FROM 
			%Table:SCQ% SCQ
		JOIN 
			%Table:SC1% SC1
		ON
			CQ_NUMSC = C1_NUM AND
			CQ_FILIAL = C1_FILIAL
		LEFT JOIN 
			%Table:DHN% DHN
		ON 
			DHN_DOCDES = CQ_NUMSC AND
			DHN_FILDES = CQ_FILIAL
		WHERE 
			DHN_DOCDES IS NULL AND
			CQ_NUMSC <> %Exp:' '% AND
			SCQ.%NotDel% AND
			SC1.%NotDel% AND
			( DHN.%NotDel% OR DHN.D_E_L_E_T_ IS NULL )
	
	EndSQL
	
	While !(cQryDHN)->(Eof())
		Reclock("DHN",.T.)
			DHN->DHN_FILIAL	:= (cQryDHN)->CQ_FILIAL
			DHN->DHN_TIPO	:= '1'
			DHN->DHN_ROTINA	:= 'MATA106'
			DHN->DHN_FILORI	:= (cQryDHN)->CQ_FILIAL
			DHN->DHN_DOCORI	:= (cQryDHN)->CQ_NUM
			DHN->DHN_ITORI	:= (cQryDHN)->CQ_ITEM
			DHN->DHN_FILDES	:= (cQryDHN)->C1_FILIAL
			DHN->DHN_DOCDES	:= (cQryDHN)->CQ_NUMSC
			DHN->DHN_ITDES	:= (cQryDHN)->C1_ITEM
			DHN->DHN_QTDATE	:= (cQryDHN)->CQ_QUANT
			DHN->DHN_QTDTOT	:= (cQryDHN)->C1_QUANT
		DHN->(MsUnlock())
		(cQryDHN)->(DbSkip())
	EndDo
				
	(cQryDHN)->(dbCloseArea())
#ENDIF
			
Return

/*/{Protheus.doc} AtuAEnaDhn
//Atualiza registros das Autorizações de Entrega (SC7)
no Documentos da Biblioteca (DHN)

@author José Eulálio
@since 30/08/2017
@version 1.0
/*/
Static Function AtuAEnaDhn()
Local cQryDHN := GetNextAlias()

#IFDEF TOP
	BeginSQL Alias cQryDHN
	
		SELECT 
			CQ_FILIAL	,
			CQ_NUM		,
			CQ_ITEM		,
			C7_FILIAL	,	
			CQ_NUMAE	,
			C7_ITEM		,
			CQ_QUANT	,
			C7_QUANT	
		FROM 
			%Table:SCQ% SCQ
		JOIN 
			%Table:SC7% SC7
		ON
			CQ_NUMAE = C7_NUM AND
			CQ_FILIAL = C7_FILIAL
		LEFT JOIN 
			%Table:DHN% DHN
		ON 
			DHN_DOCDES = CQ_NUMAE AND
			DHN_FILDES = CQ_FILIAL 					
		WHERE 
			DHN_DOCDES IS NULL AND
			CQ_NUMAE <> %Exp:' '% AND
			SCQ.%NotDel% AND
			SC7.%NotDel% AND
			( DHN.%NotDel% OR DHN.D_E_L_E_T_ IS NULL )
	
	EndSQL
	
	While !(cQryDHN)->(Eof())
		Reclock("DHN",.T.)
			DHN->DHN_FILIAL	:= (cQryDHN)->CQ_FILIAL
			DHN->DHN_TIPO	:= '3'
			DHN->DHN_ROTINA	:= 'MATA106'
			DHN->DHN_FILORI	:= (cQryDHN)->CQ_FILIAL
			DHN->DHN_DOCORI	:= (cQryDHN)->CQ_NUM
			DHN->DHN_ITORI	:= (cQryDHN)->CQ_ITEM
			DHN->DHN_FILDES	:= (cQryDHN)->C7_FILIAL
			DHN->DHN_DOCDES	:= (cQryDHN)->CQ_NUMAE
			DHN->DHN_ITDES	:= (cQryDHN)->C7_ITEM
			DHN->DHN_QTDATE	:= (cQryDHN)->CQ_QUANT
			DHN->DHN_QTDTOT	:= (cQryDHN)->C7_QUANT
		DHN->(MsUnlock())
		(cQryDHN)->(DbSkip())
	EndDo
	
	(cQryDHN)->(dbCloseArea())
#ENDIF

Return

/*/{Protheus.doc} RupSetUsa
//Habilitando o campo como usado 

@param cHeaderUsado			Pegar valor de um campo onde já esteja "habilitado o usado"
@param cSetUsadoHeader		Campo que receberá o valor de "habilitado usado"
@param lInDb					Informar se dicionário está no banco de dados (.T.) ou se não está (.F.) 

@author Gustavo Mantovani Cândido
@since 11/04/2018
@version 1.0
/*/
Function RupSetUsa(cHeaderUsado, cSetUsadoHeader, lInDB)
Local cUsado		:= "" 
If !lInDB	
	If SX3->(DbSeek(cHeaderUsado))
		cUsado := SX3->X3_USADO
	
		If SX3->(DbSeek(cSetUsadoHeader))
			If RecLock("SX3",.F.)
				SX3->X3_USADO := cUsado
				SX3->(MsUnlock())
			Endif
		Endif
	Endif
Else
	If SX3->(DbSeek(cHeaderUsado)) 
		cUsado := SX3->X3_USADO
		
		If SX3->(DbSeek(cSetUsadoHeader))
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_USADO = '" + cUsado + "'"
			cUpd += " WHERE X3_CAMPO = '"+cSetUsadoHeader+"'"
			cUpd += " AND D_E_L_E_T_ = ''"
		
			TCSqlExec(cUpd)
		Endif
	Endif
Endif
Return

/*/{Protheus.doc} COM_X3
//Atualiza dicionario

@author Rodrigo Pontes
@since 30/08/2017
@version 1.0
/*/

Function COM_X3()
	
Local aArea		:= GetArea()
Local cUsado		:= ""
Local cUpd			:= ""
Local lDicInDB 	:= MPDicInDB()
Local cValid		:= ""
//Verifica de dicionario esta no banco de dados ou system
// .T. = Banco de dados
// .F. = System


DbSelectArea("SX3")
SX3->(DbSetOrder(2))
	
If !lDicInDB
	RupSetUsa("AK_COD", "AK_TIPO", .F.)	
	RupSetUsa("D1_COD", "D1_VALFRE", .F.)
	
	If SX3->(DbSeek("D1_VALFRE"))
		If !("A140DespGat()" $ AllTrim(SX3->X3_VALID))	
			If RecLock("SX3",.F.)
				SX3->X3_VALID := AllTrim(SX3->X3_VALID) + " .And. A140DespGat()"
				SX3->(MsUnlock())
			Endif
		Endif
	Endif
	
	If SX3->(DbSeek("D1_VUNIT"))
		If SX3->X3_VALID == 'A103TOLER().And.NaoVazio().AND.Positivo().And.MaFisRef("IT_PRCUNI","MT100",M->D1_VUNIT)'
			If RecLock("SX3",.F.)
				SX3->X3_VALID := 'A103TOLER().And.MaFisRef("IT_PRCUNI","MT100",M->D1_VUNIT)'
				SX3->(MsUnlock())
			Endif
		Endif
	Endif
	
	If SX3->(DbSeek("D1_QUANT"))
		If SX3->X3_VALID == 'A103TOLER().And.Positivo().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)'
			If RecLock("SX3",.F.)
				SX3->X3_VALID := 'A103TOLER().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)'
				SX3->(MsUnlock())
			Endif
		Endif
	Endif
	
	If SX3->(DbSeek("CKO_FILPRO"))
		If SX3->X3_GRPSXG <> "033"
			If RecLock("SX3",.F.)
				SX3->X3_GRPSXG := "033"
				SX3->(MsUnlock())
			Endif
		Endif
	Endif
	
	If SX3->(DbSeek("A2_REPRCGC"))
		If SX3->X3_VALID <> "vazio() .or. cgc(M->A2_REPRCGC)"
			If RecLock("SX3",.F.)
				SX3->X3_VALID := "vazio() .or. cgc(M->A2_REPRCGC)"
				SX3->(MsUnlock())
			Endif
		Endif
	Endif			
Else
	RupSetUsa("AK_COD", "AK_TIPO", .T.)
	RupSetUsa("D1_COD", "D1_VALFRE", .T.)	
	
	If SX3->(DbSeek("D1_VALFRE"))
		If !("A140DespGat()" $ AllTrim(SX3->X3_VALID))
			cValid := AllTrim(SX3->X3_VALID) + ".And. A140DespGat()"
			
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_VALID = '" + cValid + "'"
			cUpd += " WHERE X3_CAMPO = 'D1_VALFRE'"
			cUpd += " AND D_E_L_E_T_ = ''"
			
			TCSqlExec(cUpd)
		EndIf
	EndIf 
	
	If SX3->(DbSeek("D1_VUNIT"))
		If SX3->X3_VALID == 'A103TOLER().And.NaoVazio().AND.Positivo().And.MaFisRef("IT_PRCUNI","MT100",M->D1_VUNIT)'
			cValid := 'A103TOLER().And.MaFisRef("IT_PRCUNI","MT100",M->D1_VUNIT)'
			
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_VALID = '" + cValid + "'"
			cUpd += " WHERE X3_CAMPO = 'D1_VUNIT'"
			cUpd += " AND D_E_L_E_T_ = ''"
		
			TCSqlExec(cUpd)
		Endif
	Endif
	
	If SX3->(DbSeek("D1_QUANT"))
		If SX3->X3_VALID == 'A103TOLER().And.Positivo().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)'
			cValid := 'A103TOLER().And.A100SegUm().And.MaFisRef("IT_QUANT","MT100",M->D1_QUANT)'
			
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_VALID = '" + cValid + "'"
			cUpd += " WHERE X3_CAMPO = 'D1_QUANT'"
			cUpd += " AND D_E_L_E_T_ = ''"
		
			TCSqlExec(cUpd)
		Endif
	Endif
	
	If SX3->(DbSeek("CKO_FILPRO"))
		If SX3->X3_GRPSXG <> "033"
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_GRPSXG = '033'"
			cUpd += " WHERE X3_CAMPO = 'CKO_FILPRO'"
			cUpd += " AND D_E_L_E_T_ = ''"
		
			TCSqlExec(cUpd)
		Endif
	Endif
	
	If SX3->(DbSeek("A2_REPRCGC"))
		If SX3->X3_VALID <> "vazio() .or. cgc(M->A2_REPRCGC)"
			cUpd := " UPDATE " + MPSysSqlName("SX3")
			cUpd += " SET X3_VALID = 'vazio() .or. cgc(M->A2_REPRCGC)'"
			cUpd += " WHERE X3_CAMPO = 'A2_REPRCGC'"
			cUpd += " AND D_E_L_E_T_ = ''"
		Endif
	Endif			
	
Endif

RestArea(aArea)
Return

//--------------------------------------------------------------------------
/*/{Protheus.doc} AtuEstSx3
Atualiza SX3

@author José Eulálio
@since 27/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------------
Function AtuEstSx3(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aAreaSX3 	:= SX3->(GetArea())
Local cUsadoOpc	:= ""
Local cReservOpc:= ""

//Atualiza X3_RELACAO do campo C5_MODANP
If cVersion == "12" .And. Val(cRelFinish) > 14
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("C5_MODANP")) .And. !(Empty(SX3->X3_RELACAO))
		If RecLock("SX3",.F.)
			SX3->X3_RELACAO := ""
			SX3->(MsUnlock())
		Endif
	EndIf
EndIf

If SX3->( dbSeek("CP_QUANT") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If cVersion == "12" .And. Val(cRelStart) <= 17 .And. Val(cRelFinish) == 17
	SX3->(DbSetOrder(2))
	If SX3->(DbSeek("CP_NRBPIMS")) .And. SX3->X3_USADO # cUsadoOpc
		If RecLock("SX3",.F.)
			SX3->X3_USADO 	:= cUsadoOpc
			SX3->X3_RESERV	:= cReservOpc
			SX3->(MsUnlock())
		Endif
	EndIf
EndIf

RestArea(aAreaSX3)

Return


//--------------------------------------------------------------------------
/*/{Protheus.doc} AtuEstSx9
Atualiza SX3

@author Totvs
@since 27/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------------
Function AtuEstSx9(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aAreaSX9	:= SX9->(GetArea())

//Exclui relacionamentos
If cVersion == "12" .And. Val(cRelFinish) > 14 .And. Val(cRelFinish) < 18
	SX9->(DbSetOrder(1)) // X9_DOM
	If SX9->(DbSeek("SB1")) //-- Apagar B1_PRDORI
		While SX9->(!Eof()) 
			If (cPaisLoc # "BRA" .And. AllTrim(SX9->(X9_CDOM+X9_DOM+X9_EXPCDOM)) == "SB1SB1B1_PRDORI") .Or. ;
			   (cPaisLoc # "BRA" .And. AllTrim(SX9->(X9_CDOM+X9_DOM+X9_EXPCDOM)) == "SS5SB1S5_COD" 	) .Or.  ; 
				(AllTrim(SX9->(X9_CDOM+X9_DOM+X9_EXPCDOM)) == "SS5SB1S5_CODITE")
				Reclock("SX9",.F.)
				SX9->( DbDelete() )
				SX9->(MsUnlock())
			EndIf
			SX9->(DbSkip())
		EndDo
	EndIf
	If cPaisLoc # "BRA" 
		SX9->(DbSetOrder(2)) // X9_CDOM+X9_DOM
		If SX9->(DbSeek("SD3SA2")) //-- Apagar D3_CODFOR
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
		EndIf
	EndIf
EndIf
RestArea(aAreaSX9)
Return

//--------------------------------------------------------------------------
/*/{Protheus.doc} AtuComSx9
Atualiza SX3

@author Totvs
@since 28/12/2017
@version 1.0
/*/
//--------------------------------------------------------------------------
Function AtuComSx9(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aAreaSX9	:= SX9->(GetArea())
Local lDelSAL	:= .F.

//Exclui relacionamentos
SX9->(DbSetOrder(1)) // X9_DOM
If SX9->(DbSeek("SA2")) //-- Apagar relacionamento SA2 x DUD
	While SX9->(!Eof()) .and. AllTrim(SX9->X9_DOM) == "SA2"
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "SA2DUD")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
		EndIf
		SX9->(DbSkip())
	EndDo
EndIf
If SX9->(DbSeek("DUD")) //-- Apagar relacionamento DUD x SA2
	While SX9->(!Eof()) .and. AllTrim(SX9->X9_DOM) == "DUD"
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "DUDSA2")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
		EndIf
		SX9->(DbSkip())
	EndDo
EndIf
If SX9->(DbSeek("DBL")) //-- Apagar relacionamento DBL x SCR
	While SX9->(!Eof()) .and. AllTrim(SX9->X9_DOM) == "DBL"
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "DBLSCR")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
		EndIf
		SX9->(DbSkip())
	EndDo
EndIf

If SX9->(DbSeek("SAL"))//-- Apagar relacionamentos indevidos SAL 
	While SX9->(!Eof()) .and. AllTrim(SX9->X9_DOM) == "SAL"
		lDelSAL := .F.
		
		//-- Apagar relacionamento SAL x SCR
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "SALSCR")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
			SX9->(DbSeek("SAL"))
			lDelSAL := .T.
		EndIf
		
		//-- Apagar relacionamento SAL x SC7
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "SALSC7")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
			SX9->(DbSeek("SAL"))
			lDelSAL := .T.
		EndIf
		
		//-- Apagar relacionamento SAL x SCY
		If (AllTrim(SX9->(X9_DOM+X9_CDOM)) == "SALSCY")
			Reclock("SX9",.F.)
			SX9->( DbDelete() )
			SX9->(MsUnlock())
			SX9->(DbSeek("SAL"))
			lDelSAL := .T.
		EndIf
		
		If !lDelSAL
			SX9->(DbSkip())
		EndIF
	EndDo
EndIf

RestArea(aAreaSX9)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuEstSX1
Atualiza perguntas

@author José Eulálio
@since 12/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function AtuEstSX1(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aRegs	:= {}
Local cPerg	:= PadR("CPR001",Len(SX1->X1_GRUPO))
Local nX		:= 0
Local nY		:= 0
   
AADD(aRegs,{cPerg,"01","Mes............... ?","","","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""		,"",""})
AADD(aRegs,{cPerg,"02","Ano............... ?","","","mv_ch2","C",04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""		,"",""})
AADD(aRegs,{cPerg,"03","Path Gravacao..... ?","","","mv_ch3","C",30,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""		,"",""})
AADD(aRegs,{cPerg,"04","Reprocessa Arquivo ?","","","mv_ch4","N",01,0,0,"C","","mv_par04","Sim","","","","","Nao","","","","","","","","","","","","","","","","",""		,"","","",""})
AADD(aRegs,{cPerg,"05","Produto De ....... ?","","","mv_ch5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1"	,"",""})
AADD(aRegs,{cPerg,"06","Produto Ate ...... ?","","","mv_ch6","C",15,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1"	,"",""})
AADD(aRegs,{cPerg,"07","Poder Terceiros... ?","","","mv_ch7","N",01,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","",""	,"","",""})
AADD(aRegs,{cPerg,"08","Filial De ........ ?","","","mv_ch8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AADD(aRegs,{cPerg,"09","Filial Ate ....... ?","","","mv_ch9","C",02,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AADD(aRegs,{cPerg,"10","Armazem De........ ?","","","mv_cha","C",02,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})
AADD(aRegs,{cPerg,"11","Armazem Ate....... ?","","","mv_chb","C",02,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""	,""})

For nX := 1 to Len(aRegs)
	If ! SX1->(DbSeek(cPerg+aRegs[nX,2]))
		RecLock("SX1",.T.)
		For nY := 1 to FCount()
			If nY <= Len(aRegs[nX])
				FieldPut(nY,aRegs[nX,nY])
			EndIf
		Next nY
		MsUnlock()
	EndIf
Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AjusX3D1
Removido do fonte MATA103 - Ajusta ordem dos campos da SD1 na SX3

@since 26/12/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function AjusX3D1()

Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())   
Local aSD1     := {}
Local aAux     := {}
Local nInd     := 1
Local cSeq     := '01'

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SD1")
While !EOF() .And. SX3->X3_ARQUIVO = 'SD1'
	AADD(aSD1,SX3->X3_CAMPO)
	dbSkip()
EndDo

//SE O CAMPO FILIAL NÃO É O PRIMEIRO
If aScan(aSD1,"D1_FILIAL") > 1
	//PERCORRE O ARRAY ATÉ O CAMPO FILIAL
	While aSD1[1] <> "D1_FILIAL"
		//INCLUI NO ARRAY AUXILIAR
		AADD(aAux,aSD1[1])
		
		//EXCLUI DO ARRAY
		aDel(aSD1,1)
		aSize(aSD1,Len(aSD1)-1)
		
		//INCLUI NO FINAL
		AADD(aSD1,aAux[nInd])
		
		nInd++
	EndDo
	
	//PERCORRE TODO O ARRAY PARA REORDENAR A SX3
	For nInd := 1 TO LEN(aSD1)
		dbSelectArea("SX3")
		dbSetOrder(2)
		dbSeek(aSD1[nInd])
		
		RecLock("SX3",.F.)
		SX3->X3_ORDEM := cSeq
		MsUnlock()
				
		cSeq := SOMA1(cSeq) 
		
		If SubStr(cSeq,2,1) = 'A'
			cSeq := SOMA1(SubStr(cSeq,1,1)) + '0'
		EndIf
	End
	
	X31UpdTable("SD1")
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuComSxb
Consulta Padrão SA2 - Ajusta linha XB_TIPO = 3

@since 10/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------

Function AtuComSxb()

Local lDicInDB := MPDicInDB()

DbSelectArea("SXB")
DbSetOrder(1)

If SXB->(dbSeek("SA2   3"))	
	If !lDicInDB
		Reclock("SXB",.F.)
			SXB->XB_CONTEM := '01#A020SXB()#A020Visual("SA2")'
		MsUnlock()
	Else
		cUpd := " UPDATE " + MPSysSqlName("SXB")
		cUpd += " SET XB_CONTEM		= '01#A020SXB()#A020Visual(" + '"SA2")' + "'"    
		cUpd += " WHERE XB_ALIAS = 'SA2   ' " 
		cUpd += " AND XB_TIPO = '3' "
		cUpd += " AND D_E_L_E_T_ 	= '' "
		TCSqlExec(cUpd)
	Endif
EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUMTR110
Atualiza perguntas MTR110

@author Leandro Nishihata	
@since 16/05/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function ATUMTR110()
Local aRegs	:= {}
Local cPerg	:= PadR("MTR110",Len(SX1->X1_GRUPO))
Local nX		:= 0
Local nY		:= 0
Local lDicInDB := MPDicInDB()
   
AADD(aRegs,{cPerg,"12","Qual Moeda ?                  ","¿Que Moneda ?                 ","Currency ?                    ","MV_CH1","N",01,0,0,"G","","MV_PAR12 ","","","","","","","","","","","","","","","","","","","","","","","","","SM2","",""})

If !lDicInDB
	For nX := 1 to Len(aRegs)
		If  SX1->(DbSeek(cPerg+aRegs[nX,2]))
			RecLock("SX1",.F.)
			For nY := 1 to FCount()
				If nY <= Len(aRegs[nX])
					FieldPut(nY,aRegs[nX,nY])
				EndIf
			Next nY
			MsUnlock()
		EndIf
	Next nX
else
		cUpd := " UPDATE " + MPSysSqlName("SX1")
		cUpd += " SET X1_VARIAVL = 'MV_CH1', "    
		cUpd += " 	  X1_PRESEL	 = '0',"
		cUpd += " 	  X1_GSC	 = 'G',"
		cUpd += " 	  X1_VAR01   = 'MV_PAR12',"
		cUpd += " 	  X1_DEF01   = ' ',"
		cUpd += " 	  X1_DEFSPA1 = ' ',"
		cUpd += " 	  X1_DEFENG1 = ' ',"		
		cUpd += " 	  X1_CNT01   = ' ',"
		cUpd += " 	  X1_DEF02   = ' ',"
		cUpd += " 	  X1_DEFSPA2 = ' ',"
		cUpd += " 	  X1_DEFENG2 = ' ',"
		cUpd += " 	  X1_CNT02   = ' ',"
		cUpd += " 	  X1_DEF03   = ' ',"
		cUpd += " 	  X1_DEFSPA3 = ' ',"
		cUpd += " 	  X1_DEFENG3 = ' ',"		
		cUpd += " 	  X1_CNT03   = ' ',"
		cUpd += " 	  X1_DEF04   = ' ',"
		cUpd += " 	  X1_DEFSPA4 = ' ',"
		cUpd += " 	  X1_DEFENG4 = ' ',"		
		cUpd += " 	  X1_CNT04   = ' ',"
		cUpd += " 	  X1_DEF05   = ' ',"
		cUpd += " 	  X1_DEFSPA5 = ' ',"
		cUpd += " 	  X1_DEFENG5 = ' ',"		
		cUpd += " 	  X1_CNT05   = ' ',"
		cUpd += " 	  X1_F3   	 = 'SM2',"
		cUpd += " 	  X1_PYME    = ' '"
		cUpd += " WHERE X1_GRUPO = 'MTR110' " 
		cUpd += " AND X1_ORDEM = '12' "
		cUpd += " AND D_E_L_E_T_ 	= '' "
		TCSqlExec(cUpd)
endif
DbSelectArea("SXB")
DbSetOrder(1)

If SXB->(dbSeek("SM2   6"))	
	If !lDicInDB
		Reclock("SXB",.F.)
			SXB->XB_CONTEM := 'Left(SX6->X6_VAR,8)=="MV_MOEDA" .And. !(Substr(SX6->X6_VAR,9,1) $ "PC") .And. !Empty(SX6->X6_CONTSPA+SX6->X6_CONTEUD+SX6->X6_CONTENG)'
		MsUnlock()
	Else
		cUpd := " UPDATE " + MPSysSqlName("SXB")
		cUpd += " SET XB_CONTEM	= 'Left(SX6->X6_VAR,8)== " + '"MV_MOEDA"'+" .And. !(Substr(SX6->X6_VAR,9,1) $ " + '"PC"'+") .And. !Empty(SX6->X6_CONTSPA+SX6->X6_CONTEUD+SX6->X6_CONTENG)'"    
		cUpd += " WHERE XB_ALIAS = 'SM2   ' " 
		cUpd += " AND XB_TIPO = '6' "
		cUpd += " AND D_E_L_E_T_ 	= '' "
		TCSqlExec(cUpd)
	Endif
EndIf

Return