#INCLUDE 'PROTHEUS.CH' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0034()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
  aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
  aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help
AAdd( aRet, 'WMSU0034')
AAdd( aRet, 'Criação de campos para otimização de cálculo de distância entre endereços.')
AAdd( aRet, 'TUMKOK')
AAdd( aRet, '')
AAdd( aRet, {;
             {'Criação de campos para otimização de cálculo de distância entre endereços.'};
            })

Return (aRet)


//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3 := {}

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '23'                                                     ,; //X3_ORDEM
   'BE_VALNV1'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv1'                                               ,; //X3_TITULO
   'Vl. Niv1'                                               ,; //X3_TITSPA
   'Vl. Niv1'                                               ,; //X3_TITENG
   'Valor Nivel 1'                                          ,; //X3_DESCRIC
   'Valor Nivel 1'                                          ,; //X3_DESCSPA
   'Valor Nivel 1'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '24'                                                     ,; //X3_ORDEM
   'BE_VALNV2'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv2'                                               ,; //X3_TITULO
   'Vl. Niv2'                                               ,; //X3_TITSPA
   'Vl. Niv2'                                               ,; //X3_TITENG
   'Valor Nivel 2'                                          ,; //X3_DESCRIC
   'Valor Nivel 2'                                          ,; //X3_DESCSPA
   'Valor Nivel 2'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '25'                                                     ,; //X3_ORDEM
   'BE_VALNV3'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv3'                                               ,; //X3_TITULO
   'Vl. Niv3'                                               ,; //X3_TITSPA
   'Vl. Niv3'                                               ,; //X3_TITENG
   'Valor Nivel 3'                                          ,; //X3_DESCRIC
   'Valor Nivel 3'                                          ,; //X3_DESCSPA
   'Valor Nivel 3'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '26'                                                     ,; //X3_ORDEM
   'BE_VALNV4'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv4'                                               ,; //X3_TITULO
   'Vl. Niv4'                                               ,; //X3_TITSPA
   'Vl. Niv4'                                               ,; //X3_TITENG
   'Valor Nivel 4'                                          ,; //X3_DESCRIC
   'Valor Nivel 4'                                          ,; //X3_DESCSPA
   'Valor Nivel 4'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '27'                                                     ,; //X3_ORDEM
   'BE_VALNV5'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv5'                                               ,; //X3_TITULO
   'Vl. Niv5'                                               ,; //X3_TITSPA
   'Vl. Niv5'                                               ,; //X3_TITENG
   'Valor Nivel 5'                                          ,; //X3_DESCRIC
   'Valor Nivel 5'                                          ,; //X3_DESCSPA
   'Valor Nivel 5'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

aAdd( aSX3, { ;
   'SBE'                                                    ,; //X3_ARQUIVO
   '28'                                                     ,; //X3_ORDEM
   'BE_VALNV6'                                              ,; //X3_CAMPO
   'N'                                                      ,; //X3_TIPO
   30                                                       ,; //X3_TAMANHO
   0                                                        ,; //X3_DECIMAL
   'Vl. Niv6'                                               ,; //X3_TITULO
   'Vl. Niv6'                                               ,; //X3_TITSPA
   'Vl. Niv6'                                               ,; //X3_TITENG
   'Valor Nivel 6'                                          ,; //X3_DESCRIC
   'Valor Nivel 6'                                          ,; //X3_DESCSPA
   'Valor Nivel 6'                                          ,; //X3_DESCENG
   '@E 999,999,999,999,999'                                 ,; //X3_PICTURE
   ''                                                       ,; //X3_VALID
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +   ;
   Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)     ,; //X3_USADO
   ''                                                       ,; //X3_RELACAO
   ''                                                       ,; //X3_F3
   1                                                        ,; //X3_NIVEL
   Chr(154) + Chr(192)                                      ,; //X3_RESERV
   ''                                                       ,; //X3_CHECK
   ''                                                       ,; //X3_TRIGGER
   'S'                                                      ,; //X3_PROPRI
   'N'                                                      ,; //X3_BROWSE
   ''                                                       ,; //X3_VISUAL
   ''                                                       ,; //X3_CONTEXT
   ''                                                       ,; //X3_OBRIGAT
   ''                                                       ,; //X3_VLDUSER
   ''                                                       ,; //X3_CBOX
   ''                                                       ,; //X3_CBOXSPA
   ''                                                       ,; //X3_CBOXENG
   ''                                                       ,; //X3_PICTVAR
   ''                                                       ,; //X3_WHEN
   ''                                                       ,; //X3_INIBRW
   ''                                                       ,; //X3_GRPSXG
   '3'                                                      ,; //X3_FOLDER
   'S'                                                      ,; //X3_PYME
   'N'                                                      ,; //X3_ORTOGRA
   'N'                                                      }) //X3_IDXFLD

Return aSX3

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| UpdAtuEnd()})

Return aRot

//----------------------------------------------------------------------------------
/*/{Protheus.doc} UpdAtuEnd
Atualiza os novos campos da tabela de endereços com os valores correspondentes.

@author  Guilherme A. Metzger
@since   16/02/2016
@version 1.0
/*/
//----------------------------------------------------------------------------------
Static Function UpdAtuEnd()
Local aAreaSM0   := SM0->(GetArea())
Local cEmpresa   := ''
Local lFirstFil  := .T.
Local cFilSBE    := ''
Local cQuery     := ''
Local cAliasMax  := ''
Local cAliasSBE  := ''
Local nMaxSBE    := 0
Local nIniTran   := 0
Local nMaxTran   := 5000
Local aValNiv    := {}
Local cTexto     := ''
Local cTamCodCfg := Space(TamSx3("BE_CODCFG" )[1])
Local cTamCodZon := Space(TamSx3("BE_CODZON" )[1])
Local cTamEstFis := Space(TamSx3("BE_ESTFIS" )[1])

	// Recuperando a empresa atual posicionada na SM0
	cEmpresa := SM0->M0_CODIGO

	// Deve percorrer todas as filiais da empresa
	SM0->(DbSetOrder(1))
	SM0->(DbSeek(cEmpresa))

	While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa

		// Preparando o ambiente para processar esta filial
		RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,'WMS',FunName(),{'SBE'})
		conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)

		DbSelectArea('SBE') // Força a abertura da tabela
		cFilSBE := xFilial('SBE')

		If lFirstFil .Or. !Empty(cFilSBE)

			cQuery := "SELECT MAX(R_E_C_N_O_) RECNOSBE FROM "+RetSqlName('SBE')+" WHERE BE_FILIAL ='"+cFilSBE+"'"
			cQuery := ChangeQuery(cQuery)
			cAliasMax := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasMax,.F.,.T.)
			nMaxSBE := (cAliasMax)->RECNOSBE
			nMaxSBE := Iif(nMaxSBE == Nil,0,nMaxSBE)
			(cAliasMax)->(DbCloseArea())

			nIniTran := 0

			While nIniTran <= nMaxSBE

				conout("Processando SBE > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				//Início da transação
				BeginTran()

				conout("Criando a tabela auxiliar SBE")
				conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				cQuery := "SELECT BE_CODCFG, BE_LOCALIZ, R_E_C_N_O_ RECNOSBE"
				cQuery +=  " FROM "+RetSqlName('SBE')+" SBE"
				cQuery += " WHERE BE_FILIAL  = '"+cFilSBE+"'"
				cQuery +=   " AND BE_CODCFG  <> '"+cTamCodCfg+"'"
				cQuery +=   " AND BE_CODZON  <> '"+cTamCodZon+"'"
				cQuery +=   " AND BE_ESTFIS  <> '"+cTamEstFis+"'"
				cQuery +=   " AND R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
				cQuery +=   " AND R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
				cQuery +=   " AND BE_VALNV1  = 0"
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasSBE := GetNextAlias()
				DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSBE,.F.,.T. )

				While !(cAliasSBE)->(Eof())
					aValNiv := DLXCfgEnd((cAliasSBE)->BE_CODCFG, (cAliasSBE)->BE_LOCALIZ)
					If Len(aValNiv) > 0
						SBE->(DbGoTo((cAliasSBE)->RECNOSBE))
						RecLock("SBE",.F.)
						SBE->BE_VALNV1 := Iif(Len(aValNiv)>0,Val(Str(aValNiv[1,1])),0)
						SBE->BE_VALNV2 := Iif(Len(aValNiv)>1,Val(Str(aValNiv[2,1])),0)
						SBE->BE_VALNV3 := Iif(Len(aValNiv)>2,Val(Str(aValNiv[3,1])),0)
						SBE->BE_VALNV4 := Iif(Len(aValNiv)>3,Val(Str(aValNiv[4,1])),0)
						SBE->BE_VALNV5 := Iif(Len(aValNiv)>4,Val(Str(aValNiv[5,1])),0)
						SBE->BE_VALNV6 := Iif(Len(aValNiv)>5,Val(Str(aValNiv[6,1])),0)
						SBE->(MsUnlock())
					EndIf
					(cAliasSBE)->(DbSkip())
				EndDo
				(cAliasSBE)->(DbCloseArea())

				conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

				// Incrementa variável de controle
				nIniTran += nMaxTran

				//Fim da transação
				EndTran()
			EndDo


		EndIf

		lFirstFil := .F.
		SM0->(DbSkip())

	EndDo

	cTexto := 'Realizada a atualização dos valores dos novos campos.'

RestArea(aAreaSM0)
Return cTexto