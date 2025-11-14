#INCLUDE "UPDPLSGHI.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDPLGHI º Autor ³ Victor Ferreira    º Data ³  01/10/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionarios para compatibilizacao     ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ Rotina de Guia de Honorario Individual                     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPLGHI( cEmpAmb, cFilAmb )
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd
Private oProcess  := NIL 
Private cCadastro := STR0001//ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSays, STR0002 )//Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )
aAdd( aSays, STR0003 )//Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros
aAdd( aSays, STR0004 )//usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um
aAdd( aSays, STR0005 )//BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso 
aAdd( aSays, STR0006 )//ocorra eventuais falhas, esse backup seja ser restaurado.
aAdd( aSays, "" )
aAdd( aSays, STR0007 )//Chamado: TEXWA1 - Guia de Honorário Individual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 240 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso(STR0001, STR0008, {STR0098,STR0099}) == 1 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", "Confirma a atualização dos dicionários ?", "Sim", "Não"
		oProcess := MsNewProcess():New( {|| UpdEmp( aRecnoSM0 , lOpen ) } , STR0009 , STR0010 , .F. )//Atualizando/Aguarde, atualizando ...
   		oProcess :Activate()
    Endif
Endif

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cTCBuild  := "TCGetBuild"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local lLoop     := .F.
Local cCodigo	:= ""
Local cAtuBCL   := ""
	
If lOpen

	lSel:=.F.

	For nI := 1 To Len(aRecnoSM0)
	
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))

		lLoop	:= .F.

		If !aRecnoSM0[nI,1] .Or. SM0->M0_CODIGO == cCodigo // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			lLoop := .T.
		Endif
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		
		//So preenche o log no ultimo giro...
		If nI == Len(aRecnoSM0)
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0100 +CHR(13)+CHR(10)//"Atualização dos Tipos de Guias..."
			cTexto += STR0027 + aRecnoSM0[nI][2]  + CHR(13) + CHR(10)//"Grupo Empresa: "
			cTexto += cAtuBCL
		Endif
		
		If aRecnoSM0[nI,1]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza BCL/BCS/BCM		         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	oProcess:IncRegua1(STR0028)//"Tabelas de guias..."
		 	cAtuBCL += PlsAtuGui()
		Endif
		
		lSel:=.T.
		
		If lLoop
			RpcClearEnv()
			MyOpenSM0Ex()
			Loop
		Endif
		
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += STR0027 + aRecnoSM0[nI][2]  + CHR(13) + CHR(10)//"Grupo Empresa: "
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += + CHR(13) + CHR(10)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		
		oProcess:SetRegua1(8)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario SIX         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += STR0029 + CHR(13) + CHR(10)//".:Atualização do Dicinário de Indices..."
	   	
	   	oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//Dicionário de índices
	   	
	   	cTexto += PLSAtuSIX()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		
		oProcess:IncRegua1( STR0019 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//Dicionário de dados
		oProcess:IncRegua2( STR0020 )//Atualizando campos/índices
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario arquivos    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//Dicionário de arquivos
		
		//SX2
		cTexto += STR0030 + CHR(13) + CHR(10)//".:Atualização do Dicionário de tabelas..."
		cTexto += PLSAtuSX2()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		//SX3
		cTexto += STR0031 + CHR(13) + CHR(10)//".:Atualização do Dicionário de campos..."
		cTexto += PLSAtuSX3()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario SX7         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += STR0032 + CHR(13) + CHR(10)//".:Atualização do Dicionário de gatilhos..."
		oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//Dicionário de gatilhos - ### ### ...
		cTexto += PLSAtuSX7()
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o dicionario SXB         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTexto += STR0033 + CHR(13) + CHR(10)//".:Atualização do Dicionário de consultas..."
		oProcess:IncRegua1(STR0034 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ...")//"Dicionário de consultas"
		cTexto += PLSAtuSXB() 
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
				
		// Alteracao fisica dos arquivos
		__SetX31Mode( .F. )

		If FindFunction(cTCBuild)
			cTopBuild := &cTCBuild.()
		EndIf

		For nX := 1 To Len( aArqUpd )
            
			If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
				If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
					!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
					TcInternal( 25, "CLOB" )
				EndIf
			EndIf

			If Select( aArqUpd[nX] ) > 0
				dbSelectArea( aArqUpd[nX] )
				dbCloseArea()
			EndIf

			X31UpdTable( aArqUpd[nX] )

			If __GetX31Error()
				Alert( __GetX31Trace() )
				MsgStop( STR0021 + aArqUpd[nX] + STR0022, STR0023 )//Ocorreu um erro desconhecido durante a atualização da tabela : ### . Verifique a integridade do dicionário e da tabela., ATENÇÃO
				cTexto += STR0024 + aArqUpd[nX] + CRLF//Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : ###
			EndIf

			If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
				TcInternal( 25, "OFF" )
			EndIf

		Next nX
		
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
		
	Next nI 
	   
	If lOpen
	
		cTexto := STR0026 +CHR(13)+CHR(10)+cTexto //"LOG DA ATUALIZACAO DOS DICIONÁRIOS "
		
		If !lSel 
			cTexto+= STR0035//"Nenhuma empresa selecionada para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL//"Atualização concluída."
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() } 
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf
		
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSIX ³ Autor ³ Diogo Ximenes         ³ Data ³ 01.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SIX                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSIX()
Local cTexto	:= ""
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela B0D
//
aAdd( aSIX, {'B0D','1','B0D_FILIAL+B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT','Operadora + Ano + Mês + Número','Operadora + Ano + Mes + Numero','Cooperative + Year + Month + Number','S','','','S'} )
aAdd( aSIX, {'B0D','2','B0D_FILIAL+B0D_NUMINT','Nº Guia Int.','Nº Form Int.','Int. Form Nr','S','','','S'} )
aAdd( aSIX, {'B0D','3','B0D_FILIAL+B0D_CODRDA','Contratado','Contratado','Contracted','S','','','S'} )
aAdd( aSIX, {'B0D','4','B0D_FILIAL+B0D_RDAEXE','Cód.Executan','Cod. Ejecut.','Exec. Code','S','','','S'} )
//
// Tabela B0E
//
aAdd( aSIX, {'B0E','1','B0E_FILIAL+B0E_CODOPE+B0E_NUMGUI+B0E_SEQUEN+B0E_CODPRO','Cód. Oper. + Nº GHI + Sequencia + Cod. Procedi','Cod. Oper. + Nº GHI + Secuencia + Cod. Proced.','Cooper.Code + GHI Nr + Sequence + Proced.Code','S','','','S'} )
aAdd( aSIX, {'B0E','2','B0E_FILIAL+B0E_OPEMOV+B0E_ANOAUT+B0E_MESAUT+B0E_NUMAUT+B0E_SEQUEN','Operadora + Ano + Mês + Número + Sequencia','Operadora + Ano + Mes + Numero + Secuencia','Cooperative + Year + Month + Number + Sequence','S','','','S'} )
//
// Tabela B2D
//
aAdd( aSIX, {'B2D','1','B2D_FILIAL + B2D_OPEMOV + B2D_ANOAUT + B2D_MESAUT + B2D_NUMAUT + B2D_SEQUEN','Operadora + Ano + Mês + Número + Sequencia','','','S','','',''} )
//
// Tabela BD7
//
aAdd( aSIX, {'BD7','B','BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODTPA + BD7_CODUNM','GHI','GHI','GHI','S','','','S'} )
//
// Atualizando dicionário
//
oProcess:SetRegua2(Len(aSIX))

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0069 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF//Índice criado
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0070 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF//Chave do índice alterado
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0071 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF//Indice alterado
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( STR0101 )//Atualizando Indices...

Next nI

If Empty(cTexto)
	cTexto := STR0104 + CRLF//"Não houve alterações no dicionário de indices..."
Endif

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX2 º Autor ³ TOTVS Protheus    º Data ³  31/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDPLSGHI											      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX2()
Local cTexto	:= ""
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbSeek("BTS") )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela B0D
//
aAdd( aSX2, {'B0D',cPath,'B0D'+cEmpr,'Cabecalho Guia Honor. Individ.','Cabecalho Guia Honor. Individ.','Cabecalho Guia Honor. Individ.',0,'C','','','S','','E','E',33} )
//
// Tabela B0E
//
aAdd( aSX2, {'B0E',cPath,'B0E'+cEmpr,'Grupo Redutor - Itens','Grupo Redutor - Itens','Grupo Redutor - Itens',0,'C','','','S','','E','E',33} )
//
// Tabela B2D
//
aAdd( aSX2, {'B2D',cPath,'B2D'+cEmpr,'Criticas do Honorario Individu','','',0,'C','','','S','','E','E',0} )
//
// Atualizando dicionário
//
oProcess:SetRegua2(Len(aSX2))

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	IncProc( STR0042+" (SX2)..." )//Atualizando Arquivos

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0043 + aSX2[nI][1] + CRLF//Foi incluída a tabela
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += STR0044 + aSX2[nI][1] + CRLF//Foi alterada chave unica da tabela
			Else
				cTexto += STR0045 + aSX2[nI][1] + CRLF//Foi criada chave unica da tabela
			EndIf
		EndIf

	EndIf
	
	oProcess:IncRegua2( STR0072 )//Atualizando tabelas...

Next nI

If Empty(cTexto)
	cTexto := STR0105 + CRLF//"Não houve alterações no dicionário de tabelas..."
Endif

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Diogo Ximenes         ³ Data ³ 01.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local cTexto	:= ""
Local lTodosNao := .F.
Local lTodosSim := .T.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela B0D
//
aAdd( aSX3, {'B0D','01','B0D_FILIAL','C',FWSIZEFILIAL(),0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','S','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B0D','02','B0D_REGANS','C',6,0,'Registro ANS','Registro ANS','ANS Record','Registro da Operad na ANS','Regis. de la Oper. ANS','Company Record in ANS','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'Posicione("BA0",1,xFilial("BA0")+Alltrim(PLSINTPAD()),"BA0_SUSEP")','',1,	Chr(254) + Chr(65),'','','S','N','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','03','B0D_NUMINT','C',20,0,'Nº Guia Int.','Nº Form Int.','Int. Form Nr','Número da guia de Solicit','Numero del form. de Solic','Requis. Form Number','@R !!!!.!!!!.!!.!!!!!!!!','PLSINTHON(M->B0D_NUMINT)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BGCPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','Inclui','','','','N'} )
aAdd( aSX3, {'B0D','04','B0D_DATGUI','D',8,0,'Data Emissão','Fch.  Emis.','Issue Date','Data de emissão da guia','Fch. de emision del form.','Form issue date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','05','B0D_NUMCAR','C',20,0,'Nº Carteira','Nº Tarjeta','Card Nr.','Nº cartão Beneficiário','Nº tarjeta Beneficiario','Beneficiary card nr.','@R !!!!.!!!!.!!!!!!-!!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','06','B0D_PLANO','C',20,0,'Plano','Plan','Plan','Nome Plano beneficiário','Nombre Plan beneficiario','Name of Beneficiary Plan','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','07','B0D_DATCAR','D',8,0,'Valid. Cart.','Valid. Tarj.','Card Valid.','Validade Carteira Benefic','Validez Tarjeta Benefic.','Beneficiary Card Validity','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','08','B0D_NOME','C',70,0,'Nome','Nomb.','Name','Nome do beneficiário','Nomb. del beneficiario','Beneficiary name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','09','B0D_CNS','C',15,0,'Nº CNS','Nº CNS','CNS Nr.','Número CNS Beneficiário','Numero CNS Beneficiario','Beneficiary CNS Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','10','B0D_CODRDA','C',14,0,'Contratado','Contratado','Contracted','Cód. Oper ou CNPJ/CPF','Cod. Oper. o CNPJ/CPF','Comp. Cd. or CNPJ/CPF','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','11','B0D_NOMCON','C',70,0,'Nome Contrat','Nomb. Contr.','Contr. Name','Nome do Contratado','Nomb. del Contratado','Contracted party name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','12','B0D_CNES','C',7,0,'CNES','CNES','CNES','Cód. CNES Contratado','Cod. CNES Contratado','Code of Contracted party','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','13','B0D_RDAEXE','C',14,0,'Cód.Executan','Cod. Ejecut.','Exec. Code','Cód Oper ou CNPJ/CPF Exec','Cod Oper o CNPJ/CPF Ejec.','Comp Cd or CNPJ/CPF Exec','@!','Vazio() .Or. PLSINTHON(M->B0D_RDAEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BASPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','!Empty(M->B0D_NUMINT)','','','','N'} )
aAdd( aSX3, {'B0D','14','B0D_NRDAEX','C',70,0,'Nome Execut.','Nombre Ejec.','Exec. Name','Nome do Executante','Nombre del Ejecutante','Executor Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','15','B0D_CNESEX','C',7,0,'CNES Executa','CNES Ejecuta','Exec CNES','CNES do Contratado Execut','CNES del Contratado Ejec.','Contr. Exec. CNES','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','16','B0D_TIPACO','C',2,0,'Tipo Acomod.','Tipo Acomod.','Lodg. Type','Tipo Acomodação Tab. domí','Tipo Acomodacion Tab. dom','Lodging Type Tab. Dom','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','17','B0D_GRAPAR','C',2,0,'Grau Partic.','Grado Partic','Grau Partic.','Grau Participação Tab dom','Grado Particip. Tab dom','Grau Participação Tab dom','@!','PLValGrauPa()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','B5DPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','18','B0D_CODEXE','C',14,0,'Cod.Exe.Serv','Cod.Eje.Serv','ServExeCd','Codigo Prof. executou ser','Codigo Prof. ejecuto ser.','Cd Prof. Exec. Serv.','@!','PLSINTHON(M->B0D_CODEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BTYPLS',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','PLSWHENRDA()','','','','N'} )
aAdd( aSX3, {'B0D','19','B0D_NOMEXE','C',70,0,'Execut. Serv','Ejecut. Serv','Serv. Execut','Nome Prof. executou servi','Nombre Prof. ejecuto ser.','Name Prof. Exec. Serv','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','20','B0D_SICONS','C',7,0,'Cons.Prof.','Col. .Prof.','Prof. Counc.','Sigla Conselho Prof. Exec','Sigla Colegio Prof. Ejec.','Acron.Council Prof. Exec.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','21','B0D_NUCONS','C',15,0,'Nº Conselho','Nº Colegio','Council Nr.','Número Conselho Prof. Exe','Numero Colegio Prof. Eje','Council Nr. Prof. Exec.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','22','B0D_UFCONS','C',2,0,'UF Conselho','E/P/R Coleg.','CouncilState','Sigla Conselho Executante','Sigla Colegio Ejecutante','Acron. of Exec. Council','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','23','B0D_CPFEXE','C',11,0,'Nº CPF','Nº CPF','CPF Nr.','Número CPF Prof. Executan','Numero CPF Prof. Ejecutan','Executer CPF Number','@R 999.999.999-99','VAZIO() .OR. Cgc(M->B0D_CPFEXE)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','24','B0D_OBSERV','C',240,0,'Observação','Observacion','Note','Observações','Observaciones','Notes','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','25','B0D_VALTOT','N',8,2,'Valor Total','Valor Total','Total value','Valor Total','Valor Total','Total Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','26','B0D_CID','C',8,0,'CID Princip.','CID Princip.','Main ICD','CID Principal','CID Principal','Main IC of D','@!','BA9->(ExistCpo("BA9",M->BE4_CID,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','BA9PLS',1,	Chr(254) + Chr(65),'','','S','','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','27','B0D_TIPPRE','C',3,0,'Tp Prestador','Tp Prestador','Provider Tp','Tipo do Prestador','Tipo del Prestador','Provider Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','28','B0D_DATPRO','D',8,0,'Data Intern.','Fch. Intern.','Confin.Date','Data da Internacao','Fecha de Internacion','Confinement Date','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','29','B0D_HORPRO','C',4,0,'Hora Intern.','Hora Intern.','Confin.Hour','Hora da Internacao','Hora de Internacion','Confinement Hour','@R !!:!!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','30','B0D_ANOAUT','C',4,0,'Ano','Ano','Year','Ano','Ano','Year','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','31','B0D_CODOPE','C',4,0,'Cód. Oper.','Cod. Oper.','Comp. Code','Código Operadora','Codigo Operadora','Company Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','32','B0D_MESAUT','C',2,0,'Mês','Mes','Month','Mês','Mes','Month','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','33','B0D_RDACON','C',6,0,'RDA Contrat.','RDA Contrat.','RDA Contrat.','RDA Contratada','RDA Contratada','RDA Contratada','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','34','B0D_NRLBOR','C',20,0,'N. Lib. Orig','N. Lib. Orig','N. Lib. Orig','Numero Liberacao Original','Numero Liberacao Original','Numero Liberacao Original','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','35','B0D_GUIORI','C',25,0,'Guia Orig.','Guia Orig.','Guia Orig.','Guia Original','Guia Original','Guia Original','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','36','B0D_MATRIC','C',6,0,'Matricula','Matricula','Matricula','Matricula','Matricula','Matricula','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','37','B0D_OPEUSR','C',4,0,'Oper. Usr.','Oper. Usr.','Oper. Usr.','Operadora do usuario','Operadora do usuario','Operadora do usuario','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'B0D','38','B0D_TIPREG','C',2,0,'Tp Registro','Tp Registro','Tp.Record','Tp Registro','Tp Registro','Type of Record','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','39','B0D_DIGITO','C',1,0,'Digito','Digito','Digit','Digito','Digito','Digit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','40','B0D_VIACAR','N',2,0,'Via Cart.','Copia Tarjet','Card Copy','Via do Cartao','Copia de la Tarjeta','Card Copy','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','41','B0D_CODLDP','C',4,0,'Cod. Local','Cod. Lugar','Local Code','Codigo do Local','Codigo del Lugar','Local Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','42','B0D_TIPINT','C',1,0,'Tipo Intern.','Tipo Intern.','Hosp. Type','Tipo de Internacao','Tipo de Internacion','Hospitalization Type','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','1=Clinica;2=Cirurgica;3=Obstetrica;4=Pediatrica;5=Psiquiatrica','1=Clinica;2=Quirurgica;3=Obstetricia;4=Pediatrica;5=Psiquiatrica','1=Clinical;2=Surgical;3=Obstetric;4=Pediatric;5=Psychiatric','','','','','','N'} )
aAdd( aSX3, {'B0D','43','B0D_NUMAUT','C',8,0,'Número','Numero','Number','Número','Numero','Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','44','B0D_NUMGUI','C',20,0,'Nº da Guia','Nº del Form.','Form Nr.','Número da Guia','Numero del Form.','Form Nr.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'GetSX8Num("B0D","B0D_NUMGUI")','',1,	Chr(254) + Chr(65),'','','S','N','V','R','€','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','45','B0D_OPEMOV','C',4,0,'Operadora','Operadora','Cooperative','Operadora Mov.','Operadora','Cooperative','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0D','46','B0D_STANUM','C',14,0,'Num. Guia','Num. Guia','Form number','Número da Guia','Número de la Guia','Form number','@C','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','S','V','V','','','','','','','','B0D->(B0D_OPEMOV+"."+B0D_ANOAUT+"."+B0D_MESAUT+"."+B0D_NUMAUT)','','','S'} )
aAdd( aSX3, {'B0D','47','B0D_CODEMP','C',4,0,'Empresa','Empresa','Company','Empresa','Empresa','Company','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','S','N','','','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','48','B0D_OPERDA','C',4,0,'Ope. Rda','Ope. Rda','RDA Oper.','Operadora RDA','Operadora RDA','RDA Oper.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(254) + Chr(65),'','','S','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0D','49','B0D_CODPEG','C',8,0,'Cod. PEG.','Cod. PEG.','Cod. PEG.','Codigo da PEG','Codigo da PEG','Codigo da PEG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'} )
//
// Tabela B0E
//
aAdd( aSX3, {'B0E','01','B0E_FILIAL','C',FWSIZEFILIAL(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B0E','02','B0E_IMGSTA','C',7,0,'','','','Imagem Status','','','@BMP','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"DISABLE"','',1,	Chr(132) + Chr(128),'','','','','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','03','B0E_SEQUEN','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'PLSAGHISEQ()','',1,	Chr(133) + Chr(128),'','','','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','04','B0E_CODOPE','C',4,0,'Cód. Oper.','Cod. Oper.','Cooper.Code','Código Operadora','Codigo Operadora','Cooperative Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'PLSINTPAD()','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','05','B0E_DATPRO','D',8,0,'Data','Fecha','','Data Realização Procedime','Fecha Realizac. Procedim','','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'dDataBase','',1,	Chr(133) + Chr(128),'','','','S','','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','06','B0E_HORINI','C',4,0,'Hora Inicial','Hora Inicial','Initial Hour','Hora Inicial Real. Proced','Hora Inicial Real. Proced','Procedure Initial Hour','@R !!:!!','VAZIO() .OR. PLSVLDHOR(M->B0E_HORINI)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','07','B0E_HORFIM','C',4,0,'Hora Final','Hora Final','Final Hour','Hora Final Real. Proced.','Hora Final Real. Proced.','Procedure Final Hour','@R !!:!!','VAZIO() .OR. PLSVLDHOR(M->B0E_HORFIM)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','08','B0E_CODTAB','C',3,0,'Tabela','Tabla','Table','Código Tabela Procediment','Codigo Tabla Procedimient','Code of Procedure Table','@!',"ExistCpo('BF8',PLSINTPAD()+M->B0E_CODTAB,1)",Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','B4BPLS',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','09','B0E_CODPAD','C',2,0,'Cód.Tab.Pad','Cod.Tab.Est','Std.Tb.Cd.','Código Tabela','Codigo Tabla','Table Code','@!','BR4->(ExistCpo("BR4",M->B0E_CODPAD,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETMV("MV_PLSTBPD")','B41PLS',1,	Chr(133) + Chr(128),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','10','B0E_CODPRO','C',10,0,'Cod. Procedi','Cod. Proced.','Proced.Code','Código Procedimento Reali','Codigo Procedimiento Real','Procedure Accompl.Code','@!','VAZIO() .OR. PLSA090PRO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','B0EPLS',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','11','B0E_DESPRO','C',60,0,'Descrição','Descripcion','Description','Descrição Procedimento Re','Descripcion Procedim. Re','Procedure Accompl.Descr.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(133) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','12','B0E_QTDPRO','N',2,0,'Quantidade','Cantidad','Amount','Quantidade Proced. Realiz','Cantidad Proced. Realiz','Procedure Accompl.Amount','99','VAZIO() .OR. PLSA090PRO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(133) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','13','B0E_VIACES','C',1,0,'Via de Acess','Via de Acces','','Via Acesso Tabela domínio','Via Acceso Tabla dom.','','@!','VAZIO() .Or. BGR->(ExistCpo("BGR",PlsIntPad()+M->B0E_VIACES,1))',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','BHRPLS',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','14','B0E_TECUTI','C',1,0,'Técnica Util','Tecnica Util','','Técnica Utilizada','Tecnica Utilizada','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','C=Convencional;V=Videolaparoscopia','C=Convencional;V=Videolaparoscopia','','','','','','','N'} )
aAdd( aSX3, {'B0E','15','B0E_REDACR','N',6,2,'% Red. Acres','','','Porc. Red. Acréscimo','','','@E 999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','16','B0E_VALOR','N',8,2,'Valor Unitár','Valor Unitar','Unit Vl','Valor Unitário','Valor Unitario','Unit Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','S','','N','A','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','17','B0E_VALTOT','N',8,2,'Valor Total','Valor Total','Total Value','Valor Total','Valor Total','Total Value','@E 99999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','18','B0E_CODUNM','C',3,0,'Unidade','','Unit','Unidade RDA','','Medical Unit','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','19','B0E_SEQUNI','C',2,0,'Item Unidade','Item Unidad','','Item Unidade RDA','Item Unidad RDA','','99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','20','B0E_TABTIS','C',2,0,'Tab.TISS','','TISS Table','Código Tabela TISS','','Code TISS Table','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','21','B0E_OPEMOV','C',4,0,'Operadora','Operadora','Cooperative','Operadora','Operadora','Cooperative','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','22','B0E_ANOAUT','C',4,0,'Ano','Ano','Year','Ano','Ano','Year','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','23','B0E_MESAUT','C',2,0,'Mês','Mes','Month','Mês','Mes','Month','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','S','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','24','B0E_NUMAUT','C',8,0,'Número','Numero','Number','Número','Numero','Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'B0E','25','B0E_STATUS','C',1,0,'Status','Estatus','Status','Status','Estatus','Status','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(132) + Chr(128),'','','','','V','','','','1=Autorizada;0=Nao Autorizada','1=Autorizada;0=No Autorizada','1=Authorized; 0=Non authorized','','','','','','S'} )
aAdd( aSX3, {'B0E','26','B0E_NUMGUI','C',20,0,'Nº GHI','Nº GHI','GHI Nr','Nº guia Solicit.ou senha','Nºform Solic o contrasena','Nr.of Req.Form or Passwrd','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','N','V','R','','','','','','','','','','','N'} )
aAdd( aSX3, {'B0E','27','B0E_CODPEG','C',8,0,'Cod. PEG','Cod. PEG','Cod. PEG','Codigo da PEG','Codigo da PEG','Codigo da PEG','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'})
aAdd( aSX3, {'B0E','28','B0E_CODLDP','C',4,0,'Cod. Local','Cod. Local','Cod. Local','Codigo do Local','Codigo do Local','Codigo do Local','@!'	,'',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,Chr(254) + Chr(65),'','','','N','','','','','','','','','','','','','N'})
//
// Tabela B2D
//
aAdd( aSX3, {'B2D','01','B2D_FILIAL','C',FWSIZEFILIAL(),0,'Filial','','','Filial','','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','S','N','V','R','','','','','','','','','033','','S'} )
aAdd( aSX3, {'B2D','02','B2D_SEQUEN','C',3,0,'Sequência','','','Sequência','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','03','B2D_CODGLO','C',3,0,'Cod Crit.','','','Codigo da Critica','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','A','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','04','B2D_DESGLO','C',120,0,'Descrição','','','Descrição da Critica','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','R','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','05','B2D_INFGLO','C',120,0,'Infor. Glosa','','','Informação da Glosa','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','S','V','V','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','06','B2D_OPEMOV','C',4,0,'Oper. Movto.','','','Operadora Movimento','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','07','B2D_ANOAUT','C',4,0,'Ano Autoriz.','','','Ano Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','08','B2D_MESAUT','C',2,0,'Mes Autoriz.','','','Mes Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
aAdd( aSX3, {'B2D','09','B2D_NUMAUT','C',8,0,'Num. Autor.','','','Numero da  Autorização','','','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(254) + Chr(65),'','','S','','V','','','','','','','','','','','1','N'} )
//
// Tabela BD7
//
aAdd( aSX3, {'BD7','EZ','BD7_SALDO','N',9,0,'Saldo','Saldo','Saldo','Saldo','Saldo','Saldo','999999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(65),'','','','','','','','','','','','','','','','','N'} )
//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += STR0047 + aSX3[nI][nPosCpo] + STR0048//Tamanho do campo ### nao atualizado e foi mantido em [
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0049 + SX3->X3_GRPSXG + "]" + CRLF + CRLF//por pertencer ao grupo de campos [ ### ]
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0050 + aSX3[nI][nPosCpo] + CRLF//Criado o campo ###

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  STR0047 + aSX3[nI][nPosCpo] + STR0048//Tamanho do campo ### nao atualizado e foi mantido em [
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0049 + SX3->X3_GRPSXG + "]" + CRLF + CRLF//por pertencer ao grupo de campos [
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

				cMsg := STR0051 + aSX3[nI][nPosCpo] + STR0052 + SX3->( FieldName( nJ ) ) + ;//O campo ### está com o ###
				STR0053 + CRLF + ;//com o conteúdo
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				STR0054 + CRLF + ;//que será substituido pelo NOVO conteúdo
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				STR0055//Deseja substituir ?

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0001, cMsg, { STR0056, STR0057, STR0058, STR0059 }, 3, STR0060 )//ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS|Sim,Não, Sim p/ Todos, Não p/Todos|Diferença de conteúdo - SX3
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0061 + CRLF + STR0062 )//Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso.|Confirma a ação [Sim p/Todos] ?
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0063 + CRLF + STR0064 )//Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso.|Confirma esta ação [Não p/Todos]?
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0065 + aSX3[nI][nPosCpo] + CRLF//Alterado o campo
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0066 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF//###  de [ ###
					cTexto += STR0067 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF//para [ ### ]

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf

			EndIf

		Next

	EndIf
    
	oProcess:IncRegua2( STR0068 )//Atualizando Campos de Tabelas (SX3)...

Next nI

If Empty(cTexto)
	cTexto := STR0106 + CRLF//"Não houve alterações no dicionário de campos..."
Endif

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³ 31/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos  	  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDPLSGHI										          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()
Local aEstrut   := {}
Local aSX7      := {}
Local cTexto	:= ""
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo B0E_CODPRO
//
aAdd( aSX7, {'B0E_CODPRO','001','""','B0E_DESPRO','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','002','0','B0E_QTDPRO','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','003','""','B0E_VIACES','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','004','""','B0E_TECUTI','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','005','0','B0E_REDACR','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','006','0','B0E_VALOR','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','007','0','B0E_VALTOT','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','008','""','B0E_CODUNM','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
aAdd( aSX7, {'B0E_CODPRO','009','""','B0E_SEQUNI','P','N','',0,'','S','Empty(B0E_CODPRO)'} )
//
// Campo B0E_CODTAB
//
aAdd( aSX7, {'B0E_CODTAB','001','BF8->BF8_TABTIS','B0E_TABTIS','P','S','BF8',1,"xFilial('BF8')+PLSINTPAD()+M->B0E_CODTAB",'S',''} )
aAdd( aSX7, {'B0E_CODTAB','002','""','B0E_CODPRO','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','003','""','B0E_DESPRO','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','004','0','B0E_QTDPRO','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','005','""','B0E_VIACES','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','006','""','B0E_TECUTI','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','007','0','B0E_REDACR','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','008','0','B0E_VALOR','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','009','0','B0E_VALTOT','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','010','""','B0E_CODUNM','P','N','',0,'','S',''} )
aAdd( aSX7, {'B0E_CODTAB','011','""','B0E_SEQUNI','P','N','',0,'','S',''} )
//
// Campo B0E_QTDPRO
//
aAdd( aSX7, {'B0E_QTDPRO','001','Round(M->B0E_QTDPRO * M->B0E_VALOR,2)','B0E_VALTOT','P','N','',0,'','S',''} )
//
// Campo B0E_VALOR
//
aAdd( aSX7, {'B0E_VALOR','001','Round(M->B0E_QTDPRO * M->B0E_VALOR,2)','B0E_VALTOT','P','N','',0,'','S',''} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0073 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF//Foi incluído o gatilho 
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0074 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF//Foi alterado o gatilho
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( STR0102 )//Atualizando Gatilhos...

Next nI

If Empty(cTexto)
	cTexto := STR0107 + CRLF//"Não houve alterações no dicionário de gatilhos..."
Endif

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PLSAtuSXB º Autor ³ TOTVS Protheus     º Data ³ 31/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas F3  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDPLSGHI										          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local cTexto  := ""
Local aSXB    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("B5DPLS") )
	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Participacao Servico",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Operadora+Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Operadora",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODOPE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B5DPLS",;//XB_ALIAS
		"6",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLRetGrauPa()",;//XB_CONTEM
		""})//XB_WCONTEM
	cTexto += STR0094 +" B5DPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
Endif

If !SXB->( dbSeek("BGCPLS") )
	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Internacoes",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do Usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"03",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do Usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Matricula do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Numero da Internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"01",;//XB_COLUNA
		"Nome do usuario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'Posicione("BA1",2,xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),"BA1_NOMUSR")',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"02",;//XB_COLUNA
		"Matricula do ususario",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_OPEUSR+"."+BE4_CODEMP+"."+BE4_MATRIC+"-"+BE4_TIPREG)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"03",;//XB_COLUNA
		"Numero da internacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		'BE4->(BE4_CODOPE+"."+BE4_ANOINT+"."+BE4_MESINT+"-"+BE4_NUMINT)',;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"03",;//XB_SEQ
		"04",;//XB_COLUNA
		"Data",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_DATPRO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGCPLS",;//XB_ALIAS
		"6",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BE4->BE4_TIPGUI == '03' .And. !Empty(BE4->BE4_DATPRO) .And. Empty(BE4->BE4_DTALTA)",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" BGCPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("BASPLS") )
	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BAU",;//XB_CONTEM
		""})//XB_WCONTEM    

	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESCRE(BCI->BCI_OPERDA)",;//XB_CONTEM
		""})//XB_WCONTEM    

	aAdd(aSXB,{	"BASPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BAU_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM    

	cTexto += STR0094 +" BASPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("BGDPLS") )
	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Grau participacao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Tp Particip",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODEDI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Tp Particip",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Tp Particp",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Grau Partic",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODEDI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BGDPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BWT->BWT_CODPAR",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" BGDPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("BTYPLS") )
	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"Profissionais Saude",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BB0",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESPFS()",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BTYPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BB0_NUMCR",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" BTYPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("BA9PLS") )
	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Tabela de doencas",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_DOENCA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9_DOENCA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BA9PLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BA9->BA9_CODDOE",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" BA9PLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("B41PLS") )
	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Tipos de tabela",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_DESCRI",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B41PLS",;//XB_ALIAS
		"6",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR4->BR4_SEGMEN == '01'",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" B41PLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("B0EPLS") )//OK
	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"RE",;//XB_COLUNA
		"Tabela padrao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR8",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Descr. procedimento",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"PLSPESPROC(M->B0E_CODPAD,.F.)",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B0EPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BR8_CODPSA",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" B0EPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("B4BPLS") )
	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Cod. tabela",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_TABTIS",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_DESCM",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"04",;//XB_COLUNA
		"Cod Pad",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"01",;//XB_COLUNA
		"Cod Tab TISS",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_TABTIS",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"02",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"03",;//XB_COLUNA
		"Descricao",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_DESCM",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"02",;//XB_SEQ
		"04",;//XB_COLUNA
		"Cod Pad",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODPAD",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"B4BPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BF8->BF8_CODIGO",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" B4BPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

If !SXB->( dbSeek("BHRPLS") )
	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"1",;//XB_TIPO
		"01",;//XB_SEQ
		"DB",;//XB_COLUNA
		"Vias de acesso",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"2",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"01",;//XB_COLUNA
		"Codigo",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_CODVIA",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"4",;//XB_TIPO
		"01",;//XB_SEQ
		"02",;//XB_COLUNA
		"%",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_PERC",;//XB_CONTEM
		""})//XB_WCONTEM

	aAdd(aSXB,{	"BHRPLS",;//XB_ALIAS
		"5",;//XB_TIPO
		"01",;//XB_SEQ
		"",;//XB_COLUNA
		"",;//XB_DESCRI
		"",;//XB_DESCSPA
		"",;//XB_DESCENG
		"BGR->BGR_CODVIA",;//XB_CONTEM
		""})//XB_WCONTEM

	cTexto += STR0094 +" BHRPLS "+ STR0095 +CHR(13)+CHR(10)//A consulta ### foi criada com sucesso...
EndIf

oProcess:SetRegua2(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	
	oProcess:IncRegua2( STR0103 )//Atualizando consultas padroes...

Next i

If Empty(cTexto)
	cTexto := STR0108 + CRLF//"Não houve alterações no dicionario de consultas padrões..."
Endif

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ PlsAtuGui  º Autor ³ TOTVS Protheus     º Data ³  31/05/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao nas tabelas de guias     ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ Executa se o sistema nao possui GHI cadastrada na BCL        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuGui()
Local cOpe     := PlsIntPad()
Local cTexto   := ""
Local cFilGUI  := xFilial("BCL")
Local aBCL	   := {}
Local aBCS	   := {}
Local aBCM	   := {}
Local aTabelas := {aBCL,aBCS,aBCM}
Local aLogico  := {.T.,.T.,.T.}
Local nI       := 1

dbSelectArea("BCL")
BCL->(dbSetOrder(1))
//Verifica se a guia de tipo 6 (Guia de Honorario Indivuidual) esta cadastrada na tabela BCL (Tipos de Guias)
//Se o retorno for falso, o sistema cadastra a GHI, alias utilizados e os campos de cada alias.
//Se o retorno for verdadeiro, nao e necessario realizar o cadastro da GHI.

If !BCL->(dbSeek(cFilGUI+cOpe+"06"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCL - TIPO DA GUIA													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCL,{{"BCL_FILIAL",cFilGUI},{"BCL_CODOPE",cOpe},{"BCL_TIPGUI","06"},{"BCL_DESCRI","GUIA HONORARIO INDIVIDUAL"},{"BCL_ALIAS","BE4"},{"BCL_RDMAKE","PLSA500"},{"BCL_TIPORD","1"},{"BCL_CODCOR","03"},{"BCL_FUNINI","PLSA092INI"},{"BCL_TIPINI","1"},{"BCL_FUNSAI","PLSA092SAI"},{"BCL_TIPSAI","1"},{"BCL_FUNEDT","PLSA092EDT"},{"BCL_TIPEDT","1"},{"BCL_FUNGRV","PLSA720GRV"},{"BCL_TIPGRV","1"},{"BCL_FUNMFS","PLSA720MF"},{"BCL_TIPMFS","1"},{"BCL_GUIREL","  "},{"BCL_FUNPRO","PLSA720PRO"},{"BCL_TIPPRO","1"},{"BCL_PERINC","0"},{"BCL_TIPFBT"," "},{"BCL_FUNBTO","                                                  "},{"BCL_QTDFOL",         2},{"BCL_FUNAJU","PLSA720AJU"},{"BCL_TIPAJU","1"},{"BCL_FUNACP","PLSA720CPO"},{"BCL_TIPACP","1"},{"BCL_CDORIT","2"},{"BCL_FASE","1"}})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCS - ALIAS DAS GUIAS												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCS,{{"BCS_FILIAL",cFilGUI},{"BCS_CODOPE",cOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BE4"},{"BCS_TIPO","2"},{"BCS_CKEY","F8"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","01"},{"BCS_ORDGRV","01"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",350},{"BCS_COLINI",2},{"BCS_COLFIN",167},{"BCS_ORDFOL","01"},{"BCS_EXPF",""},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL",cFilGUI},{"BCS_CODOPE",cOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BD6"},{"BCS_TIPO","1"},{"BCS_CKEY","F9"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","02"},{"BCS_ORDGRV","02"},{"BCS_GRVAUT","1"},{"BCS_OBRIG","1"},{"BCS_LININI",1},{"BCS_LINFIN",100},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL",cFilGUI},{"BCS_CODOPE",cOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","BD7"},{"BCS_TIPO","1"},{"BCS_CKEY","F10"},{"BCS_SOMLEI","0"},{"BCS_ORDMON","03"},{"BCS_ORDGRV","03"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",105},{"BCS_LINFIN",167},{"BCS_COLINI",2},{"BCS_COLFIN",350},{"BCS_ORDFOL","02"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE",""},{"BCS_GEROBJ",""}})
	Aadd(aBCS,{{"BCS_FILIAL",cFilGUI},{"BCS_CODOPE",cOpe},{"BCS_TIPGUI","06"},{"BCS_ALIAS","B43"},{"BCS_TIPO","1"},{"BCS_CKEY",""},{"BCS_SOMLEI","0"},{"BCS_ORDMON","04"},{"BCS_ORDGRV","04"},{"BCS_GRVAUT","0"},{"BCS_OBRIG","1"},{"BCS_LININI",0},{"BCS_LINFIN",0},{"BCS_COLINI",0},{"BCS_COLFIN",0},{"BCS_ORDFOL","01"},{"BCS_EXPF","PLSA720BAJ"},{"BCS_BOTITE","1"},{"BCS_GEROBJ",""}})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCM - HONORARIO BE4 - INTERNACOES									³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BE4_GUIORI"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BE4_OPEUSR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BE4_USUARI"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BE4_MATANT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BE4_NOMUSR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BE4_CODRDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BE4_OPERDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BE4_NOMRDA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BE4_ATERNA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BE4_SENHA "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BE4_CID   "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","20"},{"BCM_CAMPO","BE4_DESCID"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BE4_ESTSOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BE4_SIGLA "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BE4_REGSOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BE4_NOMSOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BE4_CDPFSO"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","26"},{"BCM_CAMPO","BE4_CODEMP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","27"},{"BCM_CAMPO","BE4_MATRIC"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BE4_OPESOL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","28"},{"BCM_CAMPO","BE4_TIPREG"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BE4_CPFUSR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BE4_IDUSR "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BE4_DATNAS"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BE4_DIGITO"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_CONEMP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_DTFICR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_DTINCR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_HRFICR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BE4_HRINCR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BE4_VERCON"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BE4_SUBCON"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BE4_VERSUB"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BE4_MATVID"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BE4_DTDIGI"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BE4_MATUSA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BE4_CIDSEC"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BE4_DESCSE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BE4_PADINT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","43"},{"BCM_CAMPO","BE4_DESPAD"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","46"},{"BCM_CAMPO","BE4_CIDREA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BE4_DESREA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID3  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID4  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_CID5  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI3"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI4"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","49"},{"BCM_CAMPO","BE4_DESCI5"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","50"},{"BCM_CAMPO","BE4_NRAOPE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BE4_NRAEMP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BE4_ANOINT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","53"},{"BCM_CAMPO","BE4_MESINT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BE4_NUMINT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BE4_PADCON"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","59"},{"BCM_CAMPO","BE4_STATUS"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BE4_DESPDC"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BE4_TIPNAS"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","63"},{"BCM_CAMPO","BE4_TIPPAR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_DSTNAS"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_DSTPAR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BE4_VLRBPF"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BE4_SITUAC"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BE4_MSG01 "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BE4_MSG02 "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BE4_VLRGLO"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BE4_MSG03 "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BE4_VLRPAG"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BE4_VLRPF "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","AA"},{"BCM_CAMPO","BE4_FASE  "},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BE4_NUMIMP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B6"},{"BCM_CAMPO","BE4_VLRTAD"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B7"},{"BCM_CAMPO","BE4_OPELOT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B7"},{"BCM_CAMPO","BE4_VLRTPF"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","B8"},{"BCM_CAMPO","BE4_NUMLOT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BE4_CODPLA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C7"},{"BCM_CAMPO","BE4_OPEEXE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_DESPLA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_NOMEXE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C8"},{"BCM_CAMPO","BE4_REGEXE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BE4_CDPFRE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","C9"},{"BCM_CAMPO","BE4_USUOPE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BE4_DESUSP"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BE4_ESTEXE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D2"},{"BCM_CAMPO","BE4_PODRFS"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D5"},{"BCM_CAMPO","BE4_HHDIGI"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","D7"},{"BCM_CAMPO","BE4_DESOPE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E5"},{"BCM_CAMPO","BE4_BLOPAG"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E6"},{"BCM_CAMPO","BE4_MOTBPG"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BE4_DESBPG"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","K5"},{"BCM_CAMPO","BE4_TIPMAJ"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","XX"},{"BCM_CAMPO","BE4_QTDEVE"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z1"},{"BCM_CAMPO","BE4_NUMTIT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z2"},{"BCM_CAMPO","BE4_PARCEL"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z3"},{"BCM_CAMPO","BE4_TIPTIT"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z4"},{"BCM_CAMPO","BE4_PREFIX"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z5"},{"BCM_CAMPO","BE4_VLRBPR"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BE4"},{"BCM_ORDEM","Z6"},{"BCM_CAMPO","BE4_GRAUPA"},{"BCM_SOMLEI","1"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCM - HONORARIO BD6 - EVENTOS CONT. MED.							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD6_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD6_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD6_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","09"},{"BCM_CAMPO","BD6_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","10"},{"BCM_CAMPO","BD6_HORPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD6_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD6_QTDPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD6_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLGAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD6_YVLRAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD6_VLRACB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD6_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD6_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD6_VLRPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_CODESP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD6_PERTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD6_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_TPPF  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD6_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_ALIAPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD6_DALIPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD6_MAJORA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","47"},{"BCM_CAMPO","BD6_STATUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","48"},{"BCM_CAMPO","BD6_DATPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD6_DNIVAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD6_NIVAUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD6_NIVCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD6_NOMSOL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD6_CDPFSO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","83"},{"BCM_CAMPO","BD6_PROCCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","84"},{"BCM_CAMPO","BD6_VIA   "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD6_PERVIA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","90"},{"BCM_CAMPO","BD6_SEQPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","92"},{"BCM_CAMPO","BD6_QTD1  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","93"},{"BCM_CAMPO","BD6_PERC1 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","94"},{"BCM_CAMPO","BD6_QTD2  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","95"},{"BCM_CAMPO","BD6_PERC2 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","96"},{"BCM_CAMPO","BD6_QTD3  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","97"},{"BCM_CAMPO","BD6_PERC3 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD6_QTD4  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","99"},{"BCM_CAMPO","BD6_PERC4 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD6_QTD5  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD6_PERC5 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD6_QTD6  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_NIVEL "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD6_PERC6 "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD6_CDNV01"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CDNV02"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD6_CODTAB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_ALIATB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A6"},{"BCM_CAMPO","BD6_CDNV03"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","A7"},{"BCM_CAMPO","BD6_CDNV04"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B0"},{"BCM_CAMPO","BD6_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B3"},{"BCM_CAMPO","BD6_DALITB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","B5"},{"BCM_CAMPO","BD6_PERCOP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C0"},{"BCM_CAMPO","BD6_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C3"},{"BCM_CAMPO","BD6_INTERC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C4"},{"BCM_CAMPO","BD6_TIPINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C5"},{"BCM_CAMPO","BD6_USUINT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","C6"},{"BCM_CAMPO","BD6_TIPUSR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D1"},{"BCM_CAMPO","BD6_QUACOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D3"},{"BCM_CAMPO","BD6_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D4"},{"BCM_CAMPO","BD6_OPEORI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D6"},{"BCM_CAMPO","BD6_CDPDRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D7"},{"BCM_CAMPO","BD6_PROREL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","D8"},{"BCM_CAMPO","BD6_PRPRRL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E3"},{"BCM_CAMPO","BD6_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E7"},{"BCM_CAMPO","BD6_CHVNIV"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOCPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_DESBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E8"},{"BCM_CAMPO","BD6_TPTABP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","E9"},{"BCM_CAMPO","BD6_MOTBPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F1"},{"BCM_CAMPO","BD6_ENVCON"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F2"},{"BCM_CAMPO","BD6_MOTBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F4"},{"BCM_CAMPO","BD6_PAGRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","F5"},{"BCM_CAMPO","BD6_VRPRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G1"},{"BCM_CAMPO","BD6_CONSFR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G2"},{"BCM_CAMPO","BD6_F_VLOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G3"},{"BCM_CAMPO","BD6_F_VFRA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G4"},{"BCM_CAMPO","BD6_F_PPER"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G5"},{"BCM_CAMPO","BD6_F_TXOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G6"},{"BCM_CAMPO","BD6_F_TOOR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G7"},{"BCM_CAMPO","BD6_F_POTX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_CODERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G8"},{"BCM_CAMPO","BD6_PAGAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_CDTBRC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","G9"},{"BCM_CAMPO","BD6_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H1"},{"BCM_CAMPO","BD6_DALITC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","H3"},{"BCM_CAMPO","BD6_NOMCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I0"},{"BCM_CAMPO","BD6_YVLOPM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I1"},{"BCM_CAMPO","BD6_RDAEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I2"},{"BCM_CAMPO","BD6_NOMEDI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I3"},{"BCM_CAMPO","BD6_TRDAED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I4"},{"BCM_CAMPO","BD6_RPEDI "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I5"},{"BCM_CAMPO","BD6_TPRDAE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","I6"},{"BCM_CAMPO","BD6_CNPJED"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD6"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD6_VLTXPG"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCM - HONORARIO BD7 - PART. HONOR. MED. ITENS						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","06"},{"BCM_CAMPO","BD7_CODUNM"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","07"},{"BCM_CAMPO","BD7_NLANC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","08"},{"BCM_CAMPO","BD7_CODTPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","11"},{"BCM_CAMPO","BD7_DESTPA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","12"},{"BCM_CAMPO","BD7_CODRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","13"},{"BCM_CAMPO","BD7_REGPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","14"},{"BCM_CAMPO","BD7_NOMPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","15"},{"BCM_CAMPO","BD7_NOMRDA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","16"},{"BCM_CAMPO","BD7_CDPFPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","17"},{"BCM_CAMPO","BD7_SIGLA "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","18"},{"BCM_CAMPO","BD7_ESTPRE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","19"},{"BCM_CAMPO","BD7_PERCEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_CODPLA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","21"},{"BCM_CAMPO","BD7_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","22"},{"BCM_CAMPO","BD7_VLRPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","23"},{"BCM_CAMPO","BD7_TIPCOE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","24"},{"BCM_CAMPO","BD7_COEFUT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_ALIAUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","25"},{"BCM_CAMPO","BD7_DALIUS"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","29"},{"BCM_CAMPO","BD7_OPELOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","30"},{"BCM_CAMPO","BD7_NUMLOT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","31"},{"BCM_CAMPO","BD7_TPPRAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","32"},{"BCM_CAMPO","BD7_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","33"},{"BCM_CAMPO","BD7_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","34"},{"BCM_CAMPO","BD7_VLRBPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","35"},{"BCM_CAMPO","BD7_VLRAPR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","36"},{"BCM_CAMPO","BD7_VLRMAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","37"},{"BCM_CAMPO","BD7_VLRGLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","38"},{"BCM_CAMPO","BD7_PERADC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","39"},{"BCM_CAMPO","BD7_PROCAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","40"},{"BCM_CAMPO","BD7_PERAC "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","41"},{"BCM_CAMPO","BD7_CHAC  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","42"},{"BCM_CAMPO","BD7_PODDIG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","44"},{"BCM_CAMPO","BD7_CODCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","45"},{"BCM_CAMPO","BD7_DESCRI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","51"},{"BCM_CAMPO","BD7_MODCOB"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","52"},{"BCM_CAMPO","BD7_DESERR"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","54"},{"BCM_CAMPO","BD7_DSCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","55"},{"BCM_CAMPO","BD7_FATMUL"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_ACCCLI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","56"},{"BCM_CAMPO","BD7_REFTDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","57"},{"BCM_CAMPO","BD7_UNITDE"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_BLOPAG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","60"},{"BCM_CAMPO","BD7_MOTBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","61"},{"BCM_CAMPO","BD7_DESBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","62"},{"BCM_CAMPO","BD7_VLRBLO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","64"},{"BCM_CAMPO","BD7_PERHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","66"},{"BCM_CAMPO","BD7_VLRTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","67"},{"BCM_CAMPO","BD7_COEFPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","68"},{"BCM_CAMPO","BD7_TPCOPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","69"},{"BCM_CAMPO","BD7_PERPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","70"},{"BCM_CAMPO","BD7_ALIPF "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_DALIPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","71"},{"BCM_CAMPO","BD7_FTMTPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","85"},{"BCM_CAMPO","BD7_PDCGAU"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","86"},{"BCM_CAMPO","BD7_VLCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","87"},{"BCM_CAMPO","BD7_USCGAN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","98"},{"BCM_CAMPO","BD7_PROBD7"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A0"},{"BCM_CAMPO","BD7_VLRBPF"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_CODUNC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A1"},{"BCM_CAMPO","BD7_VLRTAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_RFTDEC"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A2"},{"BCM_CAMPO","BD7_SEQIMP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A3"},{"BCM_CAMPO","BD7_PRCHES"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A4"},{"BCM_CAMPO","BD7_VTXPCT"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","A5"},{"BCM_CAMPO","BD7_VTXPAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_MAJORA"},{"BCM_SOMLEI","1"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_PRTXPG"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXAP"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","BD7"},{"BCM_ORDEM","ZZ"},{"BCM_CAMPO","BD7_VLTXPG"},{"BCM_SOMLEI","0"}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BCM - HONORARIO B43 - AUT. X PROC. X PACOTE							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","01"},{"BCM_CAMPO","B43_IMGSTA"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","02"},{"BCM_CAMPO","B43_SEQUEN"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","03"},{"BCM_CAMPO","B43_CODPAD"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","04"},{"BCM_CAMPO","B43_CODPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","05"},{"BCM_CAMPO","B43_DESPRO"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","06"},{"BCM_CAMPO","B43_VALCH "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","07"},{"BCM_CAMPO","B43_VALFIX"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","08"},{"BCM_CAMPO","B43_PRINCI"},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","09"},{"BCM_CAMPO","B43_TIPO  "},{"BCM_SOMLEI","0"}})
	Aadd(aBCM,{{"BCM_FILIAL",cFilGUI},{"BCM_CODOPE",cOpe},{"BCM_TIPGUI","06"},{"BCM_ALIAS","B43"},{"BCM_ORDEM","10"},{"BCM_CAMPO","B43_NIVPAC"},{"BCM_SOMLEI","0"}})

	cTexto  := ".:" + STR0097 + '"'+AllTrim(cFilGUI)+'".' + CRLF + CRLF//Foi incluída a Guia de Honorário Individual nos Tipos de Guias da filial ###.

	oProcess:SetRegua2(Len(aTabelas))
	
	For nI:=1 to Len(aTabelas)
		If Len(aTabelas[nI]) > 0
			cAlias := substr(aTabelas[nI][1][1][1],1,3)
			SX2->(DbSetOrder(1))
			If SX2->(MsSeek(cAlias))
				DbSelectArea(cAlias)
				DbSetOrder(1)
				If cPaisLoc == "BRA"
					PlsLoadAlias(cAlias,aTabelas[nI])
				Else
					If aLogico[nI]
						PlsLoadAlias(cAlias,aTabelas[nI])
					Endif
				Endif
			Endif
		Endif
	
	oProcess:IncRegua2( "Atualizando tabelas de guias..." )//Atualizando tabelas de guias...
	
	Next

EndIf

If Empty(cTexto)
	cTexto:= STR0109 + CRLF//"Não houve alterações nas Tabelas de Tipos de Guias..."
Endif

Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSLoadAlias³ Autor ³ Henry Fila          ³ Data ³24.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de carga de base padrao PLS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PlsLoad                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsLoadAlias(cAlias,aTrab)
Local nY
Local nX

dbSelectArea("SX2")
dbSeek(cAlias)

dbSelectArea(cAlias)    
(cAlias)->( dbSetorder(01) )                      

ProcRegua(Len(aTrab))

For nX := 1 to Len(aTrab)

	RecLock(cAlias,.T.)

		IncProc(Alltrim(X2Nome(cAlias))+"...")

		For nY := 1 to Len(aTrab[nX])

			If !("_FILIAL" $ aTrab[nX][nY][1])
				FieldPut(FieldPos(aTrab[nX][nY][1]),aTrab[nX][nY][2])
		    Else
				FieldPut(FieldPos(aTrab[nX][nY][1]),xFilial(cAlias))		    
		    Endif
		Next nY

	MsUnlock()

Next nX

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso(STR0023, STR0091, { "Ok" }, 2 ) //"ATENÇÃO","Não foi possível a abertura da tabela de empresas de forma exclusiva !"
EndIf            

Return( lOpen )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= STR0092 //"Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
//Local bCode	:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , STR0009 , STR0010 , .F. ) }
Local bCode		:= {|| oDlg:End(), oProcess := MsNewProcess():New( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) }, STR0009, STR0010, .F. ), oProcess :Activate() }//Atualizando/Aguarde, atualizando ...
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, STR0093, {"Ok"} )//"Não existem bancos a serem consultados..."
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ",STR0079,STR0080, STR0078,STR0036,STR0037,STR0081,STR0080,"Recno" SIZE 430,095 OF oDlg PIXEL ;//"Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno"
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
    	                   	aRecnoSM0[oLbx:nAt,2]					,;
        	               	aRecnoSM0[oLbx:nAt,3]					,;
            	           	aRecnoSM0[oLbx:nAt,4]					,;
                	       	aRecnoSM0[oLbx:nAt,5]					,;
                    	   	aRecnoSM0[oLbx:nAt,6]					,;
	                       	aRecnoSM0[oLbx:nAt,7]					,;
    	                   	aRecnoSM0[oLbx:nAt,8]					,;
        	               	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0038 SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()