#Include 'Protheus.ch'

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
	
	//Ajuste no campo CR_GRUPO para gravar o grupo de aprovação
	//assim não ocorrendo erro ao tentar liberar o documento
	MATLIBDOC()
EndIf
Return NIL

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

If cRelFinish >= "017"
	FS2DBH7H9()
EndIf

If !( cRelStart == cRelFinish )
	If cMode == "2"
		If cVersion < "12" //-- Migração da 11 para 12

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
		Endif
		// Verifica se os Workflows de Estoque/Custos estão Ok
		For nI := 1 To Len(aProcessos)
			If !WfMatOk(aProcessos[nI])
				// Caso não estejam Ok, realizar o ajuste
				WfMatDel(aProcessos[nI]) // Deleta workflow antigo
				WfMatInc(aProcessos[nI]) // Recria o workflow corretamente
			Endif
		Next nI
	Endif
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


