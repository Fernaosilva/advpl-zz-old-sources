#include "totvs.ch"
#include "protheus.ch"
#Include "FWMVCDef.ch"
#include "TURA068.ch"

Static cTURAArqCSV := ""    
Static oMeter
Static cTitulo	:= ""
Static oText
Static oDlg68Bar

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA068()

AJUSTE DO RV - RELATORIO 501

@sample 	TURA068()
@return     oView                       
@author  	cleyton f.alves - SI2901
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURA068()

Local cMsg := ""
Local lRet := .T.

cTitulo := STR0016 //"Preparando dados para atualização do R.V"  
TA068Bar(cTitulo,@oText,0,100,STR0004,@oMeter,{|| lRet := TURA068PROC(),oDlg68Bar:End()}) //"Lendo arquivo CSV..." 

If lRet
	MsgInfo(STR0017) //"Atualização do R.V efetuada com sucesso!"
EndIf

Return(lRet)

Function TURA068PROC()
	
Local cArq    := ""           
Local cCodFil := ""
Local cCodRV  := ""
Local cCodIV  := ""
Local cCodSeq := ""
Local cLinha  := ""
Local cErrLog := ""
Local cEntTmp := ""
Local aCabec  := {}
Local aDados  := {}
Local aLogErr := {}
Local aEntAdi := {}
Local aEntRat := {}
Local aStatus	:= {}
Local nTipoAtu	:= 0    
Local i       := 0
Local j       := 0
Local nAt1    := 0
Local nAt2    := 0
Local nPosFil := 0
Local nPosRV  := 0
Local nPosIV  := 0
Local nPosSeq := 0
Local nPosSol := 0
Local nPosChT := 0
Local nPosMaT := 0
Local nPosMeT := 0
Local nPosPuT := 0
Local nPosOpT := 0
Local nPosPax := 0
Local nPosEnt := 0
Local cBlind  	:= __cInternet
Local nOpc		:= 0
Local cFilAtu	:= cFilAnt
Local oFile		:= ""
Local lSuccess 	:= .F.
Local nPosArq	:= 0
Local cNomeArq	:= ""
Local nPctg		:= 0
Local nTotFor	:= 0
Local nPctAtu	:= 0


If Pergunte("TURA068",.T.)
	cArq 		:= MV_PAR01
	nTipoAtu 	:= MV_PAR02
Else
	Return(.F.)
EndIf

__cInternet := "AUTOMATICO"

If Empty(cArq) .Or. !File(cArq)
	Help(,,"TURA068_ARQ",,CRLF+STR0001+AllTrim(cArq)+STR0002,1,0) //"O arquivo "#" não foi encontrado. A importação será abortada!"#"ATENCAO"
	Return(.F.)
EndIf

nPosArq := RAt("\", cArq)

cNomeArq := SubStr(cArq, nPosArq+1)

lSuccess := CpyT2S(cArq,"\spool\",.T.)

oFile := FWFileReader():New("\spool\"+cNomeArq)
oFile:SetBufferSize(16384)
If lSuccess .AND. (oFile:Open())
	Do While (oFile:hasLine())
		cLinha := oFile:GetLine()
		If Left(cLinha,5) == "[CAB]"
			aCabec := Separa(cLinha,";",.T.)
		ElseIf Left(cLinha,6) == "[ITEM]"
			aAdd(aDados,Separa(cLinha,";",.T.))
		EndIf
	EndDo
	oFile:Close()
Else
	Help(,,"TURA068_ARQ",,CRLF+STR0029+STR0001+AllTrim(cArq),1,0) //"Não foi possivel abrir " "O arquivo "#" não foi encontrado. A importação será abortada!"#"ATENCAO"
	Return (.F.)
Endif

For i:=1 To Len(aCabec)

	If AllTrim(aCabec[i]) == "[FILIAL]"
		nPosFil := i
	ElseIf AllTrim(aCabec[i]) == "[RV]"
		nPosRV  := i
	ElseIf AllTrim(aCabec[i]) == "[IV]"
		nPosIV  := i
	ElseIf AllTrim(aCabec[i]) == "[SEQ]"
		nPosSeq := i
	ElseIf AllTrim(aCabec[i]) == "[SOLIC]"
		nPosSol := i
	ElseIf AllTrim(aCabec[i]) == "[TAR_CHEIA]"
		nPosChT := i
	ElseIf AllTrim(aCabec[i]) == "[MAIOR_TAR]"
		nPosMaT := i
	ElseIf AllTrim(aCabec[i]) == "[MENOR_TAR]"
		nPosMeT := i
	ElseIf AllTrim(aCabec[i]) == "[TAR_PUBLIC]"
		nPosPuT := i
	ElseIf AllTrim(aCabec[i]) == "[TAR_OPORT]"
		nPosOpT := i
	ElseIf AllTrim(aCabec[i]) == "[PAX]"
		nPosPax := i
	ElseIf AllTrim(aCabec[i]) == "[ENT_RAT]"
		nPosEnt := i
	ElseIf "[LOJA_ENT:" $ aCabec[i] .And. "]" $ aCabec[i]
		
		nAt1    := at(":",aCabec[i]) 
		nAt2    := at("]",aCabec[i]) 
		cEntTmp := PadR(SubStr(AllTrim(aCabec[i]),nAt1+1,nAt2-nAt1-1),TamSX3("G4B_TPENT")[1])
	
		nAt1 := aScan(aEntAdi,{|x| x[1]==cEntTmp})
		
		If nAt1 == 0
			aAdd(aEntAdi,{cEntTmp,nil,nil})
			nAt1 := Len(aEntAdi)
		EndIf
		aEntAdi[nat1,2] := i

	ElseIf "[ITEM_ENT:" $ aCabec[i] .And. "]" $ aCabec[i]
		
		nAt1    := at(":",aCabec[i]) 
		nAt2    := at("]",aCabec[i]) 
		cEntTmp := PadR(SubStr(AllTrim(aCabec[i]),nAt1+1,nAt2-nAt1-1),TamSX3("G4B_TPENT")[1])
	
		nAt1 := aScan(aEntAdi,{|x| x[1]==cEntTmp})
		
		If nAt1 == 0
			aAdd(aEntAdi,{cEntTmp,nil,nil})
			nAt1 := Len(aEntAdi)
		EndIf
		aEntAdi[nat1,3] := i

	ElseIf "[LOJA_RAT:" $ aCabec[i]  .And. "]" $ aCabec[i]
		
		nAt1    := at(":",aCabec[i]) 
		nAt2    := at("]",aCabec[i]) 
		cEntTmp := PadR(SubStr(AllTrim(aCabec[i]),nAt1+1,nAt2-nAt1-1),TamSX3("G4A_TPENT")[1])
	
		nAt1 := aScan(aEntRat,{|x| x[1]==cEntTmp})
		
		If nAt1 == 0
			aAdd(aEntRat,{cEntTmp,0,0,0})
			nAt1 := Len(aEntRat)
		EndIf
		aEntRat[nat1,2] := i

	ElseIf "[ITEM_RAT:" $ aCabec[i] .And. "]" $ aCabec[i]
		
		nAt1    := at(":",aCabec[i]) 
		nAt2    := at("]",aCabec[i]) 
		cEntTmp := PadR(SubStr(AllTrim(aCabec[i]),nAt1+1,nAt2-nAt1-1),TamSX3("G4A_TPENT")[1])
	
		nAt1 := aScan(aEntRat,{|x| x[1]==cEntTmp})
		
		If nAt1 == 0
			aAdd(aEntRat,{cEntTmp,0,0,0})
			nAt1 := Len(aEntRat)
		EndIf
		aEntRat[nat1,3] := i

	ElseIf "[%_RAT:" $ aCabec[i] .And. "]" $ aCabec[i]
		
		nAt1    := at(":",aCabec[i]) 
		nAt2    := at("]",aCabec[i]) 
		cEntTmp := PadR(SubStr(AllTrim(aCabec[i]),nAt1+1,nAt2-nAt1-1),TamSX3("G4A_TPENT")[1])
	
		nAt1 := aScan(aEntRat,{|x| x[1]==cEntTmp})
		
		If nAt1 == 0
			aAdd(aEntRat,{cEntTmp,0,0,0})
			nAt1 := Len(aEntRat)
		EndIf
		aEntRat[nat1,4] := i

	EndIf	
	
Next

//Retorna as opções do Combo Status IV
aStatus := TURGetComb("G3Q_STATUS") //{"Faturamento Pendente","Finalizado","Cancelado","Particionado"} 

nTotFor := Len(aDados)
For i:=1 to nTotFor
	
	cCodFil := IIF( nPosFil > 0 ,PadR(aDados[i,nPosFil],TamSX3("G3P_FILIAL")[1]), '')
	cCodRV  := IIF( nPosRV  > 0 ,StrZero(Val(aDados[i,nPosRV] ),TamSX3("G3Q_NUMID" )[1]), '')
	cCodIV  := IIF( nPosIV  > 0 ,StrZero(Val(aDados[i,nPosIV] ),TamSX3("G3Q_IDITEM")[1]), '')
	cCodSeq := IIF( nPosSeq > 0 ,StrZero(Val(aDados[i,nPosSeq]),TamSX3("G3Q_NUMSEQ")[1]), '')
	
	nPctg=Round(((100*i)/nTotFor),0)
	  
	If i == 1 .OR. i == nTotFor .OR. (nPctg >= nPctAtu+5) 
		cFilAnt := cFilAtu
		__cInternet := cBlind		
		nPctAtu := nPctg
		oMeter:Set(Iif(i==nTotFor,100,nPctg))		
		oText:SetText(STR0021 + AllTrim(cCodFil+' '+cCodRV + ' ' + cCodIV + ' ' + cCodSeq + ' '+CVALTOCHAR(nPctg)+'%'))
		ProcessMessages()
		__cInternet := "AUTOMATICO"
	EndIf
	
	If Alltrim(cCodFil) != ""
		cFilAnt := cCodFil
	EndIf			

	G3P->(dbSetOrder(1))	
	If G3P->(dbSeek(cCodFil+cCodRV))       
		G3Q->(dbSetOrder(1))
		If G3Q->(dbSeek(cCodFil+cCodRV+cCodIV+cCodSeq))		
			
			If Len(aDados[i]) >= Len(aCabec)							
				TURA068OPEN(aDados[i],@aLogErr,nPosFil,nPosRV,nPosIV,nPosSeq,nPosSol,nPosChT,nPosMat,nPosMeT,nPosPuT,nPosOpT,nPosPax,nPosEnt,aEntAdi,aEntRat,nTipoAtu)
			Else
				aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_IV]",cCodFil+cCodRV+cCodIV+cCodSeq, STR0028}) //"'O número de colunas do IV deve ser equivalente ao cabeçalho.'"
			EndIf
		Else
			aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_IV]",cCodFil+cCodRV+cCodIV+cCodSeq, STR0006}) //"IV não encontrado."
		EndIf		
	Else
		aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_RV]", cCodFil+cCodRV,STR0007}) //"RV não encontrado."
	EndIf

	cFilAnt := cFilAtu
Next i

If Len(aLogErr) > 0
	Help(,,"TURA068_LOG",,CRLF+STR0008+CRLF+STR0030,1,0) //"Verifique o log de importação para possíveis inconsistências"
	TURA068REL(aLogErr)
EndIf

__cInternet := cBlind

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA068OPEN()

AJUSTE DO RV - RELATORIO 511

@sample 	TURA068()
@return     oView                       
@author  	cleyton f.alves - SI2901
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TURA068OPEN(aLinha,aLogErr,nPosFil,nPosRV,nPosIV,nPosSeq,nPosSol,nPosChT,nPosMat,nPosMeT,nPosPuT,nPosOpT,nPosPax,nPosEnt,aEntAdi,aEntRat,nTipoAtu)
	
Local oModel    	:= Nil
Local oModelCab	:= Nil
Local oModelG3Q 	:= Nil
Local oModelG3R  := Nil
Local oModelG3S  := Nil
Local oModelG3T	:= Nil
Local oModelG3U  := Nil
Local oModelG3V  := Nil
Local oModelG3W  := Nil
Local oModelG3X  := Nil
Local oModelG3Y  := Nil
Local oModelG3Z  := Nil
Local oModelG40  := Nil
Local oModelG41  := Nil
Local oModelG42  := Nil
Local oModelG43  := Nil
Local oModelG44  := Nil
Local oModelG45  := Nil
Local oModelG46  := Nil
Local oModelG47  := Nil
Local oModelG48A := Nil
Local oModelG48B := Nil
Local oModelG49  := Nil
Local oModelG4A  := Nil
Local oModelG4B  := Nil
Local oModelG4CA := Nil
Local oModelG4CB := Nil
Local oModelG4D  := Nil
Local oModelG4E  := Nil
Local oModelENT  := Nil
Local lReturn    := .T.
Local nR         := 0
Local nX		   := 0
Local nTotRat    := 0
Local nLinha     := 0
Local cErro      := ""

Local cCodRV     := ""
Local cCodIV     := ""
Local cCodSeq    := ""
Local cSolicit   := ""
Local cCodPax    := ""
Local cEntidade  := ""
Local aStatic    := {}
Local nTamLj	 := TamSX3("G4B_LOJA")[1]
Local cErrMsg	 := ""
Local lErroRV	 := .F.
Local cCodFil	 := cFilAnt

Private INCLUI   := .F.

cCodRV    	:= StrZero(Val(aLinha[nPosRV] ),TamSX3("G3Q_NUMID" )[1])
cCodIV    	:= StrZero(Val(aLinha[nPosIV] ),TamSX3("G3Q_IDITEM")[1])
cCodSeq   	:= StrZero(Val(aLinha[nPosSeq]),TamSX3("G3Q_NUMSEQ")[1])

cSolicit   := IIF( nPosSol > 0	, StrZero(Val(aLinha[nPosSol]),TamSX3("G3Q_SOLIC" )[1]), '' )
cCodPax    := IIF( nPosPax > 0	, StrZero(Val(aLinha[nPosPax]),TamSX3("G3S_CODPAX")[1]), '' )
cEntidade  := IIF( nPosEnt > 0	, StrZero(Val(aLinha[nPosEnt]),TamSX3("G4A_TPENT" )[1]), '' )


aAdd(aStatic,{"nSegmento", VAl(G3P->G3P_SEGNEG) })

T034SetStc(aStatic)

//Referências
/*
"[FILIAL]"		nPosFil		G3Q_FILIAL
"[RV]"			nPosRV 		G3Q_NUMID
"[IV]"			nPosIV 		G3Q_IDITEM
"[SEQ]"		nPosSeq		G3Q_NUMSEQ
"[SOLIC]"		nPosSol 		G3Q_SOLIC
"[TAR_CHEIA]"	nPosChT 		G44_CHEIA
"[MAIOR_TAR]"	nPosMaT 		G44_MAIOR
"[MENOR_TAR]"	nPosMeT 		G44_MENOR
"[TAR_PUBLIC]"nPosPuT 		G44_PUBLIC
"[TAR_OPORT]"	nPosOpT 		G44_OPORTU
"[ENT_RAT]"	nPosEnt 		G3E_CODIGO
"[PAX]"		nPosPax 		G3S_CODPAX
*/

lErroRV := .F.

If TURAOPENMDL(	@oModel   ,@oModelCab,@oModelG3Q,@oModelG3R,@oModelG3S ,@oModelG3T ,@oModelG3U,@oModelG3V,;
				@oModelG3W,@oModelG3X,@oModelG3Y,@oModelG3Z,@oModelG40 ,@oModelG41 ,@oModelG42,@oModelG43,;
				@oModelG44,@oModelG45,@oModelG46,@oModelG47,@oModelG48A,@oModelG48B,@oModelG49,@oModelG4A,;
				@oModelG4B,@oModelG4CA,@oModelG4CB,@oModelG4D,@oModelG4E,@oModelENT)
	
	//Posiciona o Item de Venda
	If oModelG3Q:SeekLine({ {"G3Q_IDITEM",cCodIV},{"G3Q_NUMSEQ",cCodSeq} })

		//INCLUIR VALIDAÇÃO DA ABERTURA DA G3Q
		//Carrega o Solicitante	
		If !Empty(cSolicit)
			If AllTrim(cSolicit) <> AllTrim(oModelG3Q:GetValue("G3Q_SOLIC"))
				If nTipoAtu == 2 .Or. Empty(oModelG3Q:GetValue("G3Q_SOLIC"))
					If !oModelG3Q:SetValue("G3Q_SOLIC",AllTrim(cSolicit))
						cErro := oModel:GetErrorMessage()[6]
						aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G3Q_SOLIC]",AllTrim(cSolicit), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
						lErroRV := .T.
					Else
						//Grava Solicitantes
						If  oModel:lModify 
							
							//Atualiza Itens Financeiros de Cliente com o Solicitante
							For nX := 1 To oModelG4CA:Length()
								oModelG4CA:GoLine(nX)
								If !oModelG4CA:IsDeleted()
									oModelG4CA:LoadValue('G4C_SOLIC'	, AllTrim(cSolicit))
								EndIf	
							Next nX
							
							If oModel:VldData() 
		       				oModel:CommitData()
		       			EndIf
		    			EndIf
	   	    		EndIf			    		
				EndIf
			EndIf
		EndIf		
	EndIf
			
	//Posiciona o Item de Venda
	If oModelG3Q:SeekLine({ {"G3Q_IDITEM",cCodIV},{"G3Q_NUMSEQ",cCodSeq} })
		
		//INCLUIR VALIDAÇÃO DA ABERTURA DA G44
		//Carrega a Tarifa Cheia	
		If nPosChT > 0
			If !Empty(aLinha[nPosChT])
				If Val(TA068NUM(aLinha[nPosChT])) <> oModelG44:GetValue("G44_CHEIA")
					If nTipoAtu == 2 .Or. oModelG44:GetValue("G44_CHEIA") == 0
						If !oModelG44:SetValue("G44_CHEIA",Val(TA068NUM(aLinha[nPosChT])))
							cErro := oModel:GetErrorMessage()[6]
							cErro := cErro+STR0024 //" Impossível alterar Tarifa Cheia"							
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G44_CHEIA]",AllTrim(aLinha[nPosChT]), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
							lErroRV := .T.
						EndIf 
					EndIf
				EndIf
			EndIf
		EndIf

		//Carrega a Maior Tarifa
		If nPosMaT > 0	
			If !Empty(aLinha[nPosMaT])
				If Val(TA068NUM(aLinha[nPosMaT])) <> oModelG44:GetValue("G44_MAIOR")
					If nTipoAtu == 2 .Or. oModelG44:GetValue("G44_MAIOR") == 0
						If !oModelG44:SetValue("G44_MAIOR",Val(TA068NUM(aLinha[nPosMaT])))
							cErro := oModel:GetErrorMessage()[6]
							cErro := cErro+STR0025 //" Impossível alterar Tarifa Maior"
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G44_MAIOR]",AllTrim(aLinha[nPosMaT]), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
							lErroRV := .T.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		//Carrega a Menor Tarifa	
		If nPosMeT > 0
			If !Empty(aLinha[nPosMeT])
				If Val(TA068NUM(aLinha[nPosMeT])) <> oModelG44:GetValue("G44_MENOR")
					If nTipoAtu == 2 .Or. oModelG44:GetValue("G44_MENOR") == 0
						If !oModelG44:SetValue("G44_MENOR",Val(TA068NUM(aLinha[nPosMeT])))
							cErro := oModel:GetErrorMessage()[6]
							cErro := cErro+STR0026 // " Impossível alterar Tarifa Menor"
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G44_MENOR]",AllTrim(aLinha[nPosMeT]), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
							lErroRV := .T.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		//Carrega a Tarifa Publicada	
		If nPosPuT > 0
			If !Empty(aLinha[nPosPuT])
				If Val(TA068NUM(aLinha[nPosPuT])) <> oModelG44:GetValue("G44_PUBLIC")
					If nTipoAtu == 2 .Or. oModelG44:GetValue("G44_PUBLIC") == 0
						If !oModelG44:SetValue("G44_PUBLIC",Val(TA068NUM(aLinha[nPosPuT])))
							cErro := oModel:GetErrorMessage()[6]
							cErro := cErro+STR0027 //" Impossível alterar Tarifa Publicada"
 							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G44_PUBLIC]",AllTrim(aLinha[nPosPuT]), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
 							lErroRV := .T.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		//Carrega a Tarifa Oportunidade	
		If nPosOpT > 0 
			If !Empty(aLinha[nPosOpT])
				If Val(TA068NUM(aLinha[nPosOpT])) <> oModelG44:GetValue("G44_OPORTU")
					If nTipoAtu == 2 .Or. oModelG44:GetValue("G44_OPORTU") == 0
						If !oModelG44:SetValue("G44_OPORTU",Val(TA068NUM(aLinha[nPosOpT])))
							cErro := oModel:GetErrorMessage()[6]
							cErro := cErro+STR0031 //" Impossível alterar Tarifa Oportunidade"
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G44_OPORTU]",AllTrim(aLinha[nPosOpT]), cErro }) //"Falha na gravação do campo G3Q_SOLIC"
							lErroRV := .T.
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		
		//-- Grava Alterações de Tarifas
		If oModel:lModify .And. oModel:VldData() 
       	oModel:CommitData()
    	EndIf    	
	EndIf
	
	//Posiciona o Item de Venda
	If oModelG3Q:SeekLine({ {"G3Q_IDITEM",cCodIV},{"G3Q_NUMSEQ",cCodSeq} })

		//INCLUIR VALIDAÇÃO DA ABERTURA DA G4B
		//Carrega o Passageiro	
		If !Empty(cCodPax)
			If oModelG3S:SeekLine({{"G3S_CODPAX",cCodPax} })
				
				For nR := 1 To Len(aEntAdi)
					
					If aEntAdi[nR,2] == Nil 
						aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_ENT]",cEntidade, STR0036 + " (Loja) Tipo " + aEntAdi[nR,1]}) //"Entidade de passageiro não encontrada."
						lErroRV := .T.					 				
					ElseIf aEntAdi[nR,3] == NIL                                                                                                                                                              
						aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_ENT]",cEntidade, STR0036 + " Tipo "+aEntAdi[nR,1]+" (Entidade) "+cValToChar(aEntAdi[nR,2])}) //"Entidade de passageiro não encontrada."
						lErroRV := .T.					 				
					ElseIf !Empty(aLinha[aEntAdi[nR,2]]) .And. !Empty(aLinha[aEntAdi[nR,3]])
						cErrMsg := ""
						If oModelG4B:SeekLine({{"G4B_TPENT",aEntAdi[nR,1]}}) .Or. Tur068InfA(aEntAdi[nR,1],oModel,@cErrMsg)
							If AllTrim(aLinha[aEntAdi[nR,2]]) <> AllTrim(oModelG4B:GetValue("G4B_LOJA")) .Or. AllTrim(aLinha[aEntAdi[nR,3]]) <> AllTrim(oModelG4B:GetValue("G4B_ITEM")) 
								If nTipoAtu == 2 .Or. Empty(oModelG4B:GetValue("G4B_ITEM"))
									If	!oModelG4B:SetValue("G4B_LOJA" ,aLinha[aEntAdi[nR,2]]) .Or.; 
										!oModelG4B:SetValue("G4B_ITEM" ,aLinha[aEntAdi[nR,3]])
										cErro := oModel:GetErrorMessage()[6]
										aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G4B_LOJA]+[G4B_ITEM]",aLinha[ aEntAdi[nR,2]]+" "+aLinha[ aEntAdi[nR,3] ], cErro }) //"Falha na gravação do campo G3Q_SOLIC"
										lErroRV := .T.
									EndIf
								EndIf
							EndIf
						Else
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_ENT]",cEntidade+" "+aEntAdi[nR,1], STR0012+" "+cErrMsg}) //"Entidade de passageiro não encontrada."
							lErroRV := .T.
						EndIf
					EndIf
				Next
						
			Else
				aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_PAX]",cEntidade, STR0013})
				lErroRV := .T.
			EndIf
			
		EndIf
		
		//-- Grava Entidade Adicional
		If oModel:lModify .And. oModel:VldData() 
        	oModel:CommitData()
       EndIf				
	EndIf
	
	//Posiciona o Item de Venda
	If oModelG3Q:SeekLine({ {"G3Q_IDITEM",cCodIV},{"G3Q_NUMSEQ",cCodSeq} })

		//INCLUIR VALIDAÇÃO DA ABERTURA DA G4A
		//Carrega o Rateio
		If nPosEnt > 0
			If !Empty(aLinha[nPosEnt]) //Tipo de Entidade
				
				If G3E->(dbSeek(xFilial("G3E")+cEntidade))
		
					nTotRat := 0
					For nR := 1 To Len(aEntRat)
						If !Empty( aLinha[ aEntRat[nR,2] ]) .And. !Empty( aLinha[ aEntRat[nR,3] ]) .And. !Empty( aLinha[ aEntRat[nR,4] ])
							nTotRat += Val(aLinha[ aEntRat[nR,4] ])
						EndIf
					Next
				
					If nTotRat <> 100
						aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[%_SHARE]",cEntidade, STR0010}) //"Percentual do rateio diferente de 100%."
						lErroRV := .T.
					Else 	
						
						If !oModelENT:SetValue("G3E_CODIGO",cEntidade)
							cErro := oModel:GetErrorMessage()[6]
							aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G3E_CODIGO]",cEntidade, cErro }) //"Falha na gravação do campo G3Q_SOLIC"
							lErroRV := .T.
						Else			
								
							
							For nR := 1 To oModelG4A:Length()
								oModelG4A:GoLine(nR)
								If !oModelG4A:IsDeleted()
									oModelG4A:DeleteLine()
								EndIf
							Next
							
							For nR := 1 To Len(aEntRat) //O rateio não testa o parametro MV_PAR02 por causa do total do rateio = 100%
	
								If !Empty( aLinha[ aEntRat[nR,2] ]) .And. !Empty( aLinha[ aEntRat[nR,3] ]) .And. !Empty( aLinha[ aEntRat[nR,4] ])
									
									If oModelG4A:Length() == 1 .And. Empty(oModelG4A:GetValue("G4A_ITEM")) .And. !oModelG4A:IsDeleted()
										nLinha := 1
									Else
										nLinha := oModelG4A:AddLine()
									EndIf
			
									oModelG4A:GoLine(nLinha)
									
									If !oModelG4A:SetValue("G4A_LOJA"   ,aLinha[ aEntRat[nR,2] ])
										cErro := oModel:GetErrorMessage()[6]
										aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G4A_LOJA]",aLinha[ aEntRat[nR,2] ], cErro })
										lErroRV := .T. 
										Exit
									ElseIf !oModelG4A:SetValue("G4A_ITEM"   ,aLinha[ aEntRat[nR,3] ])
										cErro := oModel:GetErrorMessage()[6]
										aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G4A_ITEM]",aLinha[ aEntRat[nR,3] ], cErro })
										lErroRV := .T.
										Exit 
									ElseIf !oModelG4A:SetValue("G4A_PERRAT" ,VAl(aLinha[ aEntRat[nR,4] ]))
										cErro := oModel:GetErrorMessage()[6]
										aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[G4A_PERRAT]",aLinha[ aEntRat[nR,4] ], cErro })
										lErroRV := .T. 
										Exit
									EndIf
									
								EndIf				
							Next
						
							//-- Grava Rateio
							If oModel:lModify 
								
								//Força a atualização dos itens financeiros (Venda e Acordos) de cliente
								oModelG3Q:LoadValue("G3Q_ATUIF","1")
								oModelG3Q:LoadValue("G3Q_ATUIFA","1")	
								
								If oModel:VldData() 
		       					oModel:CommitData()
		       				EndIf
		    				EndIf					
						EndIf
					EndIf
				Else
					aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[KEY_SHARE]",cEntidade,STR0011}) //"Entidade de rateio não encontrada."
					lErroRV := .T.
				EndIf
			EndIf
		EndIf			
	EndIf
	
	
	oModel:DeActivate()
	oModel:Destroy()
	oModel :=NIL
	oModelCab:=NIL
	oModelG3Q:=NIL
	oModelG3R:=NIL
	oModelG3S:=NIL
	oModelG3T:=NIL
	oModelG3U:=NIL
	oModelG3V:=NIL
	oModelG3W:=NIL
	oModelG3X:=NIL
	oModelG3Y:=NIL
	oModelG3Z:=NIL
	oModelG40:=NIL
	oModelG41:=NIL
	oModelG42:=NIL
	oModelG43:=NIL
	oModelG44:=NIL
	oModelG45:=NIL
	oModelG46:=NIL
	oModelG47:=NIL
	oModelG48A:=NIL
	oModelG48B:=NIL
	oModelG49:=NIL
	oModelG4A:=NIL
	oModelG4B:=NIL
	oModelG4CA:=NIL
	oModelG4CB:=NIL
	oModelG4D:=NIL
	oModelG4E:=NIL
	oModelENT:=NIL	
	DelClassIntF()
Else
	aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[OPEN_RV]", cCodRv,STR0018}) //"Não foi possivel carregar o RV."
	lErroRV := .T.
	oModel:Destroy()
	oModel := Nil
	DelClassIntF()
EndIf

If !lErroRV
	aAdd(aLogErr,{cCodFil+cCodRV+cCodIV+cCodSeq,"[RV_OK]", cCodRv,STR0017}) //"Atualização do R.V efetuada com sucesso!"
EndIf

Return(lReturn)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA068REL()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TURA068REL(aLogErr)

Local oReport
Local oSection1

If !TRepInUse() 
  Return()
EndIf 

oReport := TReport():New("TURA068REL",STR0019,Nil,{|oReport| PrintReport(oReport,aLogErr)},"TURA068REL") //"Inconsistências - Importação RV."

oReport:SetPortRait()    
oReport:SetTotalInLine(.F.)

oSection1:= TRSection():New(oReport,STR0020,{"G3P"},,.F.,.T.)//"Inconsistências"

TRCell():New(oSection1,"CELL01",'G3P',"R.V."     ,,30)
TRCell():New(oSection1,"CELL02",'G3P',"Cod.Erro" ,,50)
TRCell():New(oSection1,"CELL03",'G3P',"Chave"    ,,60)
TRCell():New(oSection1,"CELL04",'G3P',"Descriçao",,200)

//-- Define quebra de linha, se o conteudo do campo descrição não couber na pagina.  
oSection1:Cell('CELL04'):SetLineBreak()  
       
oSection1:SetPageBreak(.T.)

oSection1:SetTotalText(" ")		


oReport:PrintDialog()

Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PrintReport()

RELATORIO DE PROTOCOLOS - SIGATUR

@sample 	TURR002()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function PrintReport(oReport,aLogErr)

Local oSection1 := oReport:Section(1)
Local lPrim 	:= .T.	
Local nX        := 0      

oReport:IncMeter()
		
If oReport:Cancel()
	Return()
EndIf
		
oSection1:Init()
oSection1:nLinesBefore := 1

For nx := 1 To Len(aLogErr)
	oSection1:Cell("CELL01"):SetValue(aLogErr[nx,1])
	oSection1:Cell("CELL02"):SetValue(aLogErr[nx,2])				
	oSection1:Cell("CELL03"):SetValue(aLogErr[nx,3])	
	oSection1:Cell("CELL04"):SetValue(aLogErr[nx,4])
			
	oSection1:Printline()
Next
		
oSection1:Finish()
oReport:ThinLine()
oReport:EndPage()   //finaliza a página e começa outra
 		
Return()


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURADIRCSV()

Seleciona o Arquivo CSV

@sample 	TURADIRCSV()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURADIRCSV()

cTURAArqCSV := cGetFile( 'Planilha CSV|*.csv', , 1, 'C:\', .T. ,48,.T.,.T.)   

Return(.T.) 

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURAARQCSV()

Retorna o Arquivo CSV

@sample 	TURAARQCSV()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Function TURAARQCSV()
Return(cTURAArqCSV) 

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURAOPENMDL()

Retorna o Arquivo CSV

@sample 	TURAOPENMDL()
@return                             
@author  	ServiÃ§os
@since   	05/03/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function TURAOPENMDL(oModel,oModelCab,oModelG3Q,oModelG3R,oModelG3S,oModelG3T,oModelG3U,oModelG3V,oModelG3W,oModelG3X,oModelG3Y,oModelG3Z,oModelG40,oModelG41,oModelG42,oModelG43,oModelG44,oModelG45,oModelG46,oModelG47,oModelG48A,oModelG48B,oModelG49,oModelG4A,oModelG4B,oModelG4CA,oModelG4CB,oModelG4D,oModelG4E,oModelENT)

Local lRet := .F.

oModel:=FwLoadModel('TURA034')
oModel:SetOperation(MODEL_OPERATION_UPDATE)

If oModel:Activate()

	oModelCab	:= oModel:GetModel('G3P_FIELDS')
	oModelG3Q 	:= oModel:GetModel('G3Q_ITENS' )
	oModelG3R 	:= oModel:GetModel('G3R_ITENS' )
	oModelG3S 	:= oModel:GetModel('G3S_ITENS' )
	oModelG3T	:= oModel:GetModel('G3T_ITENS' )
	oModelG3U 	:= oModel:GetModel('G3U_ITENS' )
	oModelG3V 	:= oModel:GetModel('G3V_ITENS' )
	oModelG3W 	:= oModel:GetModel('G3W_ITENS' )
	oModelG3X 	:= oModel:GetModel('G3X_ITENS' )
	oModelG3Y 	:= oModel:GetModel('G3Y_ITENS' )
	oModelG3Z 	:= oModel:GetModel('G3Z_ITENS' )
	oModelG40 	:= oModel:GetModel('G40_ITENS' )
	oModelG41 	:= oModel:GetModel('G41_ITENS' )
	oModelG42 	:= oModel:GetModel('G42_ITENS' )
	oModelG43 	:= oModel:GetModel('G43_ITENS' )
	oModelG44 	:= oModel:GetModel('G44_ITENS' )
	oModelG45 	:= oModel:GetModel('G45_ITENS' )
	oModelG46 	:= oModel:GetModel('G46_ITENS' )
	oModelG47 	:= oModel:GetModel('G47_ITENS' )
	oModelG48A 	:= oModel:GetModel('G48A_ITENS')
	oModelG48B 	:= oModel:GetModel('G48B_ITENS')
	oModelG49 	:= oModel:GetModel('G49_ITENS' )
	oModelG4A 	:= oModel:GetModel('G4A_ITENS' )
	oModelG4B 	:= oModel:GetModel('G4B_ITENS' )
	oModelG4CA 	:= oModel:GetModel('G4CA_ITENS')
	oModelG4CB 	:= oModel:GetModel('G4CB_ITENS')
	oModelG4D 	:= oModel:GetModel('G4D_ITENS' )
	oModelG4E 	:= oModel:GetModel('G4E_ITENS' )
	oModelENT   := oModel:GetModel('ENTIDADE'  )
	lRet := .T.
EndIf

Return(lRet)

STATIC FUNCTION TA068NUM(cVal)
Local cRet
cRet := STRTRAN(cVal,".","")
cRet := STRTRAN(cRet,",",".")
Return cRet

Function TA068Bar(cTitulo,oText,nMeter,nTot,cMsg,oMeter,bAction)
Local oWndDefault := GetWndDefault()
Local oFont
Local nVal		:=0

Default cTitulo := STR0021 //"Atualizando RVs"

If oWndDefault <> Nil
	oWndDefault:ReadClientCoors(.T.,.T.)
EndIf

	DEFINE MSDIALOG oDlg68Bar STYLE nOr(DS_MODALFRAME,WS_DLGFRAME) STATUS PIXEL
	oDlg68Bar:nWidth  := 400
	oDlg68Bar:nHeight := 140
	oDlg68Bar:nLeft   := oWndDefault:nWidth/2-oWndDefault:nWidth/2
	oDlg68Bar:nTop    := oWndDefault:nHeight/2-oWndDefault:nHeight/2
	oDlg68Bar:SetCSS( "Q3Frame{ background-image: none; "+;
					"    border-image: none; "+;
					"    background: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, "+;
					"    stop: 0.0 #E5E5E5, stop: 0.6 #E5E5E5, "+;
					"    stop: 0.65 #E5E5E5, stop: 1.0 #B5B5B5); "+;
					"    border: 1px solid #FFFFFF; "+;
					"    border-top-right-radius: 10px; "+;
					"    border-bottom-left-radius: 10px; }" )

	DEFINE FONT oFont NAME "Verdana" SIZE 0, -10
	@ 005,000 SAY OemToAnsi(cTitulo) COLOR RGB(000,074,119) SIZE oDlg68Bar:nWidth/2,020 FONT oFont CENTER OF oDlg68Bar PIXEL
	@ 015,000 SAY oText VAR cMsg COLOR RGB(000,074,119) SIZE oDlg68Bar:nWidth/2,020 FONT oFont CENTER OF oDlg68Bar PIXEL	
	@ 030,005 METER oMeter VAR nVal TOTAL nTot SIZE oDlg68Bar:nWidth/2-10,005 OF oDlg68Bar PIXEL
	oMeter:SetCSS( FWGetCSS( CSS_METER ) )
	
	oDlg68Bar:bStart := bAction
 
    ACTIVATE DIALOG oDlg68Bar CENTERED
    
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur034InfA
	Gera as linhas de informacoes adicionais conforme o cliente selecionado

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Function Tur068InfA(cTipo,oModel,cErrMsg)
Local nLinha		:= 0
Local nTotLinhas	:= 0
Local nSegmento		:= Val(oModel:GetModel("G3P_FIELDS"):GetValue("G3P_SEGNEG"))
Local cCliente		:= oModel:GetModel('G3Q_ITENS'):GetValue("G3Q_CLIENT")
Local cLoja			:= oModel:GetModel('G3Q_ITENS'):GetValue("G3Q_LOJA")
Local lRet			:= .F.
dbSelectArea("G3F")
G3F->(dbSetOrder(1))

oModel:GetModel("G4B_ITENS"):SetNoInsertLine(.F.)
oModel:GetModel("G4B_ITENS"):SetNoDeleteLine(.F.)

If !G3F->(dbSeek(xFilial("G3F")+cCliente+cLoja+cTipo ))
	cErrMsg	:= STR0032 + cCliente+" - "+cLoja //"Entidade Não Adicionada no RV porque não foi encontrada para este Cliente/Loja "
Else
	If !(G3F->(FieldPos("G3F_MSBLQL")) > 0 .And. G3F->G3F_MSBLQL == "1")
		If (nSegmento == 2 .And. G3F->G3F_EVENTO) .Or. ;
	   	   (nSegmento == 3 .And. G3F->G3F_LAZER ) .Or. ;
	   	   (nSegmento == 1 .And. G3F->G3F_CORP  )
			
			If nTotLinhas > 1 .OR. Alltrim(oModel:GetModel("G4B_ITENS"):GetValue("G4B_ITEM")) != ""			
				nLinha := oModel:GetModel("G4B_ITENS"):AddLine()
			EndIf
			
			oModel:GetModel("G4B_ITENS"):GoLine(nLinha)

			If oModel:GetModel("G4B_ITENS"):IsDeleted()
				oModel:GetModel("G4B_ITENS"):UnDeleteLine()
			EndIf

			If 	!oModel:GetModel("G4B_ITENS"):SetValue("G4B_TPENT"	,G3F->G3F_TIPO) .OR.;
				!oModel:GetModel("G4B_ITENS"):SetValue("G4B_TITUL"	,Posicione("G3E",1,xFilial("G3E")+G3F->G3F_TIPO,"G3E_DESCR")) .OR.;
				!oModel:GetModel("G4B_ITENS"):SetValue("G4B_LOJA"	,cLoja)
				cErrMsg := STR0033 + oModel:GetErrorMessage()[6] //"Erro ao Adicionar Linha na Entidade Adicional. "
				oModel:GetModel("G4B_ITENS"):DeleteLine()
			Else
				lRet := .T.
			EndIf
		Else
			cErrMsg := STR0034 + cValToChar(nSegmento) //"Entidade Não Adicionada no RV porque não está habilitada para o segmento do RV "
		EndIf
	Else
		cErrMsg := STR0034 //"Entidade Não Adicionada no RV porque está bloqueada."
	EndIf
EndIf

oModel:GetModel("G4B_ITENS"):SetNoInsertLine(.T.)
oModel:GetModel("G4B_ITENS"):SetNoDeleteLine(.T.)

Return(lRet)