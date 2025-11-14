#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#Include 'FWMVCDef.ch'
#Include 'FINA677.ch'

Static cAliasMrk	:= ""

//-------------------------------------------------------------------
/*/{Protheus.doc} F677APROVA
Aprovação do gestor

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function F677APROVA()

Local aAlias			:= {}								//Array para o retorno da função TK600QueryDAC
Local aColumns		:= {}								//Colunas do Browse			
Local oDlgMrk 		:= Nil
Local aRotOld			:= aClone(aRotina)
Local aArea			:= GetArea()

PRIVATE aRotina	 	:= Menudef()

If F677FilAprov()

	//----------------------------------------------------------
	//Retorna as colunas para o preenchimento da FWMarkBrowse
	//----------------------------------------------------------
	aAlias 		:= F677QryAprSol()
	
	cAliasMrk	:= aAlias[1]
	aColumns 	:= aAlias[2]

	If !(cAliasMrk)->(Eof())
		//------------------------------------------
		//Criação da MarkBrowse no Layer LISTA_DAC
		//------------------------------------------
		oMrkBrowse:= FWMarkBrowse():New()
		oMrkBrowse:SetFieldMark("FLN_OK")
		oMrkBrowse:SetOwner(oDlgMrk)
		oMrkBrowse:SetDataQuery(.F.)
		oMrkBrowse:SetDataTable(.T.)
		oMrkBrowse:SetAlias(cAliasMrk)
		oMrkBrowse:bMark    := {|| Fa677Mark(cAliasMrk )}
		oMrkBrowse:bAllMark := { || F677Inverte(cAliasMrk,.T. ) }
		oMrkBrowse:SetDescription("")
		oMrkBrowse:SetColumns(aColumns)
		oMrkBrowse:Activate()

	Else
		Help(" ",1,"RECNO")
	EndIf

Endif	

If !Empty (cAliasMrk)
	dbSelectArea(cAliasMrk)
	dbCloseArea()
	Ferase(cAliasMrk+GetDBExtension())
	Ferase(cAliasMrk+OrdBagExt())
	cAliasMrk := ""
	dbSelectArea("FLF")
	dbSetOrder(1)
Endif

RestArea(aArea)

aRotina := aClone(aRotOld)


Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} F677QryAprSol
Selecao do dados

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function F677QryAprSol()

Local aArea			:= GetArea()			
Local aAreaSX3		:= SX3->(GetArea())	
Local cAliasTrb		:= GetNextAlias()		
Local aStructFLF		:= FLF->(DBSTRUCT())	//Estrutura da Tabela FLN - Aprovaçoes
Local aStructFLN		:= FLN->(DBSTRUCT())	//Estrutura da Tabela FLF - Prestação
Local aColumns		:= {}					//Array com as colunas a ser apresentada 
Local nX				:= 0					
Local cTempTab		:= ""					
Local cPartIni		:= mv_par01  
Local cPartFim		:= mv_par02
Local cDataIni		:= DTOS(mv_par03)
Local cDataFim		:= DTOS(mv_par04)
Local cPrestIni		:= mv_par05
Local cPrestFim		:= mv_par06
Local cAprovador		:= mv_par07  
Local nTamCpo			:= Len(SX3->X3_CAMPO)

BeginSQL alias cAliasTrb

SELECT FLF.*, FLN.*, '  ' FLN_OK, ' ' FLN_USED, FLF.R_E_C_N_O_ FLFRECNO, FLN.R_E_C_N_O_ FLNRECNO  //FLN_OK é o campo criado para o campo de Marcação
FROM 
	%table:FLF% FLF
INNER JOIN %table:FLN% FLN
	ON FLN.FLN_FILIAL = FLF.FLF_FILIAL
	AND FLN.FLN_TIPO = FLF.FLF_TIPO
	AND FLN.FLN_PRESTA = FLF.FLF_PRESTA
	AND FLN.FLN_PARTIC = FLF.FLF_PARTIC
	AND FLN.FLN_STATUS = '1'
	AND FLN.FLN_TPAPR = '1'
	AND FLN.FLN_APROV = %exp:cAprovador%
	AND FLN.%notDel%
WHERE
	FLF.FLF_FILIAL = %xFilial:FLF%  AND
	FLF.FLF_PRESTA >= %exp:cPrestIni% AND	
	FLF.FLF_PRESTA <= %exp:cPrestFim% AND	
	FLF.FLF_PARTIC >= %exp:cPartIni% AND	
	FLF.FLF_PARTIC <= %exp:cPartFim% AND	
	FLF.FLF_DTINI >= %exp:cDataIni% AND	
	FLF.FLF_DTINI <= %exp:cDataFim% AND	
	FLF.FLF_STATUS = '4' AND
	FLF.%notDel%		
ORDER BY
	FLN_FILIAL,FLN_TIPO,FLN_PRESTA,FLN_PARTIC	
EndSql

//----------------------------------------------------------------------
// Cria arquivo de dados temporário
//----------------------------------------------------------------------
cTempTab := CriaTrab( aStructFLF,.T. )
COPY TO &cTempTab

If ( Select( cAliasTrb ) > 0 )
	DbSelectArea(cAliasTrb)
	DbCloseArea()
EndIf

DbUseArea( .T.,,cTempTab,cTempTab, .T., .F. )  

For nX := 1 To Len(aStructFLN)
	If	!aStructFLN[nX][1] == "FLN_OK" .And. !aStructFLN[nX][1] == "FLN_USED" .And. aStructFLN[nX][1] $ "FLN_FILIAL, FLN_SEQ, FLN_APROV"
		AAdd(aColumns,FWBrwColumn():New())
		aColumns[Len(aColumns)]:SetData( &("{||"+aStructFLN[nX][1]+"}") )
		aColumns[Len(aColumns)]:SetTitle(RetTitle(aStructFLN[nX][1])) 
		aColumns[Len(aColumns)]:SetSize(aStructFLN[nX][3]) 
		aColumns[Len(aColumns)]:SetDecimal(aStructFLN[nX][4])
		aColumns[Len(aColumns)]:SetPicture(PesqPict("FLN",aStructFLN[nX][1]))  
	EndIf 	
Next nX 

For nX := 1 To Len(aStructFLF)
	If	!aStructFLF[nX][1] $ "FLF_FILIAL, FLF_TIPO, FLF_ITEM, FLF_MOTIVO"
		AAdd(aColumns,FWBrwColumn():New())
		aColumns[Len(aColumns)]:SetData( &("{||"+aStructFLF[nX][1]+"}") )
		aColumns[Len(aColumns)]:SetTitle(RetTitle(aStructFLF[nX][1])) 
		aColumns[Len(aColumns)]:SetSize(aStructFLF[nX][3]) 
		aColumns[Len(aColumns)]:SetDecimal(aStructFLF[nX][4])
		aColumns[Len(aColumns)]:SetPicture(PesqPict("FLF",aStructFLF[nX][1])) 
	EndIf 	
Next nX 


Return({cTempTab,aColumns})


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menudef

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()     
Local aRot := {}


ADD OPTION aRot TITLE STR0033      	ACTION "F677ArvRpv('R')"         OPERATION 2 ACCESS 0          //"Reprovar" 
ADD OPTION aRot TITLE STR0091     	ACTION "F677ArvRpv('A')"         OPERATION 4 ACCESS 0          //'Aprovar'


Return(Aclone(aRot))


//-------------------------------------------------------------------
/*/{Protheus.doc} F677ArvRpv
Aprova ou reprova as prestaçãoes de contas

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function F677ArvRpv(cOpcao/*A - Aprov ou R - Reprov*/)

Local aUserLogado 	:= {}
Local cTpAprov 		:= ""    
Local nX				:= 0
Local aArea			:= GetArea()
Local nLenRegs 		:= 0
Local aRegsFLF		:= {}  


If FINXUser(__cUserId,@aUserLogado,.T.) 
	
	If MV_PAR07 == aUserLogado[1] //Verifica se usuário é aprovador original
		cTpAprov := "O"
	Else //Verifica se usuário é aprovador substituto
		DbSelectArea("RD0")
		RD0->(DbSetOrder(1))
		If RD0->(DbSeek(xFilial("RD0")+MV_PAR07))
			If RD0->RD0_APSUBS == aUserLogado[1]	
				cTpAprov := "S"
			EndIf
		EndIf		
	EndIf
	
	If !Empty(cTpAprov)         
	
		(cAliasMrk)->(dbGoTop())	

    	BEGIN TRANSACTION

		While (cAliasMrk)->(!Eof())
		
			If !EMPTY((cAliasMrk)->(FLN_OK))
				//POSICIONO FLN
				FLN->(dbGoto((cAliasMrk)->FLNRECNO))

				F677APRGRV(cOpcao, cTpAprov, aUserLogado, FLN->FLN_TIPO, FLN->FLN_PRESTA, FLN->FLN_PARTIC, FLN->FLN_SEQ)
			
				AADD(aRegsFLF,(cAliasMrk)->FLFRECNO)

			EndIf

			(cAliasMrk)->(DbSkip())
		EndDo 

		END TRANSACTION

	Else
		Help(" ",1,"F677NOTAPR",,STR0092,1,0)	//"Usuário não tem permissão para aprovar ou reprovar as prestações selecionadas."
	EndIf

EndIf

//Destravo os registros marcados
nLenRegs := Len(aRegsFLF)
For nX := 1 to nLenRegs
	FLF->(dbGoTo(aRegsFLF[nX]))
	FLF->(MsRUnlock())
Next	

If nLenRegs > 0

	MSGINFO(Alltrim(STR(nLenregs))+IIF(cOpcao == 'A',STR0093,STR0094))	//"Foram realizadas "###' aprovações.'###
	oMrkBrowse:GetOwner():End()

Endif

FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()

RestArea(aArea)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} Fa677Mark
Marcacao de um registro

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------

Function Fa677Mark(cAliasTRB)

Local lRet	:= .T.

FLF->(dbGoto((cAliasTRB)->FLFRECNO))

If FLF->(MsRLock()) .AND. (cAliasTRB)->(MsRLock())
	lRet := .t. //F677Inverte(cAliasTRB,.F.)
Else
	IW_MsgBox(STR0088,STR0089,"STOP")	//"Este registro está sendo utilizado em outro terminal, não podendo ser selecionado"###"Atenção"
	lRet := .F.
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F677Inverte
Marcacao de vários registros

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function F677Inverte(cAliasTRB,lTudo)

Local nReg 		:= (cAliasTRB)->(Recno())
Local cMarca 		:= oMrkBrowse:cMark

Default lTudo := .T.


dbSelectArea(cAliasTRB)
If lTudo
	dbgotop() 
	cMarca := oMrkBrowse:cMark
Endif

While (cAliasTRB)->(!Eof())

	FLF->(dbGoto((cAliasTRB)->FLFRECNO))
	
	If FLF->(MsRLock()) .AND. (cAliasTRB)->(MsRLock())
	
		IF	(cAliasTRB)->FLN_OK == cMarca
			(cAliasTRB)->FLN_OK := "  "
			(cAliasTRB)->(MsUnlock())
			FLF->(MsUnlock())			
		Else
			(cAliasTRB)->FLN_OK := cMarca
		Endif

		If !lTudo
			Exit
		Endif
	Endif
	(cAliasTRB)->(dbSkip())
Enddo

(cAliasTRB)->(dbGoto(nReg))

oMrkBrowse:oBrowse:Refresh(.t.)

Return .T.




//-------------------------------------------------------------------
/*/{Protheus.doc} F677FilAprov
Filtro da Browse

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function F677FilAprov()

Local cIdUser		:= __cUserId
Local cUsuarios	:= ""
Local cStatus		:= ""
Local cParticDe	:= Replicate (" ", Len(FLF->FLF_PARTIC)) 
Local cParticAte	:= Replicate ("Z", Len(FLF->FLF_PARTIC)) 
Local cPrestDe	:= Replicate (" ", Len(FLF->FLF_PRESTA)) 
Local cPrestAte	:= Replicate ("Z", Len(FLF->FLF_PRESTA))
Local cAprovador	:= Replicate (" ", Len(FLF->FLF_PARTIC))  
Local nParCont	:= 0
Local lContinua 	:= .T. 
Local aPerguntas	:= {}
Local aParam		:= {}
Local dDataIni	:= FirstDay(dDataBase)
Local dDataFim	:= LastDay(dDataBase)

DEFAULT cFiltro := ""

If lContinua
	aPerguntas := { { 1, STR0035 , cParticDe  ,"@!",'.T.',"RD0",".T.",60, .F.},;	//"Participante De"
					{ 1, STR0036 , cParticAte ,"@!",'.T.',"RD0",".T.",60, .F.},;		//"Participante Até"
					{ 1, STR0037 , dDataIni   ,""  ,'.T.',""   ,".T.",50, .T.},;		//"Dt. Chegada De"
					{ 1, STR0038 , dDataFim   ,""  ,'.T.',""   ,".T.",50, .T.},;		//"Dt. Chegada Até"								 		
					{ 1, STR0095 , cPrestDe  ,"@!",'.T.',"FLF",".T.",60, .F.},;		//"Prestação De"
					{ 1, STR0096 , cPrestAte ,"@!",'.T.',"FLF",".T.",60, .F.},;		//"Prestação Até"
					{ 1, STR0097 , cAprovador ,"@!",'.T.',"RD0",".T.",60, .F.}}		//"Aprovador"

 
	lContinua := ParamBox( aPerguntas,STR0039,aParam,{||.T.},,,,,,FunName(),.T.,.T.) 		//"Parâmetros"

	//-----------------------------------------------------------
	// Garantindo que os valores do parambox estarão nas devidas variáveis MV_PARXX
	//-----------------------------------------------------------
	If lContinua
		For nParCont := 1 To Len(aParam)
			&("MV_PAR"+CVALTOCHAR(nParCont)) := aParam[nParCont]
		Next nParCont
	Endif		
Endif

Return lContinua


//-------------------------------------------------------------------
/*/{Protheus.doc} F677APRGRV
Atualiza a estrutura de aprovacao da prestação de contas

@author Jose Domingos

@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function F677APRGRV(cOpcao, cTpAprov, aSubist, cTpPrest, cPresta, cPartic, cSeq)

Local aArea 		:= GetArea()	
Local aAreaFLN 	:= FLN->(GetArea())
Local aAreaFLF 	:= FLF->(GetArea())
Local lTemSaldo	:= .F.
Local cCodAprov	:= ""


Default cOpcao	:= ""
Default cTpAprov	:= ""	
Default aSubist	:= {}
Default cTpPrest	:= ""
Default cPresta	:= ""
Default cPartic	:= ""
Default cSeq		:= ""

If cOpcao $ "AR" ;
	.And. ( (cTpAprov == "S" .And. Len(aSubist)>0 ) .Or. cTpAprov == "O") ;
	.And. !Empty(cTpPrest) ;
	.And. !Empty(cPresta) ;
	.And. !Empty(cPartic) ;
	.And. !Empty(cSeq) ;
	
	DbSelectArea("FLN")
	FLN->(DbSetOrder(1))
	If FLN->(DbSeek(xFilial("FLN")+cTpPrest+cPresta+cPartic+cSeq+"1"))

		If cTpAprov == "S" //Se Substituto
			//Cancela aprovação atual
			RecLock("FLN",.F.)
				FLN_STATUS	 := "4" //Cancelada
				FLN_DTAPRO	 := dDatabase
			FLN->(MsUnLock())
			
			//Cria nova aprovação para o substituto
			RecLock("FLN",.T.)
				FLN_FILIAL	:= xFilial("FLN")
				FLN_TIPO	:= cTpPrest
				FLN_PRESTA	:= cPresta
				FLN_PARTIC	:= cPartic
				FLN_SEQ	:= cSeq
				FLN_TPAPR	:= "2"
				FLN_APROV	:= aSubist[1]
				FLN_NOMEAP	:= aSubist[2]
				FLN_STATUS	:= IIF(cOpcao=="A","2","3")
				FLN_DTAPRO	:= dDatabase
			FLN->(MsUnLock())
		Else
			RecLock("FLN",.F.)
				FLN_STATUS	 := IIF(cOpcao=="A","2","3")
				FLN_DTAPRO	 := dDatabase
			FLN->(MsUnLock())
		EndIf
		
		cCodAprov := FLN->FLN_APROV
				
		FLN->(DbSkip())
			
		If cOpcao=="A" //Se Aprovado
			//Atualiza proximo registro para Ag. Aprovação
			If FLN->(!Eof()) .And. xFilial("FLN")+cTpPrest+cPresta+cPartic == FLN->(FLN_FILIAL+FLN_TIPO+FLN_PRESTA+FLN_PARTIC)
				RecLock("FLN",.F.)
					FLN_STATUS	 := "1" //Ag. Aprovação
				FLN->(MsUnLock())
			
				F677MsgMail(1,,) 

			Else				
				//Atualiza prestação para aprovada
				DbSelectArea("FLF")
				FLF->(DbSetOrder(1))
				If FLF->(DbSeek(xFilial("FLF")+cTpPrest+cPresta+cPartic))
					
					//Valida se prestação tem saldo
					If (FLF->FLF_TVLRE2 - (FLF->FLF_TADIA2 + FLF->FLF_TDESC2)) <> 0 .Or.;
					   (FLF->FLF_TVLRE3 - (FLF->FLF_TADIA3 + FLF->FLF_TDESC3)) <> 0 .Or.;    
					   (FLF->FLF_TVLRE1 - (FLF->FLF_TADIA1 + FLF->FLF_TDESC1)) <> 0
						lTemSaldo := .T.
					EndIf
					RecLock("FLF",.F.)
						FLF_STATUS	 := IIF(lTemSaldo,"6","8") //Aprovada ou Finalizada
					FLF->(MsUnLock())	
				EndIf				
			EndIf
		Else //Se Reprovado 
			//Atualiza proximo registro para Cancelados
			While	FLN->(!Eof()) .And. xFilial("FLN")+cTpPrest+cPresta+cPartic == FLN->(FLN_FILIAL+FLN_TIPO+FLN_PRESTA+FLN_PARTIC)
				RecLock("FLN",.F.)
					FLN_STATUS	 := "4" //Cancelada
					FLN_DTAPRO	 := dDatabase
				FLN->(MsUnLock())
				FLN->(DbSkip())
			EndDo
					
			//Atualiza prestação para Reprovada
			DbSelectArea("FLF")
			FLF->(DbSetOrder(1))
			If FLF->(DbSeek(xFilial("FLF")+cTpPrest+cPresta+cPartic))
				RecLock("FLF",.F.)
					FLF_STATUS	 := "5" //Reprovada
				FLF->(MsUnLock())	
			
				F677MsgMail(2,cCodAprov,)
			
			EndIf					
		EndIf
	EndIf
EndIf

RestArea(aAreaFLF)
RestArea(aAreaFLN) 
RestArea(aArea)	
	
Return


