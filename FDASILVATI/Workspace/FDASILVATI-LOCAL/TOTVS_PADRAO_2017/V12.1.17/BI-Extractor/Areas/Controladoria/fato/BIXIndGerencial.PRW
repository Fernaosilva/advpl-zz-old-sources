#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFATOS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIndGerencial
Função de acesso direto ao método de processamento do extrator.

@author  BI TEAM
@version P11 
@since   17/09/2010
/*/
//-------------------------------------------------------------------             
Function BIXIndGerencial(aParam)                    
	BIXIndGerencial():BIXIndGerencial(aParam)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIndGerencial
Representação do extrator.

@param aParam  Parâmetros necessário à execução deste extrator

@author  BI TEAM
@version P11 
@since   17/09/2010
/*/
//-------------------------------------------------------------------
Class BIXIndGerencial from BIXProcess
	Method BIXIndGerencial() constructor
	Method BIXAdvPL()
Endclass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXIndGerencial
A tabela fato Indicadores Gerenciais apresenta informações de diversos 
indicadores econômicos e financeiros relaciondos a gestão da empresa.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 

@author  BI TEAM
@version P11 
@since   25/11/2010
/*/
//-------------------------------------------------------------------
Method BIXIndGerencial(aParam) class BIXIndGerencial  
	Local aFKs 	:= {}
	Local aParms	:= {}

	aAdd( aFKs, {"HLA_PLCONT", LK_EMPTY} )
	aAdd( aFKs, {"HLA_CNARIO", LK_EMPTY} )
	aAdd( aFKs, {"HLA_PROJET", LK_EMPTY} )
	
	aParms := BIXBEVMonth(aParam, "Ind. Gerenciais (HLA)", 2)
   
	::BIXProcess(aParms, aFKs, "HLA")
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias		Alias temporário. 
@param cDataDe	 	Data inicial de extração. 
@param cDataAte	Data final de extração. 
@param aStruct	 	Estrutura da tabela origem.  

@author  BI TEAM
@version P11 
@since   25/11/2010
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXIndGerencial
	Local aArea 		:= GetArea()
	Local aMoeda		:= BIXGetMxF( ::cTabStage )
	Local aInterval	:= BIXInterval( cDataDe, cDataAte ) 	
	Local aAccount	:= {}   
	Local cTemp 		:= ""
	Local cBook		:= ""
	Local cMoeda		:= ""
	Local nAccoun		:= 0
	Local nInterval 	:= 0
	Local nMoeda		:= 0
	Local lMoeda		:= BIXExistMoedaCtb()

	//-------------------------------------------------------------------
	// Recupera o livro informado no wizard.
	//-------------------------------------------------------------------
	cBook 		:= BIXBookLoad()

	//-------------------------------------------------------------------
	// Recupera as contas gerenciais informadas no wizard.
	//-------------------------------------------------------------------
	aAccount 	:= BIXLoadCtaGer()

	//-------------------------------------------------------------------
	// Verifica se existe moeda contábil cadastrada para que não ocorra
	// erro durante o processo da fato, caso a moeda contábil não seja 
	// encontrada, não executa o processamento dos dados. 
	//-------------------------------------------------------------------
	If lMoeda
		If ! ( Empty( cBook ) .Or. Len( aAccount ) == 0 )
			For nInterval := 1 To Len( aInterval ) 
				//-------------------------------------------------------------------
				// Recupera os saldos e movimentos das contas gerenciais do mês. 
				//-------------------------------------------------------------------  			
				cTemp := BIXCtGerInd( cBook, aInterval[nInterval][1], aInterval[nInterval][2] )
	
				//-------------------------------------------------------------------
				// Itera por todos os registros do fluxo principal. 
				//-------------------------------------------------------------------
				While ! (cTemp)->( Eof() )
					//-------------------------------------------------------------------
					// Verifica se a conta foi selecionada. 
					//-------------------------------------------------------------------  
					nAccount := aScan( aAccount, { |x| x[3] == (cTemp)->CONTA } )

					If ! ( nAccount == 0 )
						For nMoeda := 1 To Len(aMoeda)
							cMoeda := aMoeda[nMoeda][1]
						
							(cAlias)->( dbAppend() )
	
							//-------------------------------------------------------------------
							// Grava os lookups sem validação. 
							//-------------------------------------------------------------------
							(cAlias)->HLA_MOEDA	:= aMoeda[nMoeda][2]
							(cAlias)->HLA_UNIORG := FWGrpCompany()
							(cAlias)->HLA_INDICA := aAccount[nAccount][1]
							(cAlias)->HLA_DATA 	:= aInterval[nInterval][2]
							
							//-------------------------------------------------------------------
							// Grava o Valor Realizado Mensal. 
							//-------------------------------------------------------------------   
							(cAlias)->HLA_VRLMES := BIXConvValor( (cTemp)->MOVIMENTO, "1", cMoeda, aInterval[nInterval][2] )
		
							//-------------------------------------------------------------------
							// Grava o Valor Realizado Mensal Acumulado. 
							//-------------------------------------------------------------------  
							(cAlias)->HLA_VRLMSA := BIXConvValor( (cTemp)->SALDOATU, "1", cMoeda, aInterval[nInterval][2] )
		
							//-------------------------------------------------------------------
							// Grava o Mês Referência. 
							//-------------------------------------------------------------------  
							(cAlias)->HLA_MESREF := Month( aInterval[nInterval][2] )				
						next nMoeda
					EndIf
		
					(cTemp)->( DBSkip() )
				EndDo

				(cTemp)->( DBCloseArea() )
			Next nInterval
		Else
			BIXSysOut( "BIXINDGERENCIAL", STR0012, ERROR ) //"Atenção: algum dos parâmetros necessários para extração do Indicador Gerencial não foi informado corretamente. Vá até o ambiente Configurador (SIGACFG) e acesse o menu Ambiente / Extrator B.I. / Config. Parâmetros para informar estes parâmetros."
		EndIf
	EndIf

	RestArea( aArea )
Return