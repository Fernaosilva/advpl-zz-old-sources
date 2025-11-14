#Include 'Protheus.ch' 
 
//-------------------------------------------------------------------
/*{Protheus.doc} RUP_GFE 
Função de compatibilização do release incremental.
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA.
Ex: para o módulo SIGACTB criar a função RUP_CTB

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA

@Author Wander
@since 03/07/2015
@version P12
*/ 
//-------------------------------------------------------------------

Function RUP_GFE( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

	Conout('[RUP_GFE] - Verificando necessidade de atualizacao...')
	Conout('[RUP_GFE] - Versao: ' + cVersion + ' / Modo: ' + cMode + ' / Release Inicial: ' + cRelStart + ' Release Final:  ' + cRelFinish)

	GFE12116( cVersion, cMode, cRelStart, cRelFinish, cLocaliz ) // Alterações realizadas até a release 12.1.16 
	GFE12117( cVersion, cMode, cRelStart, cRelFinish, cLocaliz ) // Alterações realizadas na 12.1.17
	GFE12120( cVersion, cMode, cRelStart, cRelFinish, cLocaliz ) // Alterações realizadas na 12.1.20
	GFE12121( cVersion, cMode, cRelStart, cRelFinish, cLocaliz ) // Alterações realizadas na 12.1.21

Return()

Static Function GFE12121( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
	Local cQuery
	Local cAliasQry    := GetNextAlias()
	Local lRecCount
	Local aDadosSX3 := {}

	#IFDEF TOP
		If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '017'

			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))
			If SX3->(dbSeek('GUN_TPTAB'))
				
				Conout('[RUP_GFE] - Mudando visual do campo GUN_TPTAB para VISUAL.')
				aAdd( aDadosSX3, { { 'GUN_TPTAB' }, { { 'X3_VISUAL', 'V' } } } )
				
				GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
				
				Conout('[RUP_GFE] - Registro atualizado com sucesso.')
			Else
				Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
			EndIf    
		EndIf
	#ENDIF
Return
Static Function GFE12120( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
	Local cQuery
	Local cAliasQry    := GetNextAlias()
	Local lRecCount
	Local aDadosSX3 := {}

	#IFDEF TOP
		If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '017'
			// Quando vazio, o parametro existe e não tem nada informado
			If SuperGetMv("MV_GFEGUL",.F.,"X") == " "
				dbSelectArea("GUL")
				lRecCount := (GUL->(LastRec()) > 0)
				 
				If lRecCount
					PutMV("MV_GFEGUL","1")
					Conout('[RUP_GFE] - Atribuindo valor 1=Sim para o parametro MV_GFEGUL.')
				Else
					PutMV("MV_GFEGUL","2")
					Conout('[RUP_GFE] - Atribuindo valor 2=Nao para o parametro MV_GFEGUL.')
				EndIf
			Else
				Conout('[RUP_GFE] - Parametro MV_GFEGUL ja foi definido em processo anterior ou manualmente.')
			EndIf

			// Quando vazio, o parametro existe e não tem nada informado
			If SuperGetMv("MV_GFEGVR",.F.,"X") == " "
				SX3->(dbSetOrder(2))
				If SX3->(dbSeek('GVR_NRREG'))
					dbSelectArea("GVR")
					lRecCount := (GVR->(LastRec()) > 0) 

					If lRecCount
						PutMV("MV_GFEGVR","1")
						Conout('[RUP_GFE] - Atribuindo valor 1=Sim para o parametro MV_GFEGVR.')
					Else
						PutMV("MV_GFEGVR","2")
						Conout('[RUP_GFE] - Atribuindo valor 2=Nao para o parametro MV_GFEGVR.')
					EndIf
				Else
					PutMV("MV_GFEGVR","2")
					Conout('[RUP_GFE] - Atribuindo valor 2=Nao para o parametro MV_GFEGVR.')
				EndIf
			Else
				Conout('[RUP_GFE] - Parametro MV_GFEGVR ja foi definido em processo anterior ou manualmente.')
			EndIf

			// Quando vazio, o parametro existe e não tem nada informado
			If SuperGetMv("MV_GFEVIN",.F.,"X") == " "
				cQuery := " SELECT R_E_C_N_O_ " 
				cQuery += "   FROM "+RetSqlName('GVA')  
				cQuery += "  WHERE GVA_TPTAB = '2' "
				cQuery += "    AND D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
			
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			
				If (cAliasQry)->(!EoF())
					PutMV("MV_GFEVIN","1")
					Conout('[RUP_GFE] - Atribuindo valor 1=Sim para o parametro MV_GFEVIN.')
				Else
					PutMV("MV_GFEVIN","2")
					Conout('[RUP_GFE] - Atribuindo valor 2=Nao para o parametro MV_GFEVIN.')
				EndIf
				(cAliasQry)->(dbCloseArea())
			Else
				Conout('[RUP_GFE] - Parametro MV_GFEVIN ja foi definido em processo anterior ou manualmente.')
			EndIf

		EndIf
	
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek('GWR_ORDEM'))
			
			Conout('[RUP_GFE] - Mudando visual do campo GWR_ORDEM para Alterar.')
			aAdd( aDadosSX3, { { 'GWR_ORDEM' }, { { 'X3_VISUAL', 'A' } } } )
			
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
			
			Conout('[RUP_GFE] - Registro atualizado com sucesso.')
		Else
			Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
		EndIf    

	#ENDIF
Return

Static Function GFE12117( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local aProc		:= {}
Local cQuery

	#IFDEF TOP
		If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '017'		
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))
			Conout('[RUP_GFE] - Atualizacao do campo GUY_REENT .')
			If SX3->(dbSeek('GUY_REENT'))
				
				aProc := AtualizaSGBD('GUY')
			
				If aProc[1]
					Conout('[RUP_GFE] - Alteracao do campo no Banco de dados realizada com sucesso.')
					Conout('[RUP_GFE] - Atualização do campo GUY_REENT com o inicializador padrao.')
	
					cQuery := "UPDATE " + RetSqlName('GUY')
					cQuery +=   " SET GUY_REENT  = '1' "
					cQuery += " WHERE GUY_REENT  = ' ' "
					cQuery +=   " AND D_E_L_E_T_ = ' '"
	
					If TcSQLExec(cQuery) < 0
						Conout("[RUP_GFE] - Erro ao tentar atualizar a tabela GUY:" + CRLF + TcSQLError())
					EndIf
	
				Else	
					Conout('[RUP_GFE] - Ocorreu um erro ao atualizar o campo GUY_REENT no banco de dados. ' + aProc[2])
				EndIf 
			Else
				Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
			EndIf
	
			Conout('[RUP_GFE] - Atualizacao do campo GV9_SITCON .')
	
			SX3->(dbSetOrder(2))
			If SX3->(dbSeek('GV9_SITCON'))
				
				aProc := AtualizaSGBD('GV9')
			
				If aProc[1]
					Conout('[RUP_GFE] - Alteracao do campo no Banco de dados realizada com sucesso.')
					Conout('[RUP_GFE] - Atualização do campo GV9_SITCON com o inicializador padrao.')
	
					cQuery := "UPDATE " + RetSqlName('GV9')
					cQuery +=   " SET GV9_SITCON  = '1' "
					cQuery += " WHERE GV9_SITCON  = ' ' "
					cQuery +=   " AND D_E_L_E_T_ = ' '"
	
					If TcSQLExec(cQuery) < 0
						Conout("[RUP_GFE] - Erro ao tentar atualizar a tabela GV9:" + CRLF + TcSQLError())
					EndIf
	
				Else	
					Conout('[RUP_GFE] - Ocorreu um erro ao atualizar o campo GV9_SITCON no banco de dados. ' + aProc[2])
				EndIf 
			Else
				Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
			EndIf
		EndIf
	#ENDIF
Return

Static Function GFE12116( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )
Local cQuery    := ""
Local cAliasQry    := GetNextAlias()
Local cMV_ERPGFE	:= SuperGetMv('MV_ERPGFE',, '1')
Local nTamCampo
Local aProc		:= {}
Local aDadosSX3 := {}

Private aArqUpd	:= {}

// Regra geral : só executar atualização quando release de partida diferente do release de chegada
// A decisão, no entanto, cabe ao desenvolvedor
// A decisão de executar ou não pode estar condicionada a outros fatores

	//Foi colocado conout de forma a facilitar identificação de que o comando foi executado.
	//Se num futuro não for encontrada necessidade, pode ser excluído.
	//Não colocar acentuação   
	
	Conout('[RUP_GFE] - Atualizacao GWD_HROCOR sera efetuada apenas para Versao 12, Modo 1 e Release Inicial anterior a 006.')
	If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '005' //.And. cRelFinish = '006'		
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek('GWD_HROCOR'))
			
			aAdd( aDadosSX3, { { 'GWD_HROCOR' }, { { 'X3_RELACAO', 'STRTRAN(TIME(	),":","")' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
			
			Conout('[RUP_GFE] - Registro atualizado com sucesso.')
		Else
			Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
		EndIf    
	Else
		Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao.')  
	EndIf
	
	Conout('[RUP_GFE] - Atualizacao do SX3 GXF_VALOR ')
	If cVersion == '12' //.And. cMode == '2'  
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek('GXF_VALOR'))
			
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GXF_VALOR' }, { { 'X3_TAMANHO', '12' } } } )
			aAdd( aDadosSX3, { { 'GXF_VALOR' }, { { 'X3_PICTURE', '@E 999,999,999.99' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
			
			Conout('[RUP_GFE] - Atualizando tabela GXF no banco de dados ...')
			aProc := AtualizaSGBD('GXF')
		
			If aProc[1]
				Conout('[RUP_GFE] - Registro atualizado com sucesso.')
			Else	
				Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
			EndIf 
		Else
			Conout('[RUP_GFE] - Registro nao encontrado e nao atualizado.')
		EndIf    
	Else
		Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao.')  
	EndIf
	
	#IFDEF TOP

		Conout('[RUP_GFE] - Atualizacao do SX3 GXL_SERDC/GXH_SERDC ')
		If cVersion == '12'
			If TcCanOpen (RetSQLName('GWL')) .And. TcCanOpen (RetSQLName('GXL'))
		
				dbSelectArea("GWL")
				dbgotop()
				dbSelectArea("GXL")
				dbgotop()
			
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				SX3->(dbSeek('GWL_SERDC'))
				nTamCampo := SX3->X3_TAMANHO
				If SX3->(dbSeek('GXL_SERDC'))
					If SX3->X3_TAMANHO != nTamCampo
						Conout('[RUP_GFE] - Existe diferença no dicionário do tamanho do campo GXL_SERDC com GWL_SERDC. Atualizando Metadados e banco de dados ... ')
						
						aDadosSX3 := {} //inicializando o array
			
						aAdd( aDadosSX3, { { 'GXL_SERDC' }, { { 'X3_TAMANHO', nTamCampo } } } )
				    
						GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
						
						aProc := AtualizaSGBD('GXL')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						aProc := AtualizaSGBD('GWL')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
					ElseIf Len(GXL->GXL_SERDC) != Len(GWL->GWL_SERDC)
						Conout('[RUP_GFE] - Existe diferença no banco de dados do campo GXL_SERDC com GWL_SERDC. Atualizando banco de dados ... ')
						aProc := AtualizaSGBD('GXL')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						aProc := AtualizaSGBD('GWL')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						Conout('[RUP_GFE] - Atualização do campo GXL_SERDC concluída')
					Else
						Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao para o campo GXL_SERDC.')
					EndIf
				EndIf
		
			EndIf
		
			If TcCanOpen (RetSQLName('GW4')) .And. TcCanOpen (RetSQLName('GXH'))
		
				dbSelectArea("GXH")
				dbgotop()
				dbSelectArea("GW4")
				dbgotop()	
			
				dbSelectArea("SX3")
				SX3->(dbSetOrder(2))
				SX3->(dbSeek('GW4_SERDC'))
				nTamCampo := SX3->X3_TAMANHO
				If SX3->(dbSeek('GXH_SERDC'))
					If SX3->X3_TAMANHO != nTamCampo
						Conout('[RUP_GFE] - Existe diferença no dicionário do tamanho do campo GXH_SERDC com GW4_SERDC. Atualizando Metadados e banco de dados ... ')
						
						aDadosSX3 := {} //inicializando o array
			
						aAdd( aDadosSX3, { { 'GXH_SERDC' }, { { 'X3_TAMANHO', nTamCampo } } } )
				    
						GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
						
						aProc := AtualizaSGBD('GXH')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						aProc := AtualizaSGBD('GW4')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						Conout('[RUP_GFE] - Atualização do campo GXH_SERDC concluída')
					ElseIf Len(GXH->GXH_SERDC) != Len(GW4->GW4_SERDC)
						Conout('[RUP_GFE] - Existe diferença no banco de dados do campo GXH_SERDC com GW4_SERDC. Atualizando banco de dados ... ')
						aProc := AtualizaSGBD('GXH')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						aProc := AtualizaSGBD('GW4')
					
						If aProc[1]
							Conout('[RUP_GFE] - Registro atualizado com sucesso.')
						Else	
							Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
						EndIf 
					
						Conout('[RUP_GFE] - Atualização do campo GXH_SERDC concluída')
					Else
						Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao para o campo GXH_SERDC.')
					EndIf
				EndIf
		
			EndIf
		
		Else     
			Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao.')  
		EndIf
	#ENDIF

	If cVersion == '12' .And. cMode = '1' .And. cRelStart >= '007' 
	
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek('GX4_HRENTR'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRENTR' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRSAI'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRSAI' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRCHEN'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRCHEN' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRINCA'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRINCA' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRFICA'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRFICA' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRLIEN'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRLIEN' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(dbSeek('GX4_HRSAEN'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GX4_HRSAEN' }, { { 'X3_TAMANHO', '4' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		
		aProc := AtualizaSGBD('GX4')
		
		If aProc[1]
			Conout('[RUP_GFE] - Atualização do campo GX4_HRENTR concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRSAI concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRCHEN concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRINCA concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRFICA concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRLIEN concluída')
			Conout('[RUP_GFE] - Atualização do campo GX4_HRSAEN concluída')
			Conout('[RUP_GFE] - Registro atualizado com sucesso.')
		Else	
			Conout('[RUP_GFE] - Ocorreu um erro. ' + aProc[2])
		EndIf 
		
	EndIf
	
	#IFDEF TOP
		SX3->(dbSetOrder(2))
	
		If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '007' .And. SX3->(DbSeek("GW3_ACINT")) .And. TcCanOpen(RetSQLName('GW3'))
		
			//Valida se o campo GW3_ACINT já encontra-se atualizado com as novas opções
			If GW3->(FieldPos("GW3_ACINT")) > 0 .And. At("01234",SX3->X3_VALID) > 0 .And. At("DOCUMENTO FISCAL",NoAcento(UPPER(SX3->X3_CBOX))) > 0
			
				dbSelectArea("GW0")
				GW0->(dbSetOrder(1))//GW0_FILIAL+GW0_TABELA+GW0_CHAVE
			
				//Valida se o acerto de base já foi realizado
				If !GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("RUPGFE", TamSX3("GW0_TABELA")[1]) + PadR("RUPGFE001", TamSX3("GW0_CHAVE")[1])) )
				
					Conout('[RUP_GFE] - Realizando acerto de base conforme novas opcoes do campo GW3_ACINT...')
				
					RecLock("GW0", .T.)
						GW0->GW0_TABELA := "RUPGFE"
						GW0->GW0_CHAVE  := "RUPGFE001"
						GW0->GW0_CHAR01 := GetComputerName()
						GW0->GW0_DATA01 := Date()
					GW0->( MSUnlock() )
		
					cQuery := " SELECT R_E_C_N_O_ RECNOGW3,GW3_ACINT,GW3_SITFIS,GW3_SITREC" 
					cQuery += "   FROM "+RetSqlName('GW3')  
					cQuery += "  WHERE (GW3_ACINT = '"+Space(TamSX3("GW3_ACINT")[1])+"' OR GW3_ACINT = '1')"  
					cQuery += "    AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)

					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				
					dbSelectArea('GW3')
				
					While (cAliasQry)->(!EoF())
						GW3->(dbGoTo((cAliasQry)->RECNOGW3))
				
						RecLock("GW3",.F.)
						If cMV_ERPGFE == "1" //Datasul
							If (cAliasQry)->GW3_ACINT == "1" .And. SuperGetMv("MV_DSCTB", , "1") <> '2'
								GW3->GW3_ACINT := "0" //Documento Fiscal
							ElseIf Empty((cAliasQry)->GW3_ACINT) .And. (cAliasQry)->GW3_SITFIS <> '6'
								GW3->GW3_ACINT := "0" //Documento Fiscal
							ElseIf Empty((cAliasQry)->GW3_ACINT) .And. (cAliasQry)->GW3_SITREC <> '6'
								GW3->GW3_ACINT := "2" //Nota de Rateio
							EndIf
						ElseIf cMV_ERPGFE == "2" //Protheus
							If Empty((cAliasQry)->GW3_ACINT) .And. (cAliasQry)->GW3_SITFIS <> '6' .And. (cAliasQry)->GW3_SITFIS <> '1'
								GW3->GW3_ACINT := "1" //Nota de Compra
							ElseIf Empty((cAliasQry)->GW3_ACINT) .And. (cAliasQry)->GW3_SITREC <> '6' .And. (cAliasQry)->GW3_SITREC <> '1'
								GW3->GW3_ACINT := "2" //Nota de Rateio
							EndIf
						EndIf
						MsUnlock("GW3")	
						(cAliasQry)->(dbSkip())
					EndDo
					(cAliasQry)->(dbCloseArea())
				
					Conout('[RUP_GFE] - Acerto de base do campo GW3_ACINT concluido')
				
				EndIf
			EndIf
		
		Else     
			Conout('[RUP_GFE] - Nao ha necessidade de processamento da atualizacao.')  
		EndIf
	#ENDIF

	SX3->(DbSetOrder(2))
	If cVersion == '12' .And. cMode = '1' .And. cRelStart <= '007' .And. SX3->(DbSeek("GW3_MOTBLQ"))
		
		TrocaX3Past("GW3_MOTBLQ", '2', '3')
		TrocaX3Past("GW3_DTBLQ" , '2', '3')
		TrocaX3Past("GW3_USUBLQ", '2', '3')
		TrocaX3Past("GW3_MOTAPR", '2', '3')
		TrocaX3Past("GW3_DTAPR" , '2', '3')
		TrocaX3Past("GW3_USUAPR", '2', '3')
		
		TrocaX3Past("GW3_TPCTB" , '4', '2')
		TrocaX3Past("GW3_ACINT" , '4', '2')
		TrocaX3Past("GW3_DSOFDT", '4', '2')
		TrocaX3Past("GW3_DTFIS" , '4', '2')
		TrocaX3Past("GW3_SITFIS", '4', '2')
		TrocaX3Past("GW3_MOTFIS", '4', '2')
		TrocaX3Past("GW3_DTREC" , '4', '2')
		TrocaX3Past("GW3_SITREC", '4', '2')
		TrocaX3Past("GW3_MOTREC", '4', '2')
		TrocaX3Past("GW3_DSOFIT", '4', '2')
		
		TrocaX3Past("GW3_EMIFAT", '3', '4')
		TrocaX3Past("GW3_SERFAT", '3', '4')
		TrocaX3Past("GW3_NRFAT" , '3', '4')
		TrocaX3Past("GW3_DTEMFA", '3', '4')
		TrocaX3Past("GW3_FILFAT", '3', '4')
		TrocaX3Past("GW3_DTVNFT", '3', '4')
		
		TrocaX3Past("GW3_CDCONS", '4', '5')
		TrocaX3Past("GW3_NMCONS", '4', '5')
		TrocaX3Past("GW3_ORINR" , '4', '5')
		TrocaX3Past("GW3_ORISER", '4', '5')
		TrocaX3Past("GW3_ORIDTE", '4', '5')
		TrocaX3Past("GW3_USUIMP", '4', '5')
		TrocaX3Past("GW3_OBS"   , '4', '5')
		TrocaX3Past("GW3_CTE"   , '4', '5')
		TrocaX3Past("GW3_TPCTE" , '4', '5')
		
	EndIf

	If cVersion == '12' .And. cRelStart <= '014' .And. SX3->(DbSeek("GWN_VIAGEM"))
		cAlBkp := Alias()
		dbSelectArea('GWN')
		If GWN->(FieldPos('GWN_VIAGEM')) > 0
			dbSelectArea("SX3")
			SX3->(dbSetOrder(2))
			TrocaX3Rel('GWN_DSTRP','IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_CDTRP,"GU3_NMEMIT"),"")','IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT"),"")')
			TrocaX3Rel('GWN_NMMTR','IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR,"GUU_NMMTR"),"")','IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+GWN->GWN_CDMTR,"GUU_NMMTR"),"")')
			TrocaX3Rel('GWN_NMMTR2','IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+M->GWN_CDMTR2,"GUU_NMMTR"),"")','IF(!INCLUI,POSICIONE("GUU",1,XFILIAL("GUU")+GWN->GWN_CDMTR2,"GUU_NMMTR"),"")')
			TrocaX3Rel('GWN_NMCIDD','IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+M->GWN_NRCIDD,"GU7_NMCID"),"")','IF(!INCLUI,POSICIONE("GU7",1,XFILIAL("GU7")+GWN->GWN_NRCIDD,"GU7_NMCID"),"")')
			TrocaX3Rel('GWN_VPNMOP','IF(!EMPTY(M->GWN_VPCDOP),POSICIONE("GU3",1,XFILIAL("GU3")+M->GWN_VPCDOP,"GU3_NMEMIT"),"")','IF(!EMPTY(GWN->GWN_VPCDOP),POSICIONE("GU3",1,XFILIAL("GU3")+GWN->GWN_VPCDOP,"GU3_NMEMIT"),"")')
		EndIf
		
		If cAlBkp != Nil .And. !Empty(cAlBkp)
			dbSelectArea(cAlBkp)
		EndIf
	EndIf
	
	SX2->(dbSetOrder(1))
	
	#IFDEF TOP
		If cVersion == '12' .And. cRelStart <= '016'
		   SX2->(dbSetOrder(1))
		   If SX2->(dbSeek('GW3')) .And. TcCanOpen (RetSQLName('GW3'))
		   	  Conout('[RUP_GFE] - Atualizando relacionamento Doc. Frete x Calculo Frete')
		   	  BuscaCalcGW3()
		   EndIf 
		EndIf
	#ENDIF
	
	If cVersion == '12' .And. cMode == '1' .And. cRelStart <= '014'
		Conout('[RUP_GFE] - Atualizacao de picture dos campos GU4_CDTIPO, GU4_CDMOT, GWD_CDTIPO, GWD_CDMOT, GXL_CDTIPO e GXL_CDMOT.')
		SX3->(DbSetOrder(2))
		If SX3->(DbSeek('GU4_CDTIPO'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GU4_CDTIPO' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(DbSeek('GU4_CDMOT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GU4_CDMOT' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(DbSeek('GWD_CDTIPO'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GWD_CDTIPO' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(DbSeek('GWD_CDMOT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GWD_CDMOT' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(DbSeek('GXL_CDTIPO'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GXL_CDTIPO' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		If SX3->(DbSeek('GXL_CDMOT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GXL_CDMOT' }, { { 'X3_PICTURE', '@!' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
	EndIf

	If cVersion == '12' .And. cMode == '1' .And. cRelStart <= '016'
		conout("Atualizando ordem, titulo e descricao do campo GW3_FILFAT.")
		SX3->(DbSetOrder(2))
		If SX3->(DbSeek('GW3_FILFAT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_FILFAT' }, { { 'X3_ORDEM', '47' } } } )
			aAdd( aDadosSX3, { { 'GW3_FILFAT' }, { { 'X3_TITULO', 'Filial' } } } )
			aAdd( aDadosSX3, { { 'GW3_FILFAT' }, { { 'X3_DESCRIC', 'Filial da Fatura' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		conout("Atualizando ordem, titulo e descricao do campo GW3_EMIFAT.")
		If SX3->(DbSeek('GW3_EMIFAT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_EMIFAT' }, { { 'X3_ORDEM', '48' } } } )
			aAdd( aDadosSX3, { { 'GW3_EMIFAT' }, { { 'X3_TITULO', 'Emissor' } } } )
			aAdd( aDadosSX3, { { 'GW3_EMIFAT' }, { { 'X3_DESCRIC', 'Emissor da Fatura' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		conout("Atualizando ordem, titulo e descricao do campo GW3_SERFAT.")
		If SX3->(DbSeek('GW3_SERFAT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_SERFAT' }, { { 'X3_ORDEM', '49' } } } )
			aAdd( aDadosSX3, { { 'GW3_SERFAT' }, { { 'X3_TITULO', 'Serie' } } } )
			aAdd( aDadosSX3, { { 'GW3_SERFAT' }, { { 'X3_DESCRIC', 'Serie da Fatura' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		conout("Atualizando ordem, titulo e descricao do campo GW3_NRFAT.")
		If SX3->(DbSeek('GW3_NRFAT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_NRFAT' }, { { 'X3_ORDEM', '50' } } } )
			aAdd( aDadosSX3, { { 'GW3_NRFAT' }, { { 'X3_TITULO', 'Numero' } } } )
			aAdd( aDadosSX3, { { 'GW3_NRFAT' }, { { 'X3_DESCRIC', 'Numero da Fatura' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		conout("Atualizando ordem, titulo e descricao do campo GW3_DTEMFA.")
		If SX3->(DbSeek('GW3_DTEMFA'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_DTEMFA' }, { { 'X3_ORDEM', '51' } } } )
			aAdd( aDadosSX3, { { 'GW3_DTEMFA' }, { { 'X3_TITULO', 'Data Emissão' } } } )
			aAdd( aDadosSX3, { { 'GW3_DTEMFA' }, { { 'X3_DESCRIC', 'Data de Emissão da Fatura' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
		conout("Atualizando ordem, titulo e descricao do campo GW3_DTVNFT.")
		If SX3->(DbSeek('GW3_DTVNFT'))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { 'GW3_DTVNFT' }, { { 'X3_ORDEM', '74' } } } )
			aAdd( aDadosSX3, { { 'GW3_DTVNFT' }, { { 'X3_TITULO', 'Data Venc.' } } } )
			aAdd( aDadosSX3, { { 'GW3_DTVNFT' }, { { 'X3_DESCRIC', 'Data Venc. Fatura Avulsa' } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
	EndIf

	Conout('[RUP_GFE] - Fim da atualizacao.')   

Return()

Static Function AtualizaSGBD(cTabela)
	Local cTab
	Local cTopBuild
	Local cTCBuild  := "TCGetBuild"
	Local aProc := {.T., ""}

	#IFNDEF TOP
		Return aProc
	#ENDIF
	
	cTab := RetSqlName(cTabela)

	If !Empty(cTabela)
		
		// Alteração física dos arquivos
		__SetX31Mode( .F. )

		If FindFunction(cTCBuild)
			cTopBuild := &cTCBuild.()
		EndIf


		If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
			If ( ( cTabela >= "NQ " .AND. cTabela <= "NZZ" ) .OR. ( cTabela >= "O0 " .AND. cTabela <= "NZZ" ) ) .AND.;
				!cTabela $ "NQD,NQF,NQP,NQT"
				TcInternal( 25, "CLOB" )
			EndIf
		EndIf

		If Select( cTabela ) > 0
			dbSelectArea( cTabela )
			dbCloseArea()
		EndIf

		X31UpdTable( cTabela )

		If __GetX31Error()
			aProc[1] := .F.
		EndIf

		If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
			TcInternal( 25, "OFF" )
		EndIf
		
		If !aProc[1]
			aProc[2] := "Tabela: " + cTabela + ". x31Trace: " + __GetX31Trace()
		Else
			TcRefresh(cTab)
		EndIf		
		
	EndIf
	
Return aProc
/*/{Protheus.doc} TrocaX3Rel
	Troca o inicializador padrão. Upddistr não atualiza o x3_relacao se este está preenchido.
@author siegklenes.beulke
@since 24/06/2016
@version undefined
@param cCampo, characters, campo para troca
@param cCondTroca, characters, condição para realizar a troca(opcional)
@param cValor, characters, conteúdo
@example
(examples)
@see (links_or_references)
/*/
Static Function TrocaX3Rel(cCampo, cCondTroca, cValor)
	Default cCondTroca := ""
	If SX3->(dbSeek(PadR(cCampo,LEN(SX3->X3_CAMPO))))
		If Empty(cCondTroca) .Or. UPPER(AllTrim(SX3->X3_RELACAO)) == UPPER(AllTrim(cCondTroca))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { cCampo }, { { 'X3_RELACAO', cValor } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
	EndIf
Return

/*/{Protheus.doc} TrocaX3Past
	Troca a pasta . Upddistr não atualiza o x3_pasta se este está preenchido.
@author siegklenes.beulke
@since 24/06/2016
@version undefined
@param cCampo, characters, campo para troca
@param cCondTroca, characters, condição para realizar a troca(opcional)
@param xValor, qualquer, conteúdo
@example
(examples)
@see (links_or_references)
/*/
Static Function TrocaX3Past(cCampo, cCondTroca, xValor)
	TrocaX3(cCampo,"X3_FOLDER", cCondTroca, xValor)
Return
/*/{Protheus.doc} TrocaX3Ordem
	Troca a pasta . Upddistr não atualiza o x3_ordem se o sistema deixa alterar a ordem
@author siegklenes.beulke
@since 24/06/2016
@version undefined
@param cCampo, characters, campo para troca
@param cCondTroca, characters, condição para realizar a troca(opcional)
@param xValor, qualquer, conteúdo
@example
(examples)
@see (links_or_references)
/*/
Static Function TrocaX3Ordem(cCampo, cCondTroca, xValor)
	TrocaX3(cCampo,"X3_ORDEM", cCondTroca, xValor)
Return

Static Function TrocaX3(cCampo, cCampoDest, cCondTroca, xValor)
	Default cCondTroca := ""
	If SX3->(dbSeek(PadR(cCampo,LEN(SX3->X3_CAMPO))))
		If Empty(cCondTroca) .Or. UPPER(AllTrim(SX3->(FieldGet(FieldPos(cCampoDest))))) == UPPER(AllTrim(cCondTroca))
			aDadosSX3 := {} //inicializando o array
			
			aAdd( aDadosSX3, { { cCampo }, { { cCampoDest, xValor } } } )
	    
			GFEEngSx3( aDadosSX3 ) //Função que executa a macro para atualizar dados no dicionário (SX3).
		EndIf
	EndIf
Return

/*/{Protheus.doc} BuscaCalcGW3
	FIX para buscar os cálculos correspondentes ao documento de frete e preencher os novos campos na tabela GWF.
@author leonardo.jimenez
@since 15/08/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
Static Function BuscaCalcGW3() 
	
	Local cQuery    := ""
	Local cUltDoc   := ""
	Local cAlias    := GetNextAlias()
	Local cVLCNPJ :=  SuperGetMV('MV_VLCNPJ',,'1')
	
    dbSelectArea("GW0")
	GW0->(dbSetOrder(1))//GW0_FILIAL+GW0_TABELA+GW0_CHAVE
	
	If (GWF->(FieldPos("GWF_CDESP")) = 0 .And. GWF->(FieldPos("GWF_EMISDF")) = 0 .And. GWF->(FieldPos("GWF_SERDF")) = 0 .And. GWF->(FieldPos("GWF_NRDF")) = 0 .And. GWF->(FieldPos("GWF_DTEMDF")) = 0) ;
	   .OR. GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("RUPGFE", TamSX3("GW0_TABELA")[1]) + PadR("RUPGFE002", TamSX3("GW0_CHAVE")[1])) )
		Conout('[RUP_GFE] - Não há necessidade de atualização')
		Return .F.
	EndIf

	dbSelectArea("GW0")
	GW0->(dbSetOrder(1))//GW0_FILIAL+GW0_TABELA+GW0_CHAVE
	
		cQuery := " SELECT DISTINCT GWF.R_E_C_N_O_ RECNOGWF, GWF_NRCALC, GWF_TRANSP, GW4_TPDC, GW4_EMISDC, GW4_SERDC, GW4_NRDC,  "
		cQuery += "   GU3A.GU3_IDFED AS GU3A_IDFED, GU3B.GU3_IDFED AS GU3B_IDFED, GW3.GW3_CDESP, GW3.GW3_EMISDF, GW3.GW3_SERDF, GW3.GW3_NRDF, GW3.GW3_DTEMIS "  
		cQuery += "   FROM "+RetSqlName('GW4')+" GW4 "
		cQuery += "  INNER JOIN "+RetSqlName('GW3')+" GW3 ON "
		cQuery += "        GW4.GW4_FILIAL = GW3.GW3_FILIAL "
		cQuery += "    AND GW4.GW4_EMISDF = GW3.GW3_EMISDF "
		cQuery += "    AND GW4.GW4_CDESP  = GW3.GW3_CDESP  "
		cQuery += "    AND GW4.GW4_SERDF  = GW3.GW3_SERDF  "
		cQuery += "    AND GW4.GW4_NRDF   = GW3.GW3_NRDF   "
		cQuery += "    AND GW4.GW4_DTEMIS = GW3.GW3_DTEMIS "
		cQuery += "  INNER JOIN "+RetSqlName('GU3')+" GU3A ON (GU3A.GU3_FILIAL = '" + xFilial("GU3") + "' AND GU3A.GU3_CDEMIT = GW3.GW3_EMISDF AND GU3A.D_E_L_E_T_ = ' ') "
		cQuery += "  INNER JOIN "+RetSqlName('GWH')+" GWH"
		cQuery += "     ON GWH.GWH_FILIAL = GW4.GW4_FILIAL"
		cQuery += "    AND GWH.GWH_CDTPDC = GW4.GW4_TPDC"
		cQuery += "    AND GWH.GWH_EMISDC = GW4.GW4_EMISDC"
		cQuery += "    AND GWH.GWH_SERDC  = GW4.GW4_SERDC"
		cQuery += "    AND GWH.GWH_NRDC   = GW4.GW4_NRDC"
		cQuery += "    AND GWH.D_E_L_E_T_ = ' '"
		cQuery += "  INNER JOIN "+RetSqlName('GWF')+" GWF "
		cQuery += "     ON GWF.GWF_FILIAL = GWH_FILIAL "
		cQuery += "    AND GWF.GWF_NRCALC = GWH_NRCALC "
		cQuery += "    AND GWF.GWF_TPCALC = GW3.GW3_TPDF "
		cQuery += "    AND GWF.GWF_CDESP  = '"+Space(TamSX3("GWF_CDESP")[1])+"'"
		cQuery += "    AND GWF.GWF_EMISDF = '"+Space(TamSX3("GWF_EMISDF")[1])+"'"
		cQuery += "    AND GWF.GWF_SERDF  = '"+Space(TamSX3("GWF_SERDF")[1])+"'"
		cQuery += "    AND GWF.GWF_NRDF   = '"+Space(TamSX3("GWF_NRDF")[1])+"'"
		cQuery += "    AND GWF.GWF_DTEMDF = '"+Space(TamSX3("GWF_DTEMDF")[1])+"'"
		If cVLCNPJ == "1"
			cQuery += " AND GWF.GWF_TRANSP = GW3.GW3_EMISDF "
		EndIf
		cQuery += "    AND GWF.D_E_L_E_T_ = ' '"
		cQuery += "  INNER JOIN "+RetSqlName('GU3')+" GU3B ON (GU3B.GU3_FILIAL = '" + xFilial("GU3") + "' AND GU3B.GU3_CDEMIT = GWF.GWF_TRANSP AND GU3B.D_E_L_E_T_ = ' ') "
		cQuery += "    WHERE GW4.D_E_L_E_T_ = ' '"
		cQuery += "	 AND GW3.GW3_SIT IN ('2','3','4') "
		cQuery += "	 AND GW3.D_E_L_E_T_ = ' ' "
		cQuery += "    ORDER BY GW4_TPDC, GW4_EMISDC, GW4_SERDC, GW4_NRDC, GWF_NRCALC"
		cQuery := ChangeQuery(cQuery)
		Conout(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAlias,.F.,.T.)
		
		cUltDoc := ""
		While (cAlias)->(!EoF())
			If cUltDoc != (cAlias)->(GW4_TPDC+GW4_EMISDC+GW4_SERDC+GW4_NRDC)
				If cVLCNPJ == "1" .Or. SubStr((cAlias)->GU3A_IDFED, 1, 8) == SubStr((cAlias)->GU3B_IDFED, 1, 8)
					cUltDoc := (cAlias)->(GW4_TPDC+GW4_EMISDC+GW4_SERDC+GW4_NRDC)
					GWF->(dbGoTo((cAlias)->RECNOGWF))
					RecLock("GWF",.F.)
					GWF->GWF_CDESP := (cAlias)->GW3_CDESP  
					GWF->GWF_EMISDF:= (cAlias)->GW3_EMISDF 
					GWF->GWF_SERDF := (cAlias)->GW3_SERDF  
					GWF->GWF_NRDF  := (cAlias)->GW3_NRDF   
					GWF->GWF_DTEMDF:= SToD((cAlias)->GW3_DTEMIS)  
					Conout('[RUP_GFE] - Doc. Frete ' + (cAlias)->GW3_CDESP  + (cAlias)->GW3_EMISDF + (cAlias)->GW3_EMISDF + (cAlias)->GW3_SERDF + (cAlias)->GW3_NRDF + (cAlias)->GW3_DTEMIS + ' relacionado ao calculo ' + GWF->GWF_NRCALC) 
					MsUnlock("GWF")
				EndIf
			EndIF	
			(cAlias)->(dbSkip())
		EndDo
		(cAlias)->(dbCloseArea()) 
		IF !GW0->( dbSeek(Space(Len(xFilial("GW0"))) + PadR("RUPGFE", TamSX3("GW0_TABELA")[1]) + PadR("RUPGFE002", TamSX3("GW0_CHAVE")[1])) )
			RecLock("GW0", .T.)
				GW0->GW0_TABELA := "RUPGFE"
				GW0->GW0_CHAVE  := "RUPGFE002"
				GW0->GW0_CHAR01 := GetComputerName()
				GW0->GW0_DATA01 := Date()
			GW0->( MSUnlock() )
		EndIf
	
Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} GFEEngSx3()
Função que executa a macro de ajuste de conteúdo de campos do dicionário
referente ao arquivo SX3.

@author  Elynton Fellipe Bazzo
@since   15/05/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEEngSx3( aDados )

	If Len( aDados ) > 0
		cFunEng  := "EngSX3" + SubStr( GetRpoRelease(),4,1 ) + SubStr( GetRpoRelease(),7,2 ) //monta a macro
		
		If FindFunction( cFunEng )
			cFunEng := cFunEng + "( aDados )" //monta a macro
			&cFunEng //Executa a macro
		Else
			conout("Função " + cFunEng + " não encontrada no rpo.")
		EndIf
	EndIf
	
Return
