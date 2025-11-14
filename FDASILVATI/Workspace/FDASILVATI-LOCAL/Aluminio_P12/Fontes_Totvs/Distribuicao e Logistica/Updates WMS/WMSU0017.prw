#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0017()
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

If !lWmsNew .And. SDB->(FieldPos('DB_IDMOVTO')) <= 0 
   MsgInfo("Antes de atualizar o update WMSU0017 deve ser executado o update WMSU0016")
   Return( aRet )
EndIf 

aRet[01] := UpdAtuSX2()
aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
aRet[09] := UpdAtuSX6()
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
AAdd( aRet, 'WMSU0017')
AAdd( aRet, 'Melhorias referente ao processo de aglutinação (DCR,DCF,SDB)')
AAdd( aRet, 'TPTSOT')
AAdd( aRet, 'WMSU0016')
AAdd( aRet, {;
             {"Criação da tabela DCR",;
              "Criação do campo DB_PRIORI",;
              "Criação do campo DB_SEQPRI",;
              "Criação do campo DB_QTDLID",;
              "Criação do campo DA_IDDCF",;
              "Criação do parâmetro MV_WMSPRIO",;
              "Criação do parâmetro MV_WMSSQPR",;
              "Criação do parâmetro MV_WMSCOMP"};
            })
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cEmpr := ""
Local cPath := ""

	SX2->(DbSetOrder(1))
	SX2->(DbGoTop())
	cPath := SX2->X2_PATH
	cPath := Iif( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	
	If !SX2->(DbSeek('DCR'))
		aAdd(aSX2, {'DCR',;                       //Chave
						cPath,;                       //Path
						'DCR'+cEmpr,;                 //Nome do Arquivo
						'RELACAO MOV. DISTRIBUICAO',; //Nome Português
						'RELACAO MOV. DISTRIBUICAO',; //Nome Espanhol
						'RELACAO MOV. DISTRIBUICAO',; //Nome Inglês
						0,;                           //Delete
						SX2->X2_MODO,;                //Modo - (C)Compartilhado ou (E)Exclusivo
						'',;                          //TTS
						'',;                          //Rotina
						'N',;                         //Pyme
						'DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER',; //Unico
						SX2->X2_MODOEMP,;             //Modo Empresa
						SX2->X2_MODOUN,;              //Modo Unidade
						42})                          //Módulo
	EndIf

Return (aSX2)
//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}
Local lRet   := .F.
Local cOrdem := ''
Local lWmsNew := SuperGetMv("MV_WMSNEW",.F.,.F.)

	//-- Criacao de novos campos em uma tabela nova, verificando ordem
	AAdd( aSX3, {'DCR','01','DCR_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(192),'','','S','N','','','','','','','','','','','033','',''} )
	aAdd( aSX3, {'DCR','02','DCR_IDORI','C',6,0,'ID origem','ID origem','ID origem','ID movimento origem','ID movimento origem','ID movimento origem','','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )
	aAdd( aSX3, {'DCR','03','DCR_IDDCF','C',6,0,'Seq. Ident.','Seq. Ident','Seq. Ident.','Seq. Ident.','Seq. Ident.','Seq. Ident.','','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )
	aAdd( aSX3, {'DCR','04','DCR_IDMOV','C',6,0,'ID movimento','ID movimento','ID movimento','ID movimento SDB','ID movimento SDB','ID movimento SDB','','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )
	aAdd( aSX3, {'DCR','05','DCR_QUANT','N',12,2,'Quantidade','Quantidade','Quantidade','Quantidade','Quantidade','Quantidade','@E 999,999,999.99','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )
	aAdd( aSX3, {'DCR','06','DCR_IDOPER','C',10,0,'ID Operacao','ID Operacao','ID Operacao','ID Operacao SDB','ID Operacao SDB','ID Operacao SDB','','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )
	aAdd( aSX3, {'DCR','07','DCR_QTSEUM','N',12,2,'Qtde 2ª UM','Qtde 2ª UM','Qtde 2ª UM','Quantidade 2ª unidade','Quantidade 2ª unidade','Quantidade 2ª unidade','@E 999,999,999.99','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} )

	If !lWmsNew
		SX3->(DbSetOrder(2))
		If SX3->(MsSeek("DB_PRIORI"))
		   aAdd( aSX3, {'SDB', ;            //Arquivo
		         SX3->X3_ORDEM,;            //Ordem
		         'DB_PRIORI',;              //Campo
		         SX3->X3_TIPO,;             //Tipo
		         50,;                       //Tamanho
		         0,;                        //Decimal
		         SX3->X3_TITULO ,;          //Titulo
		         SX3->X3_TITSPA ,;          //Titulo SPA
		         SX3->X3_TITENG ,;          //Titulo ENG
		         SX3->X3_DESCRIC,;          //Descricao
		         SX3->X3_DESCSPA,;          //Descricao SPA
		         SX3->X3_DESCENG,;          //Descricao ENG
		         SX3->X3_PICTURE,;          //Picture
		         SX3->X3_VALID  ,;          //VALID
		         SX3->X3_USADO  ,;          //USADO
		         SX3->X3_RELACAO,;          //RELACAO
		         SX3->X3_F3     ,;          //F3
		         SX3->X3_NIVEL  ,;          //NIVEL
		         SX3->X3_RESERV ,;          //RESERV
		         SX3->X3_CHECK  ,;          //CHECK
		         SX3->X3_TRIGGER,;          //TRIGGER
		         SX3->X3_PROPRI ,;          //PROPRI
		         SX3->X3_BROWSE ,;          //BROWSE
		         SX3->X3_VISUAL ,;          //VISUAL
		         SX3->X3_CONTEXT,;          //CONTEXT
		         SX3->X3_OBRIGAT,;          //OBRIGAT
		         SX3->X3_VLDUSER,;          //VLDUSER
		         SX3->X3_CBOX   ,;          //CBOX
		         SX3->X3_CBOXSPA,;          //CBOX SPA
		         SX3->X3_CBOXENG,;          //CBOX ENG
		         SX3->X3_PICTVAR,;          //PICTVAR
		         SX3->X3_WHEN   ,;          //WHEN
		         SX3->X3_INIBRW ,;          //INIBRW
		         SX3->X3_GRPSXG ,;          //SXG
		         SX3->X3_FOLDER ,;          //FOLDER
		         'N'})                      //PYME

			//-- Obtem a ordem do novo campo do arquivo SDB
			lRet := .F.
			SX3->(DbSetOrder(1))
			SX3->(MsSeek('SDBZZ',.T.))
			SX3->(DbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='SDB'
			   cOrdem := SX3->X3_ORDEM
			   lRet := .T.
			EndIf
			If lRet
			   Soma1(cOrdem)
			   aAdd( aSX3, {'SDB',cOrdem,'DB_SEQPRI','C',6,0,'Seq. Priori','Seq. Priori','Seq. Priori','Sequencia de prioridade','Sequencia de prioridade','Sequencia de prioridade','@!','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','V','R','','','','','','','','','','','N'} )
			   Soma1(cOrdem)
			   aAdd( aSX3, {'SDB',cOrdem,'DB_QTDLID','N',12,2,'Qtd. Lida','Qtd. Lida','Qtd. Lida','Quantidade lida','Quantidade lida','Quantidade lida','@E 999,999,999.99','',X3_USADO_EMUSO,'','',0,Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','','N'} )
			EndIf
			
			lRet := .F.
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("SDAZZ",.T.))
			SX3->(DbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="SDA"
			   cOrdem := Soma1(SX3->X3_ORDEM)
			   lRet   := .T.
			EndIf
			If lRet
			   aAdd(aSX3,{ 'SDA',;              //Arquivo
			               cOrdem,;             //Ordem
			               'DA_IDDCF',;         //Campo
			               'C',;                //Tipo
			               6,;                  //Tamanho
			               0,;                  //Decimal
			               'Seq. Ident.',;      //Titulo
			               'Seq. Ident.',;      //Titulo SPA
			               'Seq. Ident.',;      //Titulo ENG
			               'Seq. Ident.',;      //Descricao
			               'Seq. Ident.',;      //Descricao SPA
			               'Seq. Ident.',;      //Descricao ENG
			               '',;                 //Picture
			               '',;                 //VALID
			               X3_USADO_EMUSO,;     //USADO
			               '',;                 //RELACAO
			               '',;                 //F3
			               0,;                  //NIVEL
			               Chr(254) + Chr(192),;//RESERV
			               '',;                 //CHECK
			               '',;                 //TRIGGER
			               '',;                 //PROPRI
			               'S',;                //BROWSE
			               'N',;                //VISUAL
			               'A',;                //CONTEXT
			               'R',;                //OBRIGAT
			               '',;                 //VLDUSER
			               '',;                 //CBOX
			               '',;                 //CBOX SPA
			               '',;                 //CBOX ENG
			               '',;                 //PICTVAR
			               '',;                 //WHEN
			               '',;                 //INIBRW
			               '',;                 //SXG
			               '',;                 //FOLDER
			               'S'})                //PYME
			EndIf
		EndIf
	EndIf
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX := {}

aAdd( aSIX, {'DCR','1','DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER','ID origem+Seq. Ident.+ID movimento+ID Operacao','ID origem+Seq. Ident.+ID movimento+ID Operacao','ID origem+Seq. Ident.+ID movimento+ID Operacao','S','','','N'} )

Return (aSIX)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6 := {}

	aAdd( aSX6, {'  ','MV_WMSPRIO','C','Regra de prioridade de convocacao','','','','','','','','','DB_SEQPRI+DB_CARGA+DB_DOC','','','S','S'} )
	aAdd( aSX6, {'  ','MV_WMSSQPR','C','Sequencia de prioridade','','','','','','','','','000000','000000','000000','S','S'} )
	aAdd( aSX6, {'  ','MV_WMSCOMP','L','Permite convocar atividade de separacao de carga ','','','diferente da atual,.F. Apos o envio da carga atual','','','para o endereco destino,.T.apos o termino da carga','','','.T.','','','S','S'} )
	aAdd( aSX6, {'  ','MV_RFENDDE','L','Solicita confirmacao endereco destino:.F.=A cada ','','','apanhe, pois e um unitizador completo.T.=Somente  ','','','final do apanhe,enquanto apanhe menor que a norma','','','.T.','','','S','S'} )

Return (aSX6)

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}
Local lWmsNew := SuperGetMV("MV_WMSNEW",.F.,.F.)
	If !lWmsNew
		aAdd( aRot, {|| UpdAtuDCF()})
	EndIf
Return (aRot)

//--------------------------------------------------------------------
// Função para efetuar a atualização da tabela DCR
//--------------------------------------------------------------------
Static Function UpdAtuDCF()
Local aAreaAnt   := GetArea()
Local aAreaSM0   := SM0->(GetArea())
Local cQuery     := ''
Local cQueryDB   := ''
Local cNumSeq    := ''
Local cAliasQry  := GetNextAlias()
Local cTexto     := ''
Local cEmpresa   := ''
Local cFilDCF    := ''
Local cFilSDB    := ''
Local cFilSDA    := ''
Local lFistFil   := .T.
Local cMensagem  := ''
Local lDataFech  := .F.
Local dDataFech  := ''
Local cTblAtuSDB := 'TBLATUSDB'
Local cTblAtuDCF := 'TBLATUDCF'
Local nMaxSDB    := 0
Local nCount     := 0
Local nIniTran   := 0
Local nMaxTran   := 5000

   oProcess:IncRegua2( "Atualizando valor DA_IDDCF e DCF_NUMSEQ de DCF_ORIGEM = 'SC9' ..." )

   //-- Cria duas tabelas auxiliares para fazer o processo de atualização
   If !TcCanOpen(cTblAtuSDB)
      cQuery := "CREATE TABLE "+cTblAtuSDB+" (UPD_CHAVE CHAR(6),UPD_RECNO INT)"
      If ( TcSqlExec(cQuery) <> 0 )
         UserException( TCSQLError() )
      EndIf
      cQuery := "CREATE INDEX "+cTblAtuSDB+"1 ON "+cTblAtuSDB+" (UPD_RECNO)"
      If ( TcSqlExec(cQuery) <> 0 )
         UserException( TCSQLError() )
      EndIf
   EndIf
   If !TcCanOpen(cTblAtuDCF)
      cQuery := "CREATE TABLE "+cTblAtuDCF+" (UPD_CHAVE CHAR(6),UPD_RECNO INT)"
      If ( TcSqlExec(cQuery) <> 0 )
         UserException( TCSQLError() )
      EndIf
      cQuery := "CREATE INDEX "+cTblAtuDCF+"1 ON "+cTblAtuDCF+" (UPD_RECNO)"
      If ( TcSqlExec(cQuery) <> 0 )
         UserException( TCSQLError() )
      EndIf
   EndIf

   cMensagem := "Deseja atualizar os dados apenas após o último fechamento de estoque?"+Chr(13)
   cMensagem += "Esta opção irá deixar o processamento mais rápido, pois o período"+Chr(13)
   cMensagem += "processado será menor, porém, caso seja reaberto um período de "+Chr(13)
   cMensagem += "fechamento, poderá ocorrer problemas caso seja estornado algum"+Chr(13)
   cMensagem += "processo do WMS."

   lDataFech := MsgYesNo(cMensagem,"WMSU0017")
   //-- Recuperando a empresa atual posicionada na SM0
   cEmpresa := SM0->M0_CODIGO
   //-- Deve percorrer todas as filiais da empresa
   SM0->(DbSetOrder(1))
   SM0->(DbSeek(cEmpresa))
   While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpresa
      //-- Preparando o ambiente para processar esta filial
      RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,/*cEnvUser*/,/*cEnvPass*/,/*cEnvMod*/'WMS',/*cFunName*/,{'DCF','SDB','DCR','SDA'})
      conout("Processando: Empresa: "+SM0->M0_CODIGO+" - Filial: "+SM0->M0_FILIAL+" - Código: "+FWGETCODFILIAL)
      If lDataFech
         dDataFech = DToS(WmsData())
      EndIf
      cFilAnt := FWGETCODFILIAL

      DbSelectArea('DCF')
      DbSelectArea('SDB')
      DbSelectArea('DCR')
      DbSelectArea('SDA')

      // SDB criando DCR
      cFilDCF := xFilial('DCF')
      cFilSDA := xFilial('SDA')
      cQuery := "SELECT MAX(R_E_C_N_O_) RECNODCF FROM "+RetSqlName('DCF')+" WHERE DCF_FILIAL ='"+cFilDCF+"'"
      DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
      nMaxDCF := (cAliasQry)->RECNODCF
      nMaxDCF := Iif(nMaxDCF==Nil,0,nMaxDCF)
     (cAliasQry)->(DbCloseArea())
      nIniTran := 0

      If nMaxDCF > 0
         While nIniTran <= nMaxDCF

            conout("Processando DCF > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

            BeginTran()

            conout("Excluindo registros da tabela auxiliar de atualizacao")
            cQuery := "DELETE FROM "+cTblAtuDCF
            If ( TcSqlExec(cQuery) <> 0 )
               DisarmTransaction()
               UserException( TCSQLError() )
            EndIf
            conout("Copiando todos os registros que tem que ser atualizados para a tabela auxiliar")
            conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
            //-- Copiando todos os registros que tem que ser atualizados para a tabela auxiliar
            cQuery := "INSERT INTO "+cTblAtuDCF+" (UPD_CHAVE,UPD_RECNO)"
                       //UPD_NUMSEQ CHAR(6),UPD_RECDCF INT, UPD_IDDCF CHAR(6),UPD_RECSDA INT
            cQuery += " SELECT MIN(DCF.DCF_ID), SDA.R_E_C_N_O_ RECNOSDA"
            cQuery +=   " FROM "+RetSqlName('DCF')+" DCF,"+RetSqlName('SDA')+" SDA"
            cQuery +=  " WHERE DCF.DCF_FILIAL = '"+cFilDCF+"'"
            cQuery +=    " AND DCF.DCF_CODPRO = SDA.DA_PRODUTO"
            cQuery +=    " AND DCF.DCF_LOCAL  = SDA.DA_LOCAL"
            cQuery +=    " AND DCF.DCF_NUMSEQ = SDA.DA_NUMSEQ"
            cQuery +=    " AND DCF.DCF_DOCTO  = SDA.DA_DOC"
            cQuery +=    " AND DCF.DCF_SERIE  = SDA.DA_SERIE"
            cQuery +=    " AND DCF.DCF_CLIFOR = SDA.DA_CLIFOR"
            cQuery +=    " AND DCF.DCF_LOJA   = SDA.DA_LOJA"
            cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
            cQuery +=    " AND SDA.DA_FILIAL  = '"+cFilSDA+"'"
            cQuery +=    " AND SDA.D_E_L_E_T_ = ' '"
            cQuery +=    " AND DCF.R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
            cQuery +=    " AND DCF.R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
            If lDataFech //Se quiser processar somente após a data de fechamento
               cQuery += " AND DCF_DATA > '"+dDataFech+"'"
            EndIf
            cQuery +=    " GROUP BY SDA.R_E_C_N_O_"
            If ( TcSqlExec(cQuery) <> 0 )
               DisarmTransaction()
               UserException( TCSQLError() )
            EndIf
            conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

            conout("Atualizando o campo DA_IDDCF na tabela SDA com base na tabela auxiliar")
            conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
            //-- Atualizando o campo SDA_IDDCF na tabela SDA com base na tabela auxiliar
            cQuery := "UPDATE "+RetSqlName('SDA')
            cQuery +=   " SET DA_IDDCF = (SELECT UPD_CHAVE"
            cQuery +=                     " FROM "+cTblAtuDCF
            cQuery +=                    " WHERE UPD_RECNO = R_E_C_N_O_)"
            cQuery += " WHERE DA_FILIAL = '"+cFilSDA+"'"
            cQuery +=   " AND D_E_L_E_T_ = ' '"
            cQuery +=   " AND EXISTS (SELECT 1 FROM "+cTblAtuDCF+" WHERE UPD_RECNO = R_E_C_N_O_)"
            If ( TcSqlExec(cQuery) <> 0 )
               DisarmTransaction()
               UserException( TCSQLError() )
            EndIf
            conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

            nIniTran += nMaxTran
            EndTran()
         EndDo

         cFilSDB := xFilial('SDB')
         If lFistFil .Or. !Empty(cFilSDB)

            cQuery := "SELECT MAX(R_E_C_N_O_) RECNOSDB FROM "+RetSqlName('SDB')+" WHERE DB_FILIAL ='"+cFilSDB+"'"
            DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
            nMaxSDB := (cAliasQry)->RECNOSDB
            nMaxSDB := Iif(nMaxSDB==Nil,0,nMaxSDB)
            (cAliasQry)->(DbCloseArea())

            While nIniTran <= nMaxSDB

               conout("Processando SDB > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               BeginTran()

               conout("Excluindo registros da tabela auxiliar de atualizacao")
               cQuery := "DELETE FROM "+cTblAtuDCF
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Copiando todos os registros que tem que ser atualizados para a tabela auxiliar")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               //-- Copiando todos os registros que tem que ser atualizados para a tabela auxiliar
               cQuery := "INSERT INTO "+cTblAtuDCF+" (UPD_CHAVE,UPD_RECNO)"
               cQuery += " SELECT MIN(SDB.DB_NUMSEQ), DCF.R_E_C_N_O_ RECNODCF"
               cQuery +=   " FROM "+RetSqlName('DCF')+" DCF,"+RetSqlName('SDB')+" SDB"
               cQuery +=  " WHERE DCF.DCF_FILIAL = '"+cFilDCF+"'"
               cQuery +=    " AND DCF.DCF_SERVIC = SDB.DB_SERVIC"
               cQuery +=    " AND DCF.DCF_CARGA  = SDB.DB_CARGA"
               cQuery +=    " AND DCF.DCF_DOCTO  = SDB.DB_DOC"
               cQuery +=    " AND DCF.DCF_SERIE  = SDB.DB_SERIE"
               cQuery +=    " AND DCF.DCF_CLIFOR = SDB.DB_CLIFOR"
               cQuery +=    " AND DCF.DCF_LOJA   = SDB.DB_LOJA"
               cQuery +=    " AND DCF.DCF_CODPRO = SDB.DB_PRODUTO"
               cQuery +=    " AND DCF.DCF_LOCAL  = SDB.DB_LOCAL"
               cQuery +=    " AND DCF.DCF_UNITIZ = SDB.DB_UNITIZ"
               cQuery +=    " AND DCF.DCF_ID     = SDB.DB_IDDCF"
               //cQuery +=    " AND DCF.DCF_ORIGEM IN ('SC9','DBN')"
               cQuery +=    " AND DCF.DCF_NUMSEQ <> SDB.DB_NUMSEQ"
               cQuery +=    " AND DCF.DCF_ID     > '"+Space(6)+"'"
               //cQuery +=    " AND DCF.DCF_SEQUEN <> ' '"
               cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
               cQuery +=    " AND SDB.DB_FILIAL  = '"+cFilSDB+"'"
               cQuery +=    " AND SDB.DB_ESTORNO = ' '"
               cQuery +=    " AND SDB.D_E_L_E_T_ = ' '"
               cQuery +=    " AND SDB.R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
               cQuery +=    " AND SDB.R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
               If lDataFech //Se quiser processar somente após a data de fechamento
                  cQuery += " AND SDB.DB_DATA > '"+dDataFech+"'"
               EndIf
               cQuery +=    " GROUP BY DCF.R_E_C_N_O_"
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               conout("Atualizando o campo DCF_NUMSEQ na tabela DCF com base na tabela auxiliar")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               //-- Atualizando o campo DCF_NUMSEQ na tabela DCF com base na tabela auxiliar
               cQuery := "UPDATE "+RetSqlName('DCF')
               cQuery +=   " SET DCF_NUMSEQ = (SELECT UPD_CHAVE"
               cQuery +=                       " FROM "+cTblAtuDCF
               cQuery +=                      " WHERE UPD_RECNO = R_E_C_N_O_)"
               cQuery += " WHERE DCF_FILIAL = '"+cFilDCF+"'"
               cQuery +=   " AND DCF_ORIGEM IN ('SC9','DBN')"
               //cQuery +=   " AND DCF_SEQUEN <> ' '"
               cQuery +=   " AND D_E_L_E_T_ = ' '"
               cQuery +=   " AND EXISTS (SELECT 1 FROM "+cTblAtuDCF+" WHERE UPD_RECNO = R_E_C_N_O_)"
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               conout("Excluindo registros da tabela auxiliar de atualizacao")
               cQuery := "DELETE FROM "+cTblAtuSDB
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Copiando todos os registros que tem que ser atualizados para a tabela auxiliar")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               //-- Copiando todos os registros que tem que ser atualizados para a tabela auxiliar
               cQuery := "INSERT INTO "+cTblAtuSDB+" (UPD_CHAVE,UPD_RECNO)"
               cQuery += " SELECT DCF.DCF_NUMSEQ, SDB.R_E_C_N_O_ RECNOSDB"
               cQuery +=   " FROM "+RetSqlName('DCF')+" DCF,"+RetSqlName('SDB')+" SDB"
               cQuery +=  " WHERE DCF.DCF_FILIAL = '"+cFilDCF+"'"
               cQuery +=    " AND DCF.DCF_SERVIC = SDB.DB_SERVIC"
               cQuery +=    " AND DCF.DCF_CARGA  = SDB.DB_CARGA"
               cQuery +=    " AND DCF.DCF_DOCTO  = SDB.DB_DOC"
               cQuery +=    " AND DCF.DCF_SERIE  = SDB.DB_SERIE"
               cQuery +=    " AND DCF.DCF_CLIFOR = SDB.DB_CLIFOR"
               cQuery +=    " AND DCF.DCF_LOJA   = SDB.DB_LOJA"
               cQuery +=    " AND DCF.DCF_CODPRO = SDB.DB_PRODUTO"
               cQuery +=    " AND DCF.DCF_LOCAL  = SDB.DB_LOCAL"
               cQuery +=    " AND DCF.DCF_UNITIZ = SDB.DB_UNITIZ"
               cQuery +=    " AND DCF.DCF_ID     = SDB.DB_IDDCF"
               cQuery +=    " AND DCF.DCF_ID     > '"+Space(6)+"'"
               //cQuery +=    " AND DCF.DCF_ORIGEM IN ('SC9','DBN')"
               cQuery +=    " AND DCF.DCF_NUMSEQ <> SDB.DB_NUMSEQ"
               //cQuery +=    " AND DCF.DCF_SEQUEN <> ' '"
               cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
               cQuery +=    " AND SDB.DB_FILIAL  = '"+cFilSDB+"'"
               cQuery +=    " AND SDB.DB_ESTORNO = ' '"
               cQuery +=    " AND SDB.D_E_L_E_T_ = ' '"
               cQuery +=    " AND SDB.R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
               cQuery +=    " AND SDB.R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
               If lDataFech //Se quiser processar somente após a data de fechamento
                  cQuery += " AND SDB.DB_DATA > '"+dDataFech+"'"
               EndIf
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               conout("Atualizando o campo DB_NUMSEQ na tabela SDB com base na tabela auxiliar")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               //-- Atualizando o campo DB_NUMSEQ na tabela SDB com base na tabela auxiliar
               cQuery := "UPDATE "+RetSqlName('SDB')
               cQuery +=   " SET DB_NUMSEQ = (SELECT UPD_CHAVE"
               cQuery +=                      " FROM "+cTblAtuSDB
               cQuery +=                     " WHERE UPD_RECNO = R_E_C_N_O_)"
               cQuery += " WHERE DB_FILIAL = '"+cFilSDB+"'"
               cQuery +=   " AND DB_ESTORNO = ' '"
               cQuery +=   " AND D_E_L_E_T_ = ' '"
               cQuery +=   " AND R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
               cQuery +=   " AND R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
               If lDataFech //Se quiser processar somente após a data de fechamento
                  cQuery += " AND DB_DATA > '"+dDataFech+"'"
               EndIf
               cQuery += " AND EXISTS (SELECT 1 FROM "+cTblAtuSDB+" WHERE UPD_RECNO = R_E_C_N_O_)"
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               conout("Atualizando o campo DB_QTDLID na tabela SDB")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               //-- Atualizando o campo DB_QTDLID na tabela SDB
               cQuery := "UPDATE "+RetSqlName('SDB')
               cQuery +=   " SET DB_QTDLID = DB_QUANT"
               cQuery += " WHERE DB_FILIAL = '"+cFilSDB+"'"
               cQuery +=   " AND DB_ESTORNO = ' '"
               cQuery +=   " AND DB_ATUEST  = 'N'"
               cQuery +=   " AND DB_STATUS  = '1'"
               cQuery +=   " AND DB_QTDLID <> DB_QUANT"
               cQuery +=   " AND D_E_L_E_T_ = ' '"
               cQuery +=   " AND R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
               cQuery +=   " AND R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
               If lDataFech //Se quiser processar somente após a data de fechamento
                  cQuery += " AND DB_DATA > '"+dDataFech+"'"
               EndIf
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               nIniTran += nMaxTran
               EndTran()
            EndDo

            nIniTran := 0
            While nIniTran <= nMaxSDB

               conout("Processando SDB > "+AllTrim(Str(nIniTran))+" < "+AllTrim(Str(nIniTran+nMaxTran+1))+" - Hora: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               BeginTran()

               conout("Excluindo registros da tabela DCR")
               cQuery := "DELETE FROM "+RetSqlName('DCR') +" WHERE DCR_FILIAL = '"+xFilial("DCR")+"'"
               If ( TcSqlExec(cQuery) <> 0 )
                  DisarmTransaction()
                  UserException( TCSQLError() )
               EndIf

               conout("Criando a tabela auxiliar DCR")
               conout("Inicio: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               // Criacao da tabela auxiliar
               cQuery := "SELECT DB_IDDCF,DB_NUMSEQ,DB_IDMOVTO,DB_IDOPERA,DB_QUANT,DB_QTSEGUM,DB_EMPENHO,DB_EMP2"
               cQuery +=  " FROM "+RetSqlName('SDB')+" SDB"
               cQuery += " WHERE SDB.DB_FILIAL  = '"+cFilSDB+"'"
               cQuery +=   " AND SDB.DB_ATUEST  = 'N'"
               cQuery +=   " AND SDB.DB_ESTORNO = ' '"
               cQuery +=   " AND SDB.D_E_L_E_T_ = ' '"
               cQuery +=   " AND R_E_C_N_O_ > "+AllTrim(Str(nIniTran))
               cQuery +=   " AND R_E_C_N_O_ < "+AllTrim(Str(nIniTran+nMaxTran+1))
               If lDataFech //Se quiser processar somente após a data de fechamento
                  cQuery += " AND SDB.DB_DATA > '"+dDataFech+"'"
               EndIf
               cQuery += " AND NOT EXISTS( SELECT 1 FROM "+RetSqlName('DCR')
               cQuery +=                  " WHERE DCR_FILIAL = '"+cFilSDB+"'"
               cQuery +=                    " AND DCR_IDORI  = DB_IDDCF"
               cQuery +=                    " AND DCR_IDDCF  = DB_IDDCF"
               cQuery +=                    " AND DCR_IDMOV  = DB_IDMOVTO"
               cQuery +=                    " AND DCR_IDOPER = DB_IDOPERA)"
               cQuery += " ORDER BY DB_IDOPERA"
               cQuery := ChangeQuery(cQuery)
               DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
               conout("Abertura cursor: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))
               While (cAliasQry)->(!Eof())

                  RecLock('DCR', .T.)
                  DCR->DCR_FILIAL := cFilSDB
                  DCR->DCR_IDORI  := (cAliasQry)->DB_IDDCF
                  DCR->DCR_IDDCF  := (cAliasQry)->DB_IDDCF
                  DCR->DCR_IDMOV  := (cAliasQry)->DB_IDMOVTO
                  DCR->DCR_IDOPER := (cAliasQry)->DB_IDOPERA
                  DCR->DCR_QUANT  := (cAliasQry)->DB_QUANT
                  DCR->DCR_QTSEUM := (cAliasQry)->DB_QTSEGUM
                  DCR->(MsUnlock())

                  (cAliasQry)->(DbSkip())
               EndDo
               (cAliasQry)->(DbCloseArea())
               conout("Final: "+Time()+" - Segundos: "+AllTrim(Str(Seconds())))

               nIniTran += nMaxTran
               EndTran()
            EndDo
         EndIf
      EndIf
      //End Transaction
      lFistFil := .F.
      SM0->(DbSkip())
   EndDo

   //-- Apagando as tabelas auxiliares do banco
   TcDelFile(cTblAtuSDB)
   TcDelFile(cTblAtuDCF)

   RestArea(aAreaSM0)
   RestArea(aAreaAnt)

   cTexto += "Atualizado o valor do campo DA_IDDCF, DCF_NUMSEQ"
Return cTexto

