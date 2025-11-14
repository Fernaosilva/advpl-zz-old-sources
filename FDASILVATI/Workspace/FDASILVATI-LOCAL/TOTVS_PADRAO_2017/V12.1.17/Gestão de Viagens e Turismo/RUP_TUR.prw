#Include 'Protheus.ch'

//------------------------------------------------------------------------------
/*/{Protheus.doc} RUP_TUR()
Funções de compatibilização e/ou conversão de dados para as tabelas do sistema.

@sample		RUP_TUR("12", "2", "003", "017", "BRA")
@param		cVersion	- Versão do Protheus
@param		cMode		- Modo de execução	- "1" = Por grupo de empresas / "2" =Por grupo de empresas + filial (filial completa)
@param		cRelStart	- Release de partida	- (Este seria o Release no qual o cliente está)
@param		cRelFinish	- Release de chegada	- (Este seria o Release ao final da atualização)
@param		cLocaliz	- Localização (país)	- Ex. "BRA"
@return		Nil
@author		bruno.soliveira
@since		22/09/2017
@version	12
/*/
//------------------------------------------------------------------------------
Function RUP_TUR(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
	
	Local cRelLoop   
	Local nRelease    := 0
	
	If ( cRelStart <= "017" )
		
		ConOut( "Execucao do update do Turismo")
    	ConOut( "Modo - " + If( cMode == "1", "Grupo de empresas", "Grupo de empresas + filial" ) )
		ConOut( "Grupo de empresas " + cEmpAnt )   // cEmpAnt está disponível
		ConOut( "Localizacao (pais) " + cLocaliz ) // Pode-se tomar decisões baseado no país
		ConOut( "Versao - " + cVersion )
		ConOut( "Release de partida - " + cRelStart )
      	ConOut( "Release de chegada - " + cRelFinish )
      	
      	For nRelease := Val( cRelStart ) to Val( cRelFinish )
      		
      		cRelLoop := StrZero( nRelease, 3 )
      		
      		ConOut( "Processando update - " + cRelLoop )
      		
			//Atualizar SX2
			ConOut( "Atualizando SX2" )
      		TURATUSX2()	
      		
      		//Atualizar SX3 da tabela G3A até a G5M
      		ConOut("Atualizando SX3 da tabela G3A ate a G5M")
      		TURATUSX31()      		
      		
      		//Atualizar SX3 da tabela G5N até a G8R
      		ConOut("Atualizando SX3 da tabela G5N ate a G8R")
      		TURATUSX32()
      		
      		//Atualizar SX3 da tabela G3M até a G91
      		ConOut("Atualizando SX3 da tabela G3M ate a G91")
      		TURATUSX33()
      		
      		//Atualizar SIX
      		ConOut("Atualizando SIX")
      		TURATUSIX()
      		
      		//Atualizar SX7
      		ConOut("Atualizando SX7")
      		TURATUSX7()
      		
      		//Atualizar SXA
      		ConOut("Atualizando SXA")
      		TURATUSXA()
      		
      		//Atualizar SX9
      		ConOut("Atualizando SX9")
      		TURATUSX9()
      		
      		//Atualizar SX
      		TURATUSX()
      		      		
      	Next nRelease 
		
	EndIf

Return NIL	