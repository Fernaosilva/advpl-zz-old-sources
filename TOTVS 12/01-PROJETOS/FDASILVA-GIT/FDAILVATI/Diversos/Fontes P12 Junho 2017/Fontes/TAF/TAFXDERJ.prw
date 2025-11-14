#Include 'Protheus.ch'
#Include "ApWizard.ch"


#Define cObrig "DECLAN-RJ"

//--------------------------------------------------------------------------
/*/{Protheus.doc} TAFXDERJ

Esta rotina tem como objetivo a geracao do Arquivo DECLAN - RJ

@Author Marcos Buschmann
@Since 27/08/2015
@Version 1.0
/*/
//---------------------------------------------------------------------------
Function TAFXDERJ()
Local cNomWiz    := cObrig + FWGETCODFILIAL 
Local lEnd       := .F.

Private oProcess := Nil

//Cria objeto de controle do processamento
oProcess := TAFProgress():New( { |lEnd| ProcDeclRj( @lEnd, @oProcess, cNomWiz ) }, "Processando DECLAN - RJ" )
oProcess:Activate()

//Limpando a memória
DelClassIntf()

Return()

/*{Protheus.doc} ProcDeclRj

Inicia o processamento para geracao da DECLAN - RJ


@Param lEnd      -> Verifica se a operacao foi abortada pelo usuario 
		oProcess  -> Objeto da barra de progresso da emissao da DECLAN-RJ 
		cNomWiz   -> Nome da Wizard criada para a DECLAN

       
@Return ( Nil )

@Author Marcos Buschmann
@Since 27/08/2015
@Version 1.0
*/

Static Function ProcDeclRj( lEnd, oProcess, cNomWiz )

Local cSemaphore	:=	""
Local cJobAux		:=	""
Local cErrorDECL	:=	""
Local cErrorTrd	:=	""
Local cObrig		:= "DECLAN-RJ"

Local nIniThread	:=	0
Local nIniTimeOut	:=	0
Local nQtdThread	:=	0
Local nTimeOut	:=	0
Local nI			:=	0
Local nX			:= 	0
Local nPos			:=	0
Local nProgress1	:=	0
Local nTryExec	:=	0

Local aWizard		:=	{}
Local aMV_TAFMTOF	:=	{}
Local aRegDecl		:=	{}
Local aFiliais	:=	{}
Local aContab		:=	{}
Local aJobAux		:=	{}

Local nValor   	:= 0
Local nCont   	:= 0

Local lProc		:=	.T.

//Carrega informações na wizard
If !xFunLoadProf( cNomWiz , @aWizard )
	Return( Nil )
EndIf


If lProc
		
	Conout( "Tempo de Inicio " + Time() )

	//Alimentando a variável de controle da barra de status do processamento
	nProgress1 := 2
	oProcess:Set1Progress( nProgress1 )

	//Iniciando o Processamento
	oProcess:Inc1Progress( "Preparando o Ambiente..." )
	oProcess:Inc1Progress( "Executando o Processamento...")
	
	//Geração Declan-RJ
	TAFDE0001(aWizard)
	TAFDE0100(aWizard)
	TAFDE0200(aWizard, @nValor, @nCont)
	TAFDE0300(aWizard, @nValor, @nCont)
	TAFDE0400(aWizard, @nValor, @nCont)
	TAFDE0500(aWizard, @nValor, @nCont)
	TAFDE9999(aWizard, @nValor, @nCont)

Else
	oProcess:Inc1Progress( "Processamento cancelado" )
	oProcess:Inc2Progress( "Clique em Finalizar" )
	oProcess:nCancel = 1

EndIf

//Tratamento para quando o processamento tem problemas
If oProcess:nCancel == 1 .or. !Empty( cErrorDECL ) .or. !Empty( cErrorTrd )

	//Cancelado o processamento
	If oProcess:nCancel == 1

		Aviso( "Atenção!", "A geração do arquivo foi cancelada com sucesso!", { "Sair" } )

	//Erro na inicialização das threads
	ElseIf !Empty( cErrorTrd )

		Aviso( "Atenção!", cErrorTrd, { "Sair" } )

	//Erro na execução dos Blocos
	Else

		cErrorDECL := "Ocorreu um erro fatal durante a geração do(s) Registro(s) " + SubStr( cErrorDECL, 2, Len( cErrorDECL ) )
		cErrorDECL += "da DECL-RJ " + Chr( 10 ) + Chr( 10 )
		cErrorDECL += "Favor efetuar o reprocessamento da DECL-RJ, caso o erro persista entre em contato "
		cErrorDECL += "com o administrador de sistemas / suporte Totvs" + Chr( 10 ) + Chr( 10 )

		Aviso( "Atenção!", cErrorDECL, { "Sair" } )

	EndIf

Else

	//Atualizando a barra de processamento
	oProcess:Inc1Progress( "Informações processadas" )
	oProcess:Inc2Progress( "Consolidando as informações e gerando arquivo..." )


	If GerTxtCons( aWizard )
		//Atualizando a barra de processamento
		oProcess:Inc2Progress( "Arquivo gerado com sucesso." )
		msginfo("Arquivo gerado com sucesso!")
	Else
		oProcess:Inc2Progress( "Falha na geração do arquivo." )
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

@author Marcos Buschmann
@since	27/08/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function getObrigParam()

	Local	cNomWiz	:= cObrig+FWGETCODFILIAL
	Local 	cNomeAnt 	:= ""
	Local	aTxtApre	:= {}
	Local	aPaineis	:= {}

	Local	aItens0	:= {}
	Local	aItens1	:= {}
	Local	aItens2	:= {}
	Local	aItens3	:= {}
	Local	aItens4	:= {}
	Local	aItens5	:= {}
	Local	aItens6	:= {}
	Local	aItens7	:= {}
	Local	aItens8	:= {}
	Local	aItens9	:= {}
	Local	aItens10	:= {}
	Local	aItens11	:= {}
	Local	aItens12	:= {}
	Local	aItens13	:= {}
	Local	aItens14	:= {}
	
	
	Local	cTitObj1	:= ""
	Local	cTitObj1	:= ""
	Local	aRet		:= {}



If !AliasInDic("T39") .OR. !AliasInDic("T38") .OR. !AliasInDic("T36") .OR. !AliasInDic("T35")
	Aviso( "Atenção!", "Dicionário desatualizado, atualize pacote 12.1.9!", { "Sair" } )
	Return .F.
EndIf





	aAdd (aTxtApre, "Processando Empresa.")
	aAdd (aTxtApre, "")
	aAdd (aTxtApre, "Preencha corretamente as informações solicitadas.")
	aAdd (aTxtApre, "Informações necessárias para a geração do meio-magnético DECLAN-RJ.")

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ
//aAdd (aPaineis[nPos][3], {0,"",,,,,,}) Coluna de espaços


	aAdd (aPaineis, {})
	nPos :=	Len (aPaineis)
	aAdd (aPaineis[nPos], "Preencha corretamente as informações solicitadas.")
	aAdd (aPaineis[nPos], "Informações necessárias para a geração do meio-magnético DECLAN-RJ - Registro 0001.")
	aAdd (aPaineis[nPos], {})


	//Coluna1																//Coluna 2
	cTitObj1	:=	"Diretório do Arquivo Destino";						cTitObj2	:=	"Nome do Arquivo Destino"    
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})		

	cTitObj1	:=	Replicate ("X", 100);					    		cTitObj2	:=	Replicate ("X", 100)           
	aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,50})
	
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
                                                        
	cTitObj1	:=	"Versão da DECLAN-IPM"											
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
                                                                                                                                                               
	cTitObj1	:=	Replicate ("X", 10)									                     
	aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50})					                     

//PAINEL 2
//--------------------------------------------------------------------------------------------------------------------------------------------------//
	aAdd (aPaineis, {})
	nPos	:=	Len (aPaineis)
	aAdd (aPaineis[nPos], "Preencha corretamente as informacoes solicitadas.")
	aAdd (aPaineis[nPos], "Informações necessárias para a geração do meio-magnético DECLAN-RJ - Registro 0100.")
	aAdd (aPaineis[nPos], {})
//--------------------------------------------------------------------------------------------------------------------------------------------------//
	//Coluna 1																//Coluna 2
	cTitObj1	:=	"Ano Referência:"	;									cTitObj2	:=  "Declaração Retificadora:" //ComboBox   		
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                 aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
	
	cTitObj1	:=	Replicate ("X", 04);                           	aAdd (aItens1, "0 - Não")                                  
	aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,4});           	   aAdd (aItens1, "1 - Sim")                     
	                                                               aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,})
	                                                               
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
	
	cTitObj1	:=	"Contabilista";																		cTitObj2	:=  "Decl.Baixa Inscrição"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});													aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
	                                                                                              		                                                                                                    
	cTitObj1	:=	Replicate ("X", 36);															  		aAdd (aItens2, "0 - Não")                                 
	aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,36,,,"C2JFIL",{"xValWizCmp",1,{"C2J","5"}}} );	aAdd (aItens2, "1 - Sim")                     
																								  			aAdd (aPaineis[nPos][3], {3,,,,,aItens2,,,,,})
																								

	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha


 	cTitObj1	:=	"Data de Encerramento das Atividades";				cTitObj2	:=	"Estab. Principal ou Único no Estado:"	
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})			
	
																			aAdd (aItens3, "0 - Não") 											
																			aAdd (aItens3, "1 - Sim")							
	aAdd (aPaineis[nPos][3], {2,,,3,,,,});								aAdd (aPaineis[nPos][3], {3,,,,,aItens3,,,,,})		
	              
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha

	cTitObj1	:=  "Estab. Único em Territ. Nacional:";				cTitObj2	:=	"Estab. sem Receita Ano-Base:"	
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})	
                                                                                                               
	aAdd (aItens4, "0 - Não");											aAdd (aItens5, "0 - Não") 						
	aAdd (aItens4, "1 - Sim");											aAdd (aItens5, "1 - Sim")						
	aAdd (aPaineis[nPos][3], {3,,,,,aItens4,,,,,});					aAdd (aPaineis[nPos][3], {3,,,,,aItens5,,,,,})	
            
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
    
	cTitObj1	:=  "Empresa sem Receita Ano-Base:"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha

	aAdd (aItens6, "0 - Não")
	aAdd (aItens6, "1 - Sim")
	
	aAdd (aPaineis[nPos][3], {3,,,,,aItens6,,,,,})
	
//PAINEL 3
//--------------------------------------------------------------------------------------------------------------------------------------------------//
	aAdd (aPaineis, {})
	nPos	:=	Len (aPaineis)
	aAdd (aPaineis[nPos], "Preencha corretamente as informacoes solicitadas.")
	aAdd (aPaineis[nPos], "Informações necessárias para a geração do meio-magnético DECLAN-RJ - Registro 0200.")
	aAdd (aPaineis[nPos], {})
//--------------------------------------------------------------------------------------------------------------------------------------------------//
	//Coluna 1																	//Coluna 2
	cTitObj1	:=	"Apresentou Movimento de Operações "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	" com Mercadorias ou Prestação"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           
	cTitObj1	:=	" Serviços alcançada pela incidência do ICMS?"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aItens8	:=	{}
	aAdd (aItens8, "0 - Não")
	aAdd (aItens8, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens8,,,,,})
       
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
       
	cTitObj1	:=	"Praticou Operações ou Prestações não "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"registradas ou não acobertadas por "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"documentação fiscal, denunciadas "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           
	cTitObj1	:=	"espontaneamente ou apuradas mediante "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"ação fiscal, inclusive em exercícios "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"anteriores cujo crédito tributário tenha "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	" se tornado definitivo no ano-base?"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens9, "0 - Não")
	aAdd (aItens9, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens9,,,,,})

	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha

	cTitObj1	:=	"Indústria, Comércio, Produção Agropecuária, "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"Extração Vegetal ou Atividade Pesqueira "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens10, "0 - Não")
	aAdd (aItens10, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens10,,,,,})

	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
       
       
	cTitObj1	:=	"Geração/Distribuição de Energia Elétrica, "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"Prestação de Serviço de Transporte "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"InterEstadual ou Intermunicipal, Prestação "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"onerosa de Serviços de Comunicação e "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           
	cTitObj1	:=	"Fornecimento para consumo final "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
			
	cTitObj1	:=	" de Água Natural e de Gás Canalizado?"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens11, "0 - Não")
	aAdd (aItens11, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens11,,,,,})
       
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
       
	cTitObj1	:=	"Produtos Agropecuários ou da Atividade  "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"Pesqueira adquiridos com trânsito  "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"acobertado por nota fiscal emitida pelo "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           
	cTitObj1	:=	"próprio adquirente e não acompanhado "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"por nota fiscal emitida pelo fornecedor?"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens12, "0 - Não")
	aAdd (aItens12, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens12,,,,,})

	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha

       
	cTitObj1	:=	"Contribuinte autorizado, em processo ou"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"legislação específica, a possuir "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"estabelecimento dispensado de inscrição "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"estadual ou a centralizar operações de"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                    aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           	
	cTitObj1	:=	"estabelecimento inscrito?"
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens13, "0 - Não")
	aAdd (aItens13, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens13,,,,,})
        
	aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,}) //Pula Linha
       
	cTitObj1	:=	"Contribuinte autorizado, em processo "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                             
	cTitObj1	:=	"de Regime Especial, a recolher ICMS  "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		
	cTitObj1	:=	"devido nas operações praticadas por  "
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});                          aAdd (aPaineis[nPos][3], {0,"",,,,,,})
		                                                                                                                                                                                           	
	cTitObj1	:=	" revendedores autônomos."
	aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,})
		
	aAdd (aItens14, "0 - Não")
	aAdd (aItens14, "1 - Sim")
	aAdd (aPaineis[nPos][3], {3,,,,,aItens14,,,,,})


	aAdd(aRet, aTxtApre)
	aAdd(aRet, aPaineis)
	aAdd(aRet, cNomWiz)
	aAdd(aRet, cNomeAnt)
	aAdd(aRet, Nil )
	aAdd(aRet, Nil )
	aAdd(aRet, { || TAFXDERJ() } )

Return (aRet)

//---------------------------------------------------------------------
/*/{Protheus.doc} GerTxtDERJ

Geracao do Arquivo TXT da DECLAN-RJ. 
Gera o arquivo de cada registros.

@Param cStrTxt -> Alias da tabela de informacoes geradas pelo DECLAN
        lCons -> Gera o arquivo consolidado ou apenas o TXT de um registro

@Return ( Nil )

@Author Marcos Buschmann
@Since 27/08/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Function GerTxtDERJ( nHandle, cTXTSys, cReg)

Local	cDirName		:=	TAFGetPath( "2" , "DECLRJ" )
Local	cFileDest		:=	""
Local	lRetDir		:= .T.
Local	lRet			:= .T.

//Verifica se o diretorio de gravacao dos arquivos existe no RoothPath e cria se necessario
if !File( cDirName )
	
	nRetDir := FWMakeDir( cDirName )

	if !lRetDir

		cDirName	:=	""
		
		Help( ,,"CRIADIR",, "Não foi possível criar o diretório \Obrigacoes_TAF\DECLRJ. Erro: " + cValToChar( FError() ) , 1, 0 )
		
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

Geracao do Arquivo TXT da DECLAN RJ. Gera o arquivo dos registros e arquivo 
consolidado

@Return ( Nil )

@Author Marcos Buschmann
@Since 27/08/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Static Function GerTxtCons( aWizard )

Local cFileDest  	:=	Alltrim( aWizard[1][1] ) 								//diretorio onde vai ser gerado o arquivo consolidado
Local cPathTxt	:=	TAFGetPath( "2" , "DECLRJ" )		                  //diretorio onde foram gerados os arquivos txt temporarios
Local nx			:=	0
Local cTxtSys		:=	CriaTrab( , .F. ) + ".dcl"
Local nHandle		:=	MsFCreate( cTxtSys )
Local aFiles		:=	{}
Local cStrTxtFIM  := ""

	//Tratamento para Linux onde a barra é invertida
	If GetRemoteType() == 2
		If !Empty( cPathTxt ) .and. ( SubStr( cPathTxt, Len( cPathTxt ), 1 ) <> "/" )
			cPathTxt += "/"
		EndIf
		//Verifica o se Diretório foi digitado sem a barra final e incrementa a barra + nome do arquivo
		If !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) <> "/" )
			cFileDest += "/"
			cFileDest += Alltrim(aWizard[1][2]) //Incrementa o nome do arquivo de geração
		elseIf !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) = "/" )
			cFileDest += Alltrim(aWizard[1][2]) //Incrementa o nome do arquivo de geração
		EndIf
	Else
		If !Empty( cPathTxt ) .and. ( SubStr( cPathTxt, Len( cPathTxt ), 1 ) <> "\" )
			cPathTxt += "\"
		EndIf
		//Verifica o se Diretório foi digitado sem a barra final e incrementa a barra + nome do arquivo
		If !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) <> "\" )
			cFileDest += "\"
			cFileDest += Alltrim(aWizard[1][2]) //Incrementa o nome do arquivo de geração
		elseIf !Empty( cFileDest ) .and. ( SubStr( cFileDest, Len( cFileDest ), 1 ) = "\" )
			cFileDest += Alltrim(aWizard[1][2]) //Incrementa o nome do arquivo de geração
		EndIf
	EndIf

	aFiles := DECLFilesTxt(cPathTxt)
	for nx := 1 to Len( aFiles )
	
		//Verifica se o arquivo foi encontrado no diretorio 
		if File( aFiles[nx][1] ) 
			
			FT_FUSE( aFiles[nx][1] )	//ABRIR
			FT_FGOTOP()				//POSICIONO NO TOPO
			
			while !FT_FEOF()
	   			cBuffer := FT_FREADLN()
	 			cStrTxtFIM += cBuffer + CRLF
				FT_FSKIP()
			endDo
		endif
	next

	If Upper( Right( AllTrim( cFileDest ), 4 ) ) <> ".dcl"
		cFileDest := cFileDest + ".dcl"
	EndIf
	
	WrtStrTxt( nHandle, cStrTxtFIM )
	
	lRet := SaveTxt( nHandle, cTxtSys, cFileDest )

Return( lRet )

// ----------------------------
static function DECLFilesTxt(cPathTxt)

Local aRet	:=	{}

	AADD(aRet,{cPathTxt+"0001.TXT"})
	AADD(aRet,{cPathTxt+"0100.TXT"})
	AADD(aRet,{cPathTxt+"0200.TXT"})
	AADD(aRet,{cPathTxt+"0300.TXT"})
	AADD(aRet,{cPathTxt+"0400.TXT"})
	AADD(aRet,{cPathTxt+"0500.TXT"})
	AADD(aRet,{cPathTxt+"9999.TXT"})

return( aRet )


