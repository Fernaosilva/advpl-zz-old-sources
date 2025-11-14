#INCLUDE "ACAA025.ch"
#Include "Protheus.ch"
#DEFINE OPEN_FILE_ERROR -1
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA025   บAutor  ณRobson Alves        บ Data ณ  11/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de Importacao dos Resultados.                   	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA025()
Local nOpca     := 0
Local aSays     := {}
Local aButtons  := {}
Local cCadastro := STR0001 //"Importa็ใo dos Resultados"
Local cPerg     := "ACA025"
Local cType     := OemToAnsi( STR0002 ) + STR0003   //"Arquivo Texto"###"(*.TXT) |*.txt|"
Local cTXTFile  := Space( 40 )

//-- Cria as perguntas.
PutSx1( cPerg, "01", "Periodo / Ano Letivo ?", "", "", "mv_ch1", "C",  6,0,0,"G",""               ,""   ,"","","mv_par01","","","","","","","","","","","","","","","","" )
PutSx1( cPerg, "02", "Simulado de ?"         , "", "", "mv_ch2", "C",  6,0,0,"G","ExistCpo('JEB')","JEB","","","mv_par02","","","","","","","","","","","","","","","","" )
PutSx1( cPerg, "03", "Simulado ate ?"        , "", "", "mv_ch3", "C",  6,0,0,"G","ExistCpo('JEB')","JEB","","","mv_par03","","","","","","","","","","","","","","","","" )
PutSx1( cPerg, "04", "Prova de ?"               , "", "", "mv_ch4", "C",  2,0,0,"G",""               ,""   ,"","","mv_par04","","","","","","","","","","","","","","","","" )
PutSx1( cPerg, "05", "Prova at้ ?"               , "", "", "mv_ch5", "C",  2,0,0,"G",""               ,""   ,"","","mv_par05","","","","","","","","","","","","","","","","" )

//-- Carrega Perguntas.
Pergunte( cPerg, .F. )

AADD( aSays, OemToAnsi( STR0004 ) )   //"Esta rotina importa os resultados de cada aluno no "
AADD( aSays, OemToAnsi( STR0005 ) )  //"Simulado conforme os parโmetros informados."
	
AADD(aButtons, {14,.T.,{| | cTXTFile := cGetFile( cType, OemToAnsi( STR0006 ), 0,, .T. )  } } ) //'Selecione o Arquivo Texto para Importa็ใo'
AADD(aButtons, { 5,.T.,{| | Pergunte( cPerg, .T.) } } )        //-- Botao Parametros    					
AADD(aButtons, { 1,.T.,{| | ( FechaBatch(), nOpca := 1 ) } } ) //-- Botao OK - Processa
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )                  //-- Botao Cancelar 

FormBatch( cCadastro, aSays, aButtons,,200,425 ) //-- Monta Tela de Processamento

If nOpca == 1
	If !Empty( cTXTFile )
		Processa( { || ACAA025Prc( cTXTFile ) }, OemToAnsi( STR0007 ) ) //"Aguarde, processando a Importa็ใo dos Resultados..."
	Else
		MsgStop( STR0008 ) //"Selecione o arquivo texto!"
	EndIf
EndIf

Return Nil                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA025Prc     บAutor  ณRobson Alves        บ Data ณ  07/05/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processamento para Apuracao do Resultado.                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA025Prc( cTXTFile )
Local cPeriod  := mv_par01   //-- Periodo / Ano Letivo
Local cCodInf  := mv_par02   //-- Codigo do Simulado
Local cProInf  := mv_par04   //-- Prova do Simulado
Local xBuffer  := ""
Local nTamSim  := 0
Local cCodSim  := ""
Local cInscr   := ""
Local cRespos  := ""
Local nA       := 0
Local lImport  := .F.
Local cNomeArq := "AC025LOG"
Local cArqLog  := __RelDir + cNomeArq + ".##R"
Local lShowLog := .F.
Local nTamResp := 0
Local lFirst   := .T.
Local cProva := ""
JED->( dbOrderNickName( "JED01" ) ) //-- Sele็ใo de Alunos.  //JED01 = JED_FILIAL+JED_CODSIM+JED_NUMPRO+JED_INSCRI
JEA->( dbSetOrder( 3 ) ) //-- Itens do Gabarito( Quest๕es ). //INDICE 3 = JEA_FILIAL+JEA_CODGAB+JEA_CODQUE
JEC->( dbSetOrder( 1 ) ) //-- Itens do Simulado( Provas ).
JEE->( dbSetOrder( 1 ) ) //-- Alunos X Respostas

//-- Verifica se o arquivo foi aberto com sucesso.
If FT_FUSE( cTXTFile ) != OPEN_FILE_ERROR

	ProcRegua( FT_FLASTREC() )

	While !FT_FEOF()

		IncProc()
		
		xBuffer := FT_FREADLN()

		/**************************
		layout da linha do arquivo
		1 3  6     12...
		PPSSSIIIIIIQQQQ...
		**************************/

      	nTamSim := Len( SubStr( xBuffer, 1, 2 ) )
      	cProva := SubStr( xBuffer, 1, 2 )
		cCodSim := "000" + SubStr( xBuffer, 3, 3)
		cInscr  := SubStr( xBuffer, 6, 6  )
		nTamResp:= Len( xBuffer ) - 11   //-- Obtem o tamhanho da string de respostas.
		cRespos := SubStr( xBuffer, 12, nTamResp )
		lFirst  := .T.
		
		//-- Verifica se o Simulado do arquivo texto NAO esta no intervalo informado.
		If cCodSim < mv_par02 .or. cCodSim > mv_par03
			ACAA025Log( cArqLog, OemToAnsi(  STR0009 + cCodSim + STR0010 + cTXTFile + STR0011 + mv_par02 + "..." + mv_par03 ), @lShowLog ) //"O c๓digo do Simulado do arquivo texto : "###" - "###" estแ diferente do Simulado informado : "

			FT_FSKIP()
			Loop
		EndIf
		
		//-- Verifica se o Simulado + Prova estแ cadastrado no Sistema.
		If !JEC->( MsSeek( xFilial("JEC") + cCodSim + cProva ) )
//		If !JEC->( MsSeek( xFilial("JEC") + cCodSim + cProInf ) )
			ACAA025Log( cArqLog, OemToAnsi( STR0012 + cCodSim + " - " + cProva) , @lShowLog ) //"O Simulado e Prova informados nใo foram encontrados: "
			
			FT_FSKIP()
			Loop
		EndIf
		
		//-- Verifica se o Aluno do arquivo texto, pertence ao Simulado + Prova informados.
		If !JED->( MsSeek( xFilial("JED") + JEC->( JEC_CODSIM + JEC_PROVA ) + cInscr ) )
			ACAA025Log( cArqLog, OemToAnsi( STR0013 + cInscr + STR0014 ) , @lShowLog ) //"O Aluno de inscri็ใo : "###" nใo pertence ao Simulado + Prova informados."
	
			FT_FSKIP()
			Loop
		EndIf  

		//Verifica se o aluno possui falta no simulado. Caso possua, grava log.
		If JED->JED_FALTA == "1"
			ACAA025Log( cArqLog, OemToAnsi( STR0021 + JED->JED_NUMRA + STR0022 + SubStr( xBuffer, 3, 3) + STR0023 ) , @lShowLog ) //"O aluno "###" faltou no simulado "###", mas tem apontamentos. "
		EndIf
		
		//-- Efetua a leitura das respostas dos do Aluno.
		For nA := 1 To Len( cRespos )

			cCodQue := StrZero( nA, TamSX3("JEA_CODQUE")[1] )
			JEA->(dbGoTop())
			If !JEA->( MsSeek( xFilial("JEA") + JEC->JEC_CODGAB + Right(cCodQue,LEN(ALLTRIM(JEA->JEA_CODQUE))) ) )
				//-- Imprime a inscricao do Aluno para as questoes nใo encontradas.
				If lFirst
					ACAA025Log( cArqLog, Space( 1 ), @lShowLog ) //-- Apenas para melhorar a visualizacao.
					ACAA025Log( cArqLog, OemToAnsi( STR0015 + cInscr + "." ) , @lShowLog ) //"RESPOSTAS DO ALUNO DE INSCRIวรO: "
					ACAA025Log( cArqLog, Space( 1 ), @lShowLog ) //-- Apenas para melhorar a visualizacao.
					
					lFirst := .F.
				EndIf
				
				ACAA025Log( cArqLog, OemToAnsi( STR0016 + cCodQue + STR0017 + JEC->JEC_CODGAB + STR0018 ) , @lShowLog ) //"Nใo existe a questใo : "###" do Gabarito : "###" utilizado no Simulado informado."
			Else
				If JEE->( MsSeek( xFilial("JEE") + JEC->( JEC_CODSIM + JEC_PROVA ) + JED->JED_NUMRA + Right(cCodQue,LEN(ALLTRIM(JEA->JEA_CODQUE))) ) )
					RecLock( "JEE", .F. )
				Else
					RecLock( "JEE", .T. )
					JEE->JEE_FILIAL := xFilial("JEE")
					JEE->JEE_CODSIM := JEC->JEC_CODSIM
					JEE->JEE_NUMPRO := JEC->JEC_PROVA
					JEE->JEE_NUMRA  := JED->JED_NUMRA
					JEE->JEE_CODQUE := JEA->JEA_CODQUE
				EndIf
				JEE->JEE_RESPOS := SubStr( cRespos, nA, 1 )
				JEE->( MsUnLock() )
				//-- Apenas para indicar que foi importado pelo menos um resultado.
				If !lImport
					lImport := .T.
				EndIf

			EndIf
		Next nA
	
		FT_FSKIP()
	EndDo

	//-- Fecha o arquivo texto.
	FT_FUSE()
	
	//-- Exibe o arquivo de Log de Importa็ใo.
	If lShowLog .And. MsgYesNo( STR0019 )  //"Visualiza o Arquivo de Log de Importa็ใo ?"
		OurSpool( cNomeArq )
	Endif
	
	//-- Apaga o arquivo de Log de Importa็ใo.
	Ferase( cArqLog )

	//-- Processa a Apuracao dos Resultados.
	If lImport

		//-- Carrega o grupo de perguntas da rotina de Apura็ใo dos Resultados.
		Pergunte( "ACA015", .F. )
		
		//-- Altera as perguntas de acordo com os apontamentos que foram processados.
		mv_par01 := cPeriod										//-- Perido / Ano Letivo.
//		mv_par04 := cProInf										//-- Prova De.
//		mv_par05 := cProInf										//-- Prova Ate.
		mv_par06 := Space( TamSX3("JAF_COD")[1] )				//-- Curso Padrao De.
		mv_par07 := Replicate( "Z", TamSX3("JAF_COD")[1] )		//-- Curso Padrao Ate
		mv_par08 := Space( TamSX3("JAH_CODIGO")[1] )			//-- Curso Vigente De.
		mv_par09 := Replicate( "Z", TamSX3("JAH_CODIGO")[1] )	//-- Curso Vigente Ate.
		mv_par10 := Space( TamSX3("JAW_PERLET")[1] )			//-- Periodo Letivo De.
		mv_par11 := Replicate( "Z", TamSX3("JAW_PERLET")[1] )	//-- Periodo Letivo Ate.
		mv_par12 := Space( TamSX3("JDK_CODIGO")[1] )			//-- Habilita็ใo De.
		mv_par13 := Replicate( "Z", TamSX3("JDK_CODIGO")[1] )	//-- Habilita็ใo Ate.
		mv_par14 := Space( TamSX3("JEC_TURMA")[1] )			//-- Turma De.
		mv_par15 := Replicate( "Z", TamSX3("JEC_TURMA")[1] )	//-- Turma Ate.
		mv_par16 := Space( TamSX3("JAH_TURNO")[1] )			//-- Turno De.
		mv_par17 := Replicate( "Z", TamSX3("JAH_TURNO")[1] )	//-- Turno Ate.
		mv_par18 := Space( TamSX3("JAH_UNIDAD")[1] )			//-- Unidade De.
		mv_par19 := Replicate( "Z", TamSX3("JAH_UNIDAD")[1] )	//-- Unidade Ate.
		mv_par20 := Space( TamSX3("JA2_NUMRA")[1] )			//-- Ra De.
		mv_par21 := Replicate( "Z", TamSX3("JA2_NUMRA")[1] )	//-- Ra Ate.
		
		//-- Executa a rotina de Apura็ใo dos Resultados.
		CursorWait()
		MsgRun( OemToAnsi( STR0020 ),, { || ACAA015Prc() } ) //"Aguarde, processando a Apura็ใo de Resultado..."
		CursorArrow()
	EndIf
Else
	MsgStop( OemToAnsi( "Problemas na abertura do arquivo : " + cTXTFile ) )
EndIf

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA025LogบAutor  ณRobson Alves        บ Data ณ  11/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera/Atualiza o arquivo de Log.                        	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo Academico - SigaGe                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA025Log( cArquivo, cMensagem, lShowLog )

AcaLog( cArquivo, cMensagem )
			
//-- Apenas para indicar que foi gerado o Log.
If !lShowLog
	lShowLog := .T.
EndIf

Return Nil
