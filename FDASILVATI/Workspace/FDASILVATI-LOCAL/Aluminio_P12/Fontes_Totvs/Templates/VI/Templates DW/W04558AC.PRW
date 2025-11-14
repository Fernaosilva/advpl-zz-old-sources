#include "FiveWin.ch"
//#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณW04558AC  บAutor  ณJoao Marcelo        บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ 1 - ENVIO DE EMAIL PARA APROVADORES                        บฑฑ
ฑฑบ          ณ 2 - RETORNO DE EMAIL COM RESPOSTA DE APROVADORES           บฑฑ
ฑฑบ          ณ 3 - ENVIO de Email - Pedido Reprovado					        บฑฑ
ฑฑบ          ณ 4 - ENVIO de Email - Pedido Aprovado						     บฑฑ
ฑฑบ          ณ 5 - ENVIO de Email - NOTIFICACAO DE PRAZO DE VALIDADE	     บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Felipe Fernandes - Geracao do Template                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function W04558AC(_nOpc, oProcess)
Local _cIndex, _cFiltro, _cOrdem, _lProcesso := .F.
Local _cFilial, _cOpcao, _cObs

Local nSaldo 	:= 0 , 	nSalDif 	:= 0  , cTipoLim  	:= ""
Local _aWF	 	:={} ,	cAprov    	:= "" , cObs 		:= ""
Local nTotal    := 0 , 	cGrupo		:= "" , lLiberou	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO comando abaixo faz a verificacao se o template tem autorizacao para funcionar.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//CHKTEMPLATE("VIAC") 

DO CASE 

/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1 - Prepara os DADOS a serem enviados para aprovacao  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
	CASE _nOpc == 1

//			ConOut("1 - Prepara registros Aprovacao de Credito") ->felipe
			ConOut("1 - Prepara registros Aprovacao de Credito")
						
			CHKFile("SCR")  // Documentos com al็adas
			CHKFile("SCR",.F.,"TMP")
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
			//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			_cIndex := CriaTrab(,.F.)
			
			_cFiltro := ""
			_cFiltro += " CR_FILIAL=='" + cFilAnt + "' 	.AND."  				// Filial
			_cFiltro += " CR_TIPO=='AC'   .AND. "									// Aprovacao Credito
			_cFiltro += " CR_STATUS=='02' .AND. "									// Em aprova็ใo
			_cFiltro += " DTOS(CR_DTLIMIT) <= '" + DTOS(MSDATE()) + "' .AND. "	// Data Limite Inferior a data Atual
			_cFiltro += " EMPTY(CR_WF)"												// ' '-Nao Enviado
			
			_cOrdem	:= "CR_FILIAL+CR_NUM+CR_NIVEL+CR_USER"
			
			dbSelectArea("TMP")
			
			IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
			
			#IFNDEF TOP
				dbSetIndex(_cIndex+OrdBagExt())
			#ENDIF
		
			dbGotop()
			While !TMP->(Eof())

				_aWF	 	:= EnviaAC(TMP->CR_FILIAL, TMP->CR_NUM, TMP->CR_USER , TMP->CR_APROV, TMP->(CR_FILIAL+CR_TIPO+CR_NUM+CR_USER), TMP->CR_TOTAL)
				_lProcesso 	:= .T.

				DBSelectarea("SCR")
				DBSetOrder(2)
				IF DBSeek(TMP->(CR_FILIAL+CR_TIPO+CR_NUM+CR_USER))
					Reclock("SCR",.F.)
					SCR->CR_WF			:= "1"			// Status 1 - envio para aprovadores
	  				SCR->CR_WFID		:= _aWF[1]		// Rastreabilidade
					SCR->CR_DTLIMIT		:= _aWF[2]		// Data Limite
					SCR->CR_HRLIMIT		:= _aWF[3]		// Hora Limite
					
					IF EMPTY(_aWF[1])				// Nao houve rastreabilidade - NAO ENVIOU
						dDataVld	:= SCR->CR_DTLIMIT + 1
						
						SCR->CR_WF		:= ""		// Status "" - nao enviou
						SCR->CR_DTLIMIT	:= DataValida(dDataVld, .T.) // coloca numa proxima data para envio
					ENDIF
					
					MSUnlock()     
				ENDIF
				TMP->(DBSkip())           
			End
			
			dbSelectArea("TMP")
			dbClearFilter()
			dbCloseArea()
			Ferase(_cIndex+OrdBagExt())

/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ2 - Processa O RETORNO DO EMAIL                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
	CASE _nOpc	== 2

//			ConOut("2 - Processa O RETORNO DO EMAIL") ->Felipe
//			ConOut("2 - Semaforo Vermelho" )
			ConOut("2 - Processa O RETORNO DO EMAIL")
			ConOut("2 - Semaforo Vermelho" )
			
			nWFAC2 := T_Semaforo("WFAC2")

			ChkFile("SCR")
			ChkFile("SAL")
			ChkFile("SC9")
			ChkFile("SCS")                    
			ChkFile("SAK")                    
			ChkFile("SM2")                    
        
			IF oProcess <> NIL
				cFilAnt		:= alltrim(oProcess:oHtml:RetByName("CFILANT"))
				cChaveSCR	:= alltrim(oProcess:oHtml:RetByName("CHAVE"))
				cOpc     	:= alltrim(oProcess:oHtml:RetByName("OPC"))
				cObs     	:= alltrim(oProcess:oHtml:RetByName("OBS"))
				cWFID     	:= alltrim(oProcess:oHtml:RetByName("WFID"))

				oProcess:Finish() // FINALIZA O PROCESSO
				
				ConOut("2 - Chave :" + cChaveSCR)
				ConOut("2 - Opc   :" + cOpc)
			ENDIF

			IF cOpc $ "S|N"  // Aprovacao S-Sim N-Nao

				// Posiciona na tabela de Alcadas 
				DBSelectArea("SCR")
				DBSetOrder(2)
				DBSeek(cChaveSCR)
				
				IF !FOUND() .OR. TRIM(SCR->CR_WFID) <> TRIM(cWFID)
					//"Este processo nao foi encontrado e portanto deve ser descartado
					// abre uma notificacao a pessoa que respondeu
					
					ConOut("2 - Processo nao encontrado :" + cWFID + " Processo atual :" + SCR->CR_WFID)
					ConOut("2 - Semaforo Verde" )
					T_Semaforo(nWFAC2)
					Return .T.
				ENDIF
				
				Reclock("SCR",.F.)
				SCR->CR_WF		:= "2"			// Status 2 - respondido
				MSUnlock()

				If !Empty(SCR->CR_DATALIB) .And. SCR->CR_STATUS$"03#04#05"
					ConOut("2 - Processo ja respondido :" + cWFID)
					ConOut("2 - Semaforo Verde" )
					T_Semaforo(nWFAC2)
					Return .T.
				EndIf

				// Verifica se o pedido esta aprovado por credito
				// Se estiver, finaliza o processo
				dbSelectArea("SC9")
				dbSetOrder(1)
				dbSeek(xFilial()+Alltrim(SCR->CR_NUM))

				IF SC9->C9_BLCRED == "  "  // NAO ESTIVER BLOQUEADO
					ConOut("2 - Processo ja respondido via sistema :" + cWFID)
					ConOut("2 - Semaforo Verde" )
					T_Semaforo(nWFAC2)
					Return .T.
				ENDIF

				// Reposiciona na tabela de Alcadas 
				DBSelectArea("SCR")
				DBSetOrder(2)
				DBSeek(cChaveSCR)
				
				nTotal 		:= SCR->CR_TOTAL
				_lProcesso 	:= .T.
			
				lLiberou 	:= MaAlcDoc({SCR->CR_NUM,"AC",nTotal,SCR->CR_APROV,,SC9->C9_APCRED,,,,,cObs},dDataBase,If(cOpc=="S",4,6))
				
				If lLiberou
					dbSelectArea("SC9")
					dbSetOrder(1)
					dbSeek(xFilial()+Alltrim(SCR->CR_NUM))
	      	        While !Eof() .And. SC9->C9_FILIAL+SC9->C9_PEDIDO == SCR->CR_FILIAL+TRIM(SCR->CR_NUM)
		                Reclock("SC9",.F.)
		                SC9->C9_BLCRED 	:= "  "
		                MsUnlock()
		                dbSkip()
			        EndDo                                  
				EndIf
			EndIf				

			ConOut("2 - Semaforo Verde" )
			T_Semaforo(nWFAC2)

/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ3 - ENVIO de Email - Pedido Reprovado
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
			
	CASE _nOpc == 3

			ConOut("3 - Envia notificacao de Pedido Reprovado")
			
			CHKfile("SC9")	// Pedido de Compras
			CHKFile("SCR")  // Documentos com al็adas
			CHKFile("SCR",.F.,"TMP")
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
			//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//_cFiltro += " !EMPTY(CR_LIBAPRO) .AND. "			// Seleciona o Aprovador que reprovou *** QUANDO UTILIZAR NA FUNCAO MAALCDOC
			_cIndex := CriaTrab(,.F.)
			
			_cFiltro := ""
			_cFiltro += " CR_FILIAL=='" + cFilAnt + "' 	.AND."  // Filial
			_cFiltro += " CR_TIPO=='AC'   .AND. "				// Pedido de compra
			_cFiltro += " CR_STATUS=='04' .AND. "				// Reprovado
			_cFiltro += " CR_WF$' |2'           "				// ' '-Reprovado manualmente / 2-reprovado via workflow
			
			_cOrdem	 := "CR_FILIAL+CR_NUM"
			
			dbSelectArea("TMP")
			
			IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
			
			#IFNDEF TOP
				dbSetIndex(_cIndex+OrdBagExt())
			#ENDIF
			                            
			dbGotop()
			While !TMP->(Eof())
				_aWF 	:= EnviaPV(TMP->CR_FILIAL, TMP->CR_NUM, TMP->CR_USER, TMP->CR_APROV, TMP->CR_TOTAL, TMP->CR_OBS,,, _nOpc)

				DBSelectarea("SCR")
				DBSetOrder(2)
				IF DBSeek(TMP->(CR_FILIAL+CR_TIPO+CR_NUM+CR_USER))
					Reclock("SCR",.F.)
					SCR->CR_WF		:= "1"			// Status 1 - envio email
	  				SCR->CR_WFID	:= IIF(!Empty(_aWF[1]) , _aWF[1], "ERRO")
					MSUnlock()
				ENDIF
					
				_lProcesso := .T.
							
				dbSelectArea("TMP")
				DBSkip()
			End
			
			dbSelectArea("TMP")
			dbClearFilter()
			dbCloseArea()
			Ferase(_cIndex+OrdBagExt())

/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ4 - ENVIO de Email - Pedido Aprovado
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/

	CASE _nOpc == 4

			ConOut("4 - Envia notificacao de Pedido Aprovado")

			CHKfile("SC9", .F., "TMP")	// Pedido de Vendas Liberados
			CHKFile("SCR")              // Documentos com al็adas
			CHKFile("SC9")
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
			//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			_cIndex := CriaTrab(,.F.)
			
			_cFiltro := ""
			_cFiltro += " C9_FILIAL=='" + cFilAnt + "' 	.AND."  // Filial
			_cFiltro += " EMPTY(C9_BLCRED)  .AND. "				// Aprovado Credito
			_cFiltro += " !EMPTY(C9_APCRED) .AND. "				// Grupo Aprovador preenchido
			_cFiltro += " EMPTY(C9_WF)"							// ' ' - Nao enviado
			
			_cOrdem	 := "C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO"
			
			dbSelectArea("TMP")
			
			IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
			
			#IFNDEF TOP
				dbSetIndex(_cIndex+OrdBagExt())
			#ENDIF
			
			dbGotop()
			While !TMP->(Eof())
				_cNum		:= TMP->C9_PEDIDO
				_aWF   		:= {}
				
				DBSelectarea("SCR")
				DBSetOrder(1)
				DBSeek(TMP->(C9_FILIAL+"AC"+C9_PEDIDO),.T.)
					
	            IF TMP->C9_FILIAL 	== SCR->CR_FILIAL 	.AND. ;
	               	SCR->CR_TIPO 	== "AC" 			.AND. ;
	               	TRIM(TMP->C9_PEDIDO) == TRIM(SCR->CR_NUM)
	                                  
					_aWF 	:= EnviaPV(SCR->CR_FILIAL, SCR->CR_NUM, SCR->CR_USER, SCR->CR_APROV, SCR->CR_TOTAL, SCR->CR_OBS,,, _nOpc)
					_lProcesso 	:= .T.
				ENDIF

				While !TMP->(EOF()) .AND. _cNum == TMP->C9_PEDIDO 
					_cNum	:= TMP->C9_PEDIDO 
                                                                  
					IF Len(_aWF) > 0 
						DBSelectarea("SC9")
						DBSetOrder(1)
						IF DBSeek(TMP->(C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO)) 
							Reclock("SC9",.F.)
							SC9->C9_WF		:= "1"			// Status 1 - envio email
				  			SC9->C9_WFID	:= IIF(!Empty(_aWF[1]), _aWF[1], "ERRO")
							MSUnlock()
						ENDIF
					ENDIF
						
					TMP->(DBSkip())
				END
			End
			
			dbSelectArea("TMP")
			dbClearFilter()
			dbCloseArea()
			Ferase(_cIndex+OrdBagExt())
			
/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ5 - ENVIO de Email - NOTIFICACAO de Prazo de Validade
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
*/
		
	CASE _nOpc == 5

			ConOut("5 - Envio notificacao por prazo de validade")
			
			CHKfile("SC9")	// Pedido de Compras
			CHKFile("SCR")  // Documentos com al็adas
			CHKFile("SCR",.F.,"TMP")
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
			//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			_cIndex := CriaTrab(,.F.)
			
			_cFiltro := ""
			_cFiltro += " CR_FILIAL=='" + cFilAnt + "' 	.AND."  				// Filial
			_cFiltro += " CR_TIPO=='AC'   .AND. "								// Aprovacao de Credito
			_cFiltro += " CR_STATUS=='02' .AND. "								// Em Processo de Aprovacao
			_cFiltro += " DTOS(CR_DTLIMIT) >= '" + DTOS(MSDATE()) + "' .AND. "	// Data Limite com a data Atual
			_cFiltro += " CR_HRLIMIT       <  '" + TIME()         + "' .AND. "	// Hora Limite com a Hora Atual
			_cFiltro += " CR_WF=='1'            "								// '1'-Enviado
			
			_cOrdem	 := "CR_FILIAL+CR_NUM"
			
			dbSelectArea("TMP")
			
			IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
			
			#IFNDEF TOP
				dbSetIndex(_cIndex+OrdBagExt())
			#ENDIF
			                            
			dbGotop()
			While !TMP->(Eof())
				_aWF 	:= EnviaPV(TMP->CR_FILIAL, TMP->CR_NUM, TMP->CR_USER, TMP->CR_APROV, TMP->CR_TOTAL, TMP->CR_OBS, TMP->CR_DTLIMIT, TMP->CR_HRLIMIT, _nOpc)

				DBSelectarea("SCR")
				DBSetOrder(2)
				IF DBSeek(TMP->(CR_FILIAL+CR_TIPO+CR_NUM+CR_USER))
					Reclock("SCR",.F.)
					SCR->CR_WF		:= "3"			// Status 3 - envio email de notificacao
	  				SCR->CR_DTLIMIT	:= _aWF[2]
	  				SCR->CR_HRLIMIT := _aWF[3]
	  				SCR->CR_N_ENVIO := SCR->CR_N_ENVIO + 1
					MSUnlock()
				ENDIF
					
				_lProcesso := .T.
							
				dbSelectArea("TMP")
				DBSkip()
			End
			
			dbSelectArea("TMP")
			dbClearFilter()
			dbCloseArea()
			Ferase(_cIndex+OrdBagExt())
			

END CASE			

IF 	_lProcesso 
	ConOut(" Mensagem processada " )
ELSE
	ConOut(" Nao houve processamento ")
ENDIF	
			
RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnviaAC   บAutor  ณJoao Marcelo        บ Data ณ  10/22/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ _cWF ' ' - Envia email para aprovador                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EnviaAC(_cFilial,_cNum, _cUser, _cAprov, _cChave, _nTotal)
Local _aReturn := {}, _aTimeOut:= {}, _aViewTA := {}, _aViewTR := {}

	_cNum 	:= TRIM(_cNum)       

//	_cAttachFile := TRIM("\WORKFLOW\html\temp\detalhes do pedido "+ALLTRIM(_cFilial)+ALLTRIM(_cNum)+".htm") -> Felipe
	_cAttachFile := TRIM("\workflow\detalhes do pedido "+ALLTRIM(_cFilial)+ALLTRIM(_cNum)+".htm") 
	
	ChkFile("SC9")
	ChkFile("SE1")
	ChkFile("SE4")
	ChkFile("SE5")
	ChkFile("SC5")
	ChkFile("SC6")
	ChkFile("SA1")
	ChkFile("SB1")
	ChkFile("SBM")
	
	DBSelectArea("SC5")
	DBSetOrder(1)
	DBSeek(_cFilial+_cNum)

	DBSelectArea("SA1")
	DBSetOrder(1)
	DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

	DBSelectArea("SE4")
	DBSetOrder(1)
	DBSeek(xFilial("SE4")+SC5->C5_CONDPAG)

	DBSelectArea("SC9")
	DBSetOrder(1)
	DBSeek(SC5->C5_FILIAL+SC5->C5_NUM)
	
	_dDataLib	:= IIF( !EMPTY(SC9->C9_DATALIB), SC9->C9_DATALIB, MSDATE() )
	_cHoraLib	:= IIF( !EMPTY(SC9->C9_HORALIB), SC9->C9_HORALIB, TIME() )

	_cTimeOut	:= GetNewPar("MV_WFTOAC","24:00")		// WF-Workflow TO-TimeOut AC-Aprov Credito
	_aTimeOut	:= T_GetTimeOut(_dDATALIB,_cHoraLib,_cTimeOut)
        
    ConOut(_cUser)
	_cTo	:= UsrRetMail(_cUser)

	//-------------------------------------
	//------------------- VALIDACAO
	_lError := .F.
	if Empty(_cTo)
		cTitle  := "Administrador do Workflow : NOTIFICAวรO" 
		cBody	:= REPLICATE('*',80) + CHR(10) + CHR(13)
		cBody	+= Dtoc(MSDate()) + " - " + Time() + ' * Ocorreu um ERRO no envio da mensagem :' + CHR(10) + CHR(13)
		cBody	+= "Pedido Numero : " + _cNum + " Filial : " + cFilAnt + " Usuแrio : " + UsrRetName(_cUser) + CHR(10) + CHR(13)
		cBody	+= "Campo EMAIL do cadastro de usuแrio NAO PREENCHIDO" + CHR(10) + CHR(13)
		cBody	+= REPLICATE('*',80) 
		
		_lError := .T.
	Endif
	IF EMPTY(SC9->C9_PEDIDO)
		cTitle  := "Administrador do Workflow : NOTIFICAวรO" 
		cBody	:= REPLICATE('*',80) + CHR(10) + CHR(13)
		cBody	+= Dtoc(MSDate()) + " - " + Time() + ' * Ocorreu um ERRO no envio da mensagem :' + CHR(10) + CHR(13)
		cBody	+= "Pedido Numero : " + _cNum + " Filial : " + _cFilial + " Usuแrio : " + UsrRetName(_cUser) + CHR(10) + CHR(13)
		cBody	+= "REGISTRO NAO ENCONTRADO NO ARQUIVO SC9" + CHR(10) + CHR(13)
		cBody	+= REPLICATE('*',80) 
		_lError := .T.
	ENDIF

	IF _lError	
		T_NotifyAdm(cTitle, cBody)

	//	ConOut("EnviaAC() - " + CHR(10) + CHR(13) + cBody) ->Felipe
		ConOut("EnviaAC() - " + CHR(10) + CHR(13) + cBody)
		
		AADD(_aReturn, "")
		AADD(_aReturn, _aTimeOut[1])
		AADD(_aReturn, _aTimeOut[2])
		
		RETURN _aReturn
	ENDIF

	//------------------------------ MONTA OS TITULOS EM ABERTO E RECEBIDOS
	_aViewTA	:= MontaTitulo(1)
	_aViewTR	:= MontaTitulo(2)
                      
    //Tratamento do Periodo de Inatividade do Cliente
	d_DATAINI	:=	If( Empty(AllTrim(dtos(SA1->A1_ULTCOM))),Val(dtos(MSDATE())), Val(dtos(SA1->A1_ULTCOM)))
	d_DATAFIM	:=	Val(dtos(MSDATE()))
	c_RESULT	   :=	d_DATAFIM - d_DATAINI
	n_PERINAT	:=	Val(GetMV("MV_PERINAT"))
        
	_cBLCRED	:= ""
	If ( SC9->C9_BLCRED == "01" )
		_cBLCRED := OemToAnsi("Crdito")  
		
		If c_RESULT > n_PERINAT .and. SC5->C5_TIPOMV == "000001"
			_cBLCRED := OemToAnsi(" ou Ultima Compra maior que " + TRIM(STR(n_PERINAT)) + " dias")	
		ENDIF
	ElseIf SC9->C9_BLCRED == "04"
		_cBLCRED := OemToAnsi("Limite de Crdito Vencido") 
	ElseIf SC9->C9_BLCRED == "09"
		_cBLCRED := OemToAnsi("Rejeitado")
	ENDIF  
    
	//TRATAMENTO DAS VARIAVEIS DE CREDITO
	nMcusto   	:= Iif(SA1->A1_MOEDALC > 0, SA1->A1_MOEDALC, Val(GetMv("MV_MCUSTO")))         
	aTab1Cred	:= {}
	aTab2Cred	:= {}
	aTab3Cred	:= {}
	aTab4Cred	:= {}

	// PRIMEIRA TABELA
	AADD( aTab1Cred, Transform(xMoeda(SA1->A1_LC, nMcusto, 1,dDataBase),PesqPict("SA1","A1_LC",14,1))) 								// LIMITE DE CREDITO 
	AADD( aTab1Cred, TRansform(SA1->A1_SALDUP,PesqPict("SA1","A1_SALDUP",14,1)))														// SALDO ATUAL
	AADD( aTab1Cred, TRansform(xMoeda(SA1->A1_LCFIN,nMcusto,1,dDatabase,MsDecimais(1)),PesqPict("SA1","A1_LCFIN",14,1)))				// LIMITE CREDITO SEC
	AADD( aTab1Cred, TRansform(SA1->A1_SALFIN,PesqPict("SA1","A1_SALFIN",14,1)))														// SALDO LC CRED
	AADD( aTab1Cred, TRansform(xMoeda(SA1->A1_MCOMPRA, nMcusto ,1, dDataBase,MsDecimais(1) ),PesqPict("SA1","A1_MCOMPRA",14,1)))	// MAIOR COMPRA
	
	// SEGUNDA TABELA		
    AADD( aTab2Cred, DtoC(SA1->A1_VENCLC)) 																						// Vencto Limite Credito
    AADD( aTab2Cred, Transform(SA1->A1_MATR,PesqPict("SA1","A1_MATR",14))) 														// Maior Atraso
    AADD( aTab2Cred, Transform(SA1->A1_METR,PesqPict("SA1","A1_METR",14))) 														// Media Atraso
    AADD( aTab2Cred, TRansform(xMoeda(SA1->A1_MSALDO, nMcusto ,1, dDataBase,MsDecimais(1) ),PesqPict("SA1","A1_MSALDO",14,1))) 	// Maior Saldo
    AADD( aTab2Cred, DtoC(SA1->A1_PRICOM)) // Primeira Compra
    AADD( aTab2Cred, DtoC(SA1->A1_ULTCOM)) // Ultima Compra

	// TERCEIRA TABELA
    AADD( aTab3Cred, Transform(SA1->A1_CHQDEVO,PesqPict("SA1","A1_CHQDEVO",14))) 	// Cheque Devolvido Quantidade
    AADD( aTab3Cred, DtoC(SA1->A1_DTULCHQ))		 								    // Cheque Devolvido Ultimo

	// QUARTA TABELA
    AADD( aTab4Cred, Transform(SA1->A1_TITPROT,PesqPict("SA1","A1_TITPROT",14))) 	// Titulo Protestado Quantidade
    AADD( aTab4Cred, DtoC(SA1->A1_DTULTIT))		 								    // Titulo Protestado Ultimo

	//---------------------
        //OPROCESS  - WORKFLOW
	oProcess          	:= TWFProcess():New( "000001", "Envio Aprovacao de Credito do Pedido :" + _cFilial + "/" +  TRIM(_cNum) )
	oProcess          	:NewTask( "Envio AC : "+_cFilial + _cNum, "\WORKFLOW\ACAPROV.HTM" )
	oProcess:cSubject 	:= "Aprovacao de Credito Pedido :" + _cFilial + "/" +  _cNum
	oProcess:bReturn  	:= "T_W04558AC(2)" 
	oProcess:cTo      	:= _cTo
	oProcess:UserSiga	   := SC5->C5_USER
	oProcess:attachfile(_cAttachFile)
	oProcess:NewVersion(.T.)
                   
   	oHtml     			:= oProcess:oHTML

	// Hidden Fields
	oHtml:ValByName( "CHAVE"	    , _cChave)
	oHtml:ValByName( "CFILANT"	    , cFilAnt)
	oHtml:ValByName( "WFID"			, oProcess:fProcessId)

	//Cabe็alho
	//DADOS DO PEDIDO
	oHtml:ValByName( "C9_FILIAL"	, SC9->C9_FILIAL )
	oHtml:ValByName( "C9_PEDIDO"	, SC9->C9_PEDIDO )
	oHtml:ValByName( "E4_DESCRI"    , SE4->E4_DESCRI)
	oHtml:ValByName( "CR_TOTAL"		, TRANSFORM(_nTotal,'@E 999,999,999.99'))
	oHtml:ValByName( "C5_USER"		, UsrFullName(SC5->C5_USER))
	oHtml:ValByName( "CR_USER"		, UsrFullName(_cUser))
	
	//DADOS DO CLIENTE
	oHtml:ValByName( "A1_NOME"		, SA1->A1_NOME + " " + SA1->A1_COD + "-"+ SA1->A1_LOJA )
	oHtml:ValByName( "A1_CGC"		, SA1->A1_CGC )
	oHtml:ValByName( "A1_TEL"		, SA1->A1_TEL )
	oHtml:ValByName( "A1_RISCO"	, SA1->A1_RISCO )
	
	//MOTIVO DO BLOQUEIO
	oHtml:ValByName( "C9_BLCRED"	, _cBLCRED )
	oHtml:ValByName( "CR_DTLIMIT"	, DTOC(_aTimeOut[1]) + " - " + LEFT(_aTimeOut[2],5))
	
	//ANALISE DE CREDITO
	//TABELA 1
	oHtml:ValByName( "t11"	, aTab1Cred[1] )
	oHtml:ValByName( "t12"	, aTab1Cred[2] )
	oHtml:ValByName( "t13"	, aTab1Cred[3] )
	oHtml:ValByName( "t14"	, aTab1Cred[4] )
	oHtml:ValByName( "t15"	, aTab1Cred[5] )
	
	//TABELA 2
	oHtml:ValByName( "t21"	, aTab2Cred[1] )
	oHtml:ValByName( "t22"	, aTab2Cred[2] )
	oHtml:ValByName( "t23"	, aTab2Cred[3] )
	oHtml:ValByName( "t24"	, aTab2Cred[4] )
	oHtml:ValByName( "t25"	, aTab2Cred[5] )
	oHtml:ValByName( "t26"	, aTab2Cred[6] )
	
	//TABELA 3
	oHtml:ValByName( "t31"	, aTab3Cred[1] )
	oHtml:ValByName( "t32"	, aTab3Cred[2] )

	//TABELA 4
	oHtml:ValByName( "t41"	, aTab4Cred[1] )
	oHtml:ValByName( "t42"	, aTab4Cred[2] )
            
   // TITULOS A RECEBER                  
	If Len(_aViewTA) > 0
		FOR _nLin := 1 TO Len(_aViewTA)
			AAdd( (oHtml:ValByName( "t1.1" )), _aViewTA[_nLin][1])
			AAdd( (oHtml:ValByName( "t1.2" )), _aViewTA[_nLin][2])
			AAdd( (oHtml:ValByName( "t1.3" )), DTOC(_aViewTA[_nLin][3]))
			AAdd( (oHtml:ValByName( "t1.4" )), DTOC(_aViewTA[_nLin][4]))
			AAdd( (oHtml:ValByName( "t1.5" )), Transform(_aViewTA[_nLin][5],PesqPict("SE1","E1_VALOR",14)))
			AAdd( (oHtml:ValByName( "t1.6" )), Transform(_aViewTA[_nLin][6],PesqPict("SE1","E1_SALDO",14)))
			AAdd( (oHtml:ValByName( "t1.7" )), _aViewTA[_nLin][7])
			AAdd( (oHtml:ValByName( "t1.8" )), Transform(_aViewTA[_nLin][8],"@E 999"))
			AAdd( (oHtml:ValByName( "t1.9" )), _aViewTA[_nLin][9])
		NEXT
	ELSE
		AAdd( (oHtml:ValByName( "t1.1" )), " ")
		AAdd( (oHtml:ValByName( "t1.2" )), " ")
		AAdd( (oHtml:ValByName( "t1.3" )), "   /  /  ")
		AAdd( (oHtml:ValByName( "t1.4" )), "   /  /  ")
		AAdd( (oHtml:ValByName( "t1.5" )), " 0,00 ")
		AAdd( (oHtml:ValByName( "t1.6" )), " 0,00 ")
		AAdd( (oHtml:ValByName( "t1.7" )), " ")
		AAdd( (oHtml:ValByName( "t1.8" )), " 0 ")
		AAdd( (oHtml:ValByName( "t1.9" )), " ")
	ENDIF

   // TITULOS RECEBIDOS
	IF Len(_aViewTR) > 0 
		FOR _nLin := 1 TO Len(_aViewTR)
			AAdd( (oHtml:ValByName( "t2.1" )), _aViewTR[_nLin][1])
			AAdd( (oHtml:ValByName( "t2.2" )), _aViewTR[_nLin][2])
			AAdd( (oHtml:ValByName( "t2.3" )), DTOC(_aViewTR[_nLin][3]))
			AAdd( (oHtml:ValByName( "t2.4" )), DTOC(_aViewTR[_nLin][4]))
			AAdd( (oHtml:ValByName( "t2.5" )), Transform(_aViewTR[_nLin][5],PesqPict("SE1","E1_VALOR",14)))
			AAdd( (oHtml:ValByName( "t2.6" )), Transform(_aViewTR[_nLin][6],PesqPict("SE1","E1_SALDO",14)))
			AAdd( (oHtml:ValByName( "t2.7" )), _aViewTR[_nLin][7])
			AAdd( (oHtml:ValByName( "t2.8" )), Transform(_aViewTR[_nLin][8],"@E 999"))
			AAdd( (oHtml:ValByName( "t2.9" )), _aViewTR[_nLin][9])
		NEXT
	ELSE
		AAdd( (oHtml:ValByName( "t2.1" )), " - ")
		AAdd( (oHtml:ValByName( "t2.2" )), " - ")
		AAdd( (oHtml:ValByName( "t2.3" )), "   /  /  ")
		AAdd( (oHtml:ValByName( "t2.4" )), "   /  /  ")
		AAdd( (oHtml:ValByName( "t2.5" )), " 0,00 ")
		AAdd( (oHtml:ValByName( "t2.6" )), " 0,00 ")
		AAdd( (oHtml:ValByName( "t2.7" )), " - ")
		AAdd( (oHtml:ValByName( "t2.8" )), " 0 ")
		AAdd( (oHtml:ValByName( "t2.9" )), " - ")
	ENDIF

	// OBS		
	oHtml:ValByName( "OBS", "" )
	
	// DETALHES DO PEDIDO
//	oHtmlDet := TWFHtml():New("\WORKFLOW\HTML\ACDetPV.htm")  -> Felipe
	oHtmlDet := TWFHtml():New("\workflow\acdetpv.htm")
	ACDetPV(SC9->C9_FILIAL,SC9->C9_PEDIDO, oHtmlDet)        	
	oHtmlDet:savefile(_cAttachFile)

	// ARRAY DE RETORNO
	AADD(_aReturn, oProcess:fProcessId)
	AADD(_aReturn, _aTimeOut[1])
	AADD(_aReturn, _aTimeOut[2])

	oProcess:Start()

	return _aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaTA   บAutor  ณJoao Marcelo        บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
	
Static Function MontaTitulo(nOpc)	// cOpc=1 Titulos em Aberto / 2=Titulos Recebidos
Local cQuery 	:= ""
Local cQry 		:= ""
Local cChave 	:= ""
Local aQuery 	:= {}
Local aStru		:= {}
Local aAlias	:= {}
Local aParam 	:= {}

Pergunte("FIC_WF",.F.)

aadd(aParam,MV_PAR01)
aadd(aParam,MV_PAR02)
aadd(aParam,MV_PAR03)
aadd(aParam,MV_PAR04)
aadd(aParam,MV_PAR05)
aadd(aParam,MV_PAR06)
aadd(aParam,MV_PAR07)

Do Case
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณTitulo em Aberto                                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case ( nOpc == 1 )
		cAlias	:= 'FC010QRY01'

		dbSelectArea("SX3")
		dbSetOrder(2)

		dbSeek("E1_PREFIXO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_NUM")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_PARCELA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_TIPO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_CLIENTE")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_LOJA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_EMISSAO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VENCTO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VENCREA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VLCRUZ")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VALJUR")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		aadd(aStru ,{"E1_ABT","N",14,2})

		dbSeek("E1_SALDO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_PORCJUR")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_HIST")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		aadd(aStru ,{"E1_ATR","N",5,0})
		aadd(aStru ,{"XX_RECNO","N",12,0})

		aadd(aQuery,{"E1_MOEDA","N",02,0})
		
		dbSeek("E1_VALOR")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("X5_DESCRI")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		SX3->(dbSetOrder(1))

		If ( Select(cAlias) ==	0 )
			cArquivo := CriaTrab(,.F.)			
			aadd(aAlias,{ cAlias , cArquivo })
			aadd(aStru,{"FLAG","L",01,0})
			dbCreate(cArquivo,aStru)
			dbUseArea(.T.,,cArquivo,cAlias,.F.,.F.)
			IndRegua(cAlias,cArquivo,"E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO")

			#IFDEF TOP
				If ( TcSrvType()!="AS/400" )
					lQuery := .T.
					cQuery := ""
					aEval(aQuery,{|x| cQuery += ","+AllTrim(x[1])})
					cQuery := "SELECT "+SubStr(cQuery,2)
					cQuery +=         ",SE1.R_E_C_N_O_ SE1RECNO "
					
					cQuery += " FROM "+RetSqlName("SE1")+" SE1,"
					cQuery += "      "+RetSqlName("SX5")+" SX5"
					cQuery += " WHERE SE1.E1_FILIAL='"+xFilial("SE1")+"' AND "
					cQuery +=        "SE1.E1_CLIENTE='"+SA1->A1_COD+"' AND "
					cQuery +=        "SE1.E1_LOJA='"+SA1->A1_LOJA+"' AND "
					cQuery +=        "SE1.E1_EMISSAO>='"+Dtos(aParam[1])+"' AND "
					cQuery +=        "SE1.E1_EMISSAO<='"+Dtos(aParam[2])+"' AND "
					cQuery +=        "SE1.E1_VENCREA>='"+Dtos(aParam[3])+"' AND "
					cQuery +=        "SE1.E1_VENCREA<='"+Dtos(aParam[4])+"' AND "
					If ( aParam[5] == 2 )
						cQuery +=   "SE1.E1_TIPO<>'PR ' AND "
					EndIf					
					cQuery +=      	"SE1.E1_PREFIXO>='"+aParam[6]+"' AND "
					cQuery +=      	"SE1.E1_PREFIXO<='"+aParam[7]+"' AND "
					cQuery += 		"SE1.E1_FATURA IN('"+Space(Len(SE1->E1_FATURA))+"','NOTFAT') AND "
					cQuery +=      	"SE1.E1_SALDO > 0 AND "
					cQuery +=		"SE1.D_E_L_E_T_<>'*' AND "
					cQuery +=      	"SX5.X5_FILIAL='"+xFilial("SX5")+"' AND "
					cQuery +=		"SX5.X5_TABELA='07' AND "
					cQuery +=		"SX5.X5_CHAVE=SE1.E1_SITUACA AND "
					cQuery +=		"SX5.D_E_L_E_T_<>'*' "

					cQuery += " AND SE1.E1_TIPO NOT LIKE '__-' UNION ALL "+cQuery
					cQuery += " AND SE1.E1_TIPO LIKE '__-'"

					cQuery := ChangeQuery(cQuery)
					cQry   := cArquivo+"A"
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.T.)

					aEval(aQuery,{|x| If(x[2]!="C",TcSetField(cQry,x[1],x[2],x[3],x[4]),Nil)})
				Else
			#ENDIF
				cQry := "SE1"
			#IFDEF TOP
				EndIf
			#ENDIF
			dbSelectArea(cQry)
			If ( !lQuery )
				dbSetOrder(2)
				dbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA)

				bWhile := {|| !Eof() .And. xFilial("SE1") == SE1->E1_FILIAL .And.;
											SA1->A1_COD    == SE1->E1_CLIENTE .And.;
											SA1->A1_LOJA   == SE1->E1_LOJA }
				bFiltro:= {|| !(SE1->E1_TIPO $ MVABATIM) .And.;
									SE1->E1_EMISSAO >= aParam[1] .And.;
									SE1->E1_EMISSAO <= aParam[2] .And.;
									SE1->E1_VENCREA >= aParam[3] .And.;
									SE1->E1_VENCREA <= aParam[4] .And.;
									If(aParam[5]==2,SE1->E1_TIPO!="PR ",.T.) .And.;
									SE1->E1_PREFIXO >= aParam[6] .And.;
									SE1->E1_PREFIXO <= aParam[7] .And.;
									SE1->E1_SALDO   > 0 }
			Else
				bWhile := {|| !Eof() }
				bFiltro:= {|| .T. }
			EndIf			                    
			
			While ( Eval(bWhile) )				
				If ( Eval(bFiltro) )
					If ( !lQuery )
						dbSelectArea("SX5")
						dbSetOrder(1)
						MsSeek(xFilial("SX5")+"07"+SE1->E1_SITUACA)
					EndIf
					dbSelectArea(cAlias)
					dbSetOrder(1)
					cChave := (cQry)->(E1_CLIENTE)+(cQry)->(E1_LOJA) +;
								 (cQry)->(E1_PREFIXO)+(cQry)->(E1_NUM)+;
								 (cQry)->(E1_PARCELA)
					cChave += If((cQry)->(E1_TIPO)	$ MVABATIM, "",;
					              (cQry)->(E1_TIPO))
					If ( !dbSeek(cChave) )
						RecLock(cAlias,.T.)						
					Else
						RecLock(cAlias,.F.)
					EndIf
					DbSetOrder(1)
					nTotAbat := 0
					For nCntFor := 1 To Len(aStru)
						Do Case
						
						Case ( AllTrim(aStru[nCntFor][1])=="X5_DESCRI" )
							If ( lQuery )
								(cAlias)->X5_DESCRI := (cQry)->X5_DESCRI
							Else
								(cAlias)->X5_DESCRI := SX5->X5_DESCRI
							EndIf
							
						Case ( AllTrim(aStru[nCntFor][1])=="E1_VALJUR" )

						Case ( AllTrim(aStru[nCntFor][1])=="E1_ABT" )
							nTaxaM:=round((cQry)->E1_VLCRUZ / (cQry)->E1_VALOR,4)  // Pegar a taxa da moeda usada qdo da inclusใo do titulo
							If ( (cQry)->(E1_TIPO)	$ MVABATIM )
								(cAlias)->E1_ABT := (nTotAbat := xMoeda((cQry)->(E1_SALDO),(cQry)->(E1_MOEDA),1,(cQry)->(E1_EMISSAO),,nTaxaM))
							Endif
							If ( !lQuery )
								(cAlias)->E1_ABT := (nTotAbat := SomaAbat(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,"R",1,,SE1->E1_CLIENTE,SE1->E1_LOJA))
							Endif
						
						Case ( AllTrim(aStru[nCntFor][1])=="E1_SALDO" )
							nTaxaM:=round((cQry)->E1_VLCRUZ / (cQry)->E1_VALOR,4)  // Pegar a taxa da moeda usada qdo da inclusใo do titulo
							If ( (cQry)->(E1_TIPO)	$ MVABATIM )
								(cAlias)->E1_SALDO -= nTotAbat
							Else
								(cAlias)->E1_SALDO += xMoeda((cQry)->(E1_SALDO),(cQry)->(E1_MOEDA),1,(cQry)->(E1_EMISSAO),,ntaxaM)
							EndIf
							If ( !lQuery )
								(cAlias)->E1_SALDO -= nTotAbat
							EndIf
							
						Case ( AllTrim(aStru[nCntFor][1])=="XX_RECNO" )
							If !( (cQry)->(E1_TIPO)	$ MVABATIM )
								If ( lQuery )
									(cAlias)->XX_RECNO := (cQry)->SE1RECNO
								Else
									(cAlias)->XX_RECNO := SE1->(RecNo())
								EndIf
							Endif

						Case ( AllTrim(aStru[nCntFor][1])=="E1_TIPO" )
							If ( Empty((cAlias)->E1_TIPO) )
								(cAlias)->E1_TIPO := (cQry)->E1_TIPO
							EndIf
						Case ( AllTrim(aStru[nCntFor][1])=="E1_ATR" )
							If dDataBase > DataValida((cQry)->E1_VENCTO)
								(cAlias)->E1_ATR := dDataBase - (cQry)->E1_VENCTO
							Else
								(cAlias)->E1_ATR := dDataBase - DataValida((cQry)->E1_VENCTO,.T.)
							Endif
						Case ( AllTrim(aStru[nCntFor][1])=="FLAG" )

						OtherWise							
							If ( lQuery )
								If !( (cQry)->(E1_TIPO)	$ MVABATIM )
									(cAlias)->(FieldPut(nCntFor,(cQry)->(FieldGet(FieldPos(aStru[nCntFor][1])))))
								Endif
							Else		
								(cAlias)->(FieldPut(nCntFor,(cQry)->(FieldGet(FieldPos(aStru[nCntFor][1])))))
							Endif	
						EndCase
					Next nCntFor
					dbSelectArea(cAlias)
					If nTotAbat = 0
						If ( (cAlias)->E1_SALDO <= 0 )
							dbDelete()
						EndIf
					Endif						
					(cAlias)->E1_VALJUR := xMoeda(FaJuros((cQry)->E1_VALOR,(cAlias)->E1_SALDO,(cAlias)->E1_VENCTO,(cQry)->E1_VALJUR,(cQry)->E1_PORCJUR,(cQry)->E1_MOEDA,(cQry)->E1_EMISSAO),(cQry)->E1_MOEDA,1)
					MsUnLock()
				EndIf
				dbSelectArea(cQry)
				dbSkip()				
			EndDo
			If ( lQuery )
				dbSelectArea(cQry)
				dbCloseArea()
			EndIf
			dbSelectArea(cAlias)
			IndRegua(cAlias,cArquivo,"DTOS(E1_VENCREA)")
		EndIf
                
		aView := {}
		dbSelectArea(cAlias)
		dbGotop()
		While !EOF()
			AADD( aView, {E1_PREFIXO + '-' + E1_NUM + '/' + E1_PARCELA, E1_TIPO, E1_EMISSAO, E1_VENCREA, E1_VALOR, E1_SALDO, X5_DESCRI, E1_ATR, E1_HIST})
			dbSkip()
		Enddo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTitulos Recebidos                                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Case ( nOpc == 2 )
		cAlias	:= 'FC010QRY02'

		dbSelectArea("SX3")
		dbSetOrder(2)

		dbSeek("E1_PREFIXO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_NUM")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_PARCELA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_TIPO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VLCRUZ")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VALOR")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_VALOR")
		aadd(aStru ,{"E1_PAGO",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_EMISSAO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E1_VENCTO")
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})		

		dbSeek("E1_VENCREA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_DATA")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_DTDISPO")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_HISTOR")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_MOTBX")
		aadd(aStru ,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})

		dbSeek("E5_TIPODOC")
		aadd(aQuery,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})		

		aadd(aStru ,{"E1_ATR","N",5,0})

		aadd(aStru,{"XX_RECNO","N",12,0})

		SX3->(DbSetOrder(1))

		If ( Select(cAlias) ==	0 )
			cArquivo := CriaTrab(,.F.)			
			aadd(aAlias,{ cAlias , cArquivo })
			aadd(aStru,{"FLAG","L",01,0})
			dbCreate(cArquivo,aStru)
			dbUseArea(.T.,,cArquivo,cAlias,.F.,.F.)
			IndRegua(cAlias,cArquivo,"E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO")

			#IFDEF TOP
				If ( TcSrvType()!="AS/400" )
					cQuery := ""
					aEval(aQuery,{|x| cQuery += ","+AllTrim(x[1])})
					cQuery := "SELECT "+SubStr(cQuery,2)+",SE5.R_E_C_N_O_ SE5RECNO "
					cQuery += " FROM "+RetSqlName("SE1")+" SE1,"
					cQuery +=         RetSqlName("SE5")+" SE5 "
					cQuery += " WHERE SE1.E1_FILIAL='"+xFilial("SE1")+"' AND "
					cQuery +=       "SE1.E1_CLIENTE='"+SA1->A1_COD+"' AND "
					cQuery +=       "SE1.E1_LOJA='"+SA1->A1_LOJA+"' AND "
					cQuery +=       "SE1.E1_EMISSAO>='"+Dtos(aParam[1])+"' AND "
					cQuery +=       "SE1.E1_EMISSAO<='"+Dtos(aParam[2])+"' AND "
					cQuery +=       "SE1.E1_VENCREA>='"+Dtos(aParam[3])+"' AND "
					cQuery +=       "SE1.E1_VENCREA<='"+Dtos(aParam[4])+"' AND "
					If ( aParam[5] == 2 )
						cQuery +=   "SE1.E1_TIPO<>'PR ' AND "
					EndIf					
					cQuery +=       "SE1.E1_PREFIXO>='"+aParam[6]+"' AND "
					cQuery +=       "SE1.E1_PREFIXO<='"+aParam[7]+"' AND "
					cQuery +=		"SE1.E1_TIPO NOT LIKE '__-' AND "
					cQuery +=		"SE1.E1_TIPO NOT IN ('RA ','PA ','"+MV_CRNEG+"','"+MV_CPNEG+"') AND "
					cQuery +=		"SE1.D_E_L_E_T_<>'*' AND "
					cQuery +=       "SE5.E5_FILIAL='"+xFilial("SE5")+"' AND "
					cQuery +=		"SE5.E5_NATUREZ=SE1.E1_NATUREZ AND "
					cQuery +=		"SE5.E5_PREFIXO=SE1.E1_PREFIXO AND "
					cQuery +=		"SE5.E5_NUMERO=SE1.E1_NUM AND "
					cQuery +=		"SE5.E5_PARCELA=SE1.E1_PARCELA AND "
					cQuery +=		"SE5.E5_TIPO=SE1.E1_TIPO AND "
					cQuery +=		"SE5.E5_CLIFOR=SE1.E1_CLIENTE AND "
					cQuery +=		"SE5.E5_LOJA=SE1.E1_LOJA AND "
					cQuery +=		"SE5.E5_RECPAG='R' AND "
					cQuery +=		"SE5.E5_SITUACA<>'C' AND "
					cQuery +=		"SE5.D_E_L_E_T_<>'*' AND NOT EXISTS ("
					cQuery += " SELECT A.E5_NUMERO "
					cQuery += " FROM "+RetSqlName("SE5")+" A "
					cQuery += " WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
					cQuery +=		"A.E5_NATUREZ=SE5.E5_NATUREZ AND "
					cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
					cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
					cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
					cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
					cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
					cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
					cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
					cQuery +=		"A.E5_TIPODOC='ES' AND "
					cQuery +=		"A.E5_RECPAG<>'R' AND "
					cQuery +=		"A.D_E_L_E_T_<>'*')"

					cQuery := ChangeQuery(cQuery)
					cQry   := cArquivo+"A"

					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQry,.T.,.T.)

					aEval(aQuery,{|x| If(x[2]!="C",TcSetField(cQry,x[1],x[2],x[3],x[4]),Nil)})

					dbSelectArea(cQry)
					bWhile := {|| !Eof() }
					bFiltro:= {|| (cQry)->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$" }
					cAnterior := ""
					While ( Eval(bWhile) )				
						If ( Eval(bFiltro) )
							dbSelectArea(cAlias)
							dbSetOrder(1)
							RecLock(cAlias,.T.)
							For nCntFor := 1 To Len(aStru)
								Do Case
									Case ( AllTrim(aStru[nCntFor][1])=="E1_PAGO" )
										If ( (cQry)->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$" )
											(cAlias)->E1_PAGO += (cQry)->E5_VALOR
										EndIf
									Case ( AllTrim(aStru[nCntFor][1])=="E1_VLCRUZ" )
										If ( (cQry)->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$" )
											If cAnterior != (cQry)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
												(cAlias)->E1_VLCRUZ := (cQry)->E1_VLCRUZ
												cAnterior := (cQry)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
											Endif
										EndIf										
									Case ( AllTrim(aStru[nCntFor][1])=="E1_ATR" )
										If (cQry)->E5_DATA > DataValida((cQry)->E1_VENCTO,.T.)
											(cAlias)->E1_ATR := (cQry)->E5_DATA - (cQry)->E1_VENCTO
										Else
											(cAlias)->E1_ATR := (cQry)->E5_DATA - DataValida((cQry)->E1_VENCTO,.T.)
										Endif
									Case ( AllTrim(aStru[nCntFor][1])=="XX_RECNO" )
										(cAlias)->XX_RECNO := (cQry)->SE5RECNO
									Case ( AllTrim(aStru[nCntFor][1])=="FLAG" )
			
									OtherWise
										(cAlias)->(FieldPut(nCntFor,(cQry)->(FieldGet(FieldPos(aStru[nCntFor][1])))))
								EndCase
							Next nCntFor
							(cAlias)->(MsUnLock())
						EndIf
						dbSelectArea(cQry)
						dbSkip()				
					EndDo
					dbSelectArea(cQry)
					dbCloseArea()
				Else
			#ENDIF
				dbSelectArea("SE1")
				dbSetOrder(2)
				dbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA)
				bWhile := {|| !Eof() .And. xFilial("SE1") == SE1->E1_FILIAL .And.;
					SA1->A1_COD    == SE1->E1_CLIENTE .And.;
					SA1->A1_LOJA   == SE1->E1_LOJA }
				bFiltro:= {|| 	SubStr(SE1->E1_TIPO,3,1)!="-" .And.;
					SE1->E1_EMISSAO >= aParam[1] .And.;
					SE1->E1_EMISSAO <= aParam[2] .And.;
					SE1->E1_VENCREA >= aParam[3] .And.;
					SE1->E1_VENCREA <= aParam[4] .And.;
					If(aParam[5]==2,SE1->E1_TIPO!="PR ",.T.) .And.;
					SE1->E1_PREFIXO >= aParam[6] .And.;
									SE1->E1_PREFIXO <= aParam[7]}
				While ( Eval(bWhile) )
					If ( Eval(bFiltro) )
						dbSelectArea("SE5")
						dbSetOrder(4)
						dbSeek(xFilial("SE5")+SE1->E1_NATUREZ+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)

						While ( !Eof() .And. xFilial("SE5") == SE5->E5_FILIAL .And.;
								SE1->E1_NATUREZ == SE5->E5_NATUREZ .And.;
								SE1->E1_PREFIXO == SE5->E5_PREFIXO .And.;
								SE1->E1_NUM == SE5->E5_NUMERO      .And.;
								SE1->E1_PARCELA == SE5->E5_PARCELA .And.;
								SE1->E1_TIPO == SE5->E5_TIPO )

							If ((!SE5->E5_TIPO $ "RA /PA /"+MV_CRNEG+"/"+MV_CPNEG) .And. !TemBxCanc() .and. ;
										SE5->E5_SITUACA <> "C" .And. SE5->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$")
								RecLock(cAlias,.T.)
								For nCntFor := 1 To Len(aStru)
									Do Case
									Case ( AllTrim(aStru[nCntFor][1])=="E1_PAGO" )
										If ( SE5->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$" )
											(cAlias)->E1_PAGO += SE5->E5_VALOR
										EndIf
									Case ( AllTrim(aStru[nCntFor][1])=="E1_VLCRUZ" )
										If ( SE5->E5_TIPODOC $ "VL/BA/V2/CP/LJ/R$" )
											(cAlias)->E1_VLCRUZ := SE1->E1_VLCRUZ
										EndIf												
									Case ( AllTrim(aStru[nCntFor][1])=="E1_ATR" )
										If SE5->E5_DATA > DataValida(SE1->E1_VENCTO,.T.)
											(cAlias)->E1_ATR := SE5->E5_DATA - SE1->E1_VENCTO
										Else
											(cAlias)->E1_ATR := SE5->E5_DATA - DataValida(SE1->E1_VENCTO,.T.)
										Endif
									Case ( AllTrim(aStru[nCntFor][1])=="XX_RECNO" )
										(cAlias)->XX_RECNO := SE5->(RecNo())
									Case ( "E5_"$AllTrim(aStru[nCntFor][1]) )
										(cAlias)->(FieldPut(nCntFor,SE5->(FieldGet(FieldPos(aStru[nCntFor][1])))))
									Case ( AllTrim(aStru[nCntFor][1])=="FLAG" )
									OtherWise
										(cAlias)->(FieldPut(nCntFor,SE1->(FieldGet(FieldPos(aStru[nCntFor][1])))))
									EndCase
								Next nCntFor
								(cAlias)->(MsUnLock())
							EndIf
							dbSelectArea("SE5")
							dbSkip()
						EndDo										
					EndIf
					dbSelectArea("SE1")
					dbSkip()					
				EndDo
				#IFDEF TOP
				EndIf					
				#ENDIF
			dbSelectArea(cAlias)
			IndRegua(cAlias,cArquivo,"DTOS(E1_VENCREA)")
		EndIf
		
		aView := {}
		dbSelectArea(cAlias)
		dbGotop()
		While !EOF()
			AADD( aView, {E1_PREFIXO + '-' + E1_NUM + '/' + E1_PARCELA, E1_TIPO, E1_EMISSAO, E1_VENCREA, E1_VALOR, E1_PAGO, E5_MOTBX, E1_ATR, E5_HISTOR})
			dbSkip()
		Enddo
		
EndCase

(cAlias)->(dbCloseArea()) 
Ferase(cArquivo+GetDBExtension())
Ferase(cArquivo+OrdBagExt())

return aView


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnviaPV   บAutor  ณJoao Marcelo        บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ          ณ _nWF '3' - Envia PV Reprovado                              บฑฑ
ฑฑบ          ณ _nWF '4' - Envia PV Aprovado                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EnviaPV(_cFilial,_cNum, _cUser, _cAprov, _nTotal, _cObs, _dDTLimit, _cHRLimit,_nWF)
Local _aReturn := {}, _aTimeOut:= {}

	_cNum 	:= TRIM(_cNum)           

	IF _dDTLimit == Nil 
		_dDTLimit := MSDATE()
	ENDIF
	IF _cHrLimit == Nil       
		_cHRLimit := Time()
	ENDIF
	
	ChkFile("SE4")
	ChkFile("SC9")
	ChkFile("SC5")
	ChkFile("SC6")
	ChkFile("SA1")
	ChkFile("SB1")
	ChkFile("SY1")
	
	DBSelectArea("SC5")
	DBSetOrder(1)
	DBSeek(_cFilial+_cNum)

	DBSelectArea("SA1")
	DBSetOrder(1)
	DBSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)

	DBSelectArea("SE4")
	DBSetOrder(1)
	DBSeek(xFilial("SE4")+SC5->C5_CONDPAG)

	DBSelectArea("SC9")
	DBSetOrder(1)
	DBSeek(xFilial("SC9")+_cNum)

	DBSelectArea("SY1")
	DBSetOrder(3)
	DBSeek(xFilial("SY1")+SC5->C5_USER)

	//------------------- VALIDA CAMPO CTO
	_cTo	:= UsrRetMail(SC5->C5_USER)
	if Empty(_cTo)
		ConOut("EnviaAC() - User :" + _cUser + " Chave :" + _cChave)
		ConOut("EnviaAC() - Usuario sem email ")
		
		cTitle  := "Administrador do Workflow : NOTIFICAวรO" 
		cBody	:= REPLICATE('*',80) + CHR(10) + CHR(13)
		cBody	+= Dtoc(MSDate()) + " - " + Time() + ' * Ocorreu um ERRO no envio da mensagem :' + CHR(10) + CHR(13)
		cBody	+= "Pedido Numero : " + _cNum + " Filial : " + cFilAnt + " Usuแrio : " + UsrRetName(SC5->C5_USER) + CHR(10) + CHR(13)
		cBody	+= "Campo EMAIL do cadastro de usuแrio NAO PREENCHIDO" + CHR(10) + CHR(13)
		cBody	+= REPLICATE('*',80) 

		T_NotifyAdm(cTitle, cBody)
		
		RETURN {}
	endif

	//------------------- COPIA PARA
	_cCC	:= RTRIM(UsrRetMail(_cUser)) + ";" + RTRIM(UsrRetMail(SY1->Y1_SUPERV))
	
	//--------------------------- 1 ENVIO DE EMAIL PARA USUARIO - INFORMANDO SOBRE O CREDITO REPROVADO DO PEDIDO DE VENDA
	_cResposta	:= ""
	
	IF _nWF == 3
		oProcess          	:= TWFProcess():New( "000002", "Envio p/usuario Analise Credito reprovado : " + _cFilial + "/" +  TRIM(_cNum) )
		oProcess          	:NewTask( "Envio AC reprovado : "+_cFilial + _cNum, "\WORKFLOW\ACRESP.HTM" )
		oProcess:cSubject 	:= "Resposta Analise de Credito PV " + _cFilial + "/" +  _cNum
		_cResposta			:= "R E P R O V A D O"
	ENDIF
	//--------------------------- 2 ENVIO DE EMAIL PARA USUARIO - INFORMANDO SOBRE O CREDITO APROVADO DO PEDIDO DE VENDA
	IF _nWF == 4
		oProcess          	:= TWFProcess():New( "000003", "Envio p/usuario Analise Credito aprovado : " + _cFilial + "/" +  TRIM(_cNum) )
		oProcess          	:NewTask( "Envio AC aprovado : "+_cFilial + _cNum, "\WORKFLOW\ACRESP.HTM" )
		oProcess:cSubject 	:= "Resposta Analise de Credito PV :" + _cFilial + "/" +  _cNum
		_cResposta			:= "A P R O V A D O"
	ENDIF

	//--------------------------- ENVIO DE EMAIL PARA APROVADOR INFORMANDO SOBRE TEMPO DE LIMITE ESGOTADO
	IF _nWF == 5
		oProcess          	:= TWFProcess():New( "000004", "Envio p/aprovador AC tempo limite esgotado : " + _cFilial + "/" +  TRIM(_cNum) )
		oProcess          	:NewTask( "Envio AC tempo esgotado : "+_cFilial + _cNum, "\WORKFLOW\ACRESP.HTM" )
		oProcess:cSubject 	:= "Tempo esgotado Analise Credito PV " + _cFilial + "/" +  _cNum
		_cResposta			:= "TEMPO DE APROVACAO ESGOTADO"
		_cObs				:= "O Prazo limite para aprovacao encerrou-se em " + DTOC(_dDTLimit) + " as " + _cHRLimit + "."
	ENDIF
			
	oProcess:cTo      	:= _cTo
	oProcess:cCC      	:= _cCC
	oProcess:UserSiga	:= SC5->C5_USER
	oProcess:NewVersion(.T.)

   	oHtml     			:= oProcess:oHTML
	
	//Cabe็alho
	//RESPOSTA
	oHtml:ValByName( "RESPOSTA"	, _cResposta )
	
	//DADOS DO PEDIDO
	oHtml:ValByName( "C9_FILIAL"	, SC9->C9_FILIAL )
	oHtml:ValByName( "C9_PEDIDO"	, SC9->C9_PEDIDO )
	oHtml:ValByName( "E4_DESCRI"    , SE4->E4_DESCRI)
	oHtml:ValByName( "CR_TOTAL"		, TRANSFORM(_nTotal,'@E 999,999,999.99'))
	oHtml:ValByName( "C5_USER"		, UsrFullName(SC5->C5_USER))
	oHtml:ValByName( "CR_USER"		, UsrFullName(_cUser))
	oHtml:ValByName( "A1_NOME"		, SA1->A1_NOME + " " + SA1->A1_COD + "-"+ SA1->A1_LOJA )

	//OBSERVAวรO
	oHtml:ValByName( "CR_OBS"		, _cObs)
	
	//-------------------------------------------------------------
	// ALIMENTA A TELA DE ITENS DO PEDIDO DE VENDA
	//-------------------------------------------------------------
	While !SC9->(EOF()) .AND. SC9->C9_FILIAL == _cFilial .AND. SC9->C9_PEDIDO == _cNum
                                              
		DBSELECTAREA("SB1")
		DBSetOrder(1)
		DBSeek(xFilial()+SC9->C9_PRODUTO)

		_nC9_TOTAL	:= SC9->C9_QTDLIB * SC9->C9_PRCVEN

		AAdd( (oHtml:ValByName( "t1.1"    )), SC9->C9_ITEM)
		AAdd( (oHtml:ValByName( "t1.2"    )), SC9->C9_PRODUTO)
		AAdd( (oHtml:ValByName( "t1.3"    )), SB1->B1_DESC)
		AAdd( (oHtml:ValByName( "t1.4"    )), SB1->B1_UM)
		AAdd( (oHtml:ValByName( "t1.5"    )), TRANSFORM(SC9->C9_QTDLIB,'@E 999,999.999'))
		AAdd( (oHtml:ValByName( "t1.6"    )), TRANSFORM(SC9->C9_PRCVEN,'@E 999,999.99'))
		AAdd( (oHtml:ValByName( "t1.7"    )), TRANSFORM(_nC9_TOTAL,'@E 99,999,999.99'))

		SC9->(dbSkip())
	Enddo
	
	_cTimeOut	:= GetNewPar("MV_WFTOAC","24:00")		// WF-Workflow TO-TimeOut AC-Aprov Credito
	_aTimeOut	:= T_GetTimeOut(_dDtLimit,_cHRLimit, _cTimeOut)
	
	AADD(_aReturn, oProcess:fProcessId)
	AADD(_aReturn, _aTimeOut[1])
	AADD(_aReturn, _aTimeOut[2])

	oProcess:Start()

	return _aReturn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDetPV   บAutor  ณJoao Marcelo        บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ACDetPV(_cFilial, _cPedido, oHtmlDet)
Local cHtml

	//DADOS DO PEDIDO
	oHtmlDet:ValByName( "C9_FILIAL"		, _cFilial )
	oHtmlDet:ValByName( "C9_PEDIDO"		, _cPedido )

	cHtml := ''	
	cHtml += '<tr>'
	cHtml += '  <td width="5%"  class="TableRowSalmonFormMini" align="center" >Item</td>'
	cHtml += '  <td width="11%" class="TableRowSalmonFormMini" align="center" >C๓digo</td>'
	cHtml += '  <td width="30%" class="TableRowSalmonFormMini" align="center" >Descri็ใo</td>'
	cHtml += '  <td width="5%"  class="TableRowSalmonFormMini" align="center" >Um</td>'
	cHtml += '  <td width="8%"  class="TableRowSalmonFormMini" align="center" >Quant</td>'
	cHtml += '  <td width="10%" class="TableRowSalmonFormMini" align="center" >Vl.Unitแrio</td>'
	cHtml += '  <td width="13%" class="TableRowSalmonFormMini" align="center" >Vl.Total</td>'
	cHtml += '</tr>'
  	cHtml += '<tbody>'	

  	DBSelectArea("SC9")
  	DBSetOrder(1)
  	DBSeek(_cFilial+_cPedido)
  	
  	While ! SC9->(EOF()) .AND. SC9->C9_FILIAL == _cFilial .AND. SC9->C9_PEDIDO == _cPedido

		DBSELECTAREA("SB1")
		DBSetOrder(1)
		DBSeek(xFilial()+SC9->C9_PRODUTO)

		_nC9_TOTAL	:= SC9->C9_QTDLIB * SC9->C9_PRCVEN
		
		cHtml += '<tr>'
		cHtml += ' <td width="5%"  class="TableRowWhiteMini2" align="center">' + SC9->C9_ITEM +'</td>'
		cHtml += ' <td width="11%" class="TableRowWhiteMini2" align="center">' + SC9->C9_PRODUTO +'</td>'
		cHtml += ' <td width="30%" class="TableRowWhiteMini2" align="left">'   + SB1->B1_DESC +'</td>'
		cHtml += ' <td width="5%"  class="TableRowWhiteMini2" align="center">' + SB1->B1_UM +'</td>'
		cHtml += ' <td width="8%"  class="TableRowWhiteMini2" align="center">' + TRANSFORM(SC9->C9_QTDLIB,'@E 999,999.999') +'</td>'
		cHtml += ' <td width="10%" class="TableRowWhiteMini2" align="center">' + TRANSFORM(SC9->C9_PRCVEN,'@E 999,999.99') +'</td>'
		cHtml += ' <td width="13%" class="TableRowWhiteMini2" align="center">' + TRANSFORM(_nC9_TOTAL,'@E 99,999,999.99') +'</td>'
		cHtml += '</tr>'
		  
		SC9->(DBskip())
	EndDo
  
  	cHtml += '</tbody>'

	oHtmlDet:ValByName("detalhe", cHtml)
	return            