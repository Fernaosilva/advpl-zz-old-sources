#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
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

If FindFunction( "TAFInit" )
	TAFInit()
Else
	TAFLd2()
EndIf

if FWIsAdmin( __cUserID )
	TafFilEvt()
Endif

/*Chama função para incluir Job de validação do campo _PROTUL
Função que verifica se existem algum evento transmitido, porem, sem número de recibo no TAF.
É realizado uma consulta no TSS para retornar os registros com recibo preenchido e atualizado os dados no TAF
*/
If FindFunction('TAFJobRec')
	TafCriaJob()
EndIf

/* Retirado Wr 2.4.1
If FindFunction( "TAFAtualizado" ) .and. TAFAtualizado()
	PutMV( "MV_TAFVLES", "02_03_00" )
EndIf
*/
Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFLd2

Função chamada na inicialização do ambiente do TAF

@Author	Rodrigo Aguilar
@Since		23/03/2015
@Version	1.1
/*/
//-------------------------------------------------------------------
Static Function TAFLd2() 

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

//Verifica se a versão do produto não é P12
If Substr(GetRpoRelease(),1,2) <> '12'

	//Verifica se a versão do dicionário corresponde ao último release (corrente)
	lVersDic := TAFAlsInDic( cAliasRel )
	
	//Verifica se existe um fonte que foi criado no último release (corrente) 
	lFontRPO := Len(GetAPOInfo(cFonteRel)) > 0

	If !lVersDic .And. lFontRPO
	
		cTitulo :=  STR0001
			
		cMensagem := STR0002 + cEnter + cEnter + STR0003 + cEnter + cEnter + STR0004	+ cEnter + cEnter
		cMensagem += STR0005 + cEnter + STR0006 + cEnter + cEnter + STR0007 + cEnter
		
		aBotoes   := { STR0008 }
	
		Aviso( cTitulo, cMensagem, aBotoes, 3 )
		
		KillApp(.T.)
	
	EndIf
	
EndIf	

//Verifica se a atualização deve ser executada e se o processo não está sendo executado via Job
if lTafWizard .And. !IsBlind()

	if SX6->( msSeek( Replicate( ' ', nLenFilAnt ) + 'MV_TAFVER' ) ) 
		
		//verifico se deve realizar a atualização do ambiente do TAF comparando o release do ambiente com o 
		//parametro de controle
		if cRpoRelease <> cMvRelease  .Or. lCallWiz
		
			cTitulo   := 'Atualização do TAF' 
			
			cMensagem := 'Bem vindo a atualização do TAF ' + cEnter + cEnter
			cMensagem += 'Este processamento irá realizar a verificação e alteração das tabelas de controle interno do ' 
			cMensagem += 'TAF, além de atualizar as tabelas auto-contidas liberadas no release ' + cRpoRelease + cEnter + cEnter
			cMensagem += 'A opção "Diagnóstico" deve ser utilizada para emitir um extrato técnico do ambiente para se a avaliar os pré-requisitos mínimos de utilização do TAF. Maiores detalhes sobre os pré-requisitos e/ou a rotina de "Diagnóstico", consultar as documentações existentes no TDN( http://tdn.totvs.com/pages/releaseview.action?pageId=198934697 ).' + cEnter + cEnter
			cMensagem += 'Para prosseguir com a atualização clique no botão "Avançar" ' + cEnter 
			cMensagem += 'Atenção: Somente o administrador do sistema poderá realizar este procedimento ! ' + cEnter
			
			aBotoes   := { 'Diagnóstico' , 'Avançar', 'Cancelar' }
			
			While nOpcAv==1
				
				nOpcAv:=Aviso( cTitulo, cMensagem, aBotoes, 3 )			
				if nOpcAv == 2
					
					//verifico se o usuario logado é do grupo de administradores
					if FWIsAdmin( __cUserID ) 
			
						//realiza Chamada da Função responsável pela atualização do TAF 
						cTxtRun := 'Iniciando Atualização do Ambiente..."	
						oProcess := TAFProgress():New( { |lEnd| lSucesso := FAtuTAF( @cError, oProcess, lCallWiz ) }, cTxtRun, .F. )
						oProcess:Activate()
											
					else
						cError := ' O usuário ' + __cUserID + ' não pertence ao grupo de administradores, entre em'
						cError += ' contato com o administrador do sistema para que ele finalize o processo de atualização do ambiente'
						cError += ' e assim libere sua utilização. '
								
					endif
					
				ElseIf nOpcAv == 1
					TAFDIAG()
					lSucesso	:=	.t.		 	
					
				Else		
					cError := ' Atualização cancelada pelo usuário '
					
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

				cTitulo   := 'Atualização do TAF Cancelada' 
				
				cMensagem := 'O processo de atualização do TAF foi cancelado pelo(s) seguinte(s) motivo(s):' + cEnter + cEnter
				cMensagem += "-" + cError + cEnter
				
				aBotoes   := { 'Encerrar Execução' }	
				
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
				
				cTitulo   := 'Ambiente já Atualizado' 
				
				cMensagem := 'O ambiente do TAF já esta atualizado com o Release mais atual, não é possível a abertura da Wizard de Configuração '
				
				aBotoes   := { 'Encerrar' }	
								
				Aviso( cTitulo, cMensagem, aBotoes, 3 )
			endif
			lSucesso := .T.
			
		endif	
		
	else
		lSucesso := .F.
		cCritErr += "Parâmetro MV_TAFVER necessário para execução da Wizard de Configuração do TAF"
	endif	
	
	if !lSucesso		
		
		cTitulo :=  'Erro na Atualização'
		
		cMensagem := 'Ocorreu o erro abaixo durante o processo de atualização do TAF, o SmartClient será encerrado, ' 
		cMensagem += 'para realizar o processo novamente basta acessar a "Wizard Configuração" através do menu' 
		cMensagem += 'Miscelanea do TAF'
		
		aBotoes   := { 'Encerrar Execução' }	
				
		Aviso( cTitulo, cMensagem + cEnter + cEnter + cCritErr, aBotoes, 3 )
		
		//Quando a execução partir da Wizard não encerro a execução
		if !lCallWiz
			KillApp( .T. )
		endif
			
	Else
		TafFilEvt()      // Chamada da função para exclusão dos registros referente ao evento S-2100 - Graziella	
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

Local cSucesso		:=	""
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
		oProcess:Inc1Progress( "Atualizando Tabelas Auto-Contidas..." )
		oProcess:Inc2Progress( "Processando ... " )
		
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
			oProcess:Inc1Progress( "Atualizando Tabelas Internas do TAF..." )
			oProcess:Inc2Progress( "Atualizando a tabela TAFSPED"  )
					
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
			oProcess:Inc1Progress( "Atualizando Tabelas Internas do TAF..." )
			oProcess:Inc2Progress( "Atualizando a tabela TAFECF"  )
	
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
			oProcess:Inc1Progress( "Atualizando Tabelas Internas do TAF..." )
			oProcess:Inc2Progress( "Atualizando a tabela TAFGERCTL"  )
			
			lAtualizou := FAtuTabSD( 'TAFGERCTL', @cError )
		endif
			
		//Atualiza as tabelas do TAF sem dicionário de dados
		if lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( "Atualizando Tabelas Internas do TAF..." )
			oProcess:Inc2Progress( "Atualizando a tabela TAFST2"  )
			
			lAtualizou := FAtuTabSD( 'TAFST2', @cError )
		endif
	
		//Atualiza as tabelas do TAF sem dicionário de dados
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( "Atualizando Tabelas Internas do TAF..." )
			oProcess:Inc2Progress( "Atualizando a tabela TAFXERP" )
	
			lAtualizou := FAtuTabSD( "TAFXERP", @cError )
		EndIf
	
		//Grava a Versão para todas as empresas
		If lAtualizou
			oProcess:Set2Progress( 1 )
			oProcess:Inc1Progress( "Atualizando parâmetros do TAF..." )
			oProcess:Inc2Progress( "Atualizando o parâmetro de versão - MV_TAFVER"  )
			
			lAtualizou := FAtuTAFVer(cRpoRelease, @cError, aEmpresas)
		EndIf
	Else
		cError := "Nenhuma empresa selecionada."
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
			
		MsgRUN( 'Validando Integração', 'Atualização de Ambiente', { || lRet := FConectTAF( cMVTafTali, cMVTafTDB, nMVTafPort, .F., @nHdlLink ) } )
			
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
				
			Aviso( 'Parâmetros Incorretos', 'Os parâmetros informados estão incorretos, favor revisá-los !', { 'Ok' }, 3 )
			aWizard := {}
			lRet := .T. 
				
		endif
			
	//Não Utiliza Banco a banco
	else				
		lRet := .T.
		lUsaIntTaf := .F.
	endif							
else
	
	cError := ' Ocorreu um erro na abertura da Wizard de configuração, realize'
	cError += ' o processo novamente '		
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

aAdd (aTxtApre, "Configuração do Processo de Integração do produto TAF")
aAdd (aTxtApre, "")	
aAdd (aTxtApre, "Preencha corretamente as informações solicitadas.")
aAdd (aTxtApre, "Informações necessárias para a configuração das integrações do TAF")

//--------------------------------------------------------------------------------------------------------------------------------------------------//
//PAINEL 1 - Verifica se o Usuário utiliza Banco a Banco
//--------------------------------------------------------------------------------------------------------------------------------------------------//
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Informações Gerais")
aAdd (aPaineis[nPos], {})  

//--------------------------------------------------------------------------------------------------------------------------------------------------//
aItens1		:=	{}
aAdd (aItens1, "1 - Sim")
aAdd (aItens1, "2 - Não")

cTitObj1	:=	"Deseja utilizar o modelo de integração Banco "		
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,});

cTitObj1	:=	"a Banco ? "		
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {0,cTitObj2,,,,,,}); 					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	"Este modelo de integração faz com que as informações extraídas na origem sejam gravadas na tabela TAFST1" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	"configurada pelo usuário através do TopConnect, após este procedimento e a configuração dos Jobs o mecanismo "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	"de integração se torna transparente ao usuário, ou seja, não existe a necessidade de interações. "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {1, '',,,,,,});							aAdd (aPaineis[nPos][3], {0,'',,,,,,})

aAdd (aPaineis[nPos][3], {1, '',,,,,,});							aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1	:=	"Selecione 'Avançar' para prosseguir com as configurações..."
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,,,,, {'FValidPnl', 'aVarPan, @oWizard', { ".T.", ".T." }} });					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

//--------------------------------------------------------------------------------------------------------------------------------------------------//
//PAINEL 2 - Quando cliente utiliza Banco a Banco     															   
//--------------------------------------------------------------------------------------------------------------------------------------------------//
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Parametrização da Integração Banco a Banco")
aAdd (aPaineis[nPos], {})

cTitObj1 := "Informe qual o nome definido para a conexão com a tabela TAFST1 no TopConnect:" 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1 := "( Paramêtro MV_TAFTALI ): 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1	:=	Replicate( "X", 50 )																			
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})

cTitObj1 := ''
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
  
cTitObj1 := "Informe qual o banco onde foi criada a tabela TAFST1:  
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

cTitObj1 := "Informe o número da porta utiliza pelo TopConnect para conexão com a tabela TAFST1:"  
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
aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
aAdd (aPaineis[nPos], "Atualização finalizada com Sucesso")
aAdd (aPaineis[nPos], {})

cTitObj1	:=	'Selecione o botão "Finalizar" para que as configurações finais de atualização do ambiente' 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,'',,,,,,})
 
cTitObj1	:= 'sejam realizadas...' 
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
								
								If "MYSQL" $ Upper(TcGetDB())
									cQuery := 'DROP INDEX ' + cOrdName + ' ON ' + cTable
									
								Else
									If "INFORMIX" $ Upper(TcGetDB())
										cQuery := 'DROP INDEX ' + cOrdName
									Else
										cQuery := 'DROP INDEX ' + cTable + '.' + cOrdName
									EndIf
									
								EndIf
								
								If TcSqlExec( cQuery ) <> 0
								
									cQuery := 'DROP INDEX ' + cOrdName
									TcSqlExec('DROP INDEX ' + cOrdName)
									
								EndIf
								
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




//-------------------------------------------------------------------
/*/{Protheus.doc} TafFilEvt()          

Seleciona os registros a serem excluídos S-2100
 
@Return	

@author Graziella Souza
@since 31/07/2017
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function TafFilEvt()

Local nReg 		:= 0
Local nFilhos		:= 0
Local nEvtEsocial	:= 0
Local aEvtEsocial	:= TAFRotinas(,,.T.,2)
Local cTabela		:= ""
Local cLayout		:= ""
Local cFonte		:= ""
Local cID			:= ""
Local aAreaC9V	:= {}
Local cQuery    	:= ""
Local cAliasQry 	:= ""
Local cMsg			:= ""
Local aSM0			:=	FWLoadSM0()
Local nSm0			:= 0

//VERIFICA SE A BASE DO CLIENTE POSSUI O EVENTO S2100 - 31/07/2017
if tcCanOpen( 'C9V' )
	C9V->(dbSetOrder(6))
	C9V->(dbGotop())
	
	For nSm0 := 1 to Len(aSM0)
		If C9V->(MsSeek(aSm0[nSm0,2] + "S2100", .T.))
			
			If MsgYesNo( STR0075 + STR0076 + STR0077 + STR0078, STR0074 )
			
				While C9V->(!Eof()) .And. C9V->C9V_NOMEVE == "S2100"
			
					aAreaC9V	:= C9V->(GetArea())
					cID			:= C9V->C9V_ID
					
					For nEvtEsocial:= 1 to Len(aEvtEsocial) 
										
						cTabela		:= aEvtEsocial[nEvtEsocial][3]
						cFonte			:= aEvtEsocial[nEvtEsocial][1]
						
						If TAFAlsInDic(cTabela ) .And. (!Empty(aEvtEsocial[nEvtEsocial][11])) 
						 
							cAliasQry := "TAFEVT"
							cQuery := " SELECT R_E_C_N_O_ FROM " + RetSqlName(cTabela) + " "
							cQuery += " WHERE "+ aEvtEsocial[nEvtEsocial][11] +  "= '" + cID + "' AND D_E_L_E_T_ <> '*'"
							
							If Select( cAliasQry ) > 0
								( cAliasQry )->( dbclosearea() )
							EndIf
							
		 					cQuery := ChangeQuery(cQuery)
							TcQuery cQuery New Alias (cAliasQry)					
												
							If (cAliasQry)->(!Eof())
	
								(cTabela)->( DBGoTo( ( cAliasQry )->R_E_C_N_O_ ) )
	
								oModel:= FWLoadModel(cFonte)
			
								oModel:SetOperation( MODEL_OPERATION_DELETE  )
								
								oModel:Activate()	
															
								FwFormCommit( oModel )
			
								oModel:DeActivate()
							Endif
						Endif	
					Next
			
					RestArea( aAreaC9V )
			   		RecLock("C9V",.F.)
					C9V->(dbDelete())
					C9V->(MsUnLock())
					
					nReg ++
					C9V->(DbSkip())
			
				Enddo
			Else
			
				cTitulo :=  'Erro na Atualização'
			
				cMensagem := 'As alterações no evento S-2100 não foram realizadas, por ' + cEnter
				cMensagem += 'esse motivo o sistema será encerrado. Para que as funcionalidades sejam normalizadas, ' + cEnter 
				cMensagem += 'basta entrar novamente no módulo e refazer as configurações.' + cEnter
				
				aBotoes   := { 'Encerrar Execução' }	
							
				Aviso( cTitulo, cMensagem + cEnter + cEnter, aBotoes, 2 )
				Final("Encerrar Execução")
			
			Endif
			
		Endif
	Next nSm0
	
	if nReg > 0
		cTitulo 	:= 'Atualização S-2100'
		cMensagem 	:= 'Sistema atualizado com sucesso' + cEnter
		aBotoes   	:= { 'Prosseguir' }	
		Aviso( cTitulo, cMensagem + cEnter + cEnter, aBotoes, 1 )
	Endif

endif

Return ()  


//-------------------------------------------------------------------
/*/{Protheus.doc} TafCriaJob
Função para incluir o Job 'TAFJobRec' de validação do campo _PROTUL
Função que verifica se existem algum evento transmitido, porem, sem número de recibo no TAF.
É realizado uma consulta no TSS para retornar os registros com recibo preenchido e atualizado os dados no TAF

@author Ronaldo Tapia
@since 14/05/2018
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function TafCriaJob()

Local cIniFile := ""
Local cOldJobs := ""
Local cAmbiente := GetEnvServer()

cIniFile :=	getAdv97()

//Verifica a necessidade de incluir a chave TAFJobRec na seção [OnStart]
If !( 'TAFJobRec' $ getPvProfString( 'OnStart' , 'JOBS' , '' , cIniFile ) )
	
	//Guardo os jobs já configurados no ambiente e adiciono o TAFJobRec
	cOldJobs := getPvProfString( 'OnStart' , 'JOBS' , '' , cIniFile )
	cOldJobs += IIf( !empty( cOldJobs ) , ',TAFJobRec' , 'TAFJobRec' )
	
	writePProString( 'OnStart' , 'JOBS' 		, cOldJobs 		, cIniFile )
	
	//Crio a chave de RefreshRate apenas se não existir
	If empty( getPvProfString( 'OnStart' , 'RefreshRate' , '' 	, cIniFile ) )
		writePProString( 'OnStart' , 'RefreshRate' 	, '600'		, cIniFile ) // Executa o Job a cada 10 minutos
	EndIf		
EndIf

If !( 'TAFJobRec' $ getPvProfString( 'TAFJobRec' , 'MAIN' , '' , cIniFile ) )

	//Tentativa de escrita no arquivo de configuração do server, para criar a seção [TAFJobRec]
	If writePProString( 'TAFJobRec' , 'MAIN' , 'TAFJobRec' , cIniFile )
		//Criação e edição da seção [TAFJobRec]
		writePProString( 'TAFJobRec' , 'Instances' 	, '1,10,1,1'		, cIniFile )
		writePProString( 'TAFJobRec' , 'Environment', cAmbiente    		, cIniFile )
	EndIf
EndIf
	
Return