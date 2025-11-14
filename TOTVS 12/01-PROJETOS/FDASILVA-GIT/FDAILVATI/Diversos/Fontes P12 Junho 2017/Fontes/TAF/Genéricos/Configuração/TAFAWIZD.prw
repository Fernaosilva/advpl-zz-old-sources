#INCLUDE "PROTHEUS.CH"
#INCLUDE "TAFAWIZD.CH" 
#INCLUDE "APWIZARD.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAWizd

Configura o TSS para o e-Social 
*Função Original: SpedNFeCFG (Eduardo Rieira - 18.06.2007)

@author Evandro dos Santos Oliveira
@since 28/03/2014
@version 1.0	

@return Nil 
/*/
//-------------------------------------------------------------------
Function TAFAWizd() 

	Local cTitObj1 :=	""
	Local aTxtApre :=	{}
	Local aPaineis :=	{}
	Local aItens	 := {}
	Local lRet		 :=	.T.
	Local cNomWiz	 := "TAFAWIZD"
	Local cMsgAux	 := ""
	Local aWizard	 := {}
	
	aAdd ( aTxtApre , STR0047 ) //"Rotina de Configuração do Ambiente e-Social TAF - Totvs Automação Fiscal"
	aAdd ( aTxtApre , "" )	
	aAdd ( aTxtApre , STR0002 ) //"Preencha corretamente as informações solicitadas."
	aAdd ( aTxtApre , STR0037 ) //"Esta rotina tem como objetivo ajuda-lo na configuração da integração com o Protheus/TAF com o serviço Totvs Services SOA. "
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando Wizard ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aAdd ( aPaineis , {} )
	nPos	:=	Len ( aPaineis )
	aAdd ( aPaineis[nPos] , STR0049 + " - " + STR0002 ) //"Parâmetros de Ambiente - Preencha corretamente as informações solicitadas."
	aAdd ( aPaineis[nPos] , STR0050 ) //"Informe a URL do servidor TSS e o ambiente do RET que o mesmo deve se conectar."
	aAdd ( aPaineis[nPos] , {} )
	
	if findFunction( 'TAFGetIniESocial' )
		aAdd ( aPaineis[nPos] , 'TAFGetIniESocial( .T. )' )
	endif
				
	aItens:= {STR0011,STR0051,STR0052} //"1-Produção"#"2-Pré Produção"#"3-Pré Produção"

	
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0033,,,,,,});				aAdd( aPaineis[nPos][3], {3,,,,,aItens,,}) //Ambiente
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	
	aAdd(aPaineis[nPos][3], {1,STR0056,,,,,,});				aAdd(aPaineis[nPos][3], {2,,,3,,,,,,,,,,,,,,,,,})		//'Data de Inicio da Empresa no eSocial'
	
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	
	aAdd(aPaineis[nPos][3], {1,STR0053,,,,,,});	 											aAdd (aPaineis[nPos][3], {0,"",,,,,,})		//"Url Totvs Service SOA"
	aAdd(aPaineis[nPos][3], {2,,,1,,,,150,,,,{ "xValWizCmp",11,{"",""}},,,,,,.T.});		aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	
	
	
	aAdd ( aPaineis , {} )
	nPos := Len (aPaineis)
	aAdd (aPaineis[nPos], STR0002)
	aAdd (aPaineis[nPos], STR0054)
	aAdd (aPaineis[nPos], {})
	
	aItens:= {STR0014,STR0015,STR0016} //"Formato Apache (.pem)"#"Formato PFX (*.pfx ou *.p12)"#"HSM"       
	aAdd (aPaineis[nPos][3], {1,STR0013,,,,,,});											aAdd( aPaineis[nPos][3], {3,,,,,aItens,,,,,,, {"xFunVldWiz","CFG-CERTIFICADO"}}) //"Tipo de certificado digital"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0017,,,,,,});											aAdd (aPaineis[nPos][3], {0,"",,,,,,}) 	//"Nome do arquivo do certificado digital"
	aAdd (aPaineis[nPos][3], {2,,,1,,,,,,.T.,,,,,,,,.T.});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0018,,,,,,});											aAdd (aPaineis[nPos][3], {0,"",,,,,,}) 	//"Informe o nome do arquivo do private key"
	aAdd (aPaineis[nPos][3], {2,,,1,,,,,,.T.,,,,,,,,.T.});								aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0019,,,,,,});											aAdd (aPaineis[nPos][3], {2,,,1,,,,100}) 	//"Slot do certificado digital"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0020,,,,,,});											aAdd (aPaineis[nPos][3], {2,,,1,,,,100}) 	//"Label do certificado digital"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0021,,,,,,});											aAdd (aPaineis[nPos][3], {2,,,1,,,,100,,,,,,,,,,,.T.,.F.}) //"Senha do arquivo digital"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	//Obs: Esta validação valida todos os campos no Next da Wizard
	aAdd (aPaineis[nPos][3], {1,STR0022,,,,,,});											aAdd (aPaineis[nPos][3], {2,,,1,,,,100,,,,{ "xValWizCmp",12,{"",""}},,,,,}) //"Caminho e arquivo do módulo HSM" 
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});												aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	
	aAdd ( aPaineis , {} )
	nPos := Len (aPaineis)
	aAdd (aPaineis[nPos], STR0002) // "Preencha corretamente as informações solicitadas."
	aAdd (aPaineis[nPos], STR0055) //"Configure uma conta de e-mail para o envio de notificações da transmissão."
	aAdd (aPaineis[nPos], {})
	
	aAdd (aPaineis[nPos][3], {1,STR0023,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,70,,,,,,,,,,,.F.}) //"Servidor SMTP" 
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0028,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,70,,,,,,,,,,,.F.}) //"Login do e-mail"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0029,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,40,,,,,,,,,,,.T.,.F.}) //"Senha"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0030,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,70,,,,,,,,,,,.F.}) //"Conta de e-mail"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0031,,,,,,});			aAdd (aPaineis[nPos][3], {4,,,,,,,}) //"Autenticação"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0032,,,,,,});			aAdd (aPaineis[nPos][3], {2,,,1,,,,100,,,,,,,,,,,.F.}) //"E-mail de notificação"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	aAdd (aPaineis[nPos][3], {1,STR0024,,,,,,});			aAdd (aPaineis[nPos][3], {4,,,,,,,}) //"Utilizar conexão segura"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	//Esta validação valida todos os campos no Next da Wizard
	aAdd (aPaineis[nPos][3], {1,STR0025,,,,,,});			aAdd (aPaineis[nPos][3], {4,,,,,,,,,,,{"xValWizCmp",13,{"",""}}}) //"Utilizar conexão segura TLS"
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});				aAdd (aPaineis[nPos][3], {0,"",,,,,,})
	
	aAdd ( aPaineis , {} )
	nPos := Len (aPaineis)
	aAdd (aPaineis[nPos], "")
	aAdd (aPaineis[nPos], STR0001)
	aAdd (aPaineis[nPos], {})
	
	cMsgAux := STR0046 //"Você concluíu com sucesso a configuração da integração do Protheus/TAF para o Totvs Services SOA."
	aAdd (aPaineis[nPos][3], {8,,,,,,,,,,,,,,,,,,.F.,.F.,cMsgAux})
	
	lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz,,,, { || GrParamAmb(), GrParamIniEs() } )
	
Return Nil  

//-------------------------------------------------------------------
/*/{Protheus.doc} GrParamAmb
O objetivo da function é gravar o valor configurado na wizard para 
o parâmetro de ambiente do eSocial. 

@author Vitor Siqueira
@since 06/02/2017
@version 1.0	

@return Nil 
/*/
//-------------------------------------------------------------------
Static Function GrParamAmb() 
Local aWizard := {}	
Local cConteudo := ""
	
	//Carrega os dados preenchidos na wizard
	XFUNLoadProf( "TAFAWIZD" , @aWizard )	
	
	cConteudo := SubStr(aWizard[1][1],1,1)
		
	//Altera o conteudo do parâmetro
	dbSelectArea('SX6')
	SX6->( dbSetOrder( 1 ) )
	If SX6->( msSeek( xFilial("SX6") + 'MV_TAFAMBE' ) ) 
		Reclock( 'SX6' , .F. )
		SX6->X6_CONTEUD := cConteudo
		SX6->X6_CONTSPA := cConteudo
		SX6->X6_CONTENG := cConteudo
		SX6->( MsUnlock() )
	Endif

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GrParamIniEs
O objetivo da function é gravar o valor configurado na wizard para 
o parâmetro de data de inicio da empresa no eSocial

@author Luccas Curcio
@since 26/05/2017
@version 1.0	

@return Nil 
/*/
//-------------------------------------------------------------------
static function GrParamIniEs() 

local aWizard	as	array
local cConteudo	as	char

aWizard := {}	
cConteudo := ""
	
//Carrega os dados preenchidos na wizard
XFUNLoadProf( "TAFAWIZD" , @aWizard )	

cConteudo := allTrim( Dtos(aWizard[ 1 , 2 ]) )

//Altera o conteudo do parâmetro
dbSelectArea('SX6')
SX6->( dbSetOrder( 1 ) )
if SX6->( msSeek( xFilial("SX6") + 'MV_TAFINIE' ) ) 
	Reclock( 'SX6' , .F. )
	SX6->X6_CONTEUD := cConteudo
	SX6->X6_CONTSPA := cConteudo
	SX6->X6_CONTENG := cConteudo
	SX6->( MsUnlock() )
endif

return nil
