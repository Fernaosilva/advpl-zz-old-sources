#Include 'Protheus.ch'
#Include "Topconn.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} RUP_MNT
Função exemplo de compatibilização do release incremental. Esta função é relativa ao módulo Manutenção de Ativos.
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA.
Ex: para o módulo SIGAMNT criar a função RUP_MNT

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país) Ex: BRA

@Author Tainã Alberto Cardoso
@since 17/09/2015
@version P12
/*/
//-------------------------------------------------------------------
Function RUP_MNT( cVersion, cMode, cRelStart, cRelFinish, cLocaliz )

        Local cQuery     := ""
        Local aRegDelSX9 := ""
        Local lFrota     := ""
        Local _cGetDB    := ""
        Local nTamTT8    := ""

        //Trativa para quando executado ambiente TOTVS PDV
        #IFDEF TOP
            aRegDelSX9 := {}
            lFrota     := GetNewPar("MV_NGMNTFR","N") == "S"
            _cGetDB    := TcGetDb()
            nTamTT8    := TAMSX3("TT8_TIPO")[1]

            ConOut("Executar RUP")
            // Regra geral : só executar atualização quando release de partida diferente do release de chegada
            // A decisão, no entanto, cabe ao desenvolvedor
            // A decisão de executar ou não pode estar condicionada a outros fatores

            //If !( cRelStart == cRelFinish )

                //ConOut( "Executei o update do faturamento")
                //ConOut( "Modo - " + If( cMode == "1", "Grupo de empresas", "Grupo de empresas + filial" ) )
                //ConOut( "Grupo de empresas " + cEmpAnt )   // cEmpAnt está disponível
                //ConOut( "Localização (país) " + cLocaliz ) // Pode-se tomar decisões baseado no país

                //If cMode == "2"
                    // Através do controle de cModo, é possível escolher entre processos que devem rodar para
                    // todo o grupo de empresa ( cModo = 1 ) ou processos que serão disparados por grupo + filial
                    // Ambas as opções serão executadas cabendo ao desenvolvedor escolher
                    //ConOut( "Filial " + cFilAnt )	// cFilAnt está disponível
                //EndIf

                // A versão é passada ( Ex "12" ) e pode ser necessária no futuro
                //ConOut( "Versão - " + cVersion )

                // Os releases de partida (início) e chegada (fim) são no formato caractere com 3 dígitos.
                // Exemplo : 001, 003

                //ConOut( "Release de partida - " + cRelStart )
                //ConOut( "Release de chegada - " + cRelFinish )

				//Ajustes de base do NGUPDATE, alterações realizadas de Update's da versão 11.

				//TTD_SEQFAM
				cQuery := " UPDATE "
				cQuery += RetSqlName("TTD")+" "
				cQuery += " SET TTD_SEQFAM = '001' "
				cQuery += " WHERE TTD_SEQFAM =  ' ' "
				TcSqlExec(cQuery)

				//TTE_SEQFAM
				cQuery := " UPDATE "
				cQuery += RetSqlName("TTE")+" "
				cQuery += " SET TTE_SEQFAM = '001' "
				cQuery += " WHERE TTE_SEQFAM = ' ' "
				TcSqlExec(cQuery)

				//TAF_SITNIV
				cQuery := "UPDATE "
				cQuery += RetSqlName("TAF") + " "
				cQuery += "SET TAF_SITNIV = '1' "
				cQuery += "WHERE TAF_SITNIV = ' ' "
				TcSqlExec(cQuery)

				//TZ5_ATIVO
				cQuery := "UPDATE "
				cQuery += RetSqlName("TZ5")+" "
				cQuery += "SET TZ5_ATIVO = '1' "
				cQuery += "WHERE TZ5_ATIVO = ' ' "
				TcSqlExec(cQuery)

                // Aqui escolhi processar alguma coisa release 004 ou maior

                If cRelFinish >= "004"

                    //Alteração rodada por Grupo de Empresas
                    If cMode == "1" .And. lFrota

                        // Alteração de novo campo criado na ST6, valor padrão '1'
                        cQuery := " UPDATE " + RetSQLName("ST6")
                        cQuery += " SET T6_SINCRON = '1'"
                        cQuery += " WHERE D_E_L_E_T_ <> " + ValToSql("*")
                        cQuery += "   AND T6_SINCRON = ' ' "

                        TcSqlExec( cQuery )

                        // Alteração de novo campo criado na ST9, valor padrão '2' (Nao)
                        cQuery := " UPDATE " + RetSQLName("ST9")
                        cQuery += " SET T9_PARTEDI = '2'"
                        cQuery += " WHERE D_E_L_E_T_ <> " + ValToSql("*")
                        cQuery += "   AND T9_PARTEDI = ' ' "

                        TcSqlExec( cQuery )

                        //Adiciona relacionamentos incorretos no array para exclusão
                        aAdd( aRegDelSX9, { 'TTB', 'TTC', 'TTB_CDSINT', 'TTC_ ORDEM+TTC_CDSINT' } )
                        aAdd( aRegDelSX9, { 'TT9', 'TPM', 'TT9_TAREFA', 'TPM_DEPEND' } )
                        aAdd( aRegDelSX9, { 'TT9', 'TPM', 'TT9_TAREFA', 'TPM_TAREFA' } )
                        aAdd( aRegDelSX9, { 'TT9', 'STM', 'TT9_TAREFA', 'TM_DEPENDE' } )
                        aAdd( aRegDelSX9, { 'TT9', 'STM', 'TT9_TAREFA', 'TM_TAREFA' } )

                    EndIf
                EndIf

                If cRelFinish >= "007"

                    //Alteração rodada por Grupo de Empresas
                    If cMode == "1"

                        //-------------------------------------------------------------------
                        // [Início] Inicialização dos campos criados no Construção Civil
                        //-------------------------------------------------------------------

                        //Inicializa campos T9_PROPRIE e T9_LUBRIFI
                        If NGCADICBASE('T9_LUBRIFI','A','ST9',.F.) .And. lFrota
                            ConOut("Entrou na verificação do Construção Civil - Vai Atualizar Base")
                            cQuery := " UPDATE " + RetSQLName("ST9")
                            cQuery += " SET T9_PROPRIE = '1',"
                            cQuery += " 	T9_LUBRIFI = '1'
                            cQuery += " WHERE D_E_L_E_T_ <> " + ValToSql("*")
                            cQuery += "   AND T9_PROPRIE = ' ' "
                            cQuery += "   AND T9_LUBRIFI = ' ' "

                            TCSqlExec( cQuery )

                            //ConOut('Atualização do campo T9_PROPRIE realizada. Grupo de empresas: ' + cEmpAnt)
                            //ConOut('Atualização do campo T9_LUBRIFI realizada. Grupo de empresas: ' + cEmpAnt)

                            //Inicializa o campo TTA_ORIGEM
                            cQuery := " UPDATE " + RetSQLName("TTA")
                            cQuery += " SET TTA_ORIGEM = 'MNTA656'"
                            cQuery += "	WHERE D_E_L_E_T_ <> " + ValToSql("*")
                            cQuery += "		AND TTA_ORIGEM = ' ' "

                            TCSqlExec( cQuery )
                        EndIf
                        //ConOut('Atualização do campo TTA_ORIGEM realizada. Grupo de empresas: ' + cEmpAnt)

                        //-------------------------------------------------------------------
                        // [Fim] Inicialização dos campos criados no Construção Civil
                        //-------------------------------------------------------------------
                    EndIf
                EndIf

                //-------------------------------------------------------------------
                //Realiza exclusão forçada de relacionamentos com problema no AtuSX.
                //-------------------------------------------------------------------
                If cMode == '1'
                    fDeleteSX9( aRegDelSX9 )
                EndIf

                // Release 007 ou maior
                If cRelFinish >= "007"
                    If NGCADICBASE('T6_CATBEM','A','ST6',.F.) .And. lFrota
                        // Novo campo de local de estoque no cadastro de pneus
                        If _cGetDB == "ORACLE"
                            fUpdateST9()
                        Else
                            cQuery := " UPDATE ST9"
                            cQuery += "    SET ST9.T9_LOCPAD = TQZ.TQZ_ALMOX "
                            cQuery += "   FROM " + RetSqlName( "ST9" ) + " ST9 "
                            cQuery += "  INNER JOIN " + RetSqlName( "TQZ" ) + " TQZ "
                            cQuery += "     ON ST9.T9_FILIAL  = TQZ.TQZ_FILIAL "
                            cQuery += "    AND ST9.T9_CODBEM  = TQZ.TQZ_CODBEM "
                            cQuery += "  WHERE ST9.D_E_L_E_T_ <> " + ValToSql( "*" )
                            cQuery += "    AND TQZ.D_E_L_E_T_ <> " + ValToSql( "*" )
                            cQuery += "    AND TQZ.R_E_C_N_O_ = ( SELECT MAX(TQZ2.R_E_C_N_O_) "
                            cQuery += "                             FROM " + RetSqlName( "TQZ" ) + " TQZ2 "
                            cQuery += "                            WHERE TQZ2.TQZ_FILIAL = TQZ.TQZ_FILIAL "
                            cQuery += "                              AND TQZ2.TQZ_CODBEM = TQZ.TQZ_CODBEM "
                            cQuery += "                              AND TQZ2.D_E_L_E_T_ <> "+ ValToSql("*") +" ) "
                            TcSqlExec( cQuery )
                        EndIf
                    EndIf
                EndIf

                // Release 12.1.16 ou maior
                If cRelFinish >= "016"
                    If NGCADICBASE("TPE_SITUAC","A","TPE",.F.)
                        // Nova opção do campo Tipo Usuário (TPE_SITUAC)
                        cQuery := " UPDATE " + RetSQLName("TPE")
                        cQuery += "    SET TPE_SITUAC  = '1' "
                        cQuery += "  WHERE D_E_L_E_T_ <> " + ValToSql("*")
                        cQuery += "    AND TPE_SITUAC  = ' ' "

                        TcSqlExec( cQuery )
                    EndIf
                EndIf

                // Release 017 ou maior
                If cRelFinish >= "017"
                    If NGCADICBASE("TT8_TIPO","A","TT8",.F.)
                        // Nova opção do campo Tipo Combustivel (TT8_TIPO)
                        cUpdate := " UPDATE " + RetSQLName("TT8")
                        cUpdate += " SET TT8_TIPO = '1' "
                        cUpdate += " WHERE "
                        cUpdate += " D_E_L_E_T_ <> " + ValToSql("*")
                        cUpdate += " AND TT8_TIPO = '"+ Space(nTamTT8)+ "'"

                        TcSqlExec(cUpdate)
                    EndIf
                EndIf

        #ENDIF

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} fDeleteSX9
Realiza exclusão forçada de uma lista pré-determinada de relacionamentos.

@param aRegDelSX9 - Onde: [1] Domínio (X9_DOM)
							 [2] Contra-Domínio (X9_CDOM)
							 [3] Expressão Domínio (X9_EXPDOM)
							 [4] Expressão Contra-Domínio (X9_EXPCDOM)

@sample fDeleteSX9( aRegDelSX9 )

@obs A remoção forçada é realizada quando um relacionamento incorreto é removido
do AtuSX pela equipe do Framework (esse pedido é feito por e-mail indicando qual
o relacionamento a ser excluído). Esse tipo de remoção é necessário pois o núcleo
do UPDDISTR não deleta informações já existentes, então temos que fazer isso
manualmente. Ex:

- Até o release 12.1.4 o relacionamento entre as tabelas TT9 x STM existia. No
release 12.1.5 do AtuSX solicitamos a exclusão deste relacionamento por estar
incorreto. Caso alguém resolva migrar do release 12.1.4 para 12.1.7 (atual),
ele ainda terá o relacionamento no dicionário pois embora o relacionamento não
exista mais, o UPDDISTR não o removeu.

@author Pedro Henrique Soares de Souza
@since 03/11/2015
/*/
//------------------------------------------------------------------------------
Static Function fDeleteSX9( aRegDelSX9 )

	Local aAreaOld := GetArea()
	Local nSX9		 := 0

	If Len(aRegDelSX9) > 0

		dbSelectArea("SX9")
		dbSetOrder(1)

		For nSX9 := 1 To Len(aRegDelSX9)

			If dbSeek( aRegDelSX9[nSX9, 1] )

				While SX9->( !EoF() ) .And. AllTrim( SX9->X9_DOM ) == aRegDelSX9[nSX9, 1]

					If AllTrim( SX9->X9_CDOM ) == aRegDelSX9[nSX9, 2] .And.;
						AllTrim( SX9->X9_EXPDOM ) == aRegDelSX9[nSX9, 3] .And.;
						AllTrim( SX9->X9_EXPCDOM ) == aRegDelSX9[nSX9, 4]

						SX9->( RecLock('SX9', .F.) )
						SX9->( dbDelete() )
						SX9->( MsUnLock() )

					EndIf

					SX9->( dbSkip() )
				EndDo

			EndIf

		Next nSX9

	EndIf

	RestArea( aAreaOld )

Return Nil
//------------------------------------------------------------------------------
/*/{Protheus.doc} fUpdateST9
Realiza UPDATE com InnerJoin na ST9 em bancos Oracle.

Devido a dificuldade de fazer esse tipo de execução, foi alterada a lógica
para procurar o RECNO da ST9 que deve ser alterado, bem como o TQZ_ALMOX que
irá substitui o T9_LOCPAD.

Dessa forma a tabela temporaria (cAliasQry) será percorrida utilizando o RECNO para
pesquisar o registro na ST9 e utilizando o ALMOX para dar update na mesma.

@sample fDeleteSX9( aRegDelSX9 )
@author Maicon André Pinheiro
@since 28/11/2016
/*/
//------------------------------------------------------------------------------
Static Function fUpdateST9()

	Local cQuery    := ""
	Local cAliasQry := GetNextAlias()
	Local aAreaQRY  := {}

	cQuery := "SELECT ST9.R_E_C_N_O_ AS RECNO, TQZ.TQZ_ALMOX AS ALMOX "
	cQuery += "  FROM " + RetSqlName( "ST9" ) + " ST9, " + RetSqlName( "TQZ" ) + " TQZ "
	cQuery += " WHERE ST9.T9_FILIAL  = TQZ.TQZ_FILIAL "
	cQuery += "   AND ST9.T9_CODBEM  = TQZ.TQZ_CODBEM "
	cQuery += "   AND ST9.T9_LOCPAD <> TQZ.TQZ_ALMOX "
	cQuery += "   AND ST9.D_E_L_E_T_ <> " + ValToSql( "*" )
	cQuery += "   AND TQZ.D_E_L_E_T_ <> " + ValToSql( "*" )
	cQuery += "   AND TQZ.R_E_C_N_O_ = (SELECT MAX(TQZ2.R_E_C_N_O_) "
	cQuery += "                           FROM " + RetSqlName( "TQZ" ) + " TQZ2 "
	cQuery += "                           WHERE TQZ2.TQZ_FILIAL = TQZ.TQZ_FILIAL "
	cQuery += "                           AND TQZ2.TQZ_CODBEM = TQZ.TQZ_CODBEM "
	cQuery += "                           AND TQZ2.D_E_L_E_T_ <> " + ValToSql( "*" ) + ")"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	While !EoF()

		aAreaQRY := (cAliasQry)->(GetArea())

		dbSelectArea("ST9")
		dbGoTo((cAliasQry)->RECNO)
		RecLock("ST9",.F.)
		ST9->T9_LOCPAD := (cAliasQry)->ALMOX
		MsUnLock()

		RestArea(aAreaQRY)
		(cAliasQry)->(dbSkip())
	End
	(cAliasQry)->(dbCloseArea())

Return .T.
