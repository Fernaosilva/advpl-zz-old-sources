#Include "Protheus.ch"

Static cObrig :="GIA-SP"

//--------------------------------------------------------------------------
/*/{Protheus.doc} TAFXGSP

Esta rotina tem como objetivo a geracao do Arquivo Magnetico da Nova GIA - SP

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------------
Function TAFXGSP()
Local cNomWiz    := ""
Local lEnd       := .F.
Local lEnvOk	 :=	.T.

Local aWizard	:= {} //Default
Local lAutomato	:= .F. //Default

Private oProcess := Nil

//Recebo o nome da wizard
cNomWiz := Iif (!lAutomato, cObrig + FWGETCODFILIAL, "" )

If !lAutomato
	
	//Chama grid de relacionamento DIPAM X CFOP
	FDipCFOP()

	if findFunction("TAFObrVldEnv")
		lEnvOk := TAFObrVldEnv( { "C1H_RAMO" } )
	endif

	If lEnvOk
		//Cria objeto de controle do processamento
		oProcess := TAFProgress():New( { |lEnd| ProcGIASP( @lEnd, @oProcess, cNomWiz ) }, "Processando GIA" )
		oProcess:Activate()
	EndIf

Else

	ProcGIASP( @lEnd, @oProcess, cNomWiz, aWizard, lAutomato )

EndIf

//Limpando a memória
DelClassIntf()

Return( .T. )

//---------------------------------------------------------------------
/*/{Protheus.doc} ProcGIASP

Inicia o processamento para geracao da GIA

@Param lEnd      -> Verifica se a operacao foi abortada pelo usuario
       oProcess  -> Objeto da barra de progresso da emissao da GIA-SP
       cNomWiz   -> Nome da Wizard criada para a GIA
       
@Return ( Nil )

@Author Paulo V.B. Santana
@Since 15/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function ProcGIASP( lEnd, oProcess, cNomWiz, aWizard, lAutomato )

Local cFunction	:=	""
Local cSemaphore	:=	""
Local cFilSel		:=	""
Local cJobAux		:=	""
Local cErrorGIA	:=	""
Local cErrorTrd	:=	""
Local cObrig		:= "GIA-SP"
Local cInscEst	:= ""
Local cCNPJ		:= ""
Local cCNAE		:= ""

Local nIniThread	:=	0
Local nIniTimeOut	:=	0
Local nQtdThread	:=	0
Local nTimeOut	:=	0
Local nI			:=	0
Local nX			:= 0
Local nPos			:=	0
Local nProgress1	:=	0
Local nTryExec	:=	0
Local nCancelar	:=	0

Local aMV_TAFMTOF	:=	{}
Local aRegGia		:=	{}
Local aFiliais	:=	{}
Local aContab		:=	{}
Local aJobAux		:=	{}
Local aSM0			:=	{}

Local lMultThread	:=	.F.
Local lProc		:=	.T.
Local cInscEst	:= ""
Local cMesReF	:= ""
Local cAnoRef	:= ""

Default lEnd	:= .F.
Default oProcess	:= Nil
Default cNomWiz	:= ""
Default aWizard	:=	{}
Default lAutomato	:= .F.

//Função genérica para realizar a preperação do ambiente e iniciar as Threads no caso de Multi Processsamento
xParObrMT( cObrig, @cSemaphore, @lMultThread, @nQtdThread )

//Carrega informações na wizard
If !lAutomato
	
	If !xFunLoadProf( cNomWiz , @aWizard )
		Return( Nil )
	EndIf

EndIf


//Verificação das filiais selecionadas para processamento da operação
If "1" $ aWizard[1,5]

	aFiliais := xFunTelaFil( .T. )

	If Empty( aFiliais )
		lProc := .F.
	Else

		If Len( aFiliais ) > 0
	
			For nI := 1 to Len( aFiliais )
				
				DbSelectArea ("SM0")
				SM0->(msseek (cEmpAnt+aFiliais[nI][2], .T.))
				
				If aFiliais[nI][1]//Filial Selecionada
					AADD(aSM0,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_INSC})				
				Endif
			Next

		EndIf
	EndIf
Else
	AADD(aSM0,{SM0->M0_CODIGO,SM0->M0_CODFIL,SM0->M0_INSC})	
EndIf

If lProc
	
	//Alimentando o array com os registros que devem ser processados juntamente com seus respectivos filhos
	aRegGia := xTafGetObr( cObrig )

	Conout( "Tempo de Inicio " + Time() )

	If !lAutomato
		
		//Alimentando a variável de controle da barra de status do processamento
	
		nProgress1 := 7
		oProcess:Set1Progress( nProgress1 )

		//Iniciando o Processamento
		oProcess:Inc1Progress( "Preparando o Ambiente..." )
		
	EndIf

	For nI:=1 to Len(aSM0)
	
		SM0->(msseek (aSM0[nI][1]+aSM0[nI][2]))

		cFilSel  := Alltrim(SM0->M0_CODFIL)
		cInscEst := Alltrim(SM0->M0_INSC)
		cCNPJ	  := Alltrim(SM0->M0_CGC)
		cCNAE	  := Alltrim(SM0->M0_CNAE)
		
		For nX:=1 to Len(aRegGia)
		
			cFunction := aRegGIA[nX,2]
			
			//IF aRegGIA[nX,3] $ ("CR20") 
					
			//Processamento Multi Thread
			If lMultThread 

				//Inicializa variavel global de controle das Threads
				cJobAux := StrTran( "cGIA_" + FwGrpCompany() + FwCodFil(), ' ', '_' ) + StrZero( nI , 2 )

				//Seto o Status da Variavel como "0", ou seja, pendente de processamento
				PutGlbValue( cJobAux, "0" )
				GlbUnlock()

				//Adiciona o nome do arquivo de Job no array aJobAux
				aAdd( aJobAux, { cJobAux, aRegGIA[nI,3] } )

				//Variavel de controle de Start das Execuções
				nTryExec := 0
			
				While .T.
					If IPCGo( cSemaphore, cObrig, cFunction, aWizard, cFilSel, cJobAux, cInscEst, cCNPJ, cCNAE, cMesRef, cAnoRef )
						Conout( "*** Iniciando a Função  " + cFunction + " ***" )
						Exit
					Else
						nTryExec ++
						Sleep( 1000 )
					EndIf

					//Caso ocorra erro em 10 tentativas de iniciar a Thread aborta informando ao usuário o erro
					If nTryExec > 10
						cErrorTrd := "Ocorreu um erro fatal durante a inicialização das Threads, por favor reinicie o processo. Caso o erro persista entre em contato com o administrador do sistema"
						Exit
					EndIf
				EndDo

				//MonoThread
			Else
				If !lAutomato
					oProcess:Inc1Progress( "Executando o Processamento...")
				EndIf	
				&cFunction.( aWizard, cFilSel, cJobAux, cInscEst, cCNPJ, cCNAE, cMesRef, cAnoRef)

			EndIf
		
			//Caso seja encontrado algum erro durante o processamento aborto a execução
			If !Empty( Alltrim(cErrorTrd) )
				Exit
			EndIf
		
			
		Next nX

	Next nI

//Processamento Cancelado
Else
	If !lAutomato
		oProcess:Inc1Progress( "Processamento cancelado" )
		oProcess:Inc2Progress( "Clique em Finalizar" )
		oProcess:nCancel = 1
	EndIf	

EndIf

//Verifico se não ocorreu erro na inicialização das Threads
If Empty( cErrorTrd )

	//Quando o processamento se realizar em Multi Thread eu realizo a verificação do status de processamento da geração do bloco
	If lMultThread

		While .T.

			//Neste laço eu verifico quais blocos já foram encerrados para atualizar a barra de processamento de geração do ECF
			For nI := 1 to Len( aJobAux )

				//Nome da variável global de gerenciamento das threads
				cJobAux := aJobAux[nI,1]

				Do Case

					//Quando o status for igual a 1 significa que o bloco foi encerrado, sendo assim atribuo + 1 na barra de processamento
					Case GetGlbValue( cJobAux ) == "1"

						//Atualizando a barra de processamento
						If !lAutomato
							nProgress1 --
							oProcess:Inc1Progress( "Encerrando o Registro..." + aJobAux[nI,2] )
						EndIf

						//Encerro da execução da variável em memória
						ClearGlbValue( cJobAux )

					//O Tipo 9 ocorre quando ocorre Error Log na execução do bloco
					Case GetGlbValue( cJobAux ) == "9"

						nProgress1 --
						cErrorGIA += "," + aJobAux[nI,2] + " "

						//Encerro da execução da variável em memória
						ClearGlbValue( cJobAux )
				EndCase

			Next

			//Quando a variável for menor que zero significa que todos os blocos foram encerrados
			If nProgress1 <= 0
				Exit
			EndIf

			//Aguarda 1 segundo antes de executar a próxima verificação
			Sleep( 1000 )
		EndDo

		//Encerrando as threads utilizadas no processamento
		xFinalThread( cSemaphore, nQtdThread )
	EndIf
Else
	//Encerrando as threads utilizadas no processamento
	xFinalThread( cSemaphore, nQtdThread )
EndIf

//Tratamento para o botão cancelar
If !lAutomato
	nCancelar	:= oProcess:nCancel
Else
	nCancelar	:= 0
EndIf

//Tratamento para quando o processamento tem problemas
If nCancelar == 1 .or. !Empty( cErrorGIA ) .or. !Empty( cErrorTrd )

	//Cancelado o processamento
	If nCancelar == 1

		Aviso( "Atenção!", "A geração do arquivo foi cancelada com sucesso!", { "Sair" } )

	//Erro na inicialização das threads
	ElseIf !Empty( cErrorTrd )

		Aviso( "Atenção!", cErrorTrd, { "Sair" } )

	//Erro na execução dos Blocos
	Else

		cErrorGIA := "Ocorreu um erro fatal durante a geração do(s) Registro(s) " + SubStr( cErrorGIA, 2, Len( cErrorGIA ) )
		cErrorGIA += "da GIA-SP " + Chr( 10 ) + Chr( 10 )
		cErrorGIA += "Favor efetuar o reprocessamento da GIA-SP, caso o erro persista entre em contato "
		cErrorGIA += "com o administrador de sistemas / suporte Totvs" + Chr( 10 ) + Chr( 10 )

		Aviso( "Atenção!", cErrorGIA, { "Sair" } )

	EndIf

Else

	//Tratamento para exibir mensagem no console quando processamento multi thread
	If lMultThread
		Conout( "*** Realizando geração do arquivo magnético ***" )
	EndIf

	//Atualizando a barra de processamento
	If !lAutomato
		oProcess:Inc1Progress( "Informações processadas" )
		oProcess:Inc2Progress( "Consolidando as informações e gerando arquivo..." )
	EndIf

	If GerTxtCons( aSM0, aWizard )
		//Atualizando a barra de processamento
		If !lAutomato
			oProcess:Inc2Progress( "Arquivo gerado com sucesso." )
		EndIf
		msginfo("Arquivo gerado com sucesso!")
	Else
		If !lAutomato
			oProcess:Inc2Progress( "Falha na geração do arquivo." )
		EndIf
	EndIf

	Conout( "Tempo Final " + Time() )

EndIf

//Zerando os arrays utilizados durante o processamento
aSize( aJobAux, 0 )

//Zerando as Variaveis utilizadas
aJobAux := Nil

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} getObrigParam

Construção dos painéis para geração do arquivo.

@Return	aRet	-	Parametrização necessária para a rotina xFunWizard

@author Vitor Henrique
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function getObrigParam()	

Local	cNomWiz	:= cObrig+FWGETCODFILIAL 
Local 	cNomeAnt 	:= ""	
Local	aTxtApre	:= {}
Local	aPaineis	:= {}
Local	aItens1	:= {}
Local	aItens2	:= {}
Local	cTitObj1	:= ""
Local	cTitObj2	:= ""	
Local	aRet		:= {}
//
aAdd (aTxtApre, "Processando Empresa.")
aAdd (aTxtApre, "")	
aAdd (aTxtApre, "Preencha corretamente as informações solicitadas.")
aAdd (aTxtApre, "Informações necessárias para a geração do meio-magnético GIA-SP")
	
//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Informações necessárias para a geração do meio-magnético NOVA GIA.")
aAdd (aPaineis[nPos], {})

cTitObj1	:=	"Diretório do Arquivo Destino" ;				cTitObj2	:=	"Nome do Arquivo Destino"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 100);							cTitObj2	:=	Replicate ("X", 100)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Versão do Sistema Nova GIA" ;					cTitObj2	:=	"Versão do Layout Nova GIA"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 4);							    cTitObj2	:=	Replicate ("X", 4)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})



cTitObj1	:=	"Selecione Filiais:";							cTitObj2	:=  "Tipo de Gia:" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{}; 												aItens2	:=	{}
aAdd (aItens1, "0 - Não"); 										aAdd (aItens2, "01 - Normal") 
aAdd (aItens1, "1 - Sim");										aAdd (aItens2, "02 - Substitutiva") 							

aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,});				    aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})



cTitObj1	:=	"GIA com Movimento:";							cTitObj2	:=  "Gia Trasmitida:" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

aItens1	:=	{}; 												aItens2	:=	{}
aAdd (aItens1, "0 - Não"); 										aAdd (aItens2, "0 - Não")
	 										
aAdd (aItens1, "1 - Sim");										aAdd (aItens2, "1 - Sim")								

aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,});				    aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	"Mês Ref." ;									cTitObj2	:=	"Regime Tributário"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
																aItens2	:=	{}
																aAdd (aItens2, "01 - RPA (Regime Periódico de Apuração)") 
																aAdd (aItens2, "02 - RES (Regime por Estimativa)")
																aAdd (aItens2, "03 - RPA-DISPENSADO")
																aAdd (aItens2, "04 - Simples-ST") 

cTitObj1	:=	Replicate ("X", 02)							
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})



cTitObj1	:=	"Ano Ref." ;									cTitObj2	:=	"Mês Ref. Inicial"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 04);							cTitObj2	:=	Replicate ("X", 02)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})



cTitObj1	:=	"Ano Ref. Inicial" ;							cTitObj2	:=	"ICMS Fixado"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 04);							cTitObj2	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})

aAdd (aPaineis[nPos][3], {1,"",,,,,,})

aAdd( aRet, aTxtApre )
aAdd( aRet, aPaineis )
aAdd( aRet, cNomWiz )
aAdd( aRet, cNomeAnt )
aAdd( aRet, Nil )
aAdd( aRet, Nil )
aAdd( aRet, { || TAFXGSP() } )	//Code Block para o botão "Finalizar" deve executar a rotina responsável pela geração do arquivo

Return( aRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FDipCFOP

Tela de seleção de relacionamento DIPAM-B X CFOPs.

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Function FDipCFOP( )
Local nOpc := GD_INSERT+GD_UPDATE+GD_DELETE
Local nCont			:= 0
Local aArea			:= GetArea()
Local lExistGet
Local aAlter := {}

Private aColsGrid:= {}
Private aHeaGrid:= {}
Private oBrowDCFO
Private oDlg1
Private noBrw := 0

MHoBrowDCFO()
MCoBrwDCFO()

For nCont := 1 to Len(aHeaGrid)
	aAdd(aAlter,aHeaGrid[nCont,2])
Next nCont

oDlg1     := MSDialog():New( 091,232,502,820,"CFOPs por DIPAM-B",,,.F.,,,,,,.T.,,,.T. )

oBrowDCFO := MsNewGetDados():New(024,016,216,368,nOpc,"AllwaysTrue","AllwaysTrue",""      ,aAlter    ,000    ,999 ,"AllwaysTrue","","AllwaysTrue",oDlg1,aHeaGrid,aColsGrid)

oBrowDCFO:obrowse:align:= CONTROL_ALIGN_ALLCLIENT

oDlg1:bInit 		:= EnchoiceBar(oDlg1,{|| GravaGrid(),oDlg1:End()},{|| oDlg1:End()})
oDlg1:lCentered	:= .T.
oDlg1:Activate()

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MCoBrwDCFO

MHoBrowDCFO() - Monta aHeaGrid da MsNewGetDados p/Alias: CZQ

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function MHoBrowDCFO()

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("CZQ")
While !Eof() .and. SX3->X3_ARQUIVO == "CZQ" 
		If Alltrim(SX3->X3_CAMPO) $ "CZQ_CODDIP|CZQ_CODCFO|"
     		noBrw++
  			aAdd( aHeaGrid, { AlLTrim( X3Titulo() ),; // 01 - Titulo
				SX3->X3_CAMPO,;
           	SX3->X3_PICTURE,;
           	SX3->X3_TAMANHO,;
           	SX3->X3_DECIMAL,;
           	"",;
           	"",;
           	SX3->X3_TIPO,;
           	SX3->X3_F3		,;				// 09 - F3
			 	SX3->X3_CONTEXT ,;       	// 10 - Contexto
			 	SX3->X3_CBOX		,; 	  	  	// 11 - ComboBox
		    	"xFRelacao()", } ) 		   // 12 - Relacao
  		Endif
  		
   DbSkip()
End

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MCoBrwDCFO

MCoBrwDCFO() - Monta aColsGrid da MsNewGetDados para o Alias: CZQ

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function MCoBrwDCFO()
Local aAux := {}
Local nX   := 0 
Local cAliasQry	:=	GetNextAlias()

BuscaCFOP(cAliasQry)

(cAliasQry)->(dbGoTop())  
nAux:=0
While !(cAliasQry)->(eof())
	AADD(aColsGrid,Array(noBrw+1))
	nAux++
	For nX:=1 to noBrw
		If ( aHeaGrid[nX][2] == "CZQ_CODDIP")
			aColsGrid[nAux][nX] := POSICIONE("CW5",1,xFilial("CW5")+(cAliasQry)->DIPAM,"CW5_CODIGO")
		Elseif ( aHeaGrid[nX][2] == "CZQ_CODCFO")
			aColsGrid[nAux][nX] := POSICIONE("C0Y",3,xFilial("C0Y")+(cAliasQry)->CFOP,"C0Y_CODIGO")
		Else	
			aColsGrid[nAux][nX] := CZQ->(FieldGet(FieldPos(aHeaGrid[nX][2]))) 
		Endif
	Next 
	aColsGrid[Len(aColsGrid),noBrw+1]:=.F.
	
	(cAliasQry)->(DBSKIP()) 
End
(cAliasQry)->(dbCloseArea())

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaGrid

Grava na Tabela as Informações da GRID.

@Param 

@Return 

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravaGrid()
Local cIdDipam := ""
Local cIdCfop	 := ""
Local nTamACOLS:= 0
Local lGrava := .T.
Local cAlias := "CZQ"
local i      := 0

nTamACOLS := len( oBrowDCFO:Acols )
nTamAGrid := len( aColsGrid )

Begin Transaction
	dbSelectArea("CZQ")
	dbSetOrder(2)
	
	For i:=1 to len(oBrowDCFO:aCols) 
		cIdDipam := POSICIONE("CW5",2,xFilial("CW5")+oBrowDCFO:aCols[i][1],"CW5_ID")
 		cIdCfop  := POSICIONE("C0Y",1,xFilial("C0Y")+oBrowDCFO:aCols[i][2],"C0Y_ID")
		lGrava	  := dbSeek(xFilial("CZQ")+cIdCfop)
		
		If oBrowDCFO:aCols[i,Len(oBrowDCFO:aHeader)+1] .And. lGrava 
			RecLock(cAlias,!lGrava)
			( cAlias ) ->( dbDelete() )
			MsUnlock()	
		ElseIf !oBrowDCFO:Acols[i,Len(oBrowDCFO:aHeader)+1]	
			If lGrava	
				RecLock(cAlias,.F.)
			Else	
				RecLock(cAlias,.T.)
			Endif
			( cAlias )->CZQ_FILIAL := xFilial("CZQ")
			( cAlias )->CZQ_ID     := cIdDipam
			( cAlias )->CZQ_IDCFOP := cIdCfop
			msUnlock()
		Endif	
	Next
	
End Transaction

Return 


//-------------------------------------------------------------------
/*/{Protheus.doc} xFRelacao

Função para retirar o X3_RELACAO do campo

@Author Paulo Sérgio V.B. Santana
@Since 16/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Function xFRelacao( )
cRet:= ""
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BuscaCFOP

Query com seleção de cfops utilizadas no período

@Author Paulo Sérgio V.B. Santana
@Since 20/04/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Function BuscaCFOP(cAliasQry)

Local cSelect		:=	""
Local cFrom		:=	""
Local cWhere		:=	""
Local cOrderBy	:=	""
Local cGroupBy	:=	""

cSelect:= " C2F.C2F_CFOP CFOP, CZQ.CZQ_ID DIPAM "
cFrom  := RetSqlName("C2F") + " C2F "
cFrom  += " LEFT JOIN " + RetSqlname('CZQ') + " CZQ ON C2F.C2F_CFOP = CZQ.CZQ_IDCFOP "
cWhere := " C2F.D_E_L_E_T_='' AND CZQ.D_E_L_E_T_=''  "
cGroupBy:=" C2F.C2F_CFOP, CZQ.CZQ_ID "
cOrderBy:=" C2F.C2F_CFOP, CZQ.CZQ_ID "

cSelect:= "%" + cSelect + "%"
cFrom  := "%" + cFrom   + "%"
cWhere := "%" + cWhere   + "%"
cGroupBy := "%" + cGroupBy   + "%"
cOrderBy := "%" + cOrderBy   + "%"

BeginSql Alias cAliasQry

	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
	GROUP BY
		%Exp:cGroupBy%
	order BY
		%Exp:cOrderBy%
EndSql

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} GerTxtGIA

Geracao do Arquivo TXT da GIA. Gera o arquivo dos registros e arquivo 
consolidado

@Param cStrTxt -> Alias da tabela de informacoes geradas pelo ECF
        lCons -> Gera o arquivo consolidado ou apenas o TXT de um registro

@Return ( Nil )

@Author Paulo V.B. Santana
@Since 22/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Function GerTxtGIA( nHandle, cTXTSys, cReg)

Local	cDirName		:=	TAFGetPath( "2" , "GIASP" )
Local	cFileDest		:=	""
Local	nRetDir		:=	0
Local	lRet			:=	.T.

//Verifica se o diretorio de gravacao dos arquivos existe no RoothPath e cria se necessario
if !File( cDirName )
	
	nRetDir := FWMakeDir( cDirName )

	if nRetDir <> 0

		cDirName	:=	""
		
		Help( ,,"CRIADIR",, "Não foi possível criar o diretório \Obrigacoes_TAF\GIASP. Erro: " + cValToChar( FError() ) , 1, 0 )
		
		lRet	:=	.F.
	
	endIf

endIf

if lRet
	
	//Tratamento para Linux onde a barra é invertida
	If GetRemoteType() == 2
		If !Empty( cDirName ) .and. ( SubStr( cDirName, Len( cDirName ), 1 ) <> "/" )
			cDirName += "/"
		EndIf
	Else
		If !Empty( cDirName ) .and. ( SubStr( cDirName, Len( cDirName ), 1 ) <> "\" )
			cDirName += "\"
		EndIf
	EndIf
	
	//Monto nome do arquivo que será gerado
	cFileDest := AllTrim( cDirName ) + cReg
	
	If Upper( Right( AllTrim( cFileDest ), 4 ) ) <> ".TXT"
		cFileDest := cFileDest + ".TXT"
	EndIf
	
	lRet := SaveTxt( nHandle, cTxtSys, cFileDest )

endif

Return( lRet )
//---------------------------------------------------------------------
/*/{Protheus.doc} GertxtCons

Geracao do Arquivo TXT da GIA. Gera o arquivo dos registros e arquivo 
consolidado

@Return ( Nil )

@Author Paulo V.B. Santana
@Since 22/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function GerTxtCons( aSM0 , aWizard )

Local cFileDest  	:=	""
Local cPathTxt		:=	TAFGetPath( "2" , "GIASP" )		                     //diretorio onde foram gerados os arquivos txt temporarios
Local ny			:=	0
Local nx			:=	0
Local cInscEst		:=	''
Local cTxtSys		:=	CriaTrab( , .F. ) + ".TXT"
Local nHandle		:=	MsFCreate( cTxtSys )
Local aFiles		:=	{}
Local nQtdcr05		:= Len(aSM0)
Local cQtdCR05		:= ""
Local cStrTxt01		:= ""
Local cStrTxt05		:= ""
Local cStrTxtFIM	:= ""

cStrTxtC01:= TAFGS01( aWizard, nQtdcr05 ) //Alimenta a variável com as informações do registro CR=01

//Tratamento para Linux onde a barra é invertida
If GetRemoteType() == 2
	If !Empty( cPathTxt ) .and. ( SubStr( cPathTxt, Len( cPathTxt ), 1 ) <> "/" )
		cPathTxt += "/"
	EndIf
Else
	If !Empty( cPathTxt ) .and. ( SubStr( cPathTxt, Len( cPathTxt ), 1 ) <> "\" )
		cPathTxt += "\"
	EndIf
EndIf

For ny:=1 to Len( aSM0 )
	
	cInscEst := Alltrim(aSM0[ny][3])
	
	aFiles := GIAFilesTxt(cPathTxt,cInscEst)
	
	 //Limpo as Variáveis
	//cStrTxt    := ""
	cStrTxt05  := ""
	cStrTxtfim := ""
	cQtdCR05   := ""
	
	for nx := 1 to Len( aFiles )
		
		//Verifica se o arquivo foi encontrado no diretorio 
		if File( aFiles[nx][1] ) 
			
			FT_FUSE( aFiles[nx][1] )	//ABRIR
			FT_FGOTOP()				//POSICIONO NO TOPO
			
			while !FT_FEOF()
	   			cBuffer := FT_FREADLN()
    			If substr(cBuffer,1,3)=="QTD"
    				cQtdCR05+= substr(cBuffer,4,4)
    			Else
     				cStrTxtfIM += cBuffer + CRLF
     			Endif
 				FT_FSKIP()
    		endDo
    	endif
	next
	
	If File(cPathTxt+"CR05" + cInscEst + ".TXT" )
		
		FT_FUSE(cPathTxt+"CR05" + cInscEst + ".TXT" )	
		FT_FGOTOP()											
			
		while !FT_FEOF()
	    	cBuffer := FT_FREADLN()
    		cStrTxt05 += cBuffer + cQtdCR05 + CRLF
    		FT_FSKIP()
 		endDo
 		
    Endif	
   
	
next


cStrTxt:= cStrTxtC01+cStrTxt05+cStrTxtFim

//atribuo inicialmente o diretorio de destino do arquivo e valido a barra e linux
cFileDest	:=	allTrim( aWizard[ 1 , 1 ] )

//Tratamento para Linux onde a barra é invertida
If GetRemoteType() == 2
	If !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) <> "/" )
		cFileDest += "/"
	EndIf
Else
	If !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) <> "\" )
		cFileDest += "\"
	EndIf
EndIf

//acrescento o nome do arquivo no diretorio selecionado pelo usuario
cFileDest	+=	Alltrim(aWizard[1][2] )	//diretorio + nome do arquivo final ( consolidado )

If Upper( Right( AllTrim( cFileDest ), 4 ) ) <> ".PRF"
	cFileDest := cFileDest + ".PRF"
EndIf

WrtStrTxt( nHandle, cStrTxt )

lRet := SaveTxt( nHandle, cTxtSys, cFileDest )

Return( lRet )

// ----------------------------
static function GIAFilesTxt(cPathTxt,cInscEst)

Local aRet	:=	{}

AADD(aRet,{cPathTxt+"CR07"+cInscEst+".TXT"})
AADD(aRet,{cPathTxt+"CR10"+cInscEst+".TXT"})
AADD(aRet,{cPathTxt+"CR20"+cInscEst+".TXT"})
AADD(aRet,{cPathTxt+"CR30"+cInscEst+".TXT"})
AADD(aRet,{cPathTxt+"CR31"+cInscEst+".TXT"})

return( aRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGS01

Função que retorna o conteúdo das informações do registro CR=01

@Param cStrTxt -> Variavél que contém todas as informações do arquivo

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function TAFGS01( aWizard, nQtdcr05 )
Local cStrTxt:= " "

cStrTxt:= "01"                     											 //CodigoRegistro
cStrTxt+= "01"                     											 //TipoDocto
cStrTxt+= dtos(dDatabase)			                                       //DataGeração
cStrTxt+= substr(Time(),1,2)+substr(Time(),4,2)+substr(Time(),7,2)        //HoraGeração
cStrTXT+= "0000"																	 //VersãoFrontEnd
cStrTXT+= Alltrim(aWizard[1][4])							                  //VersãoPref
cStrTxT+= Strzero(nQtdcr05,4) 													//Q05
cStrTxT+= CRLF 																	//Separadores

Return (cStrTxT)
