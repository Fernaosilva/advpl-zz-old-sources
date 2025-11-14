#Include 'Protheus.ch'
/*{Protheus.doc}
Função de compatibilização do release incremental.
Função chamada apartir da rotina RUP_AGR*/
Function RUP_UBS( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )


	//Correção do X3
	AjustaSX3()
	
	//Correção do X2
	AjustaSX2()
	
Return  Nil

Static Function AjustaSX3()
	//Atualiza tamanho 	
	DbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	
	If SX3->(dbSeek('NPX_CODPRO'))
		If SX3->X3_CBOX != ''
			RecLock("SX3")
			SX3->X3_CBOX := ''
			MSUnlock("SX3")
			conout("[RUP_AGR] Alterando a propriedade Combo Box para NPX_CODPRO .")
		EndIf
	EndIf
			
	//Permite a edição do campo
	If SX3->(dbSeek('NKT_CONDPG'))
		If SX3->X3_VISUAL != 'A'
			RecLock("SX3")
			SX3->X3_VISUAL := 'A'
			MSUnlock("SX3")
		EndIf
	EndIf
	
	//Altera a aba do campo
	If SX3->(dbSeek('NKT_TPPARD'))
		If SX3->X3_FOLDER != '1'
			RecLock("SX3")
			SX3->X3_FOLDER := '1'
			MSUnlock("SX3")
		EndIf
	EndIf
			
Return

Static Function AjustaSX2()

	DbSelectArea("SX2")
	SX2->(dbSetOrder(1))
	
	//Altera o compartilhamento da tabela NJ5 para exclusivo.
	If SX2->(DbSeek('NJ5'))
		If SX2->X2_MODO != 'E'
			RecLock("SX2")
			SX2->X2_MODO := 'E'
			MsUnlock("SX2")
		EndIf
	EndIf
	
Return