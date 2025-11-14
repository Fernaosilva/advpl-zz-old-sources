#INCLUDE "PROTHEUS.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFACONT

Rotina criada para carga das tabelas autocontidas do TAF. ( Obsoleto )

@Author	Rodrigo Aguilar
@Since		16/12/2013
@Version	1.0
/*/
//-------------------------------------------------------------------
User Function TAFACONT()
	MsgAlert( "Este processo deve ser realizado via 'Wizard de Configuração' através do Menu Miscelanea do TAF!" )
Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FGeraPath

Função para geração da path .taf (Obsoleto)

@Author	Rodrigo Aguilar
@Since		16/12/2013
@Version	1.0
/*/
//-------------------------------------------------------------------
User Function FGeraPath()

Local nI			as numeric
Local aItens		as array
Local aArquivos	as array

nI			:=	0
aItens		:=	Directory( "Atusx_TAF\autocontidas\*.*" )
aArquivos	:=	{}

RPCSetType( 3 )
RPCSetEnv( "T1", "D MG 01" )

For nI := 1 to Len( aItens )
	aAdd( aArquivos, "Atusx_TAF\autocontidas\" + aItens[nI,1] )
Next nI

MsCompress( aArquivos, "Atusx_TAF\autocontidas\AutoContidas.TAF" )

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FTafAutCon

Realiza a carga nas tabelas autocontidas.

@Param		aEmpFil	-	Array com as empresas / filiais para processamento
			oProcess	-	Objeto de controle do processamento
			cError		-	Variável que armazena o erro que ocorreu ( desenvolver... )

@Author	Rodrigo Aguilar
@Since		24/03/2015
@Version	1.0
/*/
//-------------------------------------------------------------------
Function FTafAutCon( aEmpFil, oProcess, cError, lAviso )

Local cJobAux		as character
Local cMsgErro	as character
Local cErro		as character
Local nI			as numeric
Local nLoop		as numeric
Local nThreads	as numeric
Local aJobAux		as array
Local aResumo		as array
Local aRotinas	as array
Local lRet			as logical
Local ncount		as numeric
Local nUlt			as numeric
Local aJobau2		as array

nUlt		:= 1
aJobau2	:= {}
ncount		:= 0
cJobAux	:=	""
cMsgErro	:=	""
cErro		:=	""
nI			:=	0
nLoop		:=	0
nThreads	:=	GetNewPar( "MV_AUTCMT", 5 )
aJobAux	:=	{}
aResumo	:=	{}
aRotinas	:=	TAFRotinas( ,,, 4 )
lRet		:=	.T.

For nI := 1 to Len( aEmpFil )

	//Inicializa variável global de controle de thread
	cJobAux := StrTran( "cAUTCON_" + aEmpFil[nI,1] + aEmpFil[nI,2], " ", "_" ) + StrZero( nI, 2 )
	//PutGlbValue( cJobAux, "0" )
	//GlbUnLock()

	//Adiciona o nome do arquivo de job no array aJobAux
	aAdd( aJobAux, { StrZero( nI, 2 ), cJobAux, aEmpFil[nI,1], aEmpFil[nI,2] } )
Next nI

nCount :=	Min( Len( aJobAux ), nThreads )
While nloop <= Len( aJobAux )
	ajobau2:={}
	nLoop += nCount

	For nI:=nUlt to nLoop
		If nI <= Len( aJobAux )
			//Array para gravação do log de execução
			aAdd( aResumo, { {	aJobAux[nI,3] + " - " + AllTrim( aJobAux[nI,4] ) },;
									{},;
									0 } )

			//StartJob( "FAtuTabTAF", GetEnvServer(), .F., aJobAux[nI], @aResumo, aRotinas )
			oProcess:Set2Progress( Len( aRotinas ) )
			
			FAtuTabTAF( aJobAux[ nI ] , @aResumo , aRotinas , oProcess )

			Sleep( 2500 )
			aadd(ajobau2,aJobAux[nI])
		EndIf
	Next nI
	//oProcess:Set2Progress( Len( aRotinas ) )

	//cError += SleepMT( aJobAu2, @aResumo, @oProcess, @lRet, Len( aJobAu2 ), aRotinas )

	nUlt :=	nI
EndDo

If lAviso
	Aviso( "Resumo do processamento", cErro, { "OK" }, 3 )
EndIf

//Chamada da função que monta a tela do log de execução
//TAFShowLog( aResumo )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFShowLog

Função para geração da tela de log do processamento. ( Obsoleto )

@Param		aResumo	-	Array com as informações a serem impressas
			lLogErro	-	Indica se será gerado o log de falha na carga

@Author	Rodrigo Aguilar
@Since		18/12/2013
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function TAFShowLog( aResumo, lLogErro )

Local oDlgLog		as object
Local oMemo		as object
Local cTxt			as character
Local cFileLog	as character
Local cTxtIntro	as character
Local cFile		as character
Local cMask		as character
Local nX			as numeric
Local nY			as numeric

oDlgLog	:=	Nil
oMemo		:=	Nil
cTxt		:=	""
cFileLog	:=	""
cTxtIntro	:=	""
cFile		:=	""
cMask		:=	"Arquivos Texto (*.TXT) |*.txt|"
nX			:=	0
nY			:=	0

If !lLogErro
	For nX := 1 To Len( aResumo )

		cTxt += Replicate( '=', 100 ) + Chr( 13 ) + Chr( 10 )
		cTxt += "Atualização: Empresa " + aResumo[ nX ][ 1 ][ 1 ] + Chr( 13 ) + Chr( 10 )
		cTxt += Chr(13) + Chr(10)

		cTxt += "Tabelas Atualizadas no processamento:" + Chr( 13 ) + Chr( 10 )
		For nY := 1 To Len( aResumo[nX][2] )
			If aResumo[ nX ][ 2 ][nY][2] == 1
				cTxt += Iif( !Empty( aResumo[ nX ][ 2 ][ nY ][1] ), AllTrim( aResumo[ nX ][ 2 ][ nY ][1] ) + Chr( 13 ) + Chr( 10 ), "" )
			EndIf
		Next

		cTxt += Chr( 13 ) + Chr( 10 )
		cTxt += "Tabelas não Atualizadas no processamento:" + Chr( 13 ) + Chr( 10 )
		For nY := 1 To Len( aResumo[nX][2] )
			If aResumo[ nX ][ 2 ][nY][2] == 2
				cTxt += Iif( !Empty( aResumo[ nX ][ 2 ][ nY ][1] ),AllTrim( aResumo[ nX ][ 2 ][ nY ][1] ) + Chr( 13 ) + Chr( 10 ), "" )
			EndIf
		Next

		cTxt += Chr( 13 ) + Chr( 10 )

	Next nX
Else
	cTxt += Replicate( '=', 100 ) + Chr( 13 ) + Chr( 10 )
	cTxt += aResumo[ 1 ][ 1 ][ 1 ] + Chr( 13 ) + Chr( 10 )
EndIf
cTxt += Replicate( '=', 100 ) + Chr( 13 ) + Chr( 10 )

If !Empty( cTxt )

	cFileLog := MemoWrite( Criatrab( , .F. ) + ".Log", cTxt )

	cTxtIntro += "<table width='100%' border=2 cellpadding='15' cellspacing='5'>"
	cTxtIntro += "<tr>"
	cTxtIntro += "<td align='center'>"
	cTxtIntro += "<font face='Tahoma' size='+1'><b>Log de Atualização das tabelas AutoContidas do TAF</b></font>"
	cTxtIntro += "</td>"
	cTxtIntro += "</tr>"
	cTxtIntro += "<tr>"
	cTxtIntro += "<td>teste"
	cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
	cTxtIntro += "<br><br><br><br><br><br><br><br><br>"
	cTxtIntro += "</td>"
	cTxtIntro += "</tr>"
	cTxtIntro += "</table>"

	Define MsDialog oDlgLog Title "Log do Processamento" From 00,00 To 500,700 Pixel

		TSay():New( 005, 005, {|| cTxtIntro }, oDlgLog , , , , , , .T., , , 340, 200, , , , .T., , .T. )
		@045,015 Get oMemo Var cTxt Memo Size 320,150 Of oDlgLog Pixel ReadOnly
		TButton():New( 220, 180, '&Salvar...', oDlgLog, {|| cFile := cGetFile( cMask, "" ), If( cFile = "", .T., MemoWrite( cFile, cTxt ) ) }, 075, 015, , , ,.T., , , , , , )
		TButton():New( 220, 270, '&Ok', oDlgLog,{|| oDlgLog:End() }, 075, 015, , , , .T., , , , , , )

	Activate MsDialog oDlgLog Centered

EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFCrteTab

Função para criação da tabela no banco caso a mesma não exista, é
necessária a criação para que não se utilize o SXSBRA no momento de
criar a tabela, pois no caso de cliente que utilizam release anterior
a 11.80 as tabelas não existem no arquivo.

@Param		cAlias		-	Tabela a ser criada
			cEmpAnt	-	Empresa onde a tabela será criada

@Author	Rodrigo Aguilar
@Since		05/03/2014
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function TAFCrteTab( cAlias, cEmpAnt )

Local cArq			as character
Local aCmp			as array
Local lExistDic	as logical

cArq		:= cAlias + cEmpAnt + "0"
aCmp		:= {}
lExistDic	:= .F.

SX3->( DBSetOrder( 1 ) )
SX3->( DBGoTop() )

SIX->( DBSetOrder( 1 ) )
SIX->( DBGoTop() )

If SX3->( MsSeek( cAlias ) )
	While SX3->( !Eof() ) .and. SX3->X3_ARQUIVO == cAlias
		aAdd( aCmp, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
		SX3->( DBSkip() )
	EndDo

	If Len( aCmp ) > 0
		lExistDic := .T.

		//Prepara o banco para criação da tabela			
		TcCommit( 5, .T. )
					
		TcInternal( 30 , "AUTORECNO" )
		TcInternal( 25 , "CLOB" )
			
		CONOUT( __CRDD )
		
		DBCreate( cArq, aCmp, __cRdd )
		
		//Finaliza o banco após criação da tabela
		TcCommit( 5, .F. )
					
		TcInternal( 30 , "OFF" )
		TcInternal( 25 , "OFF" )
		
		DBSelectArea( cAlias )
		( cAlias )->( DBCloseArea() )

		ConOut( "Criando Tabela " + cAlias )
	EndIf
EndIf

Return( lExistDic )

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuTabTAF

Função para criação da tabela no banco caso a mesma não exista, é
necessária a criação para que não se utilize o SXSBRA no momento de
criar a tabela, pois no caso de cliente que utilizam release anterior
a 11.80 as tabelas não existem no arquivo.

@Param		aJobAux	-	Array com informações sobre os jobs
			aResumo	-	Resumo de processamento
			aRotinas	-	Array com informações das autocontidas

@Return

@Author	Rodrigo Aguilar
@Since		05/03/2014
@Version	1.0
/*/
//-------------------------------------------------------------------
Function FAtuTabTAF( aJobAux, aResumo, aRotinas , oProcess )

Local cNThread	as character
Local cJobAux		as character
Local cEmp			as character
Local cFil			as character
Local cAlias		as character
Local cIDReg		as character
Local cField		as character
Local cQuery		as character
Local cAliasSel	as character
Local nI			as numeric
Local nJ			as numeric
Local nK			as numeric
Local nID			as numeric
Local nVerNew		as numeric
Local aContidas	as array
Local aStruct		as array
Local aField		as array
Local aRegs		as array
Local lFindTabDc	as logical
Local lGrvReg		as logical
Local cChvNF 		as character
Local oError 		as object
Local lAutomato	as logical

Private nVerEmp	as numeric
Private nVerAtu	as numeric

cNThread	:=	""
cJobAux	:=	""
cEmp		:=	""
cFil		:=	""
cAlias		:=	""
cIDReg		:=	""
cField		:=	""
cQuery		:=	""
cAliasSel	:=	""
nI			:=	0
nJ			:=	0
nK			:=	0
nID			:=	0
nVerNew	:=	FTafVAutoC()
aContidas	:=	{}
aStruct	:=	{}
aField		:=	{}
aRegs		:=	{}
lFindTabDc	:=	.T.
lGrvReg	:=	.F.
oError 	:=	ErrorBlock( { |Obj| ACErrorTaf( Obj , cJobAux ) } )
lAutomato	:=  Iif(IsBlind(),.T.,.F.)

nVerEmp	:=	0
nVerAtu	:=	0

cNThread	:=	aJobAux[1]
cJobAux	:=	aJobAux[2]
cEmp		:=	aJobAux[3]
cFil		:=	aJobAux[4]

cChvNF		:=	"C20|C21|C22|C23|C24|C25|C26|C27|C28|C29|C2A|C2B|C2C|C2D|C2E|C2F|C2G|C2H|C2I|C30|C31|C32|C33|C34|C35|C36|C37|C38|C39|C3A|C3F|C3G|C3H|C3I|C6W|C7B|CAI|CH1|CH2|"
/*
//STATUS 1 - Iniciando execução do Job
PutGlbValue( cJobAux, "1" )
GlbUnLock()

//Redefino o ambiente para a empresa passada como parâmetro
RPCClearEnv()
RPCSetType( 3 )
RPCSetEnv( cEmp, cFil,,, "TAF" )

//STATUS 2 - Conexão efetuada com sucesso
PutGlbValue( cJobAux, "2" )
GlbUnLock()
*/
PtInternal( 1, "TAF - Thread( " + cNThread + " ) - Processamento autocontidas Empresa/Filial: " + cEmp + "/" + cFil )
TcInternal( 1, "TAF - Thread( " + cNThread + " ) - Processamento autocontidas Empresa/Filial: " + cEmp + "/" + cFil )

//Obtenho o parâmetro após definição do ambiente para pegar da empresa correta
nVerEmp := GetNewPar( "MV_VAUTCON", 1000 ) //Parâmetro que indica qual a versão atual da base do cliente

Begin Sequence

	For nI := 1 to Len( aRotinas )

		// -----------------------------------------------------------------------------------------------------------------------------
		//Este trecho onde é feita a chamada via StaticCall da FAtuCont foi transferido para depois da validação TCCanOpen/TAFCrteTab abaixo.
		//se faz necessário para evitar erros dentro das funções FAtuCont de cada tabela autocontida, quando utilizadas funções como
		//dbSelectArea, TAFColumnPos e TAFAlsInDic. Essa funções tentam abrir as tabelas mas pelo fato de não terem passado ainda
		//pelo TCCanOpen/TAFCrteTab as tabelas podem não existir, causando error.log na execução.
		// -----------------------------------------------------------------------------------------------------------------------------
		//aContidas := &( "StaticCall( " + aRotinas[nI,1] + ", FAtuCont, nVerEmp, @nVerAtu )" )
		
		cAlias := aRotinas[nI,3]

		//Verifico se a tabela existe no banco, caso contrario eu as crio
		If TCCanOpen( cAlias + cEmpAnt + "0" )
			lFindTabDc := .T.
		Else
			lFindTabDc := TAFCrteTab( cAlias, cEmpAnt )
		EndIf

		aContidas := &( "StaticCall( " + aRotinas[nI,1] + ", FAtuCont, nVerEmp, @nVerAtu )" )

		If lFindTabDc
			//Gravação da tabela referência para todas as autocontidas
			If TAFAlsInDic( "T2U" )
				T099GrvTbl( aRotinas[nI,3], aRotinas[nI,1], nVerAtu )
			EndIf
		EndIf

		If lFindTabDc .and. !Empty( aContidas )
		
			If nVerAtu <= nVerEmp
				//Alimentando log de execução
				If SX2->( MsSeek( cAlias ) )
					aAdd( aResumo[Len( aResumo ),2], { cAlias + " - " + SX2->X2_NOME, 2 } )
				EndIf
				Loop
			EndIf
			
			aStruct :=	aContidas[1,1]
			aRegs 	:=	aContidas[1,2]

			//Busco o ID do arquivo que está sendo importado para verificar se trata de uma inclusão ou alteração
			nID := aScan( aStruct, { |x| x == cAlias + "_ID" } )

			If nID > 0 //Busca não pode falhar, afinal o campo de ID é obrigatório em todas as tabelas do TAF

				//Verifico se a tabela autocontida a ser carregada é uma das informadas abaixo
				//Em caso positivo, é realizado um delete nos seus registros
				TAFRegDel(cAlias)

				//Alimentando log de execução
				If SX2->( MsSeek( cAlias ) )
					aAdd( aResumo[Len( aResumo ),2], { cAlias + " - " + SX2->X2_NOME, 1 } )
				EndIf

				Begin Transaction

					nIndOrd	:=	TAFGetIdIndex (cAlias,Iif(cAlias$cChvNF,"_CHVNF",Nil))
					If nIndOrd>0
						(cAlias)->(dbSetOrder(nIndOrd))
						ConOut( "[Thread: " + cNThread + " - Emp/Fil: " + cEmp + "/" + cFil + "] - Início carga da tabela: " + cAlias + " Ord: " + (cAlias)->(IndexKey()) + ' ' + Time() )

						For nJ := 1 to Len( aRegs )

							//Guardo o ID do registro
							cIDReg := aRegs[nJ,nID]
							
							lGrvReg	:= TAFRegSeek(cAlias,aRegs[nj],cIDReg)

							If Reclock( cAlias, lGrvReg )
								For nK := 1 to Len( aStruct )
									if ( nPos := ( cAlias )->( FieldPos( aStruct[nK] ) ) ) > 0
										cField := SubStr( aStruct[nK], At( "_", aStruct[nK] ) )
										
										//Tratamento para Filial
										If cField == "_FILIAL"
											( cAlias )->( FieldPut( nPos, xFilial( cAlias ) ) )
										//Tratamento para ID
										ElseIf cField == "_ID"
											If cAlias $ "C1A|C3Z|C6U|C8Z|T71|C0Y|C8A|CHY|C1U|CUF|"
												If lGrvReg
													cIDReg := &( "StaticCall( " + aRotinas[nI,1] + ", TAFAGetId )" )
													( cAlias )->( FieldPut( nPos, cIDReg ) )
												EndIf
											Else
												( cAlias )->( FieldPut( nPos, cIDReg ) )
											Endif
										//Genérico
										Else
											aField := TamSX3( aStruct[nK] )
											If aField[3] == "N"
												( cAlias )->( FieldPut( nPos, Val( aRegs[nJ,nK] ) ) )
											Elseif aField[3] == "M"
												( cAlias )->( FieldPut( nPos, aRegs[nJ,nK] ) )
											Else
												( cAlias )->( FieldPut( nPos, PadR( aRegs[nJ,nK], aField[1] ) ) )
											EndIf
										EndIf
									Endif
								Next nK

								( cAlias )->( MsUnLock() )
								( cAlias )->( DBCommit() )
							EndIf

						Next nJ


						ConOut( "[Thread: " + cNThread + " - Emp/Fil: " + cEmp + "/" + cFil + "] - Fim carga da tabela: " + cAlias  + ' ' + Time())
					Else
						ConOut( "[Thread: " + cNThread + " - Emp/Fil: " + cEmp + "/" + cFil + "] - Carga da tabela ["+ cAlias+"] não efetuada. Indice '_ID/CHVNF' não localizado.")
					Endif

				End Transaction

			EndIf

			( cAlias )->( DBCloseArea() )
		Else
			aAdd( aResumo[Len( aResumo ),2],{ cAlias + " - Estrutura de Dicionário Inválida", 2 } )
		EndIf

		//STATUS 4 - Processamento em andamento
		PutGlbValue( cJobAux, "4" )
		GlbUnLock()
		
		If !lAutomato
			oProcess:Inc2Progress( "Processando..." )
		EndIf
	
	Next nI

	//Ao final do processamento eu gravo a versão atual do sistema após as atualizações
	If SX6->( MsSeek( Replicate( " ", Len( SX6->X6_FIL ) ) + "MV_VAUTCON" ) )
		If RecLock( "SX6", .F. )
			SX6->X6_CONTEUD := AllTrim( Str( nVerNew ) )
			SX6->X6_CONTSPA := AllTrim( Str( nVerNew ) )
			SX6->X6_CONTENG := AllTrim( Str( nVerNew ) )
		EndIf
		SX6->( MsUnlock() )
	EndIf

	//STATUS 3 - Processamento efetuado com sucesso
	PutGlbValue( cJobAux, "3" )
	GlbUnLock()

Recover

	PutGlbValue( cJobAux, "9" )
	GlbUnLock()

End Sequence

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} SleepMT

Função que controla a execução do processamento multi-thread.

@Param		aJobAux	-	Array com informações sobre os jobs
			aResumo	-	Resumo de processamento
			oProcess	-	Objeto de controle do processamento
			lRet		-	Indicador de retorno ( desenvolver... )
			nLoop		-	Quantidade de threads
			aRotinas	-	Array com informações das autocontidas

@Return	cErro		-	Mensagem de informação do processamento

@Author	Gustavo Rueda
@Since		28/05/2015
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function SleepMT( aJobAux, aResumo, oProcess, lRet, nLoop, aRotinas )

Local cJobAux		as character
Local cErro		as character
Local nRetry_0	as numeric
Local nRetry_1	as numeric
Local nRetry_2	as numeric
Local nI			as numeric
Local nThreads	as numeric
Local nCtdThread	as numeric
Local lTryRestar	as logical
Local lAutomato	as logical

cJobAux	:=	""
cErro		:=	""
nRetry_0	:=	0
nRetry_1	:=	0
nRetry_2	:=	0
nI			:=	0
nThreads	:=	GetNewPar( "MV_AUTCMT", 5 )
nCtdThread	:=	nThreads
lTryRestar	:=	.F.
lAutomato	:=  Iif(IsBlind(),.T.,.F.)

//Controle de Seguranca para Multi-Thread
For nI := 1 to Len( aJobAux )

	//Inicializa variável global de controle de thread
	cJobAux := aJobAux[nI,2]

	nRetry_0 := 0
	nRetry_1 := 0

	While .T.

		ConOut( "Thread: " + aJobAux[nI,1] + " - cJobAux: " + cJobAux + " --> " + GetGlbValue( cJobAux ) )

		Do Case

			//Tratamento para erro de subida de thread
			Case GetGlbValue( cJobAux ) == "0"

				If nRetry_0 > 50
					ConOut( Replicate( "-", 65 ) )
					ConOut( "TAFACONT.PRW: " + "Não foi possível inicializar a thread " + aJobAux[nI,1] ) //"Não foi possível inicializar a thread "
					ConOut( Replicate( "-", 65 ) )

					If !aJobAux[nI,3] $ cErro
						cErro += "** Empresa/Filial: " + aJobAux[nI,3] + "/" + aJobAux[nI,4] + " - Erro de subida de thread [" + aJobAux[nI,1] + "] - deverá ser processada novamente." + CRLF
					EndIf

					nCtdThread --
					
					lRet := .F.

					Exit
				Else
					nRetry_0 ++
				EndIf

			//Tratamento para erro de conexão
			Case GetGlbValue( cJobAux ) == "1"

				If nRetry_1 > 5
					ConOut( Replicate( "-", 65 ) )
					ConOut( "TAFACONT.PRW: " + "Erro de conexão na thread " + aJobAux[nI,1] ) //"Erro de conexão na thread "
					ConOut( "TAFACONT.PRW: " + "Número de tentativas excedidas" ) //"Número de tentativas excedidas"
					ConOut( Replicate( "-", 65 ) )

					If !aJobAux[nI,3] $ cErro
						cErro += "** Empresa/Filial: " + aJobAux[nI,3] + "/" + aJobAux[nI,4] + " - Erro de conexão na thread [" + aJobAux[nI,1] + "] - deverá ser processada novamente." + CRLF
					EndIf

					nCtdThread --
					
					lRet := .F.

					Exit
				Else

					//Aguardo um tempo maior pois a thread pode estar executando o RpcSetEnv que leva um pouco mais de tempo
					Sleep( 10000 )

					//Caso seja a quinta tentativa realizo o reinicio da Thread e reinicio o processo setando a
					//variavel de controle com o valor 0
					if nRetry_1 == 5

						//Controle para que seja iniciada uma nova thread apenas uma vez em caso de erro no processamento
						if !lTryRestar

							//Inicializa variável global de controle de job
							PutGlbValue( cJobAux, "0" )
							GlbUnLock()

							//Reiniciar thread
							ConOut( Replicate( "-", 65 ) )
							ConOut( "TAFACONT.PRW: " + "Erro de conexão na thread " + aJobAux[nI,1] ) //"Erro de conexão na thread "
							ConOut( "TAFACONT.PRW: " + "Reiniciando thread: " + aJobAux[nI,1] )
							ConOut( Replicate( "-", 65 ) )

							StartJob( "FAtuTabTAF", GetEnvServer(), .F., aJobAux[nI], @aResumo, aRotinas )

							nRetry_1 := 0
							lTryRestar := .T.
						endif

					endif

					nCtdThread ++
				EndIf

				nRetry_1 ++

			//Tratamento para erro de aplicação
			Case GetGlbValue( cJobAux ) == "2"

				If nRetry_2 > 50

					ConOut( Replicate( "-", 65 ) )
					ConOut( "TAFACONT.PRW: " + "Erro de aplicação na thread " + aJobAux[nI,1] ) //"Erro de aplicação na thread "
					ConOut( Replicate( "-", 65 ) )

					If !aJobAux[nI,3] $ cErro
						cErro += "** Empresa/Filial: " + aJobAux[nI,3] + "/" + aJobAux[nI,4] + " - Erro de aplicação na thread [" + aJobAux[nI,1] + "] - deverá ser processada novamente." + CRLF
					EndIf

					nCtdThread --
					
					lRet := .F.

					Exit
				Else
					nRetry_2 ++
				Endif

			//Thread processada corretamente
			Case GetGlbValue( cJobAux ) == "3"

				nCtdThread --

				ConOut( Replicate( "-", 65 ) )
				ConOut( "TAFACONT.PRW: " + "Término do processamento MThread das Autocontidas " + aJobAux[nI,1] ) //"Término do processamento MThread das Autocontidas "
				ConOut( Replicate( "-", 65 ) )

				If !aJobAux[nI,3] $ cErro
					cErro += "** Empresa: " + aJobAux[nI,3] + " - Término do processamento MThread das Autocontidas com sucesso." + CRLF
				EndIf
				
				If !lAutomato
					oProcess:Inc2Progress( "Processando..." )
				EndIf
				
				If nLoop == Len( aJobAux )
					Exit
				ElseIf nCtdThread < nThreads
					nLoop ++

					//Inicializa variável global de controle de job
					PutGlbValue( aJobAux[nLoop,2], "0" )
					GlbUnLock()

					//Reiniciar thread
					ConOut( Replicate( "-", 65 ) )
					ConOut( "TAFACONT.PRW: " + "Iniciando novo processamento - thread: " + aJobAux[nLoop,1] )
					ConOut( Replicate( "-", 65 ) )

					StartJob( "FAtuTabTAF", GetEnvServer(), .F., aJobAux[nI], @aResumo, aRotinas )

					nCtdThread ++

					Exit
				EndIf

			//Incremento da régua - Processamento em andamento
			Case GetGlbValue( cJobAux ) == "4"
				
				If !lAutomato
					oProcess:Inc2Progress( "Processando..." )
				EndIf
			
			//Erro na execução da thread
			Case GetGlbValue( cJobAux ) == "9"

				ConOut( Replicate( "-", 65 ) )
				ConOut( "TAFACONT.PRW: " + "Não foi possível continuar o processamento, a thread " + aJobAux[nI,1] + "apresentou problemas." ) //"Não foi possível continuar o processamento, a thread "
				ConOut( Replicate( "-", 65 ) )

				If !aJobAux[nI,3] $ cErro
					cErro += "** Empresa: " + aJobAux[nI,3] + " - Não foi possível continuar o processamento, a thread " + aJobAux[nI,1] + "apresentou problemas. Reinicie o processo somente para esta Empresa." + CRLF
				EndIf

				nCtdThread --
				
				lRet := .F.

				Exit

		EndCase

		Sleep( 2500 )

	EndDo

Next nI

Return( cErro )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRegDel

Função criada para deletar os registros de autocontidas pré determi-
nadas

@Param	cAlias	-	Tabela a ser apagada

@Return	Nil		-	Caso o registro não exista (.T.), se existir (.F.)

@Author	Veronica de Almeida Toledo
@Since		07/09/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function TAFRegDel(cAlias)					
	If cAlias $ "C86|C87|C88|C8C|C8E|C8F|C8G|C8H|C8I|C8J|C8K|C8L|C8M|C8N|C8O|C8P|C94|C95|C96|C97|C98|CAX|CAJ|CAR|CAL|CHA|T2D|C8D|CHY|C1U|"
		DBSelectArea( cAlias )
		( cAlias )->( DBGoTop() )
		While ( cAlias )->( !Eof() )
			If Reclock( cAlias, .F. )
				( cAlias )->( DBDelete() )
				( cAlias )->( MsUnlock() )
			EndIf
			( cAlias )->( DBSkip() )
		EndDo
	ElseIf cAlias == "C3Z" .and. DToS( GetAPOInfo( "TAFA163.PRW")[4] ) >= "20170908"
		DBSelectArea( "C3Z" )
		C3Z->( DBSetOrder( 3 ) ) //C3Z_FILIAL + C3Z_ID
		If C3Z->( MsSeek( xFilial( "C3Z" ) + "000100" ) )
			If Reclock( "C3Z", .F. )
				C3Z->( DBDelete() )
				C3Z->( MsUnlock() )
			EndIf
		EndIf
	EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFRegSeek

Função criada para posicionar no registro a ser alterado 

Caso o registro não seja encontrado, 
@Return	lInclui		-	Caso o registro não exista (.T.), se existir (.F.)

@Author	Veronica de Almeida Toledo
@Since		07/09/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function TAFRegSeek(cAlias,aRegistro,cIDReg)
	Local cCODReg		as character
	Local cValida		as character
	Local lInclui		as Logical
	
	Default cAlias		:= ''
	Default aRegistro	:= {}
	Default cIDReg		:= ''
	
	cCODReg	:= 	''
	cValida	:= 	''
	lRet	:= .T.
	
	If cAlias $ 'C1A|C3Z|C6U|C8Z|T71|C0Y|C8A|CHY|C1U|CUF|'
		if cAlias  == 'C1A'
			cCODReg	:= PadR(aRegistro[5],TamSX3('C1A_CODIGO')[1],'')
			cValida	:= PadR(aRegistro[7],TamSX3('C1A_VALIDA')[1],'') 
			
			lInclui	:= !(cAlias)->(MsSeek(xFilial(cAlias) + cCODReg + cValida ,.F.))
			
		ElseIf cAlias  == 'C3Z'
			cCODReg	:= PadR(aRegistro[3],TamSX3('C3Z_CODIGO')[1],'')
			cValida	:= PadR(aRegistro[5],TamSX3('C3Z_VALIDA')[1],'') 
			
			lInclui	:= !(cAlias)->(MsSeek(xFilial(cAlias)+cCODReg + cValida,.F.))
			
		ElseIf cAlias  == 'C6U'
			cCODReg	:= PadR(aRegistro[3],TamSX3('C6U_CODIGO')[1],'')
			cValida	:= PadR(aRegistro[5],TamSX3('C6U_VALIDA')[1],'') 
			
			lInclui	:= !(cAlias)->(MsSeek(xFilial(cAlias)+cCODReg + cValida,.F.))

		ElseIf cAlias == "C8Z"
			cCODReg := PadR( aRegistro[3], TamSX3( "C8Z_CODIGO" )[1], "" )
			cValida := PadR( aRegistro[5], TamSX3( "C8Z_VALIDA" )[1], "" )

			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg + cValida, .F. ) )
				
		ElseIf cAlias == "T71"
			cCODReg := PadR( aRegistro[3], TamSX3( "T71_CODIGO" )[1], "" )
			cValida := PadR( aRegistro[5], TamSX3( "T71_VALIDA" )[1], "" )

			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg + cValida, .F. ) )
		
		ElseIf cAlias == "C0Y"
			cCODReg := PadR( aRegistro[3], TamSX3( "C0Y_CODIGO" )[1], "" )
			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg, .F. ) )

		ElseIf cAlias == "C8A"
			cCODReg := PadR( aRegistro[3], TamSX3( "C8A_CDFPAS" )[1], "" )
			cValida := PadR( aRegistro[5], TamSX3( "C8A_VALIDA" )[1], "" )

			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg + cValida, .F. ) )
		ElseIf cAlias == "CHY"
			cCODReg := PadR( aRegistro[3], TamSX3( "CHY_CODIGO" )[1], "" )
			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg, .F. ) )
		ElseIf cAlias == "C1U"
			cCODReg := PadR( aRegistro[3], TamSX3( "C1U_CODIGO" )[1], "" )
			cValida := PadR( aRegistro[11], TamSX3( "C1U_VALIDA" )[1], "" )

			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg + cValida, .F. ) )			
		ElseIf cAlias == "CUF"
			cCODReg := PadR( aRegistro[5], TamSX3( "CUF_CODIGO" )[1], "" )
			cValida := PadR( aRegistro[7], TamSX3( "CUF_VALIDA" )[1], "" )

			lInclui := !( cAlias )->( MsSeek( xFilial( cAlias ) + cCODReg + cValida, .F. ) )			
		EndIf
		
		/*------------------------------------------------------------------------------
		Caso não encontra o registro, verifica se trata-se de uma inutilização
		e procura sem a data de validade.
		É imprescindível que a matriz de dados contenha os registros invalidados
		(data de validade preenchida) antes dos registros válidos com o mesmo código
		------------------------------------------------------------------------------*/
		If lInclui .And. !Empty(cValida)
			lInclui	:= !(cAlias)->(MsSeek(xFilial(cAlias) + cCODReg + Space(8),.F.))
		EndIf
	Else
		lInclui	:=	!(cAlias)->(MsSeek(xFilial(cAlias)+cIDReg))
	Endif
	
//	ConOut(IIF(lInclui,'Inclui -> ','Altera -> ') + cAlias + ' ID: ' + cIDReg + ' COD: ' + cCODReg)
Return lInclui		
		
//-------------------------------------------------------------------
/*/{Protheus.doc} FTafVAutoC

Função criada para controle da versão das auto-contidas

Sempre que for alterado alguma tabela auto-contida, além de alterar a versão no fonte responsável pelo cadastro
(Exemplo, modelo de documento fiscal TAFA001 ),  deve-se alterar essa rotina para que possamos saber qual a última
versão de tabela auto-contida que foi utilizada no TFS

@Return	nVerAutCon		-	Versão mais atual das tabelas auto-contidas

@Author	Rodrigo Aguilar
@Since		07/04/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function FTafVAutoC()

Local nVerAutCon	as numeric

nVerAutCon := 1023.01

Return( nVerAutCon )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFCheckAC

Função criada para que seja selecionado os cadastros de auto-contida que deseja atualizar 


@Author	Rodrigo Aguilar	
@Since		16/11/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function TAFCheckAC()

Local cArq := ""

Local _stru   := {}
Local aCpoBro := {}

Local lConfirm := .F.

Local oDlgLocal, oMark 

Local lInverte  := .F.
Local lRet      := .F.

Local cMark   := GetMark()

Local cAliasTRB := GetNextAlias()

//Estrutura da tabela temporaria
Aadd( _stru,{ "OK", "C"	, 2	,	0			} )
Aadd( _stru,{ "CADASTRO", "C"	, 100	,0	} )
Aadd( _stru,{ "ALIAS"   , "C"	, 3	,0		} )

cArq := Criatrab( _stru, .T. )
DbUseArea( .T., , carq, cAliasTRB )

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro do Codigo de Ajuste'
	(cAliasTRB)->ALIAS    := 'C1A'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro de Municípios'
	(cAliasTRB)->ALIAS    := 'C07'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro de CFOPs'
	(cAliasTRB)->ALIAS    := 'C0Y'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro do Código Brasileiro de Ocupação'
	(cAliasTRB)->ALIAS    := 'C8Z'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro de CEST'
	(cAliasTRB)->ALIAS    := 'T71'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro de Códigos e Alíquotas de Fpas/Terceiros'
	(cAliasTRB)->ALIAS    := 'C8A'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Código de Subitem'
	(cAliasTRB)->ALIAS    := 'CHY'
(cAliasTRB)->( MsUnlock() ) 

RecLock( cAliasTRB, .T. )
	(cAliasTRB)->CADASTRO := 'Cadastro de Natureza de Receita'
	(cAliasTRB)->ALIAS    := 'C1U'
(cAliasTRB)->( MsUnlock() ) 

//Definindo a visualização das informações
aCpoBro	:= {{ "OK"		,, " "   ,"@!"},;	
				{ "CADASTRO"	,,"Cadastro"  ,"@!"},;
				{ "ALIAS"		,, "Alias"     ,"@!" } } 
				
//Posicionando no inicio da tabela temporaria
DbSelectArea( cAliasTRB )
(cAliasTRB)->( DbGoTop() )

Define Font oFont Name "Arial" Size 0, -11

Define MsDialog oDlgLocal Title "Comparador de Auto-Contidas" From 9,0 To 315,800 Pixel 
	
	TSay():New( 10 , 1 , {|| "Selecione os cadastros desejados" } , oDlgLocal , , oFont , .F. , .F. , .F. , .T. , , , 200 , 10 , .F. , .F. , .F. , .F. , .F. ) 
	oMark := MsSelect():New( cAliasTRB, "OK", "", aCpoBro, @lInverte, @cMark,{30,1,150,400},,,,,{})

Activate MsDialog oDlgLocal Centered On Init EnchoiceBar( oDlgLocal,{ || lConfirm := .T., oDlgLocal:End() }, { || oDlgLocal:End() } )

If lConfirm
	
	//Verifico se algum trabalhador foi selecionado
	(cAliasTRB)->( DbGoTop() )
	While (cAliasTRB)->( !Eof() )
		If !Empty( (cAliasTRB)->OK ) 
			
			if (cAliasTRB)->ALIAS == 'C1A'
				Processa( { || FAtuCodAju() }, 	 "Atualização dos códigos de ajuste da apuração" )
			endif

			if (cAliasTRB)->ALIAS == 'C07'
				Processa( { || FAtuCodMunic() }, "Atualização dos códigos de municipio" )
			endif

			if (cAliasTRB)->ALIAS == 'C0Y'
				Processa( { || FAtuCodCFOP() }, "Atualização dos CFOPs" )
			endif			

			if (cAliasTRB)->ALIAS == 'T71'
				Processa( { || FAtuCodCFOP() }, "Atualização dos CEST" )
			endif										
			
		EndIf 
		(cAliasTRB)->( DbSkip() )
	Enddo	
	
EndIf	

//Fecho o Alias de Trabalho utilizado
(cAliasTRB)->(DbCloseArea())

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} ACErrorTaf

Função chamada a partir de um errorblock para interromper o processo de autocontidas
quando ocorrer algum erro durante o processamento. 


@Author	Luccas Curcio
@Since		16/11/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
function ACErrorTaf( Obj , cJobAux )

PutGlbValue( cJobAux, "9" )
GlbUnLock()

Conout( 'AC - Mensagem de Erro: ' + Chr(10)+ Obj:Description )

KillApp(.T.)

return