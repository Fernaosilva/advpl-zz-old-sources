#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE RDDSPED "TOPCONN"

Static __nConecta
Static lInitSped := .F.

/*


--*/

User Function PPBFL11()

Local nRet
Local aArea									:= GetArea()
Local aSaveLines  		:= FWSaveRows()
Local aPerg									:= {}
Local aRet 									:= {}
Local aParam   					:= {}

Private aMod7Tab									:= {}
Private aCols																			:= {}
Private Arqtemp01															:= ""	
Private cResul05FIO01TEMPLATE			:= .F.						// Caso o campo seja do tipo CABEÇARIO APENAS GRAVA SEU NOME NA TABELA = .T.        NÃO GRAVAR = .F.
Private cResul06REGRAS										:= {}							// Array com regras.1Elemento = Codigo da Regra. 2.Elemento = rotulo ou label da regra a ser apresentado no cabeçario
Private cResul01Processa 							:= "1"						// Informa qual processamento sera tratado
Private cResul02FilialProcessa 	:= "00"					// Informa qual FILIAL sera tratada
Private aResul02FilialProcessa		:=  {"1-SA2-MODELO4_001"}
Private cResul03TipoProcessa 			:= Space(02)					// Informa qual TIPO 	DE MATERIAL sera tratada. Sem conteudo indica todos os tipos de materiais
Private cResul04GrupoProcessa 		:= Space(04)								// Informa qual GRUPO DE MATERIAL sera tratada. Sem conteudo indica todos os GRUPOS de materiais
Private lResul05GrupoMTR					 		:= .F.													// Informa / sinaliza se esta proecssando ORGANIZATION_CODE
Private	cSA2NomeArq
Private	cSA2MTRNomeArq
Private Arqtemp01																									:= ""	// Ira tratar o registros de materiais da filial 00-Santa Rita para compor registro MTR-MESTRE

Public cCodProduto 													:=""
Public nPaiQtd																		:= 1
Public aIXB15_COD_MATERIAIS					:= {}			// Materiais
Public aIXB16_CamposTratados				:= {}			// Campos
Public aIXB17LPP_Lista										:= {}			// LPP materiais
Public lLPPparticipa												:= .F.
Public cOFFLIST																	:= ""
Public cCODMATPART														:= ""	


MsgBox("20170322.PPBFL11. FORNECEDOR.Processo de importação sera iniciado")

Gera120FileTemporarios()


/////////////// CARREGA ARQUIVO TXT COM TEMPLATE   ///////////////////////////////////////
FwMsgRun( ,{|| TXT01Importar("F:\tmp\MOD72017.TXT") }, ,"Leitura Arquivo template Ano 2017 " + substr(cUsuario,7,15) )	
FwMsgRun( ,{|| TXT01Importar("F:\tmp\MOD72018.TXT") }, ,"Leitura Arquivo template Ano 2018 " + substr(cUsuario,7,15) )	

DBSelectArea("Mod7Tab")
dbGotop()
Mod7Tab->(dbCloseArea())
Return()






Static Function TXT01Importar(cPar01AnoMod7)
Local cLinha := ""  
Local nLinha := 0
Local aDados := {}
Local aDados2 := {}
Local nTamLinha := 0
Local nTamArq:= 0
Local cArqImpor	:= cPar01AnoMod7     // "F:\tmp\MOD72018.TXT"
Local	nCont := 0
Local lExcluirReg		:= .F.
Local cFOLHA							:= ""

aIXB16_CamposTratados	:= {}


//Valida arquivo
If !file(cArqImpor)
    Aviso("Arquivo", cArqImpor +   "Arquivo não selecionado ou invalido.",{"Sair"},1)
    Return
Else     
    //+---------------------------------------------------------------------+
    //| Abertura do arquivo texto                                           |
    //+---------------------------------------------------------------------+
    nHdl := fOpen(cArqImpor)

    If nHdl == -1 
        IF FERROR()== 516 
            ALERT("Feche a planilha que gerou o arquivo.")
        EndIF
    EndIf
    
    //+---------------------------------------------------------------------+
    //| Verifica se foi possível abrir o arquivo                            |
    //+---------------------------------------------------------------------+
    If nHdl == -1
        cMsg := "O arquivo de nome "+cArqImpor+" nao pode ser aberto! Verifique os parametros."
        MsgAlert(cMsg,"Atencao!")
        Return
    Endif
    
    //+---------------------------------------------------------------------+
    //| Posiciona no Inicio do Arquivo                                      |
    //+---------------------------------------------------------------------+
    FSEEK(nHdl,0,0)
    
    //+---------------------------------------------------------------------+
    //| Traz o Tamanho do Arquivo TXT                                       |
    //+---------------------------------------------------------------------+
    nTamArq:=FSEEK(nHdl,0,2)
    
    //+---------------------------------------------------------------------+
    //| Posicona novamemte no Inicio                                        |
    //+---------------------------------------------------------------------+
    FSEEK(nHdl,0,0)
    
    //+---------------------------------------------------------------------+
    //| Fecha o Arquivo                                                     |
    //+---------------------------------------------------------------------+
    fClose(nHdl)
    FT_FUse(cArqImpor)  //abre o arquivo 
    FT_FGOTOP()         //posiciona na primeira linha do arquivo      
    nTamLinha := Len(FT_FREADLN()) //Ve o tamanho da linha
    FT_FGOTOP()
    
    //+---------------------------------------------------------------------+
    //| Verifica quantas linhas tem o arquivo                               |
    //+---------------------------------------------------------------------+
    nLinhas := nTamArq/nTamLinha
    
    ProcRegua(nLinhas)

    aDados:={}  
    nCont := 0
    While !FT_FEOF() //Ler todo o arquivo enquanto não for o final dele
       
        IncProc('Importando Linha: ' + Alltrim(Str(nCont)) )
      
        clinha := FT_FREADLN() 
								

								// Grava registro
								Do Case
								Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													DBSelectArea("Mod7Tab")
													Reclock("Mod7Tab",.T.)
													Mod7Tab->LINHA2017			:= clinha    // B1_PPB13 PARA ANO DE 2017
													MsUnlock()
								Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													DBSelectArea("Mod7Tab")
													Reclock("Mod7Tab",.T.)
													Mod7Tab->LINHA2018			:= clinha    // B1_PPB13 PARA ANO DE 2018
													MsUnlock()
								EndCase

								nCont := nCont + 1
        FT_FSKIP()
    EndDo

    FT_FUse()
    fClose(nHdl)
EndIf

// Inicia processo de limpesa de CAMPOS
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
								lExcluirReg		:= .F.
								Do Case
								Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													If "REGISTRO DE INVENT"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "| FIRMA:"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "INSC.EST."	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|CLASSIFICA"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "FISCAL"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "EM ESTOQUE"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "ATIVO IMOBILIZADO"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "VALORES"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "+----------------"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|             |"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If Empty(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			
													If "|                                                                                                                                  |"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf																	
													If "|----------------------------------------------------------------------------------------------------------------------------------|"	$ AllTrim(Mod7Tab->LINHA2017)
																lExcluirReg		:= .T.																
													EndIf			




								Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
													If "REGISTRO DE INVENT"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "| FIRMA:"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "INSC.EST."	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|CLASSIFICA"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "FISCAL"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "EM ESTOQUE"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "ATIVO IMOBILIZADO"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "VALORES"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "+----------------"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|             |"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If Empty(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			
													If "|                                                                                                                                  |"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf																	
													If "|----------------------------------------------------------------------------------------------------------------------------------|"	$ AllTrim(Mod7Tab->LINHA2018)
																lExcluirReg		:= .T.																
													EndIf			




								EndCase
	
								If lExcluirReg		= .T.
											Reclock("Mod7Tab",.F.)
											dbDelete()
											MsUnlock()
								Endif			
								
								dbSkip()
EndDo

// Inicia processo de gravar CAMPOS

/*
| FOLHA: 000.000                ESTOQUES EXISTENTES EM: 31/12/2018                                                                 |                                                                    
1234567890
         1234567
|73269090     | IMPDXXI82064X1 - TRAVA METALICA PAR  | PC |         0,000|           0,00000|              0,00|                   |
									1				5    2 		
1234567890123456789012345678901234567890


*/

DBSelectArea("Mod7Tab")
dbGotop()
cFOLHA							:= ""
While !eof()
						Do Case
						Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2017
														cFOLHA							:= SUBSTR(Mod7Tab->LINHA2017,10,7)
														dbSkip()
														Loop
											Endif
											
											Reclock("Mod7Tab",.F.)
											Mod7Tab->B1_PPB13	:= cFOLHA
											Mod7Tab->B1_COD	:= AllTrim(SUBSTR(Mod7Tab->LINHA2017,16,16))
											MsUnlock()

						Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2018
														cFOLHA							:= SUBSTR(Mod7Tab->LINHA2018,10,7)
														dbSkip()
														Loop
											Endif
											
											Reclock("Mod7Tab",.F.)
											Mod7Tab->B1_PPB14	:= cFOLHA
											Mod7Tab->B1_COD	:= AllTrim(SUBSTR(Mod7Tab->LINHA2018,16,16))
											MsUnlock()
														
						EndCase
						dbSkip()
EndDo
						

// Atualiza cadastro do MATERIAL campos Folha modelo 7 do componente
// Primeira etapa.
// Exclui registro FOLHA
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
						Do Case
						Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2017
															Reclock("Mod7Tab",.F.)
															dbDelete()
															MsUnlock()
											Endif				

						Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
											If "FOLHA:"  $ Mod7Tab->LINHA2018
															Reclock("Mod7Tab",.F.)
															dbDelete()
															MsUnlock()
											Endif																		
						EndCase
						dbSkip()
EndDo

// Primeira etapa.
// Atualiza Cadastro do material
DBSelectArea("Mod7Tab")
dbGotop()
While !eof()
						dbSelectArea("SB1")
						dbSetOrder(1)
						dbGotop()
						If dbSeek(xFilial("SB1") + Mod7Tab->B1_COD )
									Reclock("SB1",.F.)
									Do Case
									Case "MOD72017"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
														SB1->B1_PPB13	:= AllTrim(SB1->B1_PPB13) + " " + Mod7Tab->B1_PPB13
									Case "MOD72018"  $ cPar01AnoMod7					// "F:\tmp\MOD72017.TXT"
														SB1->B1_PPB14	:= AllTrim(SB1->B1_PPB14) + " " + Mod7Tab->B1_PPB14
									EndCase					
									MsUnlock()
						Endif
															
						DBSelectArea("Mod7Tab")
						dbSkip()
EndDo


Return()












//-------------------------------------------------------------------
/*/{Protheus.doc} 
CUSTOM 
PPB - Processo ProdutiVO Basico 

Gera tabela temporaria com todos os produtos PAI contidos na tabela SZ9
Gera Estrutura de Materiais do PAI

          
@param: Nil
@author    Paulo Melo - Prima Soluções Precisas em Gestão Empresarial
@version   1.1
@since     13/03/2019
@Uso: 
/*/
//-------------------------------------------------------------------

Static Function Gera120FileTemporarios()

Local aCampos 										:= {}
Local aMod7Tab 		:= {}
Local cAlias  										:= ""
Local cAliasArq 								:= GetNextAlias()	    // Gera alias para a tabela temporÃ¡ria
Local aRetorno										:= {}

////////////////////////////////////////////////////////////
// Gera estrutura temporario para SG1																					//
////////////////////////////////////////////////////////////
aCampos 			:= {}		// SG1->( dbStruct() )
cAlias  			:= ""
Lk1Next 			:= 0
cAliasArq 	:= GetNextAlias()	    // Gera alias para a tabela temporaria

AADD(aMod7Tab,  {"LINHA2017"  	,"C"																				,200																					,0				})	// B1_PPB13 PARA ANO DE 2017
AADD(aMod7Tab,  {"LINHA2018"  	,"C"																				,200																					,0				})	// B1_PPB13 PARA ANO DE 2018


AADD(aMod7Tab,  {"B1_PPB13"  		,"C"																					,010																					,0				})	// B1_PPB13 PARA ANO DE 2017
AADD(aMod7Tab,  {"B1_PPB14"  		,"C"																					,010																					,0				})	// B1_PPB14 PARA ANO DE 2018
AADD(aMod7Tab,  {"B1_COD" 	 			,TAMSX3("B1_COD")[3]				,TAMSX3("B1_COD")[1]					,TAMSX3("B1_COD")[2] 								})	


For Lk1Next := 1 To Len(aMod7Tab)
				//             01-Nome do Campo             ,02-Tipo Campo                ,03-Tamanho campo    									,04-Decimais Campo
				AADD(aCampos, {aMod7Tab[Lk1Next][01] ,aMod7Tab[Lk1Next][02] ,aMod7Tab[Lk1Next][03]	,aMod7Tab[Lk1Next][04] })	
Next Lk1Next

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"Mod7Tab")
DBSelectArea("Mod7Tab")

//cChave := "B1_COD"
//Mod7Tab->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))

Return Nil

