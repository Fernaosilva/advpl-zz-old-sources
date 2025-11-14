#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"               
#INCLUDE "PRCONST.CH" 
#INCLUDE "REPA050.CH" 

#DEFINE rpHANDLE    1
#DEFINE rpTOTAL     2
#DEFINE rpTAMLINHA  3
#DEFINE rpCAMPOS    4


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  DATA  ³ BOPS ³Program.³ ALTERACAO                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³23/05/03³xxxxxx³Edilson ³Implementado o parametro cArquivo no PE R050IMP³±±
±±³        ³      ³        ³permitindo o envio do nome do arquivo processa-³±±
±±³        ³      ³        ³do para a funcao.                              ³±±
±±³14/07/03³065506³Edilson ³Implementado a criacao do PE R050ALTFIL onde o ³±±
±±³        ³      ³        ³mesmo permite que seja retornado um valor      ³±±
±±³        ³      ³        ³logico para alteracao do campo filial.         ³±±
±±³18/07/03³065560³Edilson ³Implementado a execucao por meio de JOB e      ³±±
±±³        ³      ³        ³correcao da variavel cArq.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³REPA050   ³ Autor ³ Henry Fila            ³ Data ³ 15.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Importacao de dados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function REPA050( cCodEmp, cCodFilial, cHoraStart, cPrepDepois )

Local aArquivos

DEFAULT cPrepDepois := "F"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina automatica de importacao, se os parametros de codigo da empresa e da fi- ³
//³ lial estiverem preenchidos, significa que sera rodado a importacao automatica.  ³
//³ Comando do atalho:                                                              ³
//³ C:\Protheus507\BIN\AP5RMT.EXE -P="REPA050" -Q -M -A="99" -A="01" -E=REPLICA     ³
//³ Onde: -P=nome da funcao, -Q=para nao apresentar tela, -M=para permitir criar    ³
//³       mais de um remote, -A=parametro -E=environment                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If VALTYPE( cCodEmp ) != "U"
	cCodFilial := IIF( VALTYPE( cCodFilial ) == "U", "01", cCodFilial )
	
	If cPrepDepois == "F" .Or. Empty( cHoraStart ) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Comando para executar automaticamente a abertura de arquivos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFilial MODULO "REP" TABLES "OZ1", "OZ2", "OZ3", "OZ4", "SID"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array com os arquivos a serem exportados / importados.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aArquivos := RA030Open( cCodEmp, cCodFilial )
		RPCOpenTables( aArquivos )
	EndIf 	
	
	IF !EMPTY( cHoraStart )
		WHILE !KillApp()
			If LEFT( Time(), 5 ) == cHoraStart
			
				If cPrepDepois == "T"			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Comando para executar automaticamente a abertura de arquivos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFilial MODULO "REP" TABLES "OZ1", "OZ2", "OZ3", "OZ4", "SID"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Array com os arquivos a serem exportados / importados.       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aArquivos := RA030Open( cCodEmp, cCodFilial )
					RPCOpenTables( aArquivos )
				EndIf 			
			
				ConOut( STR0014 )
				MyREPA050( cCodEmp, cCodFilial )
				ConOut( STR0015 )
				Sleep(60000)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Finaliza ambiente       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPrepDepois == "T"
					RESET ENVIRONMENT
				EndIf
			EndIf
			Sleep(5000)
		ENDDO
	ELSE
		MyREPA050( cCodEmp, cCodFilial )
	ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza ambiente       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPrepDepois == "F"
		RESET ENVIRONMENT
	EndIf
	
Else
	MyREPA050()
Endif
RETURN( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyREPA050 ³ Autor ³ Henry Fila            ³ Data ³ 09.06.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exportacao de dados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION MyREPA050( cCodEmp, cCodFilial )

Local nPos
Local cArquivo
Local aDirCR
Local aDirAL
Local cDiretory
Local cSelect
Local cType       := ""
Local lRetValue   := .F.
Local lRep050Auto := .F.

If VALTYPE( cCodEmp ) != "U"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina automatica de exportacao.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRep050Auto := .T.
	
	cSelect   := "*." + SM0->M0_CODFIL + ";*.ALL"
	cDiretory := ALLTRIM( GetMv( "MV_DIRIMP" ) )
	cDiretory += IIF( RIGHT( cDiretory, 1 ) == "\", "", "/" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta array com arquivo extensao .ALL e com cod. da filial.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDirCR := DIRECTORY( cDiretory + "*." + SM0->M0_CODFIL )
	aDirAL := DIRECTORY( cDiretory + "*.ALL" )
	
	FOR nPos := 1 TO LEN( aDirAL )
		AADD( aDirCR, aDirAL[ nPos ] )
	NEXT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Informa o diretorio antes do nome do arquivo.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FOR nPos := 1 TO LEN( aDirCR )
		aDirCR[ nPos ][1] := cDiretory + aDirCR[ nPos ][1]
	NEXT
	
Else
	cSelect   := "*."+SM0->M0_CODFIL + "; *.ALL; *.*"
	cDiretory := AllTrim( GetMv("MV_DIRIMP") )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a primeira caractere nao for uma letra ( unidade ), deve ser do servidor ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !IsAlpha( cDiretory )   
		cDiretory := "SERVIDOR" + cDiretory		
	EndIf 	

	cType  := OemToansi(STR0001) + SM0->M0_CODFIL + OemtoAnsi(STR0002) + OemtoAnsi(STR0003)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Comando para selecionar um arquivo.                          ³
	//³ Parametro: GETF_LOCALFLOPPY - Inclui o floppy drive local.   ³
	//³            GETF_LOCALHARD - Inclui o Harddisk local.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArquivo := cGetFile( cType, OemToAnsi( STR0004 + cSelect ),0, cDiretory, .T., GETF_LOCALHARD+GETF_LOCALFLOPPY )
	aDirCR := { { cArquivo } }
EndIf

FOR nPos := 1 TO LEN( aDirCR )
	cArquivo := aDirCR[ nPos ][1]
	
	IF EMPTY( cArquivo )
		IF lRep050Auto
			ConOut( OemToAnsi( STR0006 ) + cArquivo )
		ENDIF
		lRetValue := .F.
	ELSE
		IF FILE( cArquivo )    
			//Inclusao da funcao UPPER para filiais com letras minusculas                                     
			IF UPPER(RIGHT( ALLTRIM( cArquivo ), 2 )) != UPPER(SM0->M0_CODFIL) .And. ;
				UPPER( RIGHT( ALLTRIM( cArquivo ), 3 ) ) != "ALL" .And. ;
				UPPER( RIGHT( ALLTRIM( cArquivo ), 3 ) ) != "MAT"
				IF lRep050Auto
					ConOut( STR0007 )
				ELSE
					MsgAlert( OemToAnsi( STR0007 ) )
				ENDIF
				lRetValue := .F.
			ELSE
				lRetValue := .T.
			ENDIF
		ELSE
			IF lRep050Auto
				ConOut( OemToAnsi(STR0005) + cArquivo )
			ELSE
				MsgAlert( OemToAnsi( STR0005 ) + cArquivo)
			ENDIF
			lRetValue := .F.
		ENDIF
	ENDIF
	
	IF lRetValue
		IF lRep050Auto
			ProcImp( cArquivo, lRep050Auto )
		ELSE
			Processa( { |lEnd| ProcImp( cArquivo, lRep050Auto ) }, OemToAnsi( STR0008 ), OemToAnsi( STR0013 ), .F. )
		ENDIF
	ENDIF
	
NEXT

IF Existblock("R050Fim",.T.)
	ExecBlock("R050Fim",.F.,.F.,{cArquivo})
ENDIF

RETURN( lRetValue )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcImp   ³Autor  ³ Rosane Luciane Chene  ³ Data ³ 15.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processamento de Importacao dos Dados                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcImp( cArquivo, lRep050Auto)

Local nPos
Local xBuffer     := SPACE(19)
Local cAlias      := ""
Local nHdlArq     := 0
Local nTotal      := 0
Local nRegArq     := 0
Local nCampos     := 0
Local lImport     := Existblock("R050Imp",.T.)
Local lImpVer     := Existblock("R050Ver",.T.)
Local lImpCam     := Existblock("R050Cam",.T.)
Local cArqImp     := ""
Local nRegTrans   := 0
Local lSequen	  := .T.
Local lRetValue   := .T.
Local aArea       := GetArea()
Local nCountRecno := 0

aCpoImp := {}
aCampos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho do bloco de transacoes                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF VALTYPE( RA030VerX6("MV_REP_NTR") ) == "U" .Or. RA030VerX6("MV_REP_NTR") < 1
	nRegTrans := 100
ELSE
	nRegTrans := RA030VerX6("MV_REP_NTR")
ENDIF
Private aNArq  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se utiliza ou nao o controle de transacao.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lTransac := .T.

IF VALTYPE( RA030VerX6("MV_REPTRAN") ) != "U" .Or. RA030VerX6("MV_REPTRAN") == "N"
	lTransac :=  .F.
ELSE
	lTransac :=  .T.
ENDIF
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe o parametro MV_LIMPREP e pega seu conteudo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dLimpRep := RA030VerX6("MV_LIMPREP")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o arquivo ja foi importado ou nao.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AliasInDic( "OZ3" )
	
	DBSelectArea("OZ3")
	OZ3->( DBSetOrder(1) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o data da importacao e igual a Data de Limpeza   ³
	//³ do Arquivo OZ3.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF VALTYPE( dLimpRep ) != "U" .And. Type("OZ3_DATIMP") != 'U'
		
		IF dDataBase == dLimpRep
			WHILE OZ3->( !Eof() )
				If YEAR( dDataBase ) > YEAR( OZ3->OZ3_DATIMP )
					RecLock("OZ3",.F.)
					DbDelete()
					MsUnLock()
				Endif
				OZ3->( DBSkip() )
			ENDDO
		ENDIF
	ENDIF

	cArqImp := IIF( "\" $ cArquivo, SUBSTR( cArquivo, RAT( "\", cArquivo)+1), cArquivo)
	If OZ3->( DBSeek( xFilial("OZ3") + cArqImp ) )
		IF lRep050Auto
			ConOut( STR0009 )
			lRetValue := .F.
		ELSE
			lRetValue := (Aviso( STR0018 , STR0009, { STR0016, STR0017 }, 2 ) == 1)
		ENDIF
	ELSE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a sequencia do arquivo que esta sendo importado e   ³
		//³menor que a sequencia do Ultimo arquivo importado no dia.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF Existblock("R050Seq")
			lSequen := ExecBlock("R050Seq",.F.,.F.,cArqImp)
		ENDIF
		IF !lSequen   // Nao importa o arquivo.
			lRetValue := .F.
		ENDIF
	ENDIF
ENDIF

IF lRetValue
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa se o arquivo qye esta sendo importado esta ok          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF CheckDados( cArquivo, lRep050Auto )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Abre o arquivo a ser Importado                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF ( nHdlArq := FOPEN( cArquivo, FO_READ + FO_EXCLUSIVE ) ) >= 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o tamanho total do arquivo                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF ( nTotal := FSEEK( nHdlArq, 0, FS_END ) ) > 0
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posiciona o arquivo no inicio                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FSEEK( nHdlArq, 0)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Determina o tamanho de cada linha                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				IF FREAD( nHdlArq, @xBuffer, 19 ) == 19
					
					nTamLinha := VAL( SUBSTR( xBuffer, 5, 4 ) )
					cAlias    := SUBSTR( xBuffer, 2, 3)
					nLinTot   := 19
					lPassa    := .F.
					nCampos   := SUBSTR( xBuffer, 13, 3)
					nRegArq   := SUBSTR( xBuffer,  9, 4)
					cTpInd    := SUBSTR( xBuffer, 16, 1)
					cNumInd   := SUBSTR( xBuffer, 17, 1)
					
					IIF( lRep050Auto, Nil, ProcRegua( INT( nTotal/nTamLinha)+1) )
					
					WHILE nLinTot < nTotal .Or. !lRetValue
						
						IIF( lRep050Auto, Nil, IncProc( OemToAnsi(STR0011)+ cArquivo ) )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Le o proximo arquivo a ser importado                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lPassa
							xBuffer := " "
							nTam := FREAD( nHdlArq, @xBuffer, 1 )
							If xBuffer != "F"
								xBuffer := SPACE(18)
								FREAD( nHdlArq, @xBuffer, 18)
								nTamLinha := VAL( SUBSTR( xBuffer, 4, 4 ) )
								cAlias    := SUBSTR( xBuffer,  1, 3)
								nCampos   := SUBSTR( xBuffer, 12, 3)
								nRegArq   := SUBSTR( xBuffer,  8, 4)
								cTpInd    := SUBSTR( xBuffer, 15, 1)
								cNumInd   := SUBSTR( xBuffer, 16, 1)
								
								nLinTot += 19
							Else
								FREAD( nHdlArq, @xBuffer, nTamLinha-1)
								nLinTot += nTamLinha
								Loop
							EndIf
						EndIf
						
						xBuffer := SPACE(nTamLinha)
						lPassa  := .T.
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Le as linhas que indicam quais campos foram importados e a   ³
						//³ ordem para importacao                                        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCpoImp := {}
						FOR nPos := 1 TO VAL( nCampos )
							IF FREAD( nHdlArq, @xBuffer, 22) == 22
								AADD( aCpoImp,{ SUBSTR( xBuffer, 2, 10), ;
								VAL( SUBSTR( xBuffer, 12, 3)), ;
								VAL( SUBSTR( xBuffer, 15, 6) ) } )
							ELSE
								lRetValue := .F.
							ENDIF
							nLinTot += 22
						NEXT
						
						IF lRetValue
							
							nPosInicial := 2
							aCampos := {}
							
							DBSelectArea("SX3")
							SX3->( DBSetOrder(1) )
							IF SX3->( DBSeek(cAlias) )
								WHILE SX3->( !Eof() ) .And. cAlias == SX3->X3_ARQUIVO
									AADD( aCampos,{ SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, nPosInicial } )
									nPosInicial += SX3->X3_TAMANHO
									SX3->( DBSkip() )
								ENDDO
							ENDIF
							
							DBSelectArea(cAlias)
							cIndex := GetNextAlias()
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se o arquivo vai ser importado pelo msident ou pela    ³
							//³chave do Sindex                                                 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cTpInd == "I"
								IF SUBSTR( FieldName(1), 3, 1) == "_"
									cCampo := SUBSTR( cAlias, 2, 2) + If( Subs(cAlias, 1, 1) == "S","_MSIDENT","_MSIDEN")
									cMsFil := SUBSTR( cAlias, 2, 2) + "_MSFIL  "
								ELSE
									cCampo := cAlias + "_MSIDEN"
									cMsFil := cAlias + "_MSFIL "
								ENDIF
								
								cKey := cMsFil + "+" + cCampo
								
								IF FieldPos( cCampo ) == 0
									Help("1"," ","MSIDENTNAO")
									Return Nil
								ENDIF
								
								IF FieldPos( cMsFil ) == 0
									Help("1"," ","MSFILNAO")
									Return Nil
								ENDIF
								
								IndRegua( cAlias, cIndex, cKey,,,OemToAnsi(STR0012)+cAlias)
								nIndex := RetIndex(cAlias)
								dbSelectArea(cAlias)
								#IFNDEF TOP
									dbSetIndex(cIndex+OrdBagExt())
								#ENDIF
								
								DbSetOrder(nIndex+1)
							Else
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica se a importacao sera por um Indice Customizado³
								//³ou por um Indice do Sistema Padrao                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								OZ1->( DBSeek( xFilial("OZ1") + cAlias ) )
								If EMPTY( ALLTRIM( OZ1->OZ1_NICKN ) )
									If IsAlpha( cNumInd )
										(cAlias)->( DBSetOrder( ASC( cNumInd )-55 ) )
									Else
										(cAlias)->( DBSetOrder( VAL( cNumInd ) ) )
									Endif
								ELSE
									If !(cAlias)->( DBOrderNickName( ALLTRIM( OZ1->OZ1_NICKN ) ) )
										Help("1"," ","NICKNAO")
										Return Nil
									Endif
								ENDIF
								cKey := (cAlias)->( IndexKey() )
							ENDIF
							
							(cAlias)->( DBGoTop() )
							
							nCount := 0
							WHILE nCount <= nTotal
								nElem1 := 0
								nElem := 0
								
								nCountRecno := 0
								
								If lTransac
									Begin Transaction
									RA050Grav(nRegTrans,@nCount,nTotal,xBuffer,nHdlArq,cAlias,cArquivo,lImport,lImpVer,lImpCam)
									End Transaction
								Else
									RA050Grav(nRegTrans,@nCount,nTotal,xBuffer,nHdlArq,cAlias,cArquivo,lImport,lImpVer,lImpCam)
								EndIf
								
								IF cTpInd == "I"
									nElem  := Ascan(aCpoImp,{|x| x[1] == cCampo})
									nElem1 := Ascan(aCpoImp,{|x| x[1] == cMsFil})
									IF ASCAN( aCpoImp, {|x| x[1] == cMsFil } ) == 0 .Or. ;
										ASCAN( aCpoImp, {|x| x[1] == cCampo } ) == 0
										Help("1"," ","MSFIL")
										Return
									ENDIF
								ENDIF
								
							ENDDO
						ENDIF
					ENDDO
					
				ENDIF
				
			ELSE
				lRetValue := .F.
			ENDIF
			
			FClose(nHdlArq)
			
			If AliasInDic("OZ3")
				dbSelectArea("OZ3")
				If !dbSeek(xFilial("OZ3")+cArqImp)
					RecLock("OZ3",.T.)
					Replace OZ3_FILIAL With xFilial("OZ3")
					Replace OZ3_ARQUIV With cArqImp
					If Type("OZ3_DATIMP") <> "U"
						Replace OZ3_DATIMP With dDataBase
					Endif
					MsUnLock()
				EndIf
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Move o arquivo importado para o diretorio do MV_DIRBACK.     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqDest := GetMv("MV_DIRBACK") + Substr(cArquivo,Rat("\",cArquivo))
			
			COPY FILE &cArquivo To &cArqDest
			FErase(cArquivo)
			
		ELSE
			IF !lRep050Auto
				Help(1,"","PROBCOMARQ")
			EndIf
			lRetValue := .F.
		ENDIF
		
	ELSE
		IF lRep050Auto
			ConOut( STR0009 )
		ELSE
			MsgAlert(OemToAnsi(STR0010) + cArquivo )
		ENDIF
		lRetValue := .F.
	ENDIF
	
ENDIF

RestArea( aArea )

RETURN( lRetValue )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TxBin    ³ Autor ³                       ³ Data ³ 23/08/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte em binario                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TxBin()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ REPA050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TxBin()

Local cRet := ""
Local cVar

cVar := Time()
cVar := dtos(dDataBase)+Subs(cVar,1,2)+Subs(cVar,4,2)+Subs(cVar,7,2)+"99"
cRet := SAVE4IN2(Val(Subs(cVar,1,2)))
cRet += SAVE4IN2(Val(Subs(cVar,3,2)))
cRet += SAVE4IN2(Val(Subs(cVar,5,2)))
cRet += SAVE4IN2(Val(Subs(cVar,7,2)))
cRet += SAVE4IN2(Val(Subs(cVar,9,2)))
cRet += SAVE4IN2(Val(Subs(cVar,11,2)))
cRet += SAVE4IN2(Val(Subs(cVar,13,2)))
cRet += SAVE4IN2(Val(Subs(cVar,15,2)))

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CheckDados³Autor  ³ Rosane / Pedro        ³ Data ³ 15.08.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se os dados foram importados corretamente            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CheckDados( cArquivo, lRep050Auto )

Local nCheckSum := 0
Local nTotal    := 0
Local nTamLinha := 19
Local nLinTot   := 19
Local nCampos   := 0
Local nTotReg   := 0
Local nTotCampo := 0
Local nTmLinAux := 0
Local nRegArq   := 0
Local xBuffer   := SPACE(19)
Local lRetValue := .T.
LOCAL nHandle
LOCAL nPos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abri o arquivo a ser Importado                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF ( nHandle := FOPEN( cArquivo, FO_READ + FO_EXCLUSIVE ) ) >= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o tamanho total do arquivo                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF ( nTotal := FSEEK( nHandle, 0, FS_END ) ) > 0
		
		IIF( lRep050Auto, Nil, ProcRegua( INT( nTotal/nTamLinha ) ) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona o arquivo no inicio                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FSEEK( nHandle, 0 )
		
		lNroCpos  := .F.   // Verifica se o nro de campos lidos e igual ao do cabecalho
		WHILE nLinTot < nTotal .Or. !lRetValue
			
			IIF( lRep050Auto, Nil, IncProc() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Determina o tamanho de cada linha                            ³
			//³ nTamLinha = 19 na primeira vez                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			IF FREAD( nHandle, @xBuffer, nTamLinha ) == nTamLinha
				
				DO CASE
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se a 2a. posicao e' branco, se sim, o arquivo nao   ³
					//³ trouxe todos os campos informados no header.                 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					CASE LEFT( xBuffer, 1) == " " .Or. LEFT( xBuffer, 2) == "X "
						Exit
						
					CASE LEFT( xBuffer, 1) == "H"
						nTamLinha := 22
						nLinTot   += 22
						nCampos   := VAL( SUBSTR( xBuffer, 13, 3 ) )
						nRegArq   := SUBSTR( xBuffer, 9, 4 )
						nTmLinAux := VAL( SUBSTR( xBuffer, 5, 4 ) )
						xBuffer   := SPACE( nTamlinha )
						lNroCpos  := .F.
						Loop
						
					CASE LEFT( xBuffer, 1) == "X"
						nTotCampo := nTotCampo + 1
						xBuffer   := LEFT( xBuffer, 1 ) +  SPACE( nTamlinha -1 )
						nLinTot   += nTamLinha
						
					CASE LEFT( xBuffer, 1) $ "AD"
						nTotReg   := nTotReg + 1
						nCheckSum := 0
						nLinTot   += nTamLinha
						
						FOR nPos := 1 TO ( LEN( xBuffer ) - 5)
							nCheckSum := nCheckSum + ASC( SUBSTR( xBuffer, nPos, 1 ) )
						NEXT
						
						nCheckSum := nCheckSum - (Int(nCheckSum / 255) * 255 )
						nCheckArq := VAL( LEFT( RIGHT( xBuffer, 5), 3 ) )
						If nCheckArq != nCheckSum
							lRetValue := .F.
						Endif
						xBuffer := SPACE( nTamlinha )
						
					CASE LEFT( xBuffer, 1) == "F"
						nLinTot   += nTamLinha
						nTamLinha := 19
						xBuffer   := SPACE( nTamlinha )
						nTotReg   := 0
						If !lNroCpos
							lRetValue := .F.
							Exit
						Endif
						Loop
				ENDCASE
				
				IF nTotCampo > 0
					IF LEFT( xBuffer, 1) != "X"
						nTamLinha := nTmLinAux
						nTotCampo := 0
						xBuffer   := SPACE( nTmLinAux )
					ELSEIF nTotCampo == nCampos
						nTamLinha := nTmLinAux
						xBuffer   := SPACE( nTmLinAux )
						lNroCpos  := .T.
					ENDIF
				ENDIF
				
			ELSE
				lRetValue := .F.
			ENDIF
			
		ENDDO
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a variavel nTotcampo informar que possui campos e esta    ³
		//³ for diferente do informado no Header, significa que o arq.   ³
		//³ esta incompleto.                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nTotCampo > 0 .And. nTotCampo != nCampos
			lRetValue := .F.
		EndIf
		
	ELSE
		lRetValue := .F.
	ENDIF
	
	FCLOSE( nHandle )
	
ELSE
	IF !lRep050Auto
		Help(1,"","PROBCOMARQ")
	EndIf
	lRetValue := .F.
ENDIF

RETURN( lRetValue )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RA050Grav³Autora ³ Elizabeth A.E.Tamaoki ³ Data ³ 29/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos dados da replica.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RA050Grav(nRegTrans,nI,nTotal,xBuffer,nHdlArq,cAlias,cArquivo,lImport,lImpVer,lImpCam)
Local nQtdC7      := 0
Local nQUJE       := 0
Local lGrava      := .T.  
Local lR050AltFil := ( Existblock("R050ALTFIL") )
Local lRet        := .F.
Local aFldUnq     := {}
Local lVldUnq     := (GetNewPar("MV_REPUNQ","N") == "S")
Local lFound      := .F.
Local xChave, nY

nContReg := 0

#IFDEF TOP
	If lVldUnq
		aFldUnq := RA050Unq(cAlias,aCpoImp)
		lVldUnq := len(aFldUnq) > 0
	EndIf
#ELSE
	lVldUnq := .F.
#ENDIF

WHILE nContReg < nRegTrans .And. ni <= nTotal
	nContReg ++
	ni += nTamLinha
	IncProc()
	
	lGrava := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le o arquivo,joga no xBuffer, de quanto em quanto esta lendo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRead(nHdlArq,@xBuffer,nTamLinha)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le o arquivo,joga no xBuffer, de quanto em quanto esta lendo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LEFT( xBuffer, 1 ) == "F"
		nLinTot += nTamLinha
		ni := nTotal + 1
		Exit
	EndIf
	
	DBSelectArea(cAlias)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica qual o campo que ‚ a chave para importacao.Quando o  ³
	//³tipo for i ‚ o msident, caso contrario ‚ a chave do sindex    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpInd == "I"
		nElem  := ASCAN( aCpoImp, { |x| x[1] == cCampo})
		nElem1 := ASCAN( aCpoImp, { |x| x[1] == cMsFil})
		
		If nElem1 == 0 .or. nElem == 0
			Help("1"," ","MSFIL")
			Exit
		Endif
		xChave := SUBSTR( xBuffer, aCpoImp[ nElem1 ][3], aCpoImp[ nElem1 ][2])
		xChave := xChave + SUBSTR( xBuffer, aCpoImp[ nElem ][3], aCpoImp[ nElem ][2])
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O campo que contem a chave (sindex) est  sempre na £ltima     ³
		//³posicao                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nElem  := LEN( aCpoImp )
		xChave := SUBSTR( xBuffer, aCpoImp[ nElem ][3], aCpoImp[ nElem ][2])
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A tabela SM2 possui indice exclusivamente por data.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAlias == "SM2"
		xChave := StoD( xChave )
	EndIf
	
	If OZ1->OZ1_ALTFIL == "S" .And. cAlias != "SM2"
		xChave := xFilial(cAlias) + Substr(xChave,3,Len(xChave))
	Endif
   
	DBSelectArea(cAlias)
	lFound := (cAlias)->( DBSeek( xChave ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe controle de chave unica³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVldUnq
		lGrava := Ra050VldUnq(cAlias,aFldUnq,xBuffer,If(Found(),(cAlias)->(RecNo()),0))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o ponto de entrada de verificacao se pode ou nao     ³
	//³ gravar o registro.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpVer
		lGrava := ExecBlock("R050Ver",.F.,.F.,xBuffer)
	EndIf
	
	If !lGrava   // Nao grava o registro.
		nLinTot += nTamLinha
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O campo lNew indica para o execblock de atualizacao se este  ³
	//³ ‚ a primeira vez que estou importando , e o campo nQtdC7     ³
	//³ guarda o conteudo da quantidade antiga, antes de apendar o   ³
	//³ novo                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If !lFound
		RecLock(cAlias,.T.)
		lNew := .T.
	Else
		RecLock(cAlias,.F.)
		lNew := .F.
		If cAlias == "SC7"
			nQtdC7 := SC7->C7_QUANT
			nQuje  := SC7->C7_QUJE
		Endif
	EndIf
	
	DBSelectArea("SX3")
	SX3->( DBSetOrder(1) )
	SX3->( DBSeek(cAlias) )
	
	DBSelectArea(cAlias)
	
	If lImpCam
		ExecBlock("R050CAM",.F.,.F.,{aCampos,aCpoImp,xBuffer})
	Else
		FOR ny := 1 TO LEN( aCpoImp )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Procura no array dos campos de quem esta importando se existe³
			//³ o campo que foi exportado, se nao existir, procura o proximo ³
			//³ campo.                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF ( nElem := ASCAN( aCampos, { |x| x[1] == aCpoImp[ ny ][1] } ) ) > 0
				
				cCheck  := SUBSTR( xBuffer, aCpoImp[ ny ][3], aCpoImp[ ny ][2] )
				cCpoGrv := ALLTRIM( aCampos[ nElem ][1] )
				
				nPos    := FieldPos( cCpoGrv )
				
				IF aCampos[ nElem ][2] == "N"
					FieldPut( nPos, VAL( cCheck ) )
				ELSEIF aCampos[ nElem ][2] == "D"
					FieldPut( nPos, CTOD( cCheck ) )
				ELSEIF aCampos[ nElem ][2] == "C"
					FieldPut( nPos, cCheck )
				ELSEIF aCampos[ nElem ][2] == "L"
					FieldPut( nPos, IIF( cCheck == "T", .T., .F. ) )
				ENDIF
				
			ENDIF
		NEXT
	Endif
	
	If ( nCt := ASCAN( aNArq, { |x| x[1] == UPPER( cAlias ) } ) ) > 0
		aNArq[ nCt ][3] := .T.
	EndIf
	nLinTot += nTamLinha
	
	If SUBSTR( SX3->x3_campo, 3, 1) == "_"
		cCampoExp := cAlias + "->" + SUBSTR( cAlias, 2, 2 ) + "_MSEXP"
		cCpFilial := cAlias + "->" + SUBSTR( cAlias, 2, 2 ) + "_FILIAL"
	Else
		cCampoExp := cAlias + "->" + cAlias + "_MSEXP"
		cCpFilial := cAlias + "->" + cAlias + "_FILIAL"
	Endif
	
	If OZ1->OZ1_ALTFIL == "S"
		Eval( FieldBlock( cCpFilial ), xFilial(cAlias) )
	ElseIf lR050AltFil
		lRet := ExecBlock("R050ALTFIL",.F.,.F.)
		
		If ValType( lRet ) == "L" .And. lRet		
			Eval( FieldBlock( cCpFilial ), xFilial(cAlias) )
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o registro que esta sendo importado esta deletado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LEFT( xBuffer, 1 ) == "D"
		dbDelete()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o campo _MSEXP e _FILIAL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Eval( FieldBlock( cCampoExp ), LEFT( DTOC( dDataBase ), 6 ) + RIGHT( DTOC( dDataBase ), 2) )

	If !lTransac
		MsUnLock()
		(cAlias)->( FKCommit() )
	EndIf
	
	If lImport
		ExecBlock("R050Imp",.F.,.F.,{cALias,lNew,nQtdC7,nQuje,cArquivo})
	Endif
ENDDO

Return( Nil )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RA050Unq ³Autor  ³ Marcelo CUstodio      ³ Data ³ 31/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega array com os campos da chave unica do arquivo      ³±±
±±³          ³ X2_UNICO                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Nome do arquivo                                   ³±±
±±³          ³ aExp02 - Array com os campos do arquivo importado          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RA050Unq(cAlias,aCpoImp)
Local cUnico := ""
Local aField := {}
Local nPos   := 1
Local nPosCpo:= 0          
Local cCampo := ""

dbSelectArea("SX2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa arquivo no SX2             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX2->(dbSeek(cAlias))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona a chave unica do arquivo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cUnico := Upper( SX2->X2_UNICO ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Elimina as funcoes DTOS e STR e STRZERO da chave (campos data e numericos)" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cUnico := ClearKey( cUnico ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre a chave  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	While !Empty(cUnico)

		nPos := At("+",cUnico)
		cCampo := If(nPos=0,AllTrim(cUnico),SubStr(cUnico,1,nPos-1))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta array com a estrutura dos campos da chave ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPosCpo:=aScan(aCpoImp,{|x| Upper( AllTrim( x[1] ) ) = cCampo}))>0
			aAdd(aField,aCpoImp[nPosCpo])
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retira o campo da chave ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cUnico := If(nPos=0,"",SubStr(cUnico,nPos+1))
	EndDo
EndIf

Return aField


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ra050VldUnq³Autor ³ Marcelo CUstodio      ³ Data ³ 31/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o registro de acordo com a chave unica do arquivo   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - Nome do arquivo                                   ³±±
±±³          ³ aExp02 - Array com os campos da chave unica                ³±±
±±³          ³ xExp03 - Registro do arquivo importado                     ³±±
±±³          ³ nExp04 - Posicao atual do registro no arquivo              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ra050VldUnq(cAlias,aField,xBuffer,nRecNo)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local aArea     := GetArea()
Local xValor
Local nx
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query para selecao dos registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT COUNT(*) AS QTD_REG FROM "+RetSQLName(cAlias)+" "+cAlias+" WHERE "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre os campos da chave unica  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nx:=1 to len(aField)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona a informacao preenchida no campo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    xValor := SUBSTR( xBuffer, aField[ nx ][3], aField[ nx ][2] )
	Do Case
		Case ValType((cAlias)->&(aField[ nx ][1])) == "N"
			cQuery += cAlias+"."+aField[nx,1]+"="  + xValor + " AND "
		Case ValType((cAlias)->&(aField[ nx ][1])) == "D"    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz um CTOD e depois um DTOS para converter o campo em YYYYMMDD (formato SQL) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery += cAlias+"."+aField[nx,1]+"='" + DTOS(CTOD(xValor)) + "' AND "
		OtherWise
			cQuery += cAlias+"."+aField[nx,1]+"='" + xValor + "' AND "
	EndCase 
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o registro sera incluso ou excluido³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LEFT( xBuffer, 1 ) == "A"
	cQuery += "D_E_L_E_T_ = ' '"
Else
	cQuery += "D_E_L_E_T_ = '*'"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exclui o registro atual quando alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRecNo != 0
	cQuery += " AND R_E_C_N_O_ <> "+str(nRecNo)
EndIf

cQuery := ChangeQuery( cQuery )

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a consulta retornou registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := (cAliasQry)->QTD_REG == 0

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return lRet