#INCLUDE "PROTHEUS.CH" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0016()
Local aRet    := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)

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
If !lWmsNew
	aRet[03] := UpdAtuSX3()
EndIf
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
aRet[09] := UpdAtuSX6()
If !lWmsNew
	aRet[10] := UpdAtuRot()
EndIf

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
AAdd( aRet, 'WMSU0016')
AAdd( aRet, 'Criação de identificador exclusivo de movimentos (SDB)')
AAdd( aRet, 'THWVK9')
AAdd( aRet, '')
AAdd( aRet, {;
             {"Criação do campo DB_IDMOVTO",;
              "Criação do parâmetro MV_WMSSEQ"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3    := {}
Local n1Cnt   := 0
Local lRet    := .F.
Local cReserv := ''
Local cUsado  := ''
Local cOrdem  := ''
	//-- Pesquisa um campo existente para gravar o Reserv e o Usado
	If SX3->(MsSeek('DB_IDDCF'))
	   For n1Cnt := 1 To SX3->(FCount())
	      If 'X3_RESERV' $ SX3->(FieldName(n1Cnt))
	         cReserv := SX3->(FieldGet(n1Cnt))
	      EndIf
	      If 'X3_USADO'  $ SX3->(FieldName(n1Cnt))
	         cUsado  := SX3->(FieldGet(n1Cnt))
	      EndIf
	   Next
	EndIf
	
	//-- Obtem a ordem do novo campo do arquivo SDB
	lRet := .F.
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('SDBZZ',.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='SDB'
	   cOrdem := Soma1(SX3->X3_ORDEM)
	   lRet := .T.
	EndIf
	
	aEstrutSX3 := {"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO" , "X3_TITSPA" ,;
	               "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO",;
	               "X3_F3"     , "X3_NIVEL"  , "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" ,;
	               "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN"   ,;
	               "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   , "X3_ORTOGRA", "X3_IDXFLD"}
	
	If lRet
	   AAdd( aSX3, { 'SDB'                     ,; //X3_ARQUIVO
	                  cOrdem                   ,; //X3_ORDEM
	                  'DB_IDMOVTO'             ,; //X3_CAMPO
	                  'C'                      ,; //X3_TIPO
	                  6                        ,; //X3_TAMANHO
	                  0                        ,; //X3_DECIMAL
	                  'ID Movto'               ,; //X3_TITULO
	                  'ID Movto'               ,; //X3_TITSPA
	                  'ID Movto'               ,; //X3_TITENG
	                  'Identificador Movimento',; //X3_DESCRIC
	                  'Identificador Movimento',; //X3_DESCSPA
	                  'Identificador Movimento',; //X3_DESCENG
	                  ''                       ,; //X3_PICTURE
	                  ''                       ,; //X3_VALID
	                  cUsado                   ,; //X3_USADO
	                  ''                       ,; //X3_RELACAO
	                  ''                       ,; //X3_F3
	                  0                        ,; //X3_NIVEL
	                  cReserv                  ,; //X3_RESERV
	                  ''                       ,; //X3_CHECK
	                  ''                       ,; //X3_TRIGGER
	                  'S'                      ,; //X3_PROPRI
	                  'N'                      ,; //X3_BROWSE
	                  'V'                      ,; //X3_VISUAL
	                  'R'                      ,; //X3_CONTEXT
	                  ''                       ,; //X3_OBRIGAT
	                  ''                       ,; //X3_VLDUSER
	                  ''                       ,; //X3_CBOX
	                  ''                       ,; //X3_CBOXSPA
	                  ''                       ,; //X3_CBOXENG
	                  ''                       ,; //X3_PICTVAR
	                  ''                       ,; //X3_WHEN
	                  ''                       ,; //X3_INIBRW
	                  ''                       ,; //X3_GRPSXG
	                  ''                       ,; //X3_FOLDER
	                  'N'                      } )//X3_PYME
	EndIf
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6 := {}
Local cWmsSeq := SuperGetMV('MV_WMSSEQ',.F.,'000000')

	conout("Valor MV_WMSSEQ - "+cWmsSeq)
	
	aAdd( aSX6, { ;
	   '  '                                                  , ; //X6_FIL
	   'MV_WMSSEQ'                                           , ; //X6_VAR
	   'C'                                                   , ; //X6_TIPO
	   'Último número sequencial para movimentos WMS.'       , ; //X6_DESCRIC
	   'Último número sequencial para movimentos WMS.'       , ; //X6_DSCSPA
	   'Último número sequencial para movimentos WMS.'       , ; //X6_DSCENG
	   'Este valor não deve ser alterado pelos usuários.'    , ; //X6_DESC1
	   'Este valor não deve ser alterado pelos usuários.'    , ; //X6_DSCSPA1
	   'Este valor não deve ser alterado pelos usuários.'    , ; //X6_DSCENG1
	   ''                                                    , ; //X6_DESC2
	   ''                                                    , ; //X6_DSCSPA2
	   ''                                                    , ; //X6_DSCENG2
	   cWmsSeq                                               , ; //X6_CONTEUD
	   cWmsSeq                                               , ; //X6_CONTSPA
	   cWmsSeq                                               , ; //X6_CONTENG
	   ''                                                    , ; //X6_PROPRI
	   ''                                                    } ) //X6_PYME

Return (aSX6)
//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot    := {}

aAdd( aRot, {|| UpdAtuHlp()})
aAdd( aRot, {|| UpdAtuSDB()})

Return (aRot)

//--------------------------------------------------------------------
// Função para atualização do HELP do campo DB_IDMOVTO
//--------------------------------------------------------------------
Static Function UpdAtuHlp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}
Local cTexto  := ""

	oProcess:IncRegua2( "Atualizando help do campo DB_IDMOVTO ..." )
	
	// Helps Tabela SDB
	AAdd( aHlpPor, 'Identificador exclusivo do movimento' )
	aAdd( aHlpPor, 'para o WMS.' )
	
	PutHelp( "PDB_IDMOVTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	cTexto := "Atualizado o help do campo DB_IDMOVTO"

Return (cTexto)

//--------------------------------------------------------------------
// Função para efetuar a atualização do campo DB_IDMOVTO na tabela SDB
//--------------------------------------------------------------------
Static Function UpdAtuSDB()
Local aAreaAnt   := GetArea()
Local aAreaSM0   := SM0->(GetArea())
Local cQuery     := ""
Local cQuery1    := ""
Local cQuery2    := ""
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()
Local cAliasQry3 := GetNextAlias()
Local cIdMovto   := ""
Local cChave     := ""
Local cChaveOld  := ""
Local cTexto     := ""
Local cEmpresa   := ''
Local cFilSDB    := ''
Local lFistFil   := .T.
Local cMensagem  := ''
Local lDataFech  := .F.
Local dDataFech  := ''
Local aTamSx3    := {}
Local nMaxSDB    := 0
Local nCount     := 0
Local nIniTran   := 0
Local nMaxTran   := 5000
Local lTrans     := .F.

   oProcess:IncRegua2( "Atualizando valor DB_IDMOVTO ..." )

   cMensagem := "Deseja atualizar os dados apenas após o último fechamento de estoque?"+Chr(13)
   cMensagem += "Esta opção irá deixar o processamento mais rápido, pois o período"+Chr(13)
   cMensagem += "processado será menor, porém, caso seja reaberto um período de "+Chr(13)
   cMensagem += "fechamento, poderá ocorrer propblemas caso seja estornado algum"+Chr(13)
   cMensagem += "processo do WMS."

   lDataFech := MsgYesNo(cMensagem,"WMSU0016")
   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))
   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa
      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'SDB'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Codigo: "+FWGETCODFILIAL)
      conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
      If lDataFech
         dDataFech = DToS(WmsData())
      EndIf
      cFilAnt := FWGETCODFILIAL

      //Begin Transaction
      cFilSDB := xFilial('SDB')
      If lFistFil .Or. !Empty(cFilSDB)

         cQuery := "SELECT DB_CARGA,DB_DOC,DB_SERIE,DB_CLIFOR,DB_LOJA,DB_ORIGEM,DB_PRODUTO,DB_LOTECTL,DB_NUMLOTE,DB_NUMSERI,DB_NUMSEQ,DB_LOCAL,DB_LOCALIZ,DB_ENDDES,DB_IDDCF,DB_SERVIC,DB_TAREFA,DB_ORDTARE,DB_ATIVID,DB_ORDATIV,DB_IDOPERA,DB_QUANT,SDB.R_E_C_N_O_ RECNOSDB"
         cQuery +=  " FROM "+RetSqlName('SDB')+" SDB "
         cQuery += " WHERE SDB.DB_FILIAL  = '"+cFilSDB+"'"
         cQuery +=   " AND SDB.DB_ATUEST  = 'N'"
         cQuery +=   " AND SDB.DB_IDMOVTO = '"+Space(6)+"'"
         cQuery +=   " AND SDB.DB_ESTORNO = ' '"
         cQuery +=   " AND SDB.D_E_L_E_T_ = ' '"
         If lDataFech //Se quiser processar somente após a data de fechamento
            cQuery += " AND SDB.DB_DATA > '"+dDataFech+"'"
         EndIf
         cQuery += " ORDER BY DB_CARGA,DB_DOC,DB_SERIE,DB_CLIFOR,DB_LOJA,DB_ORIGEM,DB_PRODUTO,DB_LOTECTL,DB_NUMLOTE,DB_NUMSERI,DB_NUMSEQ,DB_LOCAL,DB_LOCALIZ,DB_ENDDES,DB_IDDCF,DB_SERVIC,DB_TAREFA,DB_ORDTARE,DB_ATIVID,DB_ORDATIV,DB_IDOPERA"
         cQuery := ChangeQuery(cQuery)
         DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
         aTamSx3 := TamSX3("DB_QUANT")
         TcSetField(cAliasQry,'DB_QUANT','N',aTamSx3[1],aTamSx3[2])
         conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
         While (cAliasQry)->(!Eof())
            
            If !lTrans
               BeginTran()
               lTrans := .T.
            EndIf 

            cChave := (cAliasQry)->(DB_CARGA+DB_DOC+DB_SERIE+DB_CLIFOR+DB_LOJA+DB_ORIGEM+DB_PRODUTO+DB_LOTECTL+DB_NUMLOTE+DB_NUMSERI+DB_NUMSEQ+DB_LOCAL+DB_LOCALIZ+DB_ENDDES+DB_IDDCF+DB_SERVIC+DB_TAREFA+DB_ORDTARE)
            If Empty(cChaveOld) .Or. cChave != cChaveOld
               cIdMovto := WMSProxSeq("MV_WMSSEQ","DB_IDMOVTO")
               cChaveOld := cChave
            EndIf
            cQuery := "UPDATE "+RetSqlName('SDB')
            cQuery +=   " SET DB_IDMOVTO = '"+cIdMovto+"'"
            cQuery += " WHERE R_E_C_N_O_ = "+AllTrim(Str((cAliasQry)->RECNOSDB))
            If ( TcSqlExec(cQuery) <> 0 )
               UserException( TCSQLError() )
            EndIf

            //-- Atualizando os movimentos que atualizam estoque
            cQuery1 := "SELECT SDB.R_E_C_N_O_ RECNOSDB "
            cQuery1 += "  FROM "+RetSqlName('SDB')+" SDB "
            cQuery1 += " WHERE SDB.DB_FILIAL  = '"+cFilSDB+"'"
            cQuery1 += "   AND SDB.DB_ATUEST  = 'S'"
            cQuery1 += "   AND SDB.DB_ESTORNO = ' '"
            cQuery1 += "   AND SDB.DB_TM     <= '500'"
            cQuery1 += "   AND SDB.D_E_L_E_T_ = ' '"
            cQuery1 += "   AND SDB.DB_CARGA   = '"+(cAliasQry)->DB_CARGA+"'"
            cQuery1 += "   AND SDB.DB_DOC     = '"+(cAliasQry)->DB_DOC+"'"
            cQuery1 += "   AND SDB.DB_SERIE   = '"+(cAliasQry)->DB_SERIE+"'"
            cQuery1 += "   AND SDB.DB_PRODUTO = '"+(cAliasQry)->DB_PRODUTO+"'"
            cQuery1 += "   AND SDB.DB_LOTECTL = '"+(cAliasQry)->DB_LOTECTL+"'"
            cQuery1 += "   AND SDB.DB_NUMLOTE = '"+(cAliasQry)->DB_NUMLOTE+"'"
            cQuery1 += "   AND SDB.DB_NUMSERI = '"+(cAliasQry)->DB_NUMSERI+"'"
            cQuery1 += "   AND SDB.DB_SERVIC  = '"+(cAliasQry)->DB_SERVIC+"'"
            cQuery1 += "   AND SDB.DB_TAREFA  = '"+(cAliasQry)->DB_TAREFA+"'"
            cQuery1 += "   AND SDB.DB_ORDTARE = '"+(cAliasQry)->DB_ORDTARE+"'"
            cQuery1 += "   AND SDB.DB_NUMSEQ  = '"+(cAliasQry)->DB_NUMSEQ+"'"
            cQuery1 += "   AND SDB.DB_LOCAL   = '"+(cAliasQry)->DB_LOCAL+"'"
            cQuery1 += "   AND SDB.DB_LOCALIZ = '"+(cAliasQry)->DB_ENDDES+"'" //No caso de endereçamento e origem de apanhe
            cQuery1 +=   " AND SDB.DB_IDMOVTO = '"+Space(6)+"'"
            cQuery1 +=   " AND SDB.DB_QUANT   = "+AllTrim(Str((cAliasQry)->DB_QUANT))

            cQuery2 := "SELECT SDB.R_E_C_N_O_ RECNOSDB "
            cQuery2 += "  FROM "+RetSqlName('SDB')+" SDB "
            cQuery2 += " WHERE SDB.DB_FILIAL  = '"+cFilSDB+"'"
            cQuery2 += "   AND SDB.DB_ATUEST  = 'S'"
            cQuery2 += "   AND SDB.DB_ESTORNO = ' '"
            cQuery2 += "   AND SDB.DB_TM      > '500'"
            cQuery2 += "   AND SDB.D_E_L_E_T_ = ' '"
            cQuery2 += "   AND SDB.DB_CARGA   = '"+(cAliasQry)->DB_CARGA+"'"
            cQuery2 += "   AND SDB.DB_DOC     = '"+(cAliasQry)->DB_DOC+"'"
            cQuery2 += "   AND SDB.DB_SERIE   = '"+(cAliasQry)->DB_SERIE+"'"
            cQuery2 += "   AND SDB.DB_PRODUTO = '"+(cAliasQry)->DB_PRODUTO+"'"
            cQuery2 += "   AND SDB.DB_LOTECTL = '"+(cAliasQry)->DB_LOTECTL+"'"
            cQuery2 += "   AND SDB.DB_NUMLOTE = '"+(cAliasQry)->DB_NUMLOTE+"'"
            cQuery2 += "   AND SDB.DB_NUMSERI = '"+(cAliasQry)->DB_NUMSERI+"'"
            cQuery2 += "   AND SDB.DB_SERVIC  = '"+(cAliasQry)->DB_SERVIC+"'"
            cQuery2 += "   AND SDB.DB_TAREFA  = '"+(cAliasQry)->DB_TAREFA+"'"
            cQuery2 += "   AND SDB.DB_ORDTARE = '"+(cAliasQry)->DB_ORDTARE+"'"
            cQuery2 += "   AND SDB.DB_NUMSEQ  = '"+(cAliasQry)->DB_NUMSEQ+"'"
            cQuery2 += "   AND SDB.DB_LOCAL   = '"+(cAliasQry)->DB_LOCAL+"'"
            cQuery2 += "   AND SDB.DB_LOCALIZ = '"+(cAliasQry)->DB_LOCALIZ+"'" //No caso de destino do apanhe
            cQuery2 +=   " AND SDB.DB_IDMOVTO = '"+Space(6)+"'"
            cQuery2 +=   " AND SDB.DB_QUANT   = "+AllTrim(Str((cAliasQry)->DB_QUANT))

            //cQuery1 := ChangeQuery(cQuery1)
            DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery1),cAliasQry2,.T.,.T.)
            If (cAliasQry2)->(!Eof())
               cQuery := "UPDATE "+RetSqlName('SDB')
               cQuery +=   " SET DB_IDMOVTO = '"+cIdMovto+"'"
               cQuery += " WHERE R_E_C_N_O_ = "+AllTrim(Str((cAliasQry2)->RECNOSDB))
               If ( TcSqlExec(cQuery) <> 0 )
                  UserException( TCSQLError() )
               EndIf
            EndIf
            (cAliasQry2)->(DbCloseArea())

            //cQuery2 := ChangeQuery(cQuery2)
            DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery2),cAliasQry3,.T.,.T.)
            If (cAliasQry3)->(!Eof())
               cQuery := "UPDATE "+RetSqlName('SDB')
               cQuery +=   " SET DB_IDMOVTO = '"+cIdMovto+"'"
               cQuery += " WHERE R_E_C_N_O_ = "+AllTrim(Str((cAliasQry3)->RECNOSDB))
               If ( TcSqlExec(cQuery) <> 0 )
                  UserException( TCSQLError() )
               EndIf
            EndIf
            (cAliasQry3)->(DbCloseArea())
            nCount++
            
            If Mod(nCount,500) == 0
               conout("Processando registro: "+AllTrim(Str(nCount))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               EndTran()
               lTrans := .F.
            EndIf 

            (cAliasQry)->(DbSkip())
         EndDo
         (cAliasQry)->(DbCloseArea())
      EndIf
      If lTrans
         EndTran() 
         lTrans := .F.
      EndIf 
      //End Transaction
      lFistFil := .F.
      conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

      SM0->(DbSkip())
   EndDo

   RestArea(aAreaSM0)
   RestArea(aAreaAnt)

   cTexto += "Atualizado o valor do campo DB_IDMOVTO"

Return (cTexto)
