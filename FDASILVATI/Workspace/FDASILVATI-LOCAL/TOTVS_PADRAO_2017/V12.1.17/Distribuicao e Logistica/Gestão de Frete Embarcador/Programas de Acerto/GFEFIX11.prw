#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.ch"
#Include "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"

/*-------------------------------------------------------------------                                                                            
{Protheus.doc} GFEFIX11
Acerto de emitentes duplicados

@author Equipe Frete Embarcador
@since 05/06/2014
@version 1.0
-------------------------------------------------------------------*/
Function GFEFIX11()
	Local cMsg := ""
	Local aAreaGU3
	Local lExec := .T.
	Local cMV_EMITMP:= SuperGetMv("MV_EMITMP",.F.,"0")
	Local cMV_ERPGFE:= GetMv("MV_ERPGFE")
	Local cArquivo 	:= "GFEFIX11"
	Private nDupli	:= 0
	Private nExcl	:= 0
	Private nDupliEx:= 0
	Private nErro	:= 0
	Private ArqLog	:= GFEViewProc():New()
	
	ArqLog:EnableLog(cArquivo,"Emitentes Excluídos")
	
	If cMV_ERPGFE != '2'
		MsgInfo("ERP integrado não é Protheus!","INFO")
		lExec := .F.
	EndIf
	
	If cMV_EMITMP == "0"
		MsgInfo("O parâmetro MV_EMITMP (Numeração Própria) deve estar igual a '1=Numeração Própria'!","INFO")
		lExec := .F.
	EndIf
	
	If lExec
		aAreaGU3 := GU3->(GetArea())
		
		dbSelectArea("GU3")
		GU3->(dbSetOrder(1))
		GU3->(dbGoTop())
		If GU3->( FieldPos("GU3_CDERP") ) == 0
			lExec := .F.
		EndIf
	
		If !lExec
			MsgInfo("Não é possível utilizar Código do Emitente com Númeração própria. (MV_EMITMP). Execute o compatibilizador GFE11I19","INFO")
		EndIf
		
		RestArea(aAreaGU3)
	EndIf
	
	If lExec
		If MsgYesNo("É de EXTREMA IMPORTÂNCIA que seja feito um Backup (Cópia) da Base antes de executar o programa de acerto GFEFIX11!"+CRLF+CRLF+" Confirmar operação?","ATENÇÃO")
			MsgRun("Aguarde Processando...","Processando",{||ExcDlp(), ExcCliFor()})
			//ExcDlp()		//Excluí os emitentes duplicados baseando-se Código do ERP, Código LOJA e seus equivalentes
			//ExcCliFor()	//Excluí os emitentes que não sejam nem clientes, nem fornecedores
		
			GFEUFIXATU("GFEFIX11")
			ArqLog:Show()
			MsgInfo("Operação Concluída! Log disponível em " + cArquivo,"INFO")
		EndIf
	EndIf	
Return()

//Excluí os emitentes duplicados baseando-se Código do ERP, Código LOJA e seus equivalentes
Static Function ExcDlp()
	Local cQuery	:= ""
	Local cAlitmp	:= GetNextAlias()
	Local aTamCampos:={TamSx3("GU3_CDEMIT")[1], TamSx3("GU3_IDFED")[1], TamSx3("GU3_CLIEN")[1], TamSx3("GU3_FORN")[1], TamSx3("GU3_TRANSP")[1], TamSx3("GU3_AUTON")[1], TamSx3("GU3_CDERP")[1], TamSx3("GU3_CDCERP")[1]}
	
	cQuery += "SELECT GU3_FILIAL, GU3_IDFED, GU3_CLIEN, GU3_FORN, GU3_CDERP, GU3_CDCERP, COUNT(*) FROM " +  RetSQLName("GU3")
	cQuery += " WHERE D_E_L_E_T_ = ''" 
	cQuery += " AND GU3_CDERP <> ''"
	cQuery += " AND GU3_CDCERP <> ''"
	cQuery += " GROUP BY GU3_FILIAL, GU3_IDFED, GU3_CLIEN, GU3_FORN, GU3_CDERP, GU3_CDCERP"
	cQuery += " HAVING COUNT(*) > 1"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliTmp,.T.,.T.)
	
	dbSelectArea("GU3")
	GU3->(dbsetOrder(12))
	
	(cAliTmp)->(dbGoTop())
	ArqLog:Add(Replicate("-",50))
	ArqLog:Add("Etapa 1 - Localizando e eliminando emitentes duplicados")
	ArqLog:Add(GetPad(aTamCampos,{"GU3_CDEMIT", "GU3_IDFED", "GU3_CLIEN", "GU3_FORN", "GU3_TRANSP", "GU3_AUTON", "GU3_CDERP", "GU3_CDCERP"}))
	While !(cAliTmp)->(Eof())
		If GU3->(dbSeek((cAliTmp)->(GU3_FILIAL+GU3_CDERP+GU3_CDCERP)))
			While !GU3->(Eof()) .And. (cAliTmp)->(GU3_FILIAL+GU3_CDERP+GU3_CDCERP) == GU3->(GU3_FILIAL+GU3_CDERP+GU3_CDCERP)
				If GU3->(GU3_IDFED+GU3_CLIEN+GU3_FORN) ==(cAliTmp)->(GU3_IDFED+GU3_CLIEN+GU3_FORN) 
					nDupli++
					FIX11DEL(aTamCampos,;
									{GU3->GU3_CDEMIT, GU3->GU3_IDFED, GU3->GU3_CLIEN, GU3->GU3_FORN, GU3->GU3_TRANSP, GU3->GU3_AUTON, GU3->GU3_CDERP, GU3->GU3_CDCERP},;
									"Etapa 1")// Elimina e adiciona no log
					GU3->(dbsetOrder(12))// o model seta o order para 1
				EndIf
				GU3->(dbSkip())	
			EndDo
		EndIf
		(cAliTmp)->(dbSkip())
	EndDo
	nErro := 0
	If nDupli == 0
		ArqLog:Add(Replicate("-",50))
		ArqLog:Add("Não foram localizados registros para exclusão.")
		ArqLog:Add("")
	EndIf
	If nDupliEx > 0
		ArqLog:Add(Replicate("-",50))
		ArqLog:Add("Alguns emitentes foram elíminados. Verifique a necessidade de realizar a carga de dados de Clientes e Fornecedores")
		ArqLog:Add("")
	EndIf
	(cAliTmp)->(dbCloseArea())
Return

Static Function ExcCliFor()
	Local cQuery	:= ""
	Local cAlitmp	:= GetNextAlias()
	Local aTamCampos:={TamSx3("GU3_CDEMIT")[1], TamSx3("GU3_IDFED")[1], TamSx3("GU3_CLIEN")[1], TamSx3("GU3_FORN")[1], TamSx3("GU3_TRANSP")[1], TamSx3("GU3_AUTON")[1], TamSx3("GU3_CDERP")[1], TamSx3("GU3_CDCERP")[1]}
	
	cQuery += "SELECT GU3_FILIAL, GU3_CDEMIT FROM " +  RetSQLName("GU3")
	cQuery += " WHERE D_E_L_E_T_ = ''" 
	cQuery += " AND GU3_CLIEN = '2'"
	cQuery += " AND GU3_FORN = '2'"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliTmp,.T.,.T.)
	
	dbSelectArea("GU3")
	GU3->(dbsetOrder(1))
	
	(cAliTmp)->(dbGoTop())
	ArqLog:Add(Replicate("-",50))
	ArqLog:Add("Etapa 2 - Localizando e eliminando emitentes que não sejam nem clientes nem fornecedores")
	ArqLog:Add("")
	While !(cAliTmp)->(Eof())
		If GU3->(dbSeek((cAliTmp)->(GU3_FILIAL+GU3_CDEMIT)))
			nExcl++
			FIX11DEL(aTamCampos,;
					{GU3->GU3_CDEMIT, GU3->GU3_IDFED, GU3->GU3_CLIEN, GU3->GU3_FORN, GU3->GU3_TRANSP, GU3->GU3_AUTON, GU3->GU3_CDERP, GU3->GU3_CDCERP},;
					"Etapa 2")// Elimina e adiciona no log
		EndIf
		(cAliTmp)->(dbSkip())
	EndDo
	nErro := 0
	If nExcl == 0
		ArqLog:Add(Replicate("-",50))
		ArqLog:Add("Não foram localizados registros para exclusão.")
		ArqLog:Add("")
	EndIf			
	(cAliTmp)->(dbCloseArea())
Return

Static Function FIX11DEL(aTamCampos,aValores,cEtapa)
	Local oModel	:= FWLoadModel("GFEA015")
	oModel:SetOperation( MODEL_OPERATION_DELETE )
			
	If oModel:Activate()
		If oModel:VldData()
    		oModel:CommitData()
			ArqLog:Add(GetPad(aTamCampos,aValores)) 
			ArqLog:Add("Eliminado com sucesso.")
			ArqLog:Add("")
			nDupliEx++
    	Else
    		If nErro == 0
    			ArqLog:AddErro(Replicate('-',50))
    			ArqLog:AddErro("Erro na " + cEtapa)
    			ArqLog:AddErro(GetPad(aTamCampos,{"GU3_CDEMIT", "GU3_IDFED", "GU3_CLIEN", "GU3_FORN", "GU3_TRANSP", "GU3_AUTON", "GU3_CDERP", "GU3_CDCERP"}))
    		EndIf
    		nErro++
			ArqLog:AddErro(GetPad(aTamCampos,aValores)) 
			ArqLog:AddErro("Erro ao excluir - Campo: " + oModel:GetErrorMessage()[4] + " Motivo: " + oModel:GetErrorMessage()[6])
			ArqLog:AddErro("")
    	EndIf
    Else
    	If nErro == 0
    		ArqLog:AddErro(Replicate('-',50))
    		ArqLog:AddErro("Erro na " + cEtapa)
    		ArqLog:AddErro(GetPad(aTamCampos,{"GU3_CDEMIT", "GU3_IDFED", "GU3_CLIEN", "GU3_FORN", "GU3_TRANSP", "GU3_AUTON", "GU3_CDERP", "GU3_CDCERP"}))
    	EndIf
    	nErro++
		ArqLog:AddErro(GetPad(aTamCampos,aValores)) 
		ArqLog:AddErro("Erro ao ativar a exclusão - Campo: " + oModel:GetErrorMessage()[4] + " Motivo: " + oModel:GetErrorMessage()[6])
		ArqLog:AddErro("")
    EndIf
    	
    oModel:DeActivate()
    FreeObj(oModel)
Return

Static Function GetPad(aTamCampos,aValores,cChar)
	Local nLen1		:= Len(aTamCampos)
	Local nLen2		:= Len(aValores)
	Local nX
	Local cPad		:= ""
	Default cChar	:= "|"
	
	For nX := 1 to nLen1
		If nX <= nLen2
			If nX > 1
				cPad += "|" 
			EndIf
			If aTamCampos[nX] < Len(aValores[nX])
				cPad += aValores[nX]
			Else
				cPad += PadR(aValores[nX],aTamCampos[nX])
			EndIf
		EndIf
	Next nX
	
Return cPad