#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA1166.CH"

#DEFINE ENTIRE		"1"  //carga inteira
#DEFINE INCREMENTAL	"2"  //carga incremental

// O protheus necessita ter ao menos uma função pública para que o fonte seja exibido na inspeção de fontes do RPO.
Function LOJA1166() ; Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º     Classe: ³ LJCInitialLoadSBIExporter         ³ Autor: Vendas CRM ³ Data: 16/10/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º  Descrição: ³ Exportador da tabela especial SBI.                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class LJCInitialLoadSBIExporter
	Method New()
	Method Execute()
EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º     Método: ³ New                               ³ Autor: Vendas CRM ³ Data: 16/10/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º  Descrição: ³ Construtor.                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros: ³ Nenhum.                                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º    Retorno: ³ Self                                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method New() Class LJCInitialLoadSBIExporter
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º     Método: ³ Execute                           ³ Autor: Vendas CRM ³ Data: 16/10/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º  Descrição: ³ Executa a exportação da tabel especial.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros: ³ oSpecialTable: Objeto do tipo LJCInitialLoadSpecialTable.              º±±
±±º             ³ oILMaker: Objeto do tipo LJCInitialLoadMaker que chamou essa execução. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º    Retorno: ³ aResults: Array do tipo LJCInitialLoadMakerTransferFile.               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method Execute( oSpecialTable, oILMaker ) Class LJCInitialLoadSBIExporter
	Local aResults				:= {}
	Local oResult				:= Nil
	Local cFileNamePath		:= "" 
	Local cBranchField 		:= ""		
	Local aStruct				:= {}
	Local nCount				:= 0
	Local nCount2				:= 0
	Local nCount3				:= 0
	Local lRenewTimer			:= .T.
	Local nTotalRecords		:= 0
	Local nSecond1				:= 0
	Local nSecond2				:= 0
	Local nRecordsProcessed	:= 0
	Local nRecord				:= 0
	Local oLJMessageManager	:= GetLJCMessageManager()
	Local lLJ1146Ex			:= ExistBlock( "LJ1146Ex" )
	Local lLJ1166Ex			:= ExistBlock( "LJ1166Ex" )
	Local aNewField			:= {}
	Local cBranch				:= ""	
	Local lSB1ExclusiveTable	:= .F.
	Local lSBIExclusiveTable	:= .F.
	Local lSB0ExclusiveTable	:= .F.
	Local oTempTable			:= Nil
	
	LjGrvLog( "Carga","Exporta tabela especial ")
	LjGrvLog( "Carga","Existe P.E lLJ1146Ex" , lLJ1146Ex)
	LjGrvLog( "Carga","Existe P.E lLJ1166Ex" , lLJ1166Ex)
	
	/*
	Como o SBI é montado:
	A tabela SBI é uma junção do cadastro de produtos (SB1) com o cadastro de preços do loja (SB0).
	O front loja aceita os seguintes modos de compartilhamento:
	1 -
		SB1 - Compartilhado
		SBI - Compartilhado
		SB0 - Compartilhado
	2 -
		SB1 - Compartilhado
		SBI - Compartilhado
		SB0 - Exclusivo
	3 -
		SB1 - Exclusivo
		SBI - Exclusivo
		SB0 - Exclusivo
	No modo 1, 1 arquivo é gerado no total, porque o SB0 é compartilhado e a relação de cada arquivo é de 1 produto para 1 preço.
	No modo 2, 1 arquivo para cada filial é gerado, porque o SB0 é exclusivo, e a relação de cada arquivo é de n produtos para x n preços (Ou seja, o SBI fica SB1 x SB0).
	No modo 3, 1 arquivo para cada filial é gerado, porque o SB0 é exclusivo, porém a relação de cada arquivo é de 1 produto para 1 preço.
	
	Resumindo, no SBI o modo de distribuição da tabela é determinada pelo SB0, ou seja, se ele for exclusivo, a distribuição será exclusiva e portanto	haverá um arquivo por filial. 
	A filial do SBI continua a respeitar o modo de compartilhamento do SBI
	*/
	
	// Verifica se o tabela é exclusive
	DbSelectArea( "SX2" )
	DbSetOrder( 1 )	
	If SX2->(DbSeek( "SB1" ))
		lSB1ExclusiveTable := AllTrim(SX2->X2_MODO) == "E"			
	EndIf		
	If SX2->(DbSeek( "SBI" ))
		lSBIExclusiveTable := AllTrim(SX2->X2_MODO) == "E"			
	EndIf	
	If SX2->(DbSeek( "SB0" ))
		lSB0ExclusiveTable := AllTrim(SX2->X2_MODO) == "E"			
	EndIf	
	
	
	
	If ChkFile( oSpecialTable:cTable, .F. )	
		// Abre a tabela de origem
		DbSelectArea( oSpecialTable:cTable )
		
		// Pega a estrutura do banco de dados
	   	aStruct := (oSpecialTable:cTable)->(DBStruct())
	   	
	   	//-----------------------------------------------------------------------------------------------------------------------------------------
	   	//Procura na estrutura os campos MSEXP e HREXP, se nao encontrar, adiciona manualmente os campos na estrutura
	   	//dessa forma, a criacao dos campos fisicamente nao fica obrigatoria na SBI. Essa compatibilidade eh necessaria para que funcione a carga
	   	//antiga em paralelo, para que seja possivel uma implantacao gradual da carga nova.
	   	//-----------------------------------------------------------------------------------------------------------------------------------------
	   	If aScan( aStruct, {|x| Alltrim(Upper(x[1])) == "BI_MSEXP" } ) <= 0
	   		Aadd(aStruct, {"BI_MSEXP", "C", 8, 0})
	   	EndIf
	   	If aScan( aStruct, {|x| Alltrim(Upper(x[1])) == "BI_HREXP" } ) <= 0
	   		Aadd(aStruct, {"BI_HREXP", "C", 8, 0})
	   	EndIf
	   	
	   	//Adiciona na estrutura o campo DEL pra poder controlar os registros deletados
	   	AADD(aStruct, {"DEL", "C", 1 , 0} ) 
	    
	   	
		For nCount := 1 To Len( oSpecialTable:aParams[1] )
			If !oLJMessageManager:HasError()
				oResult			:= LJCInitialLoadMakerTransferFile():New( oSpecialTable:cTable, cEmpAnt, AllTrim(oSpecialTable:aParams[1][nCount]) )
				nRecord 		:= 0
				cFileNamePath	:= oILMaker:cRootPath + oResult:GetFileWithoutExtension() + IIf( FindFunction("LJILRealExt") , LJILRealExt() , GetDBExtension() )
				cBranchField := If(SubStr("SB1",1,1) == "S", SubStr("SB1",2,3), "SB1") + "_FILIAL"
				
				// Cria o arquivo temporário
				DbCreate( cFileNamePath, aStruct, LJILRealDriver() )
			
				If File( cFileNamePath )		
					// Abre a area com o arquivo novo
					DbUseArea( .T., LJILRealDriver(), cFileNamePath, "TRB", .F., .F. )
					
					If Used()
												
						DbSelectArea("SB1")
						
						// Transporta o banco de dados para o arquivo local
						If lSB1ExclusiveTable
							cBranch := oSpecialTable:aParams[1][nCount]
						Else
							cBranch := xFilial("SB1")
						EndIf
									
						oILMaker:oProgress:nStatus := 5	
						oILMaker:Notify()	
						
						oTempTable := LJCInitialLoadTempTableExport():New(oSpecialTable, oSpecialTable:aParams[1][nCount], oILMaker:cExportType, "SB1TMP")
						oTempTable:CreateTempTable()
											
						oTempTable:SetQtyRecords()
						
						nTotalRecords := oTempTable:nQtyRecords
						oILMaker:oProgress:nTotalRecords := nTotalRecords		
						
						
					
						oILMaker:oProgress:nStatus := 2	
						oILMaker:Notify()	
						
						//exporta os registros								
						Dbselectarea("SB1TMP") 
						DbGoTop() 
						While SB1TMP->(!EOF()) 
						
							nRecord++
							
							If lLJ1146Ex
								If !ExecBlock( "LJ1146Ex", .F., .F., { oSpecialTable:cTable, oSpecialTable:aParams[1][nCount] } )
									SB1TMP->(DbSkip())
									Loop
								EndIf
							EndIf
							
							If !Empty(oSpecialTable:aParams[2]) .And. !SB1TMP->&(oSpecialTable:aParams[2])
								SB1TMP->(DbSkip())
								Loop
							EndIf				
						
							If lRenewTimer
								nSecond1			:= Seconds()
								nRecordsProcessed	:= 0
								lRenewTimer 		:= .F.
							EndIf			
						
							RecLock( "TRB", .T. )
							For nCount2:= 1 To Len(aStruct)	
								If aStruct[nCount2][1] == "BI_FILIAL"
									TRB->(FieldPut(FieldPos(aStruct[nCount2][1]) , IF(lSBIExclusiveTable, oSpecialTable:aParams[1][nCount], xFilial("SBI"))))
								ElseIf aStruct[nCount2][1] == "BI_MSEXP"
									TRB->(FieldPut(FieldPos(aStruct[nCount2][1]) , DtoS(dDataBase) ))					
								ElseIf aStruct[nCount2][1] == "BI_HREXP"
									TRB->(FieldPut(FieldPos(aStruct[nCount2][1]) , Left(Time(),8) ))					
								ElseIf aStruct[nCount2][1] == "DEL"
									TRB->(FieldPut(FieldPos(aStruct[nCount2][1]) ,  SB1TMP->( FieldGet( FieldPos( 'DEL' ) ) )   ))
								Else
									If SB1TMP->(FieldPos( "B1" + SubStr(aStruct[nCount2][1],3))) > 0
										TRB->(FieldPut(FieldPos(aStruct[nCount2][1]) , SB1TMP->( FieldGet( FieldPos( "B1" + SubStr(aStruct[nCount2][1],3) ) ) ) ) )
									EndIf
								EndIf
							Next
							
							If lLJ1166Ex
								aNewField := ExecBlock( "LJ1166Ex", .F., .F., {"SB1TMP"} )
								If !ValType(aNewField) <> "A"
									For nCount3 := 1 to Len(aNewField)
										If SB1TMP->(FieldPos( "B1" + SubStr(aNewField[nCount3][1],3))) > 0 
											TRB->(FieldPut(FieldPos(aNewField[nCount3][1]) , aNewField[nCount3][2]))
										EndIf
									Next	
								EndIf
							EndIf
							
							MsUnLock()
							
							nSecond2 := Seconds()
							
							If nSecond2 - nSecond1 >= 1
								lRenewTimer := .T.
								// Avisa a todos os interessando o progresso da geração da carga inicial			
								oILMaker:oProgress:nActualRecord := nRecord
								oILMaker:oProgress:nRecordsPerSecond := Int( nRecordsProcessed / (nSecond2-nSecond1) )
								oILMaker:Notify()
							EndIf
									
							SB1TMP->(DbSkip())
							nRecordsProcessed++
						End
						
						//Atualiza a quantidade de registros exportados na MBV
						oILMaker:UpdateQtyRecExport(oSpecialTable,oSpecialTable:aParams[1][nCount], nRecord)
						
						
						// Avisa a todos os interessando o progresso da geração da carga inicial			
						oILMaker:oProgress:nActualRecord := nRecord
						oILMaker:oProgress:nRecordsPerSecond := Int( nRecordsProcessed / (nSecond2-nSecond1) )
						oILMaker:Notify()						
						
						If !oLJMessageManager:HasError()
							oResult:nRecords := nRecord
							aAdd( aResults, oResult )
						EndIf	
						
						//Se for a primeira exportacao da tabela ou for incremental, atualiza os campos MSEXP dos registros exportados 
						If ( oTempTable:IsFirstExport() ) .OR. ( oILMaker:cExportType == INCREMENTAL )
							oILMaker:oProgress:nStatus := 6
							oILMaker:Notify()	
							oTempTable:UpdateMSEXP()
						EndIf
								
						SB1TMP->(dbCloseArea())  // fecha arquivo temporario com os registros
												
						TRB->(DbCloseArea())	
											
					Else 
						oLJMessageManager:ThrowMessage( LJCMessage():New("LJCInitialLoadMakerConnotOpenCreatedTable", 1, STR0001 + " '" + cFileNamePath + "'. " + STR0002) ) // "O arquivo de dados foi criado, mas não foi possível sua abertura " "O driver utilizado pode estar errado."
					EndIf
				Else
					oLJMessageManager:ThrowMessage( LJCMessage():New("LJCInitialLoadMakerConnotCreateTable", 1, STR0003 + " '" + cFileNamePath + "'. " + STR0004) ) // "Não foi possível criar o arquivo " "O diretório pode estar protegido contra gravação, ou não há espaço livre."
				EndIf 
			EndIf					
		Next				
		(oSpecialTable:cTable)->(DbCloseArea())
	Else
		oLJMessageManager:ThrowMessage( LJCMessage():New("LJCInitialLoadMakerConnotOpenTable", 1, STR0005 + " '" + oSpecialTable:cTable + "'. " + STR0006) ) // "Não foi possível abrir a tabela" "Ela pode estar aberta de modo exclusivo por outro programa."
	EndIf
	
Return aResults
