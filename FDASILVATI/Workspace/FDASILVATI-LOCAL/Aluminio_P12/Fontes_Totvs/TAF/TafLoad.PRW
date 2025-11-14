#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH" 
#INCLUDE "TOPCONN.CH"    
#INCLUDE "APWIZARD.CH"
#INCLUDE "COLORS.CH" 
#INCLUDE "TAFLOAD.CH" 

Static cEnter := Chr(13) + Chr(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFLoad
Função chamada na inicialização do ambiente do TAF

@Author Rodrigo Aguilar
@Since 23/03/2015
@Version 1.1
/*/
//-------------------------------------------------------------------
Function TAFLoad()

Local cTitulo    := ''
Local cMensagem  := ''
Local cError     := ''
Local cDesErr	   := ''
Local cCritErr   := ''
Local ctxtRun    := ''

Local lEnd       := .F.
Local lSucesso   := .F.

Local nLenFilAnt  := Len( SX6->X6_FIL )

Local aBotoes    := {}

Local lCallWiz   := Upper( Substr( Alltrim( FunDesc() ), 1, 3 ) ) == 'WIZ'

Local cMvRelease  := GetNewPar( 'MV_TAFVER', '' )  
Local lTafWizard  := GetNewPar( 'MV_TAFWIZ', .T. )
Local cRpoRelease := GetRpoRelease()

Local oProcess	:= nil
Local oError    	:= nil

Local lVersDic	:= .F.
Local cAliasRel 	:= "T12" //Tabela utilizada para verificar se o dicionário está no release corrente 
Local lFontRPO	:= .F.
Local cFonteRel 	:= "TAFIntegraeSocial.PRW" //Fonte utilizado para verificar se o RPO está no release corrente
Local nOpcAv      := 1
Local lKillApp		:=	.F.

//Verifica se a versão do produto não é P12
If Substr(GetRpoRelease(),1,2) <> '12'

	cTitulo :=  STR0069 //"Pré-Requisitos TOTVS Automação Fiscal"
	
	//Neste momento realizo a validação dos pré-requisitos do sistema
	//Função TAFVldPreReq() - TAFDIAG.PRW ( pré-requisitos )
	If ( iif( FindFunction("TAFVldPreReq") , !( TAFVldPreReq() ) , .F. ) )
	
		//"Verifique através do Diagnóstico de sistema se o ambiente atende aos pré-requisitos mínimos para sua utilização."
		cMensagem := STR0070 + cEnter + cEnter
		
		lKillApp	:=	.T. //Flag para abortar a entrada no TAF
	Endif
	
	//Neste momento realizo a validação de compatibilidade entre dicionário e repositório de objetos 
	//Função TAFVldAmb() - TAFXFUNDIC.PRW ( dicionário x fontes )
	
	//O trecho *** .Or. !( TAFVldAmb( "2" ) *** abaixo foi comentado porque a validação de dicionário do eSocial deve ser realizada
	//apenas dentro das rotinas do eSocial, evitando que bloqueie a entrada do usuário no módulo quando o dicionário não estiver atualizado
	//As rotinas genéricas ( TAFA050, integração, validação, etc... ) devem ser tratadas com TAFColumnPos e TAFAlsInDic.
	If ( iif( FindFunction("TAFVldAmb") , !( TAFVldAmb( "1" ) /*.Or. !( TAFVldAmb( "2" )*/ ) , !TAFAlsInDic( cAliasRel ) .And. Len( GetAPOInfo( cFonteRel ) ) > 0 ) )
		
		//"Dicionário de dados com Inconsistência:"
		//"O ambiente do TAF está com o dicionário de dados incompatível com a versão dos fontes existentes no repositório de dados, este problema ocorre devido a não execução dos compatibilizadores do produto."
		//"Será necessário executar o UPDDISTR e em seguida o UPDTAF com o último arquivo diferencial ( SDFBRA ) disponível no portal do cliente."
		//"Siga as instruções do Link abaixo para realizar a atualização:"
		//"http://tdn.totvs.com.br/pages/releaseview.action?pageId=187534210"
		//"Após seguir os passos acima o acesso ao TAF será liberado!"
		cMensagem += STR0071 + STR0002 + cEnter + cEnter + STR0003 + cEnter + cEnter + STR0004	+ cEnter + cEnter
		cMensagem += STR0005 + cEnter + STR0006 + cEnter + cEnter + STR0007 + cEnter
	
		lKillApp	:=	.T.	//Flag para abortar a entrada no TAF
	Endif
	
	If lKillApp
		aBotoes   := { STR0017 , STR0008 } //"Diagnóstico" ## "Encerrar"
	
		While nOpcAv == 1
				
			nOpcAv	:=	TAFAviso( cTitulo , cMensagem , aBotoes , , STR0017 ) //"Pré-Requisitos TOTVS Automação Fiscal" ## "Diagnóstico"		
			
			If nOpcAv == 2
				KillApp( .T. )
			ElseIf nOpcAv == 1
				TAFDIAG()
			Endif		
		End
	Endif
Endif	

//Verifica se a atualização deve ser executada e se o processo não está sendo executado via Job
if lTafWizard .And. !IsBlind()

	if SX6->( msSeek( Replicate( ' ', nLenFilAnt ) + 'MV_TAFVER' ) )
	
		//verifico se deve realizar a atualização do ambiente do TAF comparando o release do ambiente com o 
		//parametro de controle
		if cRpoRelease <> cMvRelease  .Or. lCallWiz
		
			cTitulo   := STR0009 //"Atualização do TAF" 
			
			cMensagem := STR0010 + cEnter + cEnter //"Bem vindo a atualização do TAF "
			cMensagem += STR0011 //"Este processamento irá realizar a verificação e alteração das tabelas de controle interno do " 
			cMensagem += STR0012 + cRpoRelease + cEnter + cEnter//"TAF, além de atualizar as tabelas auto-contidas liberadas no release "
			cMensagem += STR0013 //"A opção 'Diagnóstico' deve ser utilizada para emitir um extrato técnico do ambiente para se a avaliar os pré-requisitos mínimos de utilização do TAF. "
			cMensagem += STR0014 + cEnter + cEnter //"Maiores detalhes sobre os pré-requisitos e/ou a rotina de 'Diagnóstico', consultar as documentações existentes no TDN( http://tdn.totvs.com/pages/releaseview.action?pageId=198934697 )."
			cMensagem += STR0015 + cEnter //"Para prosseguir com a atualização clique no botão 'Avançar' " 
			cMensagem += STR0016 + cEnter //"Atenção: Somente o administrador do sistema poderá realizar este procedimento ! "
			
			aBotoes   := { STR0017 , STR0018 , STR0019 } //{ "Diagnóstico" , "Avançar", "Cancelar" }
			
			While nOpcAv==1
				
				nOpcAv:=Aviso( cTitulo, cMensagem, aBotoes, 3 )			
				if nOpcAv == 2
					
					//verifico se o usuario logado é do grupo de administradores
					if FWIsAdmin( __cUserID ) 
			
						//realiza Chamada da Função responsável pela atualização do TAF 
						cTxtRun := STR0020 //"Iniciando Atualização do Ambiente..."	
						oProcess := TAFProgress():New( { |lEnd| lSucesso := FAtuTAF( @cError, oProcess, lCallWiz ) }, cTxtRun, .F. )
						oProcess:Activate()
											
					else
						cError := STR0021 + __cUserID + STR0022 //" O usuário " + __cUserID + " não pertence ao grupo de administradores, entre em"
						cError += STR0023 //" contato com o administrador do sistema para que ele finalize o processo de atualização do ambiente"
						cError += STR0024 //" e assim libere sua utilização. "
								
					endif
					
				ElseIf nOpcAv == 1
					TAFDIAG()
					lSucesso	:=	.t.		 	
					
				Else		
					cError := STR0025 //" Atualização cancelada pelo usuário "
					
				endif
			End
				
			//Verifico se o processamento foi realizado corretamente ou ocorreram problemas
			if lSucesso
			
				cTitulo   := STR0072 //"Processso realizaado com sucesso" 
				
				cMensagem := STR0073 //"As tabelas compartilhadas e autocontidas foram atualizadas."
				
				aBotoes   := { STR0031 } //{ "Encerrar" }	
								
				Aviso( cTitulo, cMensagem, aBotoes, 3 )
				
				lSucesso := .T.
				
			Else
				cTitulo   := STR0026 //"Atualização do TAF Cancelada" 
				
				cMensagem := STR0027  + cEnter + cEnter //"O processo de atualização do TAF foi cancelado pelo(s) seguinte(s) motivo(s):" + cEnter + cEnter
				cMensagem += "-" + cError + cEnter
				
				aBotoes   := { STR0028 } //{ "Encerrar Execução" }
				
				Aviso( cTitulo, cMensagem, aBotoes, 3 )
				
				//Quando a execução partir da Wizard não encerro a execução
				if !lCallWiz
					KillApp( .T. )
					
				else
					lSucesso := .T.
					
				endif
			
			endif	
		else
			
			//Caso a chamada da Wizard seja via Menu exibo uma mensagem para o usuário indicando
			//que o ambiente já esta atualizado com o ultimo Release
			if lCallWiz
				
				cTitulo   := STR0029 //"Ambiente já Atualizado" 
				
				cMensagem := STR0030 //"O ambiente do TAF já esta atualizado com o Release mais atual, não é possível a abertura da Wizard de Configuração "
				
				aBotoes   := { STR0031 } //{ "Encerrar" }	
								
				Aviso( cTitulo, cMensagem, aBotoes, 3 )
			endif
			lSucesso := .T.
			
		endif	
		
	else
		lSucesso := .F.
		cCritErr += STR0032 //"Parâmetro MV_TAFVER necessário para execução da Wizard de Configuração do TAF"
	endif	
	
	if !lSucesso		
		
		cTitulo :=  STR0033 //"Erro na Atualização"
		
		cMensagem := STR0034 //"Ocorreu o erro abaixo durante o processo de atualização do TAF, o SmartClient será encerrado, " 
		cMensagem += STR0035 //"para realizar o processo novamente basta acessar a 'Wizard Configuração' através do menu" 
		cMensagem += STR0036 //"Miscelanea do TAF"
		
		aBotoes   := { STR0028 } //{ "Encerrar Execução" }	
				
		Aviso( cTitulo, cMensagem + cEnter + cEnter + cCritErr, aBotoes, 3 )
		
		//Quando a execução partir da Wizard não encerro a execução
		if !lCallWiz
			KillApp( .T. )
		endif
			
	endif	
	
endif

Return ( nil )

//-------------------------------------------------------------------
/*/{Protheus.doc}FAtuTAF
Funçaõ principal responsavel pela chamada das funções executadas durante
o processo de atualização da base de dados

@Param  cError    - Variavel que armazena o erro que ocorreu 
		 oProcess  - Onjeto de controle do processamento 

@Return - NIL

@Author Rodrigo Aguilar
@Since 23/03/2015
@Version 1.1
/*/
//-------------------------------------------------------------------
Static Function FAtuTAF( cError ,oProcess, lCallWiz )

Local cSucesso	:=	""
Local cError		:=	""
Local cLog			:=	""
Local lAtualizou  := .F.
Local lMvIntTAF   := GetNewPar( 'MV_TAFINT', .T. )
Local cMvRelease  := GetNewPar( 'MV_TAFVER', '' )
Local lTafWizard  := GetNewPar( 'MV_TAFWIZ', .T. )
//Local nLenFilAnt  := Len( cFilAnt )
Local cRpoRelease := GetRpoRelease()
Local aEmpresas	:=	{}

Local aEmpFil := {}
Local nX := 0

oProcess:Set1Progress( 7 )  

if cRpoRelease <> cMvRelease .Or. lCallWiz

	aEmpresas	:=	xFunTelaFil(.T.,,,,.T.)
	
	If Len(aEmpresas) > 0

		//Atualiza tabelas autocontidas
		oProcess:Inc1Progress( STR0037 ) //"Atualizando Tabelas Auto-Contidas..."
		oProcess:Inc2Progress( STR0038 ) //"Processando ... "
		If FCarrAutoC( @cLog, oProcess, aEmpresas )
			lAtualizou := .T.
			cSucesso := cLog 
		Else
			lAtualizou := .F.
			cError := cLog
		EndIf

		//Atualiza as tabelas do TAF sem dicionário de dados
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0039 ) //"Atualizando Tabelas Internas do TAF..."
			oProcess:Inc2Progress( STR0040 + "TAFSPED"  ) //"Atualizando a tabela TAFSPED"
					
			nX := 1
			While nX <= Len(aEmpresas) .And. lAtualizou
				If aEmpresas[nX,1]
			
					lAtualizou := FAtuTabSD( 'TAFSPED' + '_' + aEmpresas[nX,2], @cError )
					
				EndIf
	
				nX++
			EndDo
		EndIf
	
		//Atualiza as tabelas do TAF sem dicionário de dados
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0039 ) //"Atualizando Tabelas Internas do TAF..."
			oProcess:Inc2Progress( STR0040 + "TAFECF"  ) //"Atualizando a tabela TAFECF"
	
			nX := 1
			While nX <= Len(aEmpresas) .And. lAtualizou
				If aEmpresas[nX,1]
			
					lAtualizou := FAtuTabSD( 'TAFECF' + '_' + aEmpresas[nX,2], @cError )
	
				EndIf
					
				nX++
			EndDo
		EndIf
		
		//Atualiza as tabelas do TAF sem dicionário de dados
		if lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0039 ) //"Atualizando Tabelas Internas do TAF..."
			oProcess:Inc2Progress( STR0040 + "TAFGERCTL"  ) //"Atualizando a tabela TAFGERCTL"
			
			lAtualizou := FAtuTabSD( 'TAFGERCTL', @cError )
		endif
			
		//Atualiza as tabelas do TAF sem dicionário de dados
		if lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0039 ) //"Atualizando Tabelas Internas do TAF..."
			oProcess:Inc2Progress( STR0040 + "TAFST2"  ) //"Atualizando a tabela TAFST2"
			
			lAtualizou := FAtuTabSD( 'TAFST2', @cError )
		endif
	
		//Atualiza as tabelas do TAF sem dicionário de dados
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0039 ) //"Atualizando Tabelas Internas do TAF..."
			oProcess:Inc2Progress( STR0040 + "TAFXERP" ) //"Atualizando a tabela TAFXERP"
	
			lAtualizou := FAtuTabSD( "TAFXERP", @cError )
		EndIf
	
		//Grava a Versão para todas as empresas
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( STR0041 ) //"Atualizando parâmetros do TAF..."
			oProcess:Inc2Progress( STR0042 + "- MV_TAFVER"  ) //"Atualizando o parâmetro de versão - MV_TAFVER"
			
			lAtualizou := FAtuTAFVer(cRpoRelease, @cError, aEmpresas)
		EndIf
	Else
		cError := STR0043 //"Nenhuma empresa selecionada."
	EndIf

else
	oProcess:Set2Progress( 6 )	
	lAtualizou := .T.	
endif	

//Wizard de Configuração da Integração e criação da tabela TAFST1( Se Necessário )
If lAtualizou .and. lMvIntTAF
	lAtualizou := FWizConfig( @cError,aEmpresas )
Endif

Return ( lAtualizou )       

//-------------------------------------------------------------------
/*/{Protheus.doc} FCarrAutoC

Função principal para chamar a função que realiza a carga nas tabela
auto-contidas.

@Param		cError		-	Variável que armazena o erro que ocorreu
			oProcess	-	Objeto de controle do processamento
			aEmpresas	-	Array com as empresas / filiais

@Author	Rodrigo Aguilar
@Since		23/03/2015
@Version	1.1
/*/
//-------------------------------------------------------------------
Static Function FCarrAutoC( cError, oProcess, aEmpresas )

Local nI		:=	0
Local aEmpFil	:=	{}
Local lRet		:=	.F.

For nI := 1 to Len( aEmpresas )
	If aEmpresas[nI,1]
		aAdd( aEmpFil, { aEmpresas[nI,2], aEmpresas[nI,3], aEmpresas[nI,4] } )
	EndIf
Next nI

lRet := FTafAutCon( aEmpFil, @oProcess, @cError )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} fWizConfig
Função que realiza a crição da Wizard Inicial do TAF

@Param 	cError - Variavel para gravação do erro

@author Rodrigo Aguilar
@since 23/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Static Function fWizConfig( cError, aEmpresas )

Local cNomWiz  := ( "TAFWIZINIT" + FWGETCODFILIAL )
Local cNomeCfp := ( "TAFWIZINIT" + FWGETCODFILIAL )

Local nHdlLink := 0

Local aWizard    := {}

Local lRet       := .F.
Local lUsaIntTaf := .F.

Local cMVTafTali := GetNewPar( 'MV_TAFTALI', '' ) 
Local cMVTafTDB  := GetNewPar( 'MV_TAFTDB' , '' ) 
Local nMVTafPort := GetNewPar( 'MV_TAFPORT', 0  ) 
Local lCallWiz   := Upper( Substr( Alltrim( FunDesc() ), 1, 3 ) ) == 'WIZ'

FMontaWiz( cNomWiz )
	
//Nao sendo Job posso chamar a Funcao de Criar/Carregar a Wizard
If XFUNLoadProf( cNomeCfp , @aWizard )	
		
	//Utiliza Banco a Banco
	if SubStr( Alltrim( aWizard[1][1]) , 1, 1 ) == "1" 
			
		lUsaIntTaf := .T.
			
		cMVTafTali := Alltrim( aWizard[2][1] ) 
		cMVTafTDB  := Alltrim( aWizard[2][2] )
		nMVTafPort := Val( aWizard[2][3] )
			
		MsgRUN( STR0044 , STR0045, { || lRet := FConectTAF( cMVTafTali, cMVTafTDB, nMVTafPort, .F., @nHdlLink ) } ) // "Validando Integração" ## "Atualização de Ambiente"
			
		//Verifica se foi possivel a conexão 
		if lRet			
				
			lAtualizou := FAtuTabSD( 'TAFST1',   @cError , @cDesErr)					
				
			//Encerra a Conexão após a criação da tabela TAFST1
			If nHdlLink >= 0
				TCUnlink( nHdlLink )
			EndIf
				
			//Verifica se não ocorreram problemas na criação da tabela TAFST1
			if !empty( cError )
				lRet := .F.
			endif
				
				
		else
				
			Aviso( STR0046 , STR0047 , { 'Ok' }, 3 ) //"Parâmetros Incorretos" ## "Os parâmetros informados estão incorretos, favor revisá-los !" 
			aWizard := {}
			lRet := .T. 
				
		endif
			
	//Não Utiliza Banco a banco
	else				
		lRet := .T.
		lUsaIntTaf := .F.
	endif							
else
	
	cError := STR0048 //" Ocorreu um erro na abertura da Wizard de configuração, realize"
	cError += STR0049 //" o processo novamente "
EndIf   
  
//Verifico se as configurações foram realizaras com sucesso para atualizar os parametros no dicionário de dados
If lRet
	FAtuParInt( lUsaIntTaf, cMVTafTali, cMVTafTDB, nMVTafPort, aEmpresas )
Endif  	

If nHdlLink >= 0
	TCUnlink( nHdlLink )
Endif		

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FMontaWiz
Função que monta a wizard inicial do TAF

@Param  cNomWiz  - Nome da Wizard que sera criada

@author Rodrigo Aguilar
@since 23/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Static Function FMontaWiz( cNomWiz )

Local	cTitObj1	:=	""
Local	cTitObj2	:=	""

Local	aTxtApre	:=	{}
Local	aPaineis	:=	{}
Local	aItens1	:=	{}
Local	aItens2	:=	{}

Local	lRet		:=	.T.
Local lBackIni    := .T.

Local nPos, nX   := 0

aAdd (aTxtApre, STR0051) //"Configuração do Processo de Integração do produto TAF"
aAdd (aTxtApre, "")	
aAdd (aTxtApre, STR0050) //"Preencha corretamente as informações solicitadas."
aAdd (aTxtApre, STR0052) //"Informações necessárias para a configuração das integrações do TAF"

//--------------------------------------------------------------------------------------------------------------------------------------------------//
//PAINEL 1 - Verifica se o Usuário utiliza Banco a Banco
//--------------------------------------------------------------------------------------------------------------------------------------------------//
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], STR0050) //"Preencha corretamente as informações solicitadas."
aAdd (aPaineis[nPos], STR0053) //"Informações Gerais"
aAdd (aPaineis[nPos], {})  

//--------------------------------------------------------------------------------------------------------------------------------------------------//
aItens1		:=	{}
aAdd (aItens1, STR0054) //"1 - Sim"
aAdd (aItens1, STR0055) //"2 - Não"

cTitObj1	:=	STR0056 //"Deseja utilizar o modelo de integração Banco "	
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,});

cTitObj1	:=	STR0057 //"a Banco ? "		
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {0,cTitObj2,,,,,,}); 					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	STR0058 //"Este modelo de integração faz com que as informações extraídas na origem sejam gravadas na tabela TAFST1"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	STR0059 //"configurada pelo usuário através do TopConnect, após este procedimento e a configuração dos Jobs o mecanismo "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	STR0060 //"de integração se torna transparente ao usuário, ou seja, não existe a necessidade de interações. "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {1, '',,,,,,});							aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {1, '',,,,,,});							aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	STR0061 //"Selecione 'Avançar' para prosseguir com as configurações..."
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,,,,, {'FValidPnl', 'aVarPan, @oWizard', { ".T.", ".T." }} });					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

//--------------------------------------------------------------------------------------------------------------------------------------------------//
//PAINEL 2 - Quando cliente utiliza Banco a Banco     															   
//--------------------------------------------------------------------------------------------------------------------------------------------------//
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], STR0050) //"Preencha corretamente as informações solicitadas."
aAdd (aPaineis[nPos], STR0062) //"Parametrização da Integração Banco a Banco"
aAdd (aPaineis[nPos], {})

cTitObj1 := STR0063 //"Informe qual o nome definido para a conexão com a tabela TAFST1 no TopConnect:"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1 := "( Paramêtro MV_TAFTALI ): 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1	:=	Replicate( "X", 50 )																			
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := ''
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
  
cTitObj1 := STR0064 //"Informe qual o banco onde foi criada a tabela TAFST1:"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := "( Paramêtro MV_TAFTDB ): 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aItens1	:=	{}
aAdd (aItens1, ''			  )												
aAdd (aItens1, "MSSQL"    )				
aAdd (aItens1, "MSSQL7"    )
aAdd (aItens1, "ORACLE"   )
aAdd (aItens1, "DB2"	     )	
aAdd (aItens1, "INFORMIX" )	
aAdd (aItens1, "SYBASE"   )	
aAdd (aItens1, "POSTGRES" )	
aAdd (aItens1, "MYSQL"    )
aAdd (aItens1, "OPENEDGE" )
																	
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,});						aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := '' 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := STR0065 //"Informe o número da porta utiliza pelo TopConnect para conexão com a tabela TAFST1:"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := "( Paramêtro MV_TAFPORT ): 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	Replicate( "X", 50 )																			
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := '' 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

//--------------------------------------------------------------------------------------------------------------------------------------------------//
//PAINEL 3 - Quando cliente não utiliza Banco a Banco    															   
//--------------------------------------------------------------------------------------------------------------------------------------------------//
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], STR0050) //"Preencha corretamente as informações solicitadas."
aAdd (aPaineis[nPos], STR0066) //"Atualização finalizada com Sucesso"
aAdd (aPaineis[nPos], {})

cTitObj1	:=	STR0067 //"Selecione o botão 'Finalizar' para que as configurações finais de atualização do ambiente" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1	:= STR0068 //"sejam realizadas..." 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
   
cTitObj1 := ''  
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

lRet := XFUNWizard( aTxtApre, aPaineis, cNomWiz, '', 165, lBackIni )

Return (nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} FValidPnl
Função criada para verificar qual panel deve ser aberto de acordo com 
a seleção do usuário na Wizard

@Param	aWizard - Informações inseridas pelo usuário
		oWizard - Objeto criado para a montagem da Wizard

@author Rodrigo Aguilar
@since 27/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FValidPnl( aWizard, oWizard )

//Verifica se o usuário selecionou 'Não' na Wizard
if SubStr( aWizard[1,2,1], 1, 1 ) == "2"
	oWizard:nPanel := 3
endif

Return ( .T. ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} FConectTAF
Função criada para realizar a conexão com a tabela TAFST1

@Param	cMVTafTali - Alias de Conexão
		cMVTafTDB  - Banco da Conexão
		nMVTafPort - Porta da Conexão

@author Rodrigo Aguilar
@since 27/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FConectTAF( cMVTafTali, cMVTafTDB, nMVTafPort, lEncConn, nHdlLink, lTcLink, aOrigem )
Local lConect   := .F.
Local aTopInfo  := FWGetTopInfo()
Local cDBFile := ""

Default lEncConn := .T.
Default nHdlLink := 0
Default lTcLink  := .F.
Default aOrigem  := {}

// Para ambiente onde o TAF esta como um modulo e a instancia do SGBD eh a mesma do ERP
If !lTcLink .And. ( allTrim( upper( cMVTafTali ) ) == alltrim( upper( aTopInfo[ 5 ] ) ) .and. allTrim( upper( cMVTafTDB ) ) == alltrim( upper( aTopInfo[4] ) ) .and. ( nMVTafPort == 0 .or. nMVTafPort == aTopInfo[ 3 ] ) )
	lConect   := .T.
	nHdlLink  := -9999999	//Tratamento especifico para nao dar TCUNLICK quanto entrar neste IF
Else
	cDBFile   := cMVTafTDB + "/" + cMVTafTali

	//Verifica se foi possível realizar a conexão com o banco do ERP para a tabela TAFST1
	nHdlLink := TcLink( cDBFile, aTopInfo[01], nMVTafPort )
	if nHdlLink >= 0
		lConect := .T.
				
		//encerra a conexão
		if lEncConn 
			TCUnlink( nHdlLink )
		else
			TCSETCONN( nHdlLink )
		endif 
						
	else
		//Se enviado processo novamente a função para fazer o TcLink no caso de falha
		if len( aOrigem ) > 0
			FConectTAF( aOrigem[2], aOrigem[3], aOrigem[6], .T., 0, .T. )
		endif
	endif
EndIf

Return ( lConect )

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuSx6Taf
Função criada para atualizar o dicionário de dados

@Param	lUsaIntTaf - Indica se usuário utiliza integração banco a banco
		cMVTafTali - Alias de Conexão com a TAFST1
		cMVTafTDB  - Banco da tabela TAFST1
		nMVTafPort - Porta do Top para conexão com a TAFST1
		lOpenWiz   - Informa se a Wizard de configuração deve ser executada

@author Rodrigo Aguilar
@since 27/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FAtuSx6Taf( lUsaIntTaf, cMVTafTali, cMVTafTDB, nMVTafPort, aEmpresas )
Local nX := 0

For nX := 1 To Len(aEmpresas)
	If aEmpresas[nX,1]
		// Define o ambiente
		RpcClearEnv()
		RpcSetType(3)
		RpcSetEnv( aEmpresas[nX,2] , aEmpresas[nX,3] , , , 'TAF' )
		
		dbSelectArea('SX6')
		SX6->( dbSetOrder( 1 ) )
		If SX6->( msSeek( Replicate( ' ', Len(aEmpresas[nX,3]) ) + 'MV_TAFINT' ) ) 
			Reclock( 'SX6' , .F. )
			SX6->X6_CONTEUD := iif( lUsaIntTaf, '.t.', '.f.' )
			SX6->X6_CONTSPA := iif( lUsaIntTaf, '.t.', '.f.' )
			SX6->X6_CONTENG := iif( lUsaIntTaf, '.t.', '.f.' )
			SX6->( MsUnlock() )
		Endif

		If lUsaIntTaf
			If SX6->( msSeek( Replicate( ' ', Len(aEmpresas[nX,3]) ) + 'MV_TAFTALI' ) ) 
				Reclock( 'SX6' , .F. )
				SX6->X6_CONTEUD := cMVTafTali
				SX6->X6_CONTSPA := cMVTafTali
				SX6->X6_CONTENG := cMVTafTali
				SX6->( MsUnlock() )
			Endif
	
			If SX6->( msSeek( Replicate( ' ', Len(aEmpresas[nX,3]) ) + 'MV_TAFTDB' ) ) 
				Reclock( 'SX6' , .F. )
				SX6->X6_CONTEUD := cMVTafTDB
				SX6->X6_CONTSPA := cMVTafTDB
				SX6->X6_CONTENG := cMVTafTDB
				SX6->( MsUnlock() )
			Endif
	
			If SX6->( msSeek( Replicate( ' ', Len(aEmpresas[nX,3]) ) + 'MV_TAFPORT' ) ) 
				Reclock( 'SX6' , .F. )
				SX6->X6_CONTEUD := Alltrim( Str( nMVTafPort ) )
				SX6->X6_CONTSPA := Alltrim( Str( nMVTafPort ) )
				SX6->X6_CONTENG := Alltrim( Str( nMVTafPort ) )
				SX6->( MsUnlock() )
			Endif
		
		Endif
	EndIf

Next nX

Return ( nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuTabSD
Realiza a alteração das tabelas sem dicionário de dados de acordo com a
estrutura definida na função xTAFGetStru()

@Param	cTable - Tabela a ser alterada 
		cError - Variável para controle do erro
				
@author Rodrigo Aguilar
@since 27/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FAtuTabSD( cTable, cError )

Local cIndice := ''

Local cOrd    := '00'

Local nX, nY  	 := 0

Local lRet        := .F.
Local lBuildIndex := .F.

Local aCampos  := {}
Local aIndices := {}
Local cErrDes	 := ""
Local cErrStk  := ""
Local cArqErro := ""
Local oLError  := ErrorBlock({|e| cErrDes := e:Description, cErrStk := e:ErrorStack})

BEGIN SEQUENCE

	//Tratamento pois essas tabelas tem o complemento da empresa no nome
	//e não em sua estrutura na função xTAFGetStru
	If ( "TAFSPED" $ cTable .or. "TAFECF" $ cTable ) .and. At( "_", cTable ) > 0
		aStruct := xTAFGetStru( SubStr( cTable, 1, At( "_", cTable ) - 1 ) )
	Else
		aStruct := xTAFGetStru( cTable )
	EndIf
	
	//Neste momento estou alimentando o array aIndices com os indices da tabela que
	//devem ser criados, ja no formato correto
	if ( !Empty( aStruct ) )      
	
		//Busca a Estrutura de Campos Nova
		aCampos := aStruct[1]
		
		//Varre o Array de Indices
		for nX := 1 to len( aStruct[2] )
		
			cIndice   := ''
			
			for nY := 1 To Len( aStruct[2][nX] )
				cIndice += aStruct[2][nX][nY] + '+' 
			next
			
			//Retira o ultimo '+'
			cIndice := SubStr( cIndice, 1,  Len( cIndice ) -1 )
			
			//Alimenta o Array com os indices necessários para criação
			aAdd( aIndices, cIndice )	
					
		next nX 
		
		//Tratamento pois essas tabelas tem o complemento da empresa no nome
		If cTable == "TAFSPED" .or. cTable == "TAFECF"
			cTable := cTable + "_" + cEmpAnt
		EndIf
		
		//Atualiza a tabela no Top 
		TcRefresh( cTable )
		
		//Verifica se a tabela já existe no BD
		if !MSFile( RetArq( __CRDD, cTable, .T. ), ,__CRDD )	
			
			If Len(aCampos) > 0
				Conout( "Criando Tabela " + cTable )		
			
				//Prepara o banco para criação da tabela			
				TcCommit( 5, .T. )
					
				TcInternal( 30 , "AUTORECNO" )
				TcInternal( 25 , "CLOB" )			
				
				CONOUT( __CRDD )		
				//Realiza a criação da tabela
				DBCreate( cTable, aCampos, __CRDD )				
					
				//Finaliza o banco após criação da tabela
				TcCommit( 5, .F. )
					
				TcInternal( 30 , "OFF" )
				TcInternal( 25 , "OFF" )					
				
				Conout( "Tabela " + cTable + " criada com Sucesso!" )
			Else
				Conout( "Tabela " + cTable + " não criada, erro na estrutura" )
				cError := "Tabela " + cTable + " não criada, erro na estrutura"
			EndIf
						
		//Tabela Já existe no BD				
		else
		
			//Abre tabela em modo exclusivo para buscar a sua estrutura atual            
			Use &( cTable ) Alias &( cTable ) EXCLUSIVE NEW Via __CRDD			
			
			if !NetErr()
				aArqStru := dbStruct() 
				
				//Encerra a conexão para que seja possivel realizar a alteração de estrutura
				(cTable)->( dbCloseArea() )
				
				//Indica que deve realizar a criação de indices			
				lBuildIndex := .T.
					
				Conout("Realizando alteracao na Tabela " + cTable + " !")

				TcInternal( 25, "CLOB" )

				//Realiza a alteração na tabela 
				If !TcAlter( cTable, aArqStru, aCampos )
					cError := 'Alter table in ' + cTable + ' is not possible!' 
					Conout( cError )
				EndIf

				TcInternal( 25, "OFF" )

				Conout("Finalizada a alteracao !")	
			else
				
				cError := ' Nao foi possível abrir ' + cTable + ' em modo Exclusivo ' 
			endif				
		EndIf	
		
		//Verifica se não ocorreu erro no processamento acima
		if empty( cError )
			         
			//Verifica se os indices ja existem na tabela
			if "ORACLE" $ Upper(TcGetDB())
				cOrd := "0"
				
			else
				cOrd := "00"
				
			endif			                
	
			For nX := 1 To Len( aIndices )
				
				cOrd     := Soma1( cOrd )
				cOrdName := RetArq( __CRDD, cTable + cOrd, .F. )
				
				If ( !MsFile( cTable, cOrdName, __CRDD ) )			
					lBuildIndex := .T.
					Exit					
				EndIf
				
			Next nX
			
			//Criacao de indices conforme definicao                
			If lBuildIndex
				
				//Abre a tabela 			
				Use &( cTable ) Alias &( cTable ) EXCLUSIVE NEW Via __CRDD
				
				if !NetErr()
				
					(cTable)->( dbClearIndex() )
					
					If __CRDD == "TOPCONN"
						
						//Deleta os indices da tabela para posterior criação com os novos
						//indices
											
						if "ORACLE" $ Upper(TcGetDB())
							cOrd := "0"
							
						else
							cOrd := "00"
							
						endif
						
						For nX := 1 To Len( aIndices )
							
							cOrd     := Soma1( cOrd )
							cOrdName := cTable + cOrd
							
							If ( TcCanOpen( cTable, cOrdName ) )
								
								//Valida versão do DbAccess e AppServer para utilização da função TcDelIndex.
								//If findFunction("TcDelIndex") .And. Trim( TCGetBuild() ) >= "20160402" .And. Trim( GetBuild() ) >= "7.00.131227A-20160215"
								//	If TcDelIndex( cTable , cOrdName )
								//		Conout("Exclusão com sucesso do índice: " + cOrdName + " - Tabela: " + cTable )
								//	Else
								//		Conout("Falha na exclusão do índice: " + cOrdName + " - Tabela: " + cTable )
								//	Endif
								//Else
									If "MYSQL" $ Upper(TcGetDB())
										cQuery := 'DROP INDEX ' + cOrdName + ' ON ' + cTable
									Else
										cQuery := 'DROP INDEX ' + cTable + '.' + cOrdName
									EndIf
									
									If TcSqlExec( cQuery ) <> 0
										cQuery := 'DROP INDEX ' + cOrdName
										TcSqlExec('DROP INDEX ' + cOrdName)
									EndIf
								//Endif
								
				        	EndIf
				        																
						Next nX
				
					   	Conout("Iniciando a criacao dos Indices !")
					   	Conout("Criando Indices da Tabela "+cTable+" !")
				
						//Atualiza a tabela no Top com as novas informações para que o TcCanOpen abaixo
						//se baseie na nova estrutura da tabela
						TcRefresh( cTable )
								   	
					   	//Realiza a criação dos indices na tabela					
						if "ORACLE" $ Upper(TcGetDB())
							cOrd := "0"
							
						else
							cOrd := "00"
							
						endif
						
						For nX := 1 To Len(aIndices)
							
							cOrd := Soma1(cOrd)
							cOrdName := cTable+cOrd
								
							If ( !TcCanOpen(cTable,cOrdName) )
								
								Conout("Criando Indice "+aIndices[nX]+" !")
								INDEX ON &(aIndices[nX]) TO &(cOrdName)
								Conout("Indice Criado !")
								
				        	EndIf
				        	
						Next nX
										
						Conout("Finalizada a criacao dos Indices !")				
					
					EndIf
					(cTable)->( DbCloseArea() )
					lRet := .T.
				else
					cError := ' Nao foi possível abrir ' + cTable + ' em modo Exclusivo '
					
				endif
			EndIf				
		endif
		
	else
		cError := ' Não foi encontrada a estrutura da tabela ' + cTable + ' para compatibilização de dicionário '
	endif
RECOVER

	cArqErro := "WIZATU" + DTOS(dDataBase) + StrTran(Time(), ":", "" ) + ".log"
	
	MemoWrite(cArqErro,cErrDes + cEnter + cErrStk)
	cError := cErrDes +  '. Verifique o log do erro na pasta system no arquivo ' + cArqErro 
	lRet := .F.

END SEQUENCE 

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FOpnTabTAf
Função responsável para a abertura das tabelas do TAF que não possuem
dicionário de dados
 
@Param	cTable - Nome Fisico da tabela
		cAlias - Alias onde deve ser aberta a tabela
				
@author Rodrigo Aguilar
@since 27/03/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FOpnTabTAf( cTable, cAlias )

Local cOrd     := ''
Local cOrdName := ''
Local aCampos  := {}

Local lRet := .F.


Local nX, nY := 0

Local aIndices := {}

//Tratamento pois essas tabelas tem o complemento da empresa no nome
//e não em sua estrutura na função xTAFGetStru
If ( "TAFSPED" $ cTable .or. "TAFECF" $ cTable ) .and. At( "_", cTable ) > 0
	aStruct := xTAFGetStru( SubStr( cTable, 1, At( "_", cTable ) - 1 ) )
Else
	aStruct := xTAFGetStru( cTable )
EndIf

//Carrega os indices para utilização dos DbSetOrder()
If ( !Empty( aStruct ) )      

	aCampos := aStruct[1]
	
	For nX := 1 to len( aStruct[2] )
	
		cIndice   := ''
		For nY := 1 To Len( aStruct[2][nX] )
			cIndice += aStruct[2][nX][nY] + '+' 
		next
		cIndice := SubStr( cIndice, 1,  Len( cIndice ) -1 )
		
		aAdd(aIndices,cIndice)	
				
	Next nX 	
	
EndIf

//Abertura de tabelas                                   
Use &(cTable) Alias &(cAlias) SHARED NEW Via __CRDD

//Verifica se não ocorreram problemas no processamento
if !NetErr()

	//Abertura de indices                                  
	cOrd := "0"	       	
		
	//Abertura dos indices                      
	for nX := 1 To Len( aIndices )
		
		cOrd     := Soma1( cOrd )
		cOrdName := cTable+cOrd			
		lRet     := .T.
		
		//Verifico se é possível abrir o indice da tabela no formato TAFST1X
		if !( MsFile( cTable , cOrdName, __CRDD) )					
			
			cOrd     := strZero( val(cOrd), 2 )
			cOrdName := cTable + cOrd
						
			if !( MsFile( cTable , cOrdName, __CRDD) )			
				lRet := .F.
				Exit
			endif	
		endif
		
		//Somente se foi possivel localizar o indice realizo sua utilização
		if lRet	
			(cAlias)->( DbSetIndex(cOrdName))
			(cAlias)->( DbSetNickName(OrdName(nX),cOrdName) )										
		endif
					
	next nX
	(cAlias)->(DbSetOrder(1))	
	
	
else 

	conout("Problemas na estrutura da tabela ou a tabela nao existe: " + cTable)
endif 

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuTAFVer
Atualização da versão do TAF 

@Param	cRpoRelease - Versão a ser gravada 
		cError - Variável para controle do erro
		aEmpresas - Empresas selecionadas para atualização da versão 
				
@author Anderson Costa
@since 26/08/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FAtuTAFVer(cRpoRelease, cError, aEmpresas)

Local lRet := .F. 

StartJob( 'FSetParam', GetEnvServer(), .T., cRpoRelease, aEmpresas)

lRet := .T.

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FSetParam
Realiza a alteração no parâmetro.

Essa função utiliza RpcSetEnv, portanto deve ser executada 
 dentro de uma thread.

@Param	cRpoRelease - Versão a ser gravada 
		cError - Variável para controle do erro
		aEmpresas - Empresas selecionadas para atualização da versão 
				
@author Anderson Costa
@since 26/08/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FSetParam(cRpoRelease, aEmpresas)

Local aEmpFil := {}
Local nX := 0

For nX := 1 To Len(aEmpresas)
	If aEmpresas[nX,1]
		// Define o ambiente
		RpcClearEnv()
		RpcSetType(3)
		RpcSetEnv( aEmpresas[nX,2] , aEmpresas[nX,3] , , , 'TAF' )
		
		dbSelectArea('SX6')
		SX6->( dbSetOrder( 1 ) )
		If SX6->( msSeek( Replicate( ' ', Len(aEmpresas[nX,3]) ) + 'MV_TAFVER' ) )
			Reclock( 'SX6' , .F. )
				SX6->X6_CONTEUD := Alltrim( cRpoRelease )
				SX6->X6_CONTSPA := Alltrim( cRpoRelease )
				SX6->X6_CONTENG := Alltrim( cRpoRelease )
			SX6->( MsUnlock() )

			conout ("Atualizou TAFVER - Empresa: " + aEmpresas[nX,2])
		EndIf
	EndIf
Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuParInt
Atualização da versão do TAF 

@Param	cRpoRelease - Versão a ser gravada 
		cError - Variável para controle do erro
		aEmpresas - Empresas selecionadas para atualização da versão 
				
@author Anderson Costa
@since 26/08/2015
@version 1.1     

/*/
//-------------------------------------------------------------------
Function FAtuParInt(lUsaIntTaf, cMVTafTali, cMVTafTDB, nMVTafPort, aEmpresas)

Local lRet := .F. 

StartJob( 'FAtuSx6Taf', GetEnvServer(), .T., lUsaIntTaf, cMVTafTali, cMVTafTDB, nMVTafPort, aEmpresas)

lRet := .T.

Return lRet
