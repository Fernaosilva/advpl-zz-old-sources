
/*
@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA 
*/

Function RUP_PCP(cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

	#IFDEF TOP

		If(cVersion >= "12" .And. (cRelStart <= "007" .And. cRelFinish >= "007"))
	
			If cMode == "2"
	
				// Correção de campo
				AjustaSX3()
	
				//Carga de dados referente ao projeto Operações X Componentes
				OperXComp()
	
				//Correção dos campos do MRP Multi-empresa
				SX3MrpME()
				
			EndIf
		EndIf
		
	#Endif

Return Nil

//----------------------------------------------------------------------
// Ajusta campos projeto operações x componentes
//----------------------------------------------------------------------
Static Function OperXComp()

	// Verificar todas as ordens de produção
	dbSelectArea('SC2')
	SC2->(dbSetOrder(1))
	If SC2->(dbSeek(xFilial('SC2')))
		While SC2->(!EOF()) .AND. SC2->C2_FILIAL == xFilial('SC2')

			IF !A650DefLeg(5) .AND. !A650DefLeg(6)
				dbSelectArea('SD4')
				SD4->(dbSetOrder(2))
				if SD4->(FieldPos("D4_PRODUTO")) > 0 .And. SD4->(FieldPos("D4_ROTEIRO")) > 0 .And. SD4->(FieldPos("D4_OPERAC")) > 0 .And. SD4->(dbSeek(xFilial('SD4')+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN))

					While SD4->(!EOF()) .AND. SD4->D4_FILIAL == xFilial('SD4') .AND. ALLTRIM(SD4->D4_OP) == ALLTRIM(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN)
						dbSelectArea('SGF')
						SGF->(dbSetOrder(2))
						IF Empty(SD4->(D4_PRODUTO+D4_ROTEIRO+D4_OPERAC)) .And. SGF->(dbSeek(xFilial('SGF')+SC2->C2_PRODUTO+SC2->C2_ROTEIRO+SD4->D4_COD+SD4->D4_TRT))
							RecLock('SD4',.F.)

							SD4->D4_PRODUTO := SC2->C2_PRODUTO
							SD4->D4_ROTEIRO := SC2->C2_ROTEIRO
							SD4->D4_OPERAC  := SGF->GF_OPERAC

							MsUnLock()

							dbSelectArea('CYP')
							CYP->(dbSetOrder(3))

							if CYP->(dbSeek(xFilial('CYP')+SD4->D4_OP+SD4->D4_COD+SD4->D4_TRT))
								RecLock('CYP',.F.)

								CYP->CYP_CDRT := SC2->C2_ROTEIRO
								CYP->CYP_CDAT := SGF->GF_OPERAC

								MsUnlock()
							Endif

						Endif

						SD4->(dbSkip())
					End

				Endif
			Endif

			SC2->(dbSkip())
		End
	Endif

Return Nil

//----------------------------------------------------------------------
// Ajusta SX3
//----------------------------------------------------------------------
Static Function AjustaSX3()        
Local cX3_Usado := ""
Local cSql      := ""
Local cSeqCmp   := "00"
Local cUsado  	:= ""
Local cReserv 	:= ""
Local nTam    	:= 30

dbSelectArea("SX3")
dbsetOrder(2)

If SX3->(DbSeek("D4_OPORIG"))
	If SX3->X3_VISUAL != "V"
		RecLock("SX3",.F.)
		Replace SX3->X3_VISUAL With "V"
		SX3->(MsUnlock())
	EndIf
EndIf

cSql := " UPDATE " + RetSqlName("CZE")
cSql +=    " SET CZE_SQAB = 1 "
cSql +=  " WHERE CZE_SQAB = 0 "
TCSQLExec(cSql)

cSql := " UPDATE " + RetSqlName("CZG")
cSql +=    " SET CZG_SQAB = 1 "
cSql +=  " WHERE CZG_SQAB = 0 "
TCSQLExec(cSql)

dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(dbSeek("CZE_CDAB"))
	cSeqCmp := SOMA1(SX3->X3_ORDEM)
	SX3->(dbSetOrder(1))
	If SX3->(dbSeek("CZE"+cSeqCmp))
	
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "CZE"
			SX3->(dbSkip())
		End
		
		SX3->(dbSkip(-1)) //Posiciona no ultimo campo da tabela CZE.
		
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "CZE" .And. AllTrim(SX3->X3_CAMPO) != "CZE_CDAB"
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := SOMA1(SX3->X3_ORDEM)
			SX3->(MsUnLock())
			SX3->(dbSkip(-1))
		End
		
		SX3->(dbSetOrder(2))
		
		If SX3->(dbSeek("CZE_SQAB"))
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := cSeqCmp
			SX3->(MsUnLock())
		EndIf
	EndIf
Endif      

Return  

//----------------------------------------------------------------------
// Ajusta campos mrp multi empresa
//----------------------------------------------------------------------
Static Function SX3MrpME()
dbSelectArea("SX3")
	SX3->(dbsetOrder(2))

	//Ajusta a descrição e posição dos campos da tabela SOO
	If SX3->(DbSeek("OO_CDEPCZ"))
		RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Grupo"
			SX3->X3_DESCRIC := "Grupo Centralizador"
			SX3->X3_TITSPA  := "Grupo"
			SX3->X3_DESCSPA := "Grupo centralizador"
			SX3->X3_TITENG  := "Group"
			SX3->X3_DESCENG := "Centralizer Group"
			SX3->X3_ORDEM   := "02"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_DSEPCZ"))
		RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Desc Grupo"
			SX3->X3_DESCRIC := "Descrição Grupo"
			SX3->X3_TITSPA  := "Desc Grupo"
			SX3->X3_DESCSPA := "Descripción grupo"
			SX3->X3_TITENG  := "Group Desc"
			SX3->X3_DESCENG := "Group Description"
			SX3->X3_ORDEM   := "03"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_EMPRCZ"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "04"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_DSEMPR"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "05"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_UNIDCZ"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "06"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_DSUNID"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "07"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_CDESCZ"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "08"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_DSESCZ"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "09"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_TS"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "10"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OO_TE"))
		RecLock("SX3",.F.)
			SX3->X3_ORDEM   := "11"
		MsUnLock()
	EndIf

	//Ajusta a descrição dos campos da tabela SOP
	If SX3->(DbSeek("OP_CDEPCZ"))
		RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Grupo"
			SX3->X3_DESCRIC := "Grupo Centralizador"
			SX3->X3_TITSPA  := "Grupo"
			SX3->X3_DESCSPA := "Grupo centralizador"
			SX3->X3_TITENG  := "Group"
			SX3->X3_DESCENG := "Centralizer Group"
		MsUnLock()
	EndIf

	If SX3->(DbSeek("OP_CDEPGR"))
		RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Grupo"
			SX3->X3_DESCRIC := "Grupo Centralizado"
			SX3->X3_TITSPA  := "Grupo"
			SX3->X3_DESCSPA := "Grupo centralizado"
			SX3->X3_TITENG  := "Group"
			SX3->X3_DESCENG := "Centralizer Group"
		MsUnLock()
	EndIf
Return 
