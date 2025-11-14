#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'TURM034.CH'

Static cMsgRet	:= ""
/*/{Protheus.doc} TURM034
Aplicação automatica de acordos no RV

@author Jacomo Lisa
@since 07/10/2016
@version 1.0
/*/
Function TURM034()
Local aSaveArea	:= GetArea()
Local oModel		:= NIL
Local oModelG3Q	:= NIL

If Pergunte("TURM034")
	Processa({||TMAPLIACOR()}, STR0001, STR0002)//"Aguarde"##"Aplicando acordos..."
Endif

RestArea(aSaveArea)

Return .T.

/*/{Protheus.doc} TURM034
Aplicação automatica de acordos no RV

@author Jacomo Lisa
@since 07/10/2016
@version 1.0
/*/

Static Function TMAPLIACOR()
Local cAliasQry 	:= GetNextAlias()
Local cSelFil		:= "% = '"+xFilial('G3Q')+"'%"
Local cInner		:= ""
Local cWhere		:= ""
Local cSegNeg		:= ""
Local oModel		:= "" 
Local cRv			:= ""
Local cFil			:= ""
Local cFilBkp		:= cFilAnt
Local lRet			:= .T.
Local aItens		:= {}
Local nTotReg		:= 0
Local lInDark 		:= HelpInDark( .F. )
Local cConcilInu	:= SPACE(TAMSX3('G3Q_CONINU')[1])
Local lLock		:= 0
/********************************************************\
|*	MV_PAR01	Seleciona Filial?								*|
|*	MV_PAR02	Data de Emissão Dê:							*|
|*	MV_PAR03	Data de Emissão Até:							*|
|*	MV_PAR04	Registro de Venda De:						*|
|*	MV_PAR05	Registro de Venda até:						*|
|*	MV_PAR06	Por Grupo Societário?						*|
|*	MV_PAR07	Grupo Societário:								*|
|*	MV_PAR08	Cliente De:									*|
|*	MV_PAR09	Loja do Cliente de:							*|
|*	MV_PAR10	Cliente até:									*|
|*	MV_PAR11	Loja do Cliente até							*|
|*	MV_PAR12	Fornecedor de Produto de						*|
|*	MV_PAR13	Loja do Fornec de Produto de				*|
|*	MV_PAR14	Fornecedor de Produto até					*|
|*	MV_PAR15	Loja Fornec de Produto até					*|
|*	MV_PAR16	Fornecedor de Reporte de						*|
|*	MV_PAR17	Loja do Fornec de Reporte de				*|
|*	MV_PAR18	Fornecedor de Reporte até					*|
|*	MV_PAR19	Loja Fornec de Reporte até					*|
|*	MV_PAR20	Corporativo									*|
|*	MV_PAR21	Evento											*|
|*	MV_PAR22	Lazer											*|
\********************************************************/
	
Pergunte("TURM034",.F.)
If MV_PAR01 == 1
	TurSelFil(, , 'G3Q')
	cSelFil	:= "%"+TurRngFil(TurArrMultFil(),"G4C")+"%"
Endif
If MV_PAR06 == 1
	cInner += " INNER JOIN " +RetSqlName("AGU") +" AGU  ON "
	cInner += " AGU.AGU_CODIGO = '"+MV_PAR07+"' AND "
	cInner += " AGU.AGU_CODCLI = G3Q.G3Q_CLIENT AND "
	cInner += " AGU.AGU_LOJCLI = G3Q.G3Q_LOJA AND "
	cInner += " AGU.D_E_L_E_T_ = ' '" 
			
Else
	cWhere := " AND "
	cWhere += " G3Q.G3Q_CLIENT BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR10+"' AND "
	cWhere += " G3Q.G3Q_LOJA BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR11+"' "
Endif	
If MV_PAR20 == 1 //Corporativo
	cSegNeg += "1|"
EndIf

If MV_PAR21 == 1//Eventos
	cSegNeg += "2|"
EndIf

If MV_PAR22 == 1//Lazer
	cSegNeg += "3|"
EndIf

If Len(cSegNeg) > 0
	cSegNeg := Left(cSegNeg, Len(cSegNeg) - 1 ) 
	If Len(cSegNeg) > 1
		cSegNeg := "IN "+FormatIn(cSegNeg,"|")	
	Else
		cSegNeg := "= '"+ cSegNeg +"'"
	Endif
Else
	FwAlertHelp(STR0003,,"TURM034_SEGNEG")//"Deve ser selecionado pelo menos um Segmento de Negócio"
	Return .F.
EndIf
cInner		:= "%"+cInner+"%"
cWhere		:= "%"+cWhere+"%" 
cSegNeg	:= "%"+cSegNeg+"%"
BeginSql Alias cAliasQry
	
	SELECT G3Q_FILIAL,G3Q_NUMID,G3Q_IDITEM,G3Q_NUMSEQ,G3P.R_E_C_N_O_ G3PRECNO,G3P_SEGNEG 
	FROM %Table:G3Q% G3Q
		INNER JOIN %Table:G3P% G3P ON         
			G3P.G3P_FILIAL = G3Q.G3Q_FILIAL AND        
			G3P.G3P_NUMID = G3Q.G3Q_NUMID AND
			G3P.G3P_SEGNEG  %Exp:cSegNeg% AND
			G3P.%notdel%
		INNER JOIN %Table:G3R% G3R ON
			G3R.G3R_FILIAL	= G3Q.G3Q_FILIAL	AND
			G3R.G3R_NUMID		= G3Q.G3Q_NUMID	AND
			G3R.G3R_IDITEM	= G3Q.G3Q_IDITEM	AND
			G3R.G3R_NUMSEQ	= G3Q.G3Q_NUMSEQ	AND
			G3R.G3R_CONINU	= G3Q.G3Q_CONINU	AND
			G3R.G3R_CONORI	= G3Q.G3Q_CONORI	AND
			G3R.G3R_FORNEC	BETWEEN %Exp:MV_PAR12% AND %Exp:MV_PAR14% AND
			G3R.G3R_LOJA		BETWEEN %Exp:MV_PAR13% AND %Exp:MV_PAR15% AND
			G3R.G3R_FORREP	BETWEEN %Exp:MV_PAR16% AND %Exp:MV_PAR18% AND
			G3R.G3R_LOJREP	BETWEEN %Exp:MV_PAR17% AND %Exp:MV_PAR19% AND
			G3R.G3R_CONINU = %Exp:cConcilInu% AND
			G3R.%notdel%
		//Inner Join
		%Exp:cInner%
	WHERE
		G3Q.G3Q_FILIAL %Exp:cSelFil% AND
		G3Q.G3Q_NUMID BETWEEN %Exp:MV_PAR04% AND %Exp:MV_PAR05% AND
		G3Q.G3Q_EMISS BETWEEN %Exp:MV_PAR02% AND %Exp:MV_PAR03% AND
		G3Q.G3Q_PODALT <> '2' AND
		G3Q.G3Q_CONINU = %Exp:cConcilInu% AND
		G3Q.%notdel%
		%Exp:cWhere%
	Order By G3Q_NUMID,G3Q_IDITEM,G3Q_NUMSEQ
EndSql

If (cAliasQry)->(EOF()) .and. (cAliasQry)->(BOF())
	FwAlertError(STR0004,STR0005)//"Não há registros a serem processados" ##"Falha"
	(cAliasQry)->(dbCloseArea())
	Return nil
Endif

Count to nTotReg
ProcRegua( nTotReg)
(cAliasQry)->(dbGoTop())

cMsgRet	:= ""
If Empty(cRv)
	G3P->(DbGoTo((cAliasQry)->G3PRECNO))
	cFil	:= (cAliasQry)->G3Q_FILIAL
	cRv		:= (cAliasQry)->G3Q_NUMID
	
	cFilAnt := TurRetFil('G3P',cFil)

	If lLock := SoftLock('G3P') .And. !Empty(cFilAnt)
		T034SetStc({ {"lHierarquia",.F.} , {"nSegmento",Val( (cAliasQry)->G3P_SEGNEG )} })
		oModel	:= FwLoadModel("TURA034")
		oModel:SetOperation(MODEL_OPERATION_UPDATE)
		oModel:Activate()
		oModelG3Q := oModel:GetModel('G3Q_ITENS')
	Else
		cFilAnt := cFilBkp	
	Endif
Endif
nInc := 0
While (cAliasQry)->(!Eof())
	nInc++
	aAdd(aItens,{(cAliasQry)->G3Q_IDITEM,(cAliasQry)->G3Q_NUMSEQ})
	If lLock
		If oModelG3Q:SeekLine({{"G3Q_IDITEM",(cAliasQry)->G3Q_IDITEM},{"G3Q_NUMSEQ",(cAliasQry)->G3Q_NUMSEQ}})
			oModelG3Q:SetValue("G3Q_ACORDO","1")
		Endif
		oModel:lModify := .T.
		IncProc(cValToChar(nInc)+"/"+ cValToChar(nTotReg)+"| "+ STR0006 + RTrim((cAliasQry)->G3Q_NUMID) + STR0007+ ;
					RTrim((cAliasQry)->G3Q_IDITEM) + STR0008+  RTrim((cAliasQry)->G3Q_NUMSEQ))//"Processando R.V "##" Item "##" Seq "  
	Endif
	(cAliasQry)->(DbSkip())
	If (cAliasQry)->(Eof()) .OR. cFil+cRv <> (cAliasQry)->G3Q_FILIAL+(cAliasQry)->G3Q_NUMID
		If lLock
			HelpInDark( .T. )
			cBlind  := __cInternet
			__cInternet := "AUTOMATICO"
			TURA34Next(.F.)
		Endif
		If !lLock .OR.( lLock .AND. oModel:HasErrorMessage() .or. !oModel:VldData() .or. !oModel:CommitData())  
			lRet := .F.
			TM034Erro(oModel,cFil,cRv,aItens,lLock)
		Else
			TmSetMsg(cFil,cRv,aItens)
		Endif
	
		aItens	:= {}
		
		If lLock
			MsUnlock()
			oModel:DeActivate()
			oModel:Destroy()
			__cInternet := cBlind
		Endif
		If (cAliasQry)->(!Eof())
			G3P->(DbGoTo((cAliasQry)->G3PRECNO))
			cFil	:= (cAliasQry)->G3Q_FILIAL
			cRv		:= (cAliasQry)->G3Q_NUMID 
			
			cFilAnt := TurRetFil('G3P',cFil)
			
			If lLock := SoftLock('G3P') .And. !Empty(cFilAnt)
				T034SetStc({ {"lHierarquia",.F.} , {"nSegmento",Val( (cAliasQry)->G3P_SEGNEG )}, {"lBlind", .T.} })
				oModel	:= FwLoadModel("TURA034")
				oModel:SetOperation(MODEL_OPERATION_UPDATE)
				oModel:Activate()
				oModelG3Q := oModel:GetModel('G3Q_ITENS')	
			Else
				cFilAnt := cFilBkp
			Endif
		Endif
	Endif
EndDo

HelpInDark( .F. )

(cAliasQry)->(dbCloseArea())

If lRet
	FwAlertSuccess(STR0009,STR0010)//"Aplicação de Acordo realizada com sucesso"##"Sucesso"
Else
	FwAlertWarning(STR0011,STR0012)//"Houve erro na aplicação de acordo"##"Atenção"
Endif

AutoGRLog("")
MostraErro("x")
AutoGRLog(cMsgRet)
MostraErro()
HelpInDark( lInDark )//Restaura o estado anterior

cFilAnt := cFilBkp

Return .T.

/*/{Protheus.doc} TURM034
Aplicação automatica mostra erro
@author Jacomo Lisa
@since 07/10/2016
@version 1.0
/*/

Static Function TM034Erro(oModel,cFil,cRV,aItens,lLock)
Local cErro	:= ""
Local aErro	:= {} 
Local aArea	:= GetArea()
Local n1		:= 0
Default lLock	:= .T.

If !Empty(cFil)
	cFil := STR0020+ Rtrim(cFil)+ " "
EndIf 

cErro := cFil + STR0013 + Rtrim(cRV)+ STR0014 + chr(13)+ chr(10)//"Registro: "##" --> Falha ao aplicar acordo" 
cErro += STR0015//"Foi retornado o seguinte erro: "
If !lLock
	cErro += STR0019 + chr(13)+ chr(10)//"Registro bloqueado com outro usuário"
Else	
	aErro	:= oModel:GetErrorMessage()
	If !Empty(_NoTags(Alltrim(aErro[4])))
		SX3->(DBSETORDER(2))
		If SX3->(DBSEEK(Padr(aErro[4],10)))
			cErro += AllTrim(X3TITULO()) +'('+_NoTags(Alltrim(aErro[4]))+')' +chr(13)+chr(10)
		Endif
	Endif

	cErro += _NoTags(Alltrim(aErro[5])+'-'+AllTrim(aErro[6])) +chr(13)+chr(10)

	If !Empty(_NoTags(Alltrim(aErro[8])))
		cErro += STR0016+_NoTags(Alltrim(aErro[8]))+ chr(13)+chr(10) //' Referencia:'
	Endif
	If !Empty(Alltrim(strtran(oModel:GetErrorMessage()[7], chr(13)+chr(10), '')))
		cErro += STR0017+_NoTags(AllTrim(aErro[7]))+chr(13)+chr(10)//'Solução - '
	Endif
Endif

For n1 := 1 to Len(aItens) 
	cErro += "  "+STR0007+ Rtrim(aItens[n1][1])+ STR0008 + Rtrim(aItens[n1][2])+ chr(13)+ chr(10)//" Item: "##" Sequencia: " 
Next

aSize(aErro,0)
aErro:=nil
RestArea(aArea)
cMsgRet += cErro

Return 

/*/{Protheus.doc} TURM034
Aplicação automatica de acordos mostra msg de sucesso

@author Jacomo Lisa
@since 07/10/2016
@version 1.0
/*/
Static Function TmSetMsg(cFil,cRV,aItens)
Local cMsg			:= ""
Local n1			:= 0
Default cRv		:= G3P->G3P_NUMID
Default aItens	:= {}
Default cMsgRet	:= ""

If !Empty(cFil)
	cFil := STR0020+ Rtrim(cFil)+ " "
EndIf 

cMsg += cFil+STR0013+ Rtrim(cRv)+ STR0018+ chr(13)+ chr(10)//"Registro: "##" --> Aplicado com sucesso"

For n1 := 1 to Len(aItens) 
	cMsg += "  "+STR0007+ Rtrim(aItens[n1][1])+ STR0008 + Rtrim(aItens[n1][2])+ chr(13)+ chr(10)//" Item: "##" Sequencia: " 
Next

cMsgRet += cMsg

Return nil


