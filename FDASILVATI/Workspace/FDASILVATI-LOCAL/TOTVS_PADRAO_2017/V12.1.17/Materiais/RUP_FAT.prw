#Include 'Protheus.ch'

#Define	DF_SX3_CPO				1
#Define	DF_SX3_CONTEUDO		2

//------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_FAT()
Funções de compatibilização e/ou conversão de dados para as tabelas do sistema.
@sample		RUP_FAT("12", "2", "003", "005", "BRA")
@param		cVersion	- Versão do Protheus 
@param		cMode		- Modo de execução		- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param		cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param		cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param		cLocaliz	- Localização (país)	- Ex. "BRA"
@return		Nil
@author		Serviços & CRM
@since		06/08/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function RUP_FAT( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

Local aArea		:= {}
Local aAreaSX3	:= {}
Local aSX3Ordem	:= {}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_ORDEM do dicionário SX3 conforme o padrão do AtuSX.
Local aSX3Pict	:= {}	//---	Array que irá conter a relação dos campos e seus respectivos conteúdos de configuração para o X3_PICTURE do dicionário SX3 conforme o padrão do AtuSX.
Local nTamX3CPO	:= 0
Local nQtdX3Loop	:= 0
Local nInd1		:= 0

//-- Regra geral : só executar atualização quando release de partida diferente do release de chegada 
If !( cRelStart == cRelFinish )

	If ( cVersion == "12" )	
		
	EndIf
		
EndIf

If cVersion == "12" .AND. cRelStart == "017" .AND. cRelFinish == "017"
	//---	Atualizações vigentes para os Releases 017/018/019.
	If	FindFunction("CRMXPICTEL")
		aArea		:= GetArea()
		aAreaSX3	:= SX3->(GetArea())
		nTamX3CPO	:= Len(SX3->X3_CAMPO)

		SX3->(DbSetOrder(2)) // X3_CAMPO
		If	SX3->(DbSeek(PadR("AC8_CEL", nTamX3CPO)))
			aAdd(aSX3Ordem,{"AC8_CEL",    "09"})
			aAdd(aSX3Ordem,{"AC8_FAX",    "10"})
			aAdd(aSX3Ordem,{"AC8_FCOM1",  "11"})
			aAdd(aSX3Ordem,{"AC8_FCOM2",  "12"})
			aAdd(aSX3Ordem,{"AC8_EMAIL",  "13"})
			aAdd(aSX3Ordem,{"AC8_CARGO",  "14"})
			aAdd(aSX3Ordem,{"AC8_DCARGO", "15"})
			aAdd(aSX3Ordem,{"AC8_ATIVO",  "16"})
			aAdd(aSX3Ordem,{"AC8_ULTCON", "17"})

			//Atualiza a configuração do X3_ORDEM do dicionário SX3 para os campos relacionados...
			nQtdX3Loop	:= Len(aSX3Ordem)
			For		nInd1 := 1 to nQtdX3Loop
				If	SX3->(DbSeek(PadR(aSX3Ordem[nInd1,DF_SX3_CPO], nTamX3CPO)))
					If	SX3->X3_ORDEM <> aSX3Ordem[nInd1, DF_SX3_CONTEUDO]
						SX3->(RecLock("SX3",.F.))
						SX3->X3_ORDEM		:=	aSX3Ordem[nInd1, DF_SX3_CONTEUDO]
						SX3->(MSUnlock())
					EndIf
				EndIf
			Next	nInd1

			aAdd(aSX3Pict,{"AC8_FONE",   "@R 999999999999999"})
			aAdd(aSX3Pict,{"AC8_CEL",    "@R 999999999999999"})
			aAdd(aSX3Pict,{"AC8_FAX",    "@R 999999999999999"})
			aAdd(aSX3Pict,{"AC8_FCOM1",  "@R 999999999999999"})
			aAdd(aSX3Pict,{"AC8_FCOM2",  "@R 999999999999999"})
			aAdd(aSX3Pict,{"U5_FONE",    "@R 999999999999999"})
			aAdd(aSX3Pict,{"U5_CELULAR", "@R 999999999999999"})
			aAdd(aSX3Pict,{"U5_FAX",     "@R 999999999999999"})
			aAdd(aSX3Pict,{"U5_FCOM1",   "@R 999999999999999"})
			aAdd(aSX3Pict,{"U5_FCOM2",   "@R 999999999999999"})

			nQtdX3Loop	:= Len(aSX3Pict)
			For		nInd1 := 1 to nQtdX3Loop
				If	SX3->(DbSeek(PadR(aSX3Pict[nInd1,DF_SX3_CPO], nTamX3CPO)))
					If	AllTrim(SX3->X3_PICTURE) <> AllTrim(aSX3Pict[nInd1, DF_SX3_CONTEUDO])
						SX3->(RecLock("SX3",.F.))
						SX3->X3_PICTURE	:=	aSX3Pict[nInd1, DF_SX3_CONTEUDO]
						SX3->(MSUnlock())
					EndIf
				EndIf
			Next	nInd1
		EndIf

		RestArea(aAreaSX3)
		RestArea(aArea)
	EndIf
EndIf

IF findfunction("RUP_ARG12114") .and.  cPaisLoc == "ARG"
	RUP_ARG12114(cVersion, cMode, cRelStart, cRelFinish, cLocaliz) //Estabilizacion Argentina 12.1.14, creación de campos de impuestos  A-Z
ENDIF

//--- Liberação memória dos arrays conforme boas práticas FrameWork	
aSize(aSX3Ordem,0)
aSize(aSX3Pict,0)
aSize(aAreaSX3,0)
aSize(aArea,0)

aSX3Ordem	:= NIL
aSX3Pict	:= NIL
aAreaSX3	:= NIL
aArea		:= NIL
Return Nil
