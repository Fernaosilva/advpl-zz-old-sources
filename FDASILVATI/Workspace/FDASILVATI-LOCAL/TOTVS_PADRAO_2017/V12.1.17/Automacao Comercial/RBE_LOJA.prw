#INCLUDE "PROTHEUS.CH"
#INCLUDE "RUP_LOJA.CH"

#DEFINE _PLINHA    chr(13)+ chr(10)

Static lTemFldTAF := NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} RBE_LOJA 
Finalidade dessa função é de realizar a mundanca de algumas tabelas do
Template de Drogaria:
LEK	- MHA - Genericos e Similares
LEL	- MHB - Apresentacao
LEM	- MHC - Similaridade
LEQ	- MHD - Cad. do Produto Kit
LER	- MHE - Cad. dos Itens do Kit
LES	- MHF - Cadastro de Convenio
LEU	- MHG - Planos de Fidelidade
A alteração dessa tabelas se faz necessario pois foram utilizadas pelo 
Produto TAF. 

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002  
@param  cRelFinish - Release de chegada Ex: 005 
@param  cLocaliz   - Localização (país). Ex: BRA  

@Author Rene Julian
@since 10/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Function RBE_LOJA(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local aTables		:= LjSxTable("2")		//Retorna a array com as tabelas originais
Local nX			:= 0
Local cMensagem     := ""	

//-------------------------------------------------------------------
//Atualizações necessárias para o release V12.1.17
//-------------------------------------------------------------------
If cMode = "1" .AND. cRelStart >= "001"	
	If LJVLDDRO(@cMensagem)  //valida a utilização do template de Drogaria 
		For nX := 1 To Len(aTables) // realiza o Back-up Das tabelas
			LjBkpTable(aTables[nX],@cMensagem)	// Realiza o back-up das tabelas					
		Next nX	
		LjDrAtuSX2(@cMensagem)  // Realiza a gravação do Sx2
		
		LjDrCriaTab(@cMensagem) //Realiza a gravação dos campos do SX3 das novas tabelas.
		
		LjDrCriaGat(@cMensagem) //Realiza a gravação dos gatilhos		
		
		/*
			*LjDrCriaInd*
		 - Criar por ultimo para atualizar todos os dados do banco
		 - Realiza a gravação do SIX
		*/ 
		LjDrCriaInd(@cMensagem) 
		
		LJDrAtuDados(@cMensagem) // Realiza a inclusão de dados nas novas tabelas / exclui dados do SX3 e base
		
		If !LjVlTAFDro()//Caso não tenha os dados do TAF, limpa todo o dicionário
			LJDrClDic(@cMensagem) //Faz a limpeza do dicionário antigo de Template
		EndIf
	Else
		cMensagem += "Não foi Validado o Template de Drogaria" + _PLINHA
	EndIf	
	
	ConOut("Final da Execução RBE_LOJA")
	LjGrvLog("RBE_LOJA", cMensagem)
EndIf 
	
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} LJVLDDRO(cMensagem)
Função para valiar se o template esta sendo utilizado na base do cliente

@Param cMensagem - variavel para acumular as mensagens da funções

@Return lRet - Logico Verdadeiro caso utilize o template, Falso não utiliza

@author Rene Julian
@since 23/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LJVLDDRO(cMensagem) 
Local lRet		:= .F.
Local lSairF	:= .F.
Local aArea		:= {}
Local aDadosTPL := {}
Local aAliasTab	:= {}
Local cField	:= ""
Local nTamFld	:= 0
Local nX		:= 0
Local nY		:= 0

Aadd(aArea,GetArea())

cMensagem += "Inicio da Validação da função LJVLDDRO" + _PLINHA 

Conout("Validação - Template de Drogaria")
cMensagem += "Validação - Template de Drogaria" + _PLINHA
lRet := HasTemplate("DRO")
Conout("Retorno Validação - Template de Drogaria [" + IIF(lRet,"SIM","NÃO") + "]")
cMensagem += "Retorno Validação - Template de Drogaria [" + IIF(lRet,"SIM","NÃO") + "]" + _PLINHA 

If TableInDic("LK9")
	DbSelectArea("LK9")
	LK9->(DbGoTop())
	If !LK9->(Eof()) // Possui Registro de medicamentos
		lRet := .T.
		Conout("Possui registros na LK9")
		cMensagem += "Possui registros na LK9" + _PLINHA 
	EndIf
	LK9->(DbCloseArea())
EndIf

//Valida se tem os campos do template
DbSelectArea("SX3")
DbSelectArea("SIX")
Aadd(aArea,SX3->(GetArea()))
Aadd(aArea,SIX->(GetArea()))

nTamFld := Len(SX3->X3_CAMPO)
SX3->(DbSetOrder(2)) //X3_CAMPO

LjVlTAFDro(,@cMensagem,nTamFld) //Deixar dentro dessa instrução pois não reposiciono

//Valida os dicionários
SX3->(DbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
aAliasTab := LjSxTable("2")
lSairF := .F.
For nX := 1 to Len(aAliasTab)
	If SX3->(DbSeek(aAliasTab[nX]))
		While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == aAliasTab[nX]
			lSairF	:= .F.
			lRet	:= SX3->X3_PROPRI == "T"
			
			If lRet
				lSairF := .T.
				Exit
			EndIf

			SX3->(DbSkip())
		End
	EndIf
	
	If lSairF
		Exit
	EndIf
Next nX

If !lRet
	lSairF := .F.
	
	For nX := 1 to Len(aAliasTab)
		If SIX->(DbSeek(aAliasTab[nX]))
			While !SIX->(Eof()) .And. SIX->INDICE == aAliasTab[nX]
				lSairF	:= .F.
				lRet	:= SIX->PROPRI == "T"
				
				If lRet
					lSairF := .T.
					Exit
				EndIf
				
				SIX->(DbSkip())
			End
		EndIf
		
		If lSairF
			Exit
		EndIf
	Next nX
EndIf

If !lRet
	//Valida o Banco de Dados
	lSairF := .F.
	aAliasTab := LjSxTable("4")
	For nX := 1 to Len(aAliasTab)
		aDadosTPL := LjRetCPSX3(aAliasTab[nX][2],@cMensagem)	
		DbSelectArea(aAliasTab[nX][1])
		
		For nY := 1 to Len(aDadosTPL)
			lSairF	:= .F.
			cField	:= Upper( AllTrim (aAliasTab[nX][1] + SubSTR(aDadosTPL[nY][3] ,AT("_",aDadosTPL[nY][3]),Len(aDadosTPL[nY][3]))) )
			
			If "_FILIAL" $ cField //Não considero filial por ser um campo geral
				Loop
			EndIf
			
			lRet 	:= (aAliasTab[nX][1])->(ColumnPos(cField)) > 0
			
			If lRet //Se existem qualquer campo do Template na Tabela padrão do TAF deve prosseguir para que seja deletado
				lSairF := .T.
				Exit
			EndIf
		Next nY
		
		If lSairF
			Exit
		EndIf
	Next nX
EndIf

cMensagem += " Fim da função LJVLDDRO - Existem dados de Template de Drogarias ? " + IIF(lRet,"Sim","Não") + _PLINHA
Conout(" Fim da função LJVLDDRO - Existem dados de Template de Drogarias ? " + IIF(lRet,"Sim","Não")) 

For nTamFld := 1 to Len(aArea)
	RestArea(aArea[nTamFld])
next nTamFld 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVlTAFDro(lValida,cMensagem,nTamFld)
Valida se o cliente tem campos do TAF 

@Param cMensagem - variavel para acumular as mensagens da funções
@Return lRet - Logico , tem campos do TAF ?

@author Julio.nery
@since 2/03/2018
@version P12
/*/
//-------------------------------------------------------------------
Static Function LjVlTAFDro(lValida,cMensagem,nTamFld) 
Local lRet := .F.

Default lValida  := .F.
Default cMensagem := ""
Default nTamFld	  := 10

//Valida se existem os campos do TAF
If lValida .Or. (lTemFldTAF == NIL)
	//Logs aqui dentro para somente disparar 1 vez a mensagem
	ConOut("Validação se possui campos do SIGATAF na base")
	cMensagem += "Validação se possui campos do SIGATAF na base" + _PLINHA

	lRet := SX3->(DbSeek(PadR("LEK_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LEK_IDEVEN",nTamFld))) 
	lRet := lRet .And. SX3->(DbSeek(PadR("LEL_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LEL_DTINI",nTamFld)))
	lRet := lRet .And. SX3->(DbSeek(PadR("LEM_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LEM_NUMERO",nTamFld)))
	lRet := lRet .And. SX3->(DbSeek(PadR("LEQ_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LEQ_CODAJU",nTamFld)))
	lRet := lRet .And. SX3->(DbSeek(PadR("LER_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LER_DTINIO",nTamFld)))
	lRet := lRet .And. SX3->(DbSeek(PadR("LES_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LES_CODOS",nTamFld)))
	lRet := lRet .And. SX3->(DbSeek(PadR("LEU_ID",nTamFld))) .And. SX3->(DbSeek(PadR("LEU_CODOSP",nTamFld)))

	lTemFldTAF := lRet
	
	Conout("Finalização - Campos do SIGATAF na base. Existem ? " + IIF(lRet,"[SIM]","[NÃO]"))
	cMensagem += "Finalização - Campos do SIGATAF na base. Existem ? " + IIF(lRet,"[SIM]","[NÃO]") + _PLINHA
Else
	lRet := lTemFldTAF
EndIf 



Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJABORTA(cMensagem,oDlg,oSay3)
Tem a Função de finalizar a execução do migrador.

@Param cMensagem - variavel para acumular as mensagens da funções
@Param oDlg - objeto tela principal
@Param oSay3 - objeto de apresentação de mensagens

@author Rene Julian
@since 10/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LJABORTA(cMensagem,oDlg , oSay1 )

IF MsgYesNo("Deseja realmente abortar o MIGRADOR UPDDISTR?")	
	cMensagem := ""			 
	oDlg:Refresh()
	oSay3:Refresh()
	oDlg:End()
	Final()
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjBkpTable(cTable,cMensagem)
Função Tem o objetivo de realizar a gravação da tabela que deverá ser modificada.

@Param cTable - alias da tabela para realizar o back-up
@Param cMensagem - variavel para acumular as mensagens da funções
@Return lRet - Logico caso ocorra problemas retorna Falso

@author Rene Julian
@since 10/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjBkpTable(cTable,cMensagem)
Local cStartPath := Upper(GetSrvProfString("STARTPATH","")) // /system/
Local cLocalF    := Upper(GetSrvProfString("LOCALFILES","")) // /LocalFiles
Local cDriver    := IIf(cLocalF == "CTREE","CTREECDX","DBFCDX")
Local cArqName   := "" 
Local cEmpAtu	 := cEmpAnt
Local cFilAtu	 := cFilAnt
Local aStruct    := {}
Local cTbDest	 := 'BKP'+cTable  // tabela destino para copia 
Local lRet       := .F.
Local nCout      := 0 
Local nX         := 0

cMensagem += "Iniciando a Função de gravação em disco das tabela: "+ cTable + _PLINHA 

cArqName := cStartPath+"BKP_"+cTable+"_"+AllTrim(cEmpAtu)+AllTrim(cFilAtu)+"."+IIf(cLocalF == "CTREE","DTC","DBF")

If TableInDic(cTable)

	DbSelectArea( cTable )
	
	//Considera os registros deletados
	SET DELETED OFF	
	
	(cTable)->(DbGoTop()) // volto no inicio dos Registros
	
	nCout := IIf((cTable)->(Eof()),0,1)
	
	// A tabela existindo fazemos o back-up se a mesma nao  estiver vazia 
	If nCout > 0
		If !LjFlDelet(cArqName,@cMensagem)  // Caso nao seja possivel a excusão do arquivo altero o nome
			cArqName := cStartPath+"BKP_"+cTable+"_"+AllTrim(cEmpAtu)+AllTrim(cFilAtu)+"TOTVS"+"."+IIf(cLocalF == "CTREE","DTC","DBF")
		EndIf
		If LjFlDelet(cArqName,cMensagem)		
			aStruct := (cTable)->(DbStruct())
			DbCreate(cArqName, aStruct, cDriver)
			DBUseArea( .T., cDriver, cArqName, cTbDest , .F., .F. )
						
			While (cTable)->(!EoF())				
				nX := 0
				(cTbDest)->(DBAppend())
				For nX := 1 To Len(aStruct) 
					(cTbDest)->(FieldPut( ColumnPos(aStruct[nX][1]) , (cTable)->(FieldGet(ColumnPos(aStruct[nX][1])))  ))
				Next nX			
				(cTbDest)->( MsUnLock() )	
				 If (cTable)->(Deleted())
				 	(cTbDest)->(DbDelete())
				 EndIf
				(cTable)->(DbSkip())
			End
			nCout := 0
			DbSelectArea( cTbDest )
			(cTbDest)->(DbGoTop())
			nCout := IIf((cTbDest)->(Eof()),0,1)			
			(cTbDest)->(DBCloseArea())
			
			If  nCout > 0
				cMensagem += "Tabela "+cTable+ " criado como back-up Destino: "+ cArqName + _PLINHA   	
				lRet := .T.	 
			Else
		   		cMensagem += "Não foi possivel copiar a Tabela "+cTable+ " Como back-up Destino: "+ cArqName + _PLINHA
			EndIf
		Else
			cMensagem += "Não foi possivel a Exclusão do arquivo "+cArqName+ _PLINHA
			cMensagem += "Não foi possivel copiar a Tabela "+cTable+ " Como back-up Destino: "+ cArqName + _PLINHA
		EndIf	
	Else
		cMensagem += "Não foi possivel Realizar a copia da Tabela "+cTable+", Tabela esta vazia." + _PLINHA  
	EndIf
	
	SET DELETED ON
Else
	cMensagem += "Não foi possivel Realizar a copia da Tabela "+cTable+", Tabela não existe." + _PLINHA  	
EndIf

cMensagem += "Saindo da Função de gravação em disco das tabelas"+ _PLINHA

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjFlDelet(cArqName,cMensagem)
Função que verifica a existencia do arquivo caso sim irá excluir o mesmo

@Param cArquivo - Nome do arquivo e patch que deverá ser excluido     
@Param cMensagem - variavel para acumular as mensagens da funções   

@Return lRet - Caso o arquivo exista e nao seja possivel a exclusao retorna falso        

@author Rene Julian
@since 11/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjFlDelet(cArqName,cMensagem)
Local lRet := .T.

If File(cArqName)
	If FERASE(cArqName) == -1
		cMensagem += "Não foi possivel a Exclusão do arquivo "+cArqName+ _PLINHA
	Else
		cMensagem += "Arquivo "+cArqName+" Excluido com sucesso." + _PLINHA
	EndIf
EndIf 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSxTable(cTipo)
Função para retornar a estrutura de campos ou  tabelas que deverão 
usadas em formato de array

@Param cTipo - tipo de instrução que deverá ser retornado
           1 - Retorna um array com a estrutura do SX3
           2 - Retorna as Tabelas antigas do template de drogaria que serão substituidas
           3 - Retorna as Tabelas novas do template de drogaria que deverão ser criadas
           4 - Retorna uma matriz com as tabelas origem e a tabelas destino
           5 - Retorna uma Array com a Estrutura do SX2
           6 - Retorna um array com a estruruta da SIX

@Return aRet - Array que deverá conter o tipo de conteudo solicitado conforme parametro
        cTipo

@author Rene Julian
@since 10/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjSxTable(cTipo)
Local aRet := {}

Default cTipo := ""

If cTipo == "1" // estrutura da SX3
	aRet := { "X3_ARQUIVO"	,	"X3_ORDEM"		,	"X3_CAMPO"		,	"X3_TIPO"	,;
			  "X3_TAMANHO"	,	"X3_DECIMAL"	,	"X3_TITULO"		,	"X3_TITSPA"	,;
			  "X3_TITENG"	,	"X3_DESCRIC"	,	"X3_DESCSPA"	,	"X3_DESCENG",;
			  "X3_PICTURE"	,	"X3_VALID"		,	"X3_USADO"		,	"X3_RELACAO",;
			  "X3_F3"		,	"X3_NIVEL"		,	"X3_RESERV"		,	"X3_CHECK"	,;
			  "X3_TRIGGER"	,	"X3_PROPRI"		,	"X3_BROWSE"		,	"X3_VISUAL"	,;
			  "X3_CONTEXT"	,	"X3_OBRIGAT"	,	"X3_VLDUSER"	,	"X3_CBOX"	,;
			  "X3_CBOXSPA"	,	"X3_CBOXENG"	,	"X3_PICTVAR"	,	"X3_WHEN"	,;
			  "X3_INIBRW"	,	"X3_GRPSXG"		,	"X3_FOLDER"		,	"X3_PYME" 	}
ElseIf cTipo == "2"			 
	aRet := {"LEK","LEL","LEM","LEQ","LER","LES","LEU"}
	
ElseIf cTipo == "3"
	aRet := {"MHA","MHB","MHC","MHD","MHE","MHF","MHG"}
	
ElseIf cTipo == "4"
	aRet := { {"LEK" ,"MHA" },;
		      {"LEL" ,"MHB" },;
		      {"LEM" ,"MHC" },;
		      {"LEQ" ,"MHD" },;
		      {"LER" ,"MHE" },;
		      {"LES" ,"MHF" },;
		      {"LEU" ,"MHG" } }
		      
ElseIf cTipo == "5" // estrutura da SX2
	aRet := {"X2_CHAVE"		,	"X2_PATH"		,	"X2_ARQUIVO"	,	"X2_NOME"	, ;	
			 "X2_NOMESPA"	,	"X2_NOMEENG"	,	"X2_DELET"		,	"X2_MODO"	, ;
			 "X2_MODOUN"	,	"X2_MODOEMP"	,	"X2_TTS"		,	"X2_ROTINA"	, ;
			 "X2_PYME"		,	"X2_UNICO"		}	
			 	      
ElseIf cTipo == "6"  // estrutura da SIX
	aRet := {"INDICE"		,	"ORDEM"			, 	"CHAVE"			, 	"DESCRICAO"	, ;  			
			 "DESCSPA"		,	"DESCENG"		,	"PROPRI"		,	"F3"		, ;
			 "NICKNAME"		,   "SHOWPESQ"		}	
			 		 
EndIf
		
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjDrCriaInd(cMensagem)
Função para aglutinar os idicies da base do cliente com os novos indices

@Param cMensagem - variavel para acumular as mensagens da funções

@Return 

@author Rene Julian
@since 22/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjDrCriaInd(cMensagem)
Local cAliasOri := ""
Local cAliasDes := ""
Local cAlDes	:= ""
Local cOldAls	:= ""
Local nX        := 0
Local nI		:= 0
Local nPos		:= 0
Local aTables   := LjSxTable("4") //retorna uma matriz com a tabela original e a nova tabela
Local aSIXOri   := {}  // Array que deve contrer os indices da base do cliente.
Local aEstrut   := LjSxTable("6") // Retorna a estrutura dos Indices 
Local aSIXDes   := {}
Local aTbDes    := LjSxTable("3") // Retorna um array com as novas tabelas
Local aArea		:= {} 
Local cOrder    := "0"
Local lLjVlTAFDro := LjVlTAFDro()  
Local lIsTop	:= .F.

#IFDEF TOP
	lIsTop := .T.
#ENDIF

cMensagem += "Inicio da função LjDrCriaInd, vai iniciar a comparação das tabelas." + _PLINHA
For nX := 1 To Len(aTables)
	cAliasOri 	:= aTables[nX][1] 
	cAliasDes 	:= aTables[nX][2]
	LJSIXORI(aTables[nX], @cMensagem,@aSIXOri )
	LjAtuSXI(cAliasDes,@cMensagem,@aSIXDes,@cOrder)
	For nI := 1 To Len(aSIXOri)   
		nPos 	:= Ascan(aSIXDes,{|x| Alltrim(Upper(x[3])) == Alltrim(Upper(aSIXOri[nI][3]))})
		If nPos == 0 // caso o campo nao exista no array deve adicionar
			cOrder := Soma1(cOrder)
			aSIXOri[nI][2] := cOrder 
			AAdd(aSIXDes , aSIXOri[nI] ) // Adiciono a estrutura do campo que nao esta no array que vai gerar o SX3			
		EndIf
	next nI	
	aSIXOri := {}
Next nX

// Faco a reordenação dos indices
ASort(aSIXDes,,,{|x,y| x[1]+x[2]< y[1]+y[2]})

DbSelectArea("SIX")
Aadd(aArea,SIX->(GetArea()))
SIX->(DbSetOrder(1))

For nX := 1 To Len(aSIXDes)  
	//Ajusta os novos índices
	If !SIX->(DbSeek(aSIXDes[nX][1] + aSIXDes[nX][2]))
		RecLock("SIX",.T.)
		For nI:=1 To Len(aSIXDes[nX])
			If ColumnPos(aEstrut[nI])>0
				FieldPut(ColumnPos(aEstrut[nI]),aSIXDes[nX,nI])
			EndIf
		Next nI
		SIX->(DbCommit())
		SIX->(MsUnLock())
	EndIf
	
	/*
		1- Faço a busca do antigo campo para deletar do SX3, somente quando tem TAF envolvido
		2- Quando não possui TAF, deleto toda a tabela antiga do SX3 direto			
	*/
	If lLjVlTAFDro
		nI := Ascan(aTables, {|x| x[2] == aSIXDes[nX,1]})
		If nI > 0
			cOldAls := aTables[nI][1]
			
			If SIX->((dbSeek(cOldAls)))
				While !SIX->(Eof()) .And. (AllTrim(SIX->INDICE) == cOldAls)
					If SIX->PROPRI == "T" //Apaga os índices do Template

						If lIsTop
							TcInternal(60,RetSqlName(SIX->INDICE) + "|" + RetSqlName(SIX->INDICE) + SIX->ORDEM) //Exclui sem precisar baixar o TOP
						Endif
											
						RecLock("SIX",.F.)
						SIX->(DbDelete())
						SIX->(DbCommit())
						SIX->(MsUnLock())
						cMensagem += " - Exclusão do indice antigo: " + cOldAls + _PLINHA
					EndIf
					
					SIX->(DbSkip())
				End				
			EndIf
		EndIf
	EndIf
Next nX

For nX := 1 To Len(aTbDes) 
	cAlDes := aTbDes[nX]
	
	//Bloqueia alterações no Dicionário
	__SetX31Mode(.F.)
	
	//Atualiza o Dicionário
	X31updtable(cAlDes)
	
	//Se a tabela tiver aberta nessa seção, fecha
	If Select(cAlDes) > 0
		(cAlDes)->(DbCloseArea())
	EndIf 
	
	//Se houve Erro na Rotina
	If __GetX31Error()
		cMensagem +=  " Houveram erros na atualização da tabela "+cAlDes +"."+_PLINHA
		cMensagem += __GetX31Trace() +_PLINHA	
	Else
		//Abrindo a tabela para criar dados no sql
		DbSelectArea(cAlDes)
		cMensagem +=  " Realizado geração da tabela "+cAlDes +"."+_PLINHA
		(cAlDes)->(DbCloseArea())
	EndIf           
	
	//Desbloqueando alterações no dicionário
	__SetX31Mode(.T.)
Next nX

For nX:=1 to Len(aArea)
	RestArea(aArea[nX])
Next nX

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LjDrCriaTab(cMensagem)
Função para clonar os campo de uma tabela para alterar para outra tabela 

@Param cMensagem - variavel para acumular as mensagens da funções

@Return 

@author Rene Julian
@since 10/01/2018
@version P12.1.17
*/
//-------------------------------------------------------------------
Static Function LjDrCriaTab(cMensagem)
Local cAliasOri := ""
Local cAliasDes := ""
Local cOldField	:= ""
Local nX        := 0
Local nI		:= 0
Local nPos      := 0
Local nTamFld	:= 0
Local aTables   := LjSxTable("4")	// Retorna uma matriz com as tabelas origem e a tabelas destino
Local aEstru   	:= LjSxTable("1")	//Retorna um array com a estrutura do SX3
Local aSX3Ori   := {}
Local aSX3Des   := {}
Local aArea		:= {}
Local lLjVlTAFDro := LjVlTAFDro()  

cMensagem += "Inicio da função LjDrCriaTab, vai iniciar a comparação das tabelas." + _PLINHA

For nX := 1 To Len(aTables)
	cAliasOri 	:= aTables[nX][1] 
	cAliasDes 	:= aTables[nX][2]
	aSX3Des		:= LjRetCPSX3(cAliasDes,@cMensagem)  //retorna o array com os campos para inclusão no SX3	
	LjClTable(aTables[nX],@cMensagem,@aSX3Ori) // retorna os campos das tabelas em uso no cliente já com o alias alterado
	
	For nI := 1 To Len(aSX3Des)
		nPos 	:= Ascan(aSX3Ori,{|x| Alltrim(Upper(x[3])) == Alltrim(Upper(aSX3Des[nI][3]))})
		If nPos == 0 // caso o campo nao exista no array deve adicionar
			AAdd(aSX3Ori , aSX3Des[nI] ) // Adiciono a estrutura do campo que nao esta no array que vai gerar o SX3
		ElseIf !Empty(aSX3Des[nI][14]) .Or. !Empty(aSX3Des[nI][32]) // se tiver conteudo na base padrao substitui X3_VALID ou X3_WHEN			
			aSX3Ori[nPos][14] := IIf(!Empty(aSX3Des[nI][14]), aSX3Des[nI][14], aSX3Ori[nPos][14] )
			aSX3Ori[nPos][32] := IIf(!Empty(aSX3Des[nI][32]), aSX3Des[nI][32], aSX3Ori[nPos][14] )		
		EndIf
	Next nI
Next nX

If Len(aSX3Des) > 0 // refaço a ordenação pelo Alias 
	ASort(aSX3Ori,,,{|x,y| x[1]+x[2]< y[1]+y[2]})
EndIf

//Processamento dos campos no SX3
dbSelectArea("SX3")
Aadd(aArea, SX3->(GetArea()))
SX3->(dbSetOrder(2))

nTamFld := Len(SX3->X3_CAMPO)

For nI := 1 To Len(aSX3Ori)	
	If !SX3->(dbSeek(PadR(aSX3Ori[nI,3],nTamFld)))
		
		RecLock("SX3",.T.)
		For nX := 1 To Len(aSX3Ori[nI])
			FieldPut(ColumnPos(aEstru[nX]),aSX3Ori[nI,nX])
		Next nX
		
		SX3->(DbCommit())
		SX3->(MsUnLock())
		
		cMensagem += " Inclusão do campo ["+ aSX3Ori[nI][3] + "]" + _PLINHA
	Else
		cMensagem +=  " Campo ja cadastrado no SX3 - [" + aSX3Ori[nI][3] + "]" + _PLINHA 				
	EndIf
Next nI

cMensagem += "Fim da função LjDrCriaTab, Finalizando a criação dos campos SX3" + _PLINHA

//Alteração de campos que já existem no dicionário e tiveram suas consultas,etc mudados
cMensagem += "Adaptação de consultas padrões/Valids/Relacao de campos que chamam as tabelas novas" + _PLINHA
ConOut("Adaptação de consultas padrões/Valids/Relacao de campos que chamam as tabelas novas")

If SX3->(DbSeek(Padr("AIB_CODAPR",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VALID WITH 'Vazio() .Or. ExistCpo("MHB",M->AIB_CODAPR)'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

For nX := 1 to 5
	If SX3->(DbSeek(Padr("A1_CODPLF" + cValToChar(nX),nTamFld)))
		RecLock("SX3",.F.)
		REPLACE SX3->X3_VALID WITH 'ExistCpo("MHG",M->A1_CODPLF' + cValToChar(nX) + ')'
		REPLACE SX3->X3_F3	  WITH 'MHG'
		SX3->(DbCommit())
		SX3->(MsUnLock())
	EndIf
	
	If SX3->(DbSeek(Padr("A1_PLANOF" + cValToChar(nX),nTamFld)))
		RecLock("SX3",.F.)
		REPLACE SX3->X3_RELACAO WITH 'IIF(!inclui, Posicione("MHG",1,xFilial("MHG")+SA1->A1_CODPLF' + cValToChar(nX) + ',"MHG_NOME"),"" )'
		SX3->(DbCommit())
		SX3->(MsUnLock())
	EndIf
Next nX

If SX3->(DbSeek(Padr("B1_CODPRIN",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VALID WITH 'ExistCpo("MHA",M->B1_CODPRIN)'
	REPLACE SX3->X3_F3	  WITH 'MHA'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("B1_PRINATV",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_RELACAO WITH 'IIF(!inclui, Posicione("MHA",1,xFilial("MHA")+SB1->B1_CODPRIN,"MHA_PATIVO"),"")'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("B1_CODAPRE",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_F3	  WITH 'MHB'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("B1_APRESEN",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_RELACAO WITH 'IIF(!inclui, Posicione("MHB",1,xFilial("MHB")+SB1->B1_CODAPRE,"MHB_APRESE"),"")'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("B1_CODSMPR",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_VALID WITH 'ExistCpo("MHC",M->B1_CODSMPR)'
	REPLACE SX3->X3_F3	  WITH 'MHC'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("B1_SIMILPR",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_RELACAO WITH 'IIF(!inclui, Posicione("MHC",1,xFilial("MHC")+SB1->B1_CODSMPR,"MHB_DESIMI"),"")'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

If SX3->(DbSeek(Padr("LQ_PLDESC",nTamFld)))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_RELACAO WITH 'IIF(!Empty(M->LQ_CPLFIDE),Posicione("MHG",1,xFilial("MHG")+M->LQ_CPLFIDE,"MHG_NOME"),"")'
	SX3->(DbCommit())
	SX3->(MsUnLock())
EndIf

cMensagem += "Final da Validação/Alteração de consultas padrões/Valids de campos que chamam as tabelas novas" + _PLINHA

For nI := 1 to Len(aArea)
	RestArea(aArea[nI])
Next nI

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjClTable(cTable,cMensagem)
Função para clonar os campo de uma tabela para alterar para outra tabela 

@Param aTables 		- Array contendo a tabela origem e a tabela destino 
@Param cMensagem 	- Variavel para acumular as mensagens da funções
@Param aSX3Ori		- Array que deverá conter as informações do campo 
					  origem já para criar o campo destino

@Return 			-        

@author Rene Julian
@since 10/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjClTable(aTables,cMensagem,aSX3Ori)
Local cAliasOri 	:= aTables[1]
Local cAliasDes 	:= aTables[2]
Local cX3_campo 	:= ""
Local cX3_VldUser 	:= ""
Local aArea			:= {}
Local nX			:= 0
Local lLjVlTAFDro	:= LjVlTAFDro() 

DbSelectArea("SX3")
Aadd(aArea,SX3->(GetArea()))
SX3->(DbSetOrder(1)) 
SX3->(DbSeek(cAliasOri))
While !SX3->(Eof()) .AND. (SX3->X3_ARQUIVO == cAliasOri)
	If !lLjVlTAFDro .Or. (lLjVlTAFDro .And. (SX3->X3_PROPRI $ "T|U"))
		cX3_campo	:= cAliasDes +SubSTR(X3_CAMPO ,AT("_",X3_CAMPO),Len(X3_CAMPO))
		cX3_VldUser	:= LJAtuSX3(cAliasOri,cAliasDes,X3_VLDUSER, @cMensagem) 
		AAdd( aSX3Ori, { 															  ; //
			 cAliasDes																, ; //X3_ARQUIVO
			 X3_ORDEM																, ; //X3_ORDEM
			 cX3_campo																, ; //X3_CAMPO
			 X3_TIPO																, ; //X3_TIPO
			 X3_TAMANHO																, ; //X3_TAMANHO
			 X3_DECIMAL																, ; //X3_DECIMAL
			 X3_TITULO																, ; //X3_TITULO
			 IIf(Empty(AllTrim(X3_TITSPA)),X3_TITULO,X3_TITSPA)						, ; //X3_TITSPA
			 IIf(Empty(AllTrim(X3_TITENG)),X3_TITULO,X3_TITENG)						, ; //X3_TITENG
			 X3_DESCRIC																, ; //X3_DESCRIC
			 X3_DESCSPA																, ; //X3_DESCSPA
			 X3_DESCENG																, ; //X3_DESCENG
			 X3_PICTURE																, ; //X3_PICTURE
			 X3_VALID																, ; //X3_VALID
			 Replicate(Chr(128),15)													, ; //X3_USADO
			 X3_RELACAO																, ; //X3_RELACAO
			 X3_F3																	, ; //X3_F3
			 X3_NIVEL																, ; //X3_NIVEL
			 X3_RESERV																, ; //X3_RESERV
			 X3_CHECK																, ; //X3_CHECK
			 X3_TRIGGER																, ; //X3_TRIGGER
			 X3_PROPRI																, ; //X3_PROPRI
			 X3_BROWSE																, ; //X3_BROWSE
			 IIf(Empty(AllTrim(X3_VISUAL)),"A",X3_VISUAL)							, ; //X3_VISUAL
			 IIf(Empty(AllTrim(X3_CONTEXT)),"R",X3_CONTEXT)							, ; //X3_CONTEXT
			 X3_OBRIGAT																, ; //X3_OBRIGAT
			 cX3_VldUser															, ; //X3_VLDUSER
			 X3_CBOX																, ; //X3_CBOX
			 X3_CBOXSPA																, ; //X3_CBOXSPA
			 X3_CBOXENG																, ; //X3_CBOXENG
			 X3_PICTVAR																, ; //X3_PICTVAR
			 X3_WHEN																, ; //X3_WHEN
			 X3_INIBRW																, ; //X3_INIBRW
			 X3_GRPSXG																, ; //X3_GRPSXG
			 X3_FOLDER																, ; //X3_FOLDER
			 X3_PYME																} ) //X3_PYME
	EndIf
	SX3->(DbSkip())
End
cMensagem += "Gerando campos tabela origem "+ aTables[1] + " Tabela Destino " + aTables[2] + _PLINHA
 
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjDrAtuSX2(cMensagem)
Função para criar um aray com os novos campos padroes de tabelas 

@Param cMensagem - variavel para acumular as mensagens da funções


@Return aRet - Array que deverá conter a estrutura dos novos campos para 
        atualizar o SX2.
	
@author Rene Julian
@since 12/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjDrAtuSX2(cMensagem)
Local aRet 		:= {}
Local aArea		:= {}
Local aEstru    := {}
Local aDePara	:= {}
Local cPath     := ""
Local nI        := 0
Local nX        := 0
Local cAlias    := ""
Local cEmp      := ""

cMensagem += "Iniciando a função para incluir as novas tabela na SX2." + _PLINHA

aEstru := LjSxTable("5") // PEGA A ESTRUTURA DO SX2
aDePara:= LjSxTable("4")

DbSelectArea("SX2")
Aadd(aArea,SX2->(GetArea()))
SX2->(DbSetOrder(1))
SX2->(DbSeek("SL1"))
cPath := SX2->X2_PATH
cEmp  := Substr(SX2->X2_ARQUIVO,4,3)

For nX := 1 to Len(aDePara)
	Aadd(aDePara[nX],{"","",""})
	
	If SX2->(DbSeek(aDePara[nX][1]))
		aDePara[nX][3][1] := SX2->X2_MODO
		aDePara[nX][3][2] := SX2->X2_MODOUN
		aDePara[nX][3][3] := SX2->X2_MODOEMP
	EndIf
Next nX

//Criação da Tabela MHA
nX := Ascan(aDePara, {|x| x[2] == "MHA"}) 
If nX > 0
	aAdd(aRet,{	"MHA"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHA"+cEmp						,; // X2_ARQUIVO
				"Genericos e Similares"			,; // X2_NOME 
				"Genericos e Similares"			,; // X2_NOMESPA
				"Genericos e Similares"			,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHA_FILIAL+MHA_CODIGO"			}) // "X2_UNICO"	
EndIf

//Criação da Tabela MHB
nX := Ascan(aDePara, {|x| x[2] == "MHB"})
If nX > 0
	aAdd(aRet,{	"MHB"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHB"+cEmp						,; // X2_ARQUIVO
				"Apresentacao"					,; // X2_NOME 
				"Apresentacao"					,; // X2_NOMESPA
				""								,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHB_FILIAL+MHB_CODAPR+MHB_APRESE"}) // "X2_UNICO"	
EndIf
			
//Criação da Tabela MHC
nX := Ascan(aDePara, {|x| x[2] == "MHC"})
If nX > 0
	aAdd(aRet,{	"MHC"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHC"+cEmp						,; // X2_ARQUIVO
				"Similaridade"					,; // X2_NOME 
				"Similaridade"					,; // X2_NOMESPA
				""								,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHC_FILIAL+MHC_CODSIM+MHC_DESIMI"}) // "X2_UNICO"	
EndIf
			
//Criação da Tabela MHD
nX := Ascan(aDePara, {|x| x[2] == "MHD"})
If nX > 0
	aAdd(aRet,{	"MHD"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHD"+cEmp						,; // X2_ARQUIVO
				"Cad. do Produto Kit"			,; // X2_NOME 
				"Cad. do Produto Kit"			,; // X2_NOMESPA
				""								,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHD_FILIAL+MHD_PRODUT"			}) // "X2_UNICO"		
EndIf

//Criação da Tabela MHE
nX := Ascan(aDePara, {|x| x[2] == "MHE"})
If nX > 0
	aAdd(aRet,{	"MHE"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHE"+cEmp						,; // X2_ARQUIVO
				"Cad. dos Itens do Kit"			,; // X2_NOME 
				"Cad. dos Itens do Kit"			,; // X2_NOMESPA
				""								,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHE_FILIAL+MHE_PRODUT+MHE_CODCOM+MHE_SEQUEN"}) // "X2_UNICO"	
EndIf

//Criação da Tabela MHF
nX := Ascan(aDePara, {|x| x[2] == "MHF"})
If nX > 0
	aAdd(aRet,{	"MHF"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHF"+cEmp						,; // X2_ARQUIVO
				"Cadastro de Convenio"			,; // X2_NOME 
				"Cadastro de Convenio"			,; // X2_NOMESPA
				"Cadastro de Convenio"			,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHF_FILIAL+MHF_CODIGO"			}) // "X2_UNICO"		
EndIf

//Criação da Tabela MHG
nX := Ascan(aDePara, {|x| x[2] == "MHG"})
If nX > 0
	aAdd(aRet,{	"MHG"		 					,; // X2_CHAVE
				cPath		 					,; // X2_PATH
				"MHG"+cEmp						,; // X2_ARQUIVO
				"Planos de Fidelidade"			,; // X2_NOME 
				"Planos de Fidelidade"			,; // X2_NOMESPA
				"Planos de Fidelidade"			,; // X2_NOMEENG
				0								,; // X2_DELET
				aDePara[nX][3][1]				,; // X2_MODO
				aDePara[nX][3][2]				,; // X2_MODOUN
				aDePara[nX][3][3]				,; // X2_MODOEMP
				""								,; // X2_TTS
				""								,; // X2_ROTINA
				"S"								,; // X2_PYME
				"MHG_FILIAL+MHG_CODIGO+MHG_NOME"}) // "X2_UNICO"		
EndIf

For nI := 1 To Len(aRet)
	If !Empty(aRet[nI][1])
		If !SX2->(dbSeek(aRet[nI,1]))
						
			If !aRet[nI,1] $ cAlias
				cAlias += aRet[nI,1] + "/"
			EndIf
								 
			RecLock("SX2",.T.)
				
			For nX := 1 To Len(aRet[nI])
				If ColumnPos(aEstru[nX]) > 0						
					FieldPut(ColumnPos(aEstru[nX]),aRet[nI,nX])
				EndIf
			Next nX
				
			SX2->(DbCommit())
			SX2->(MsUnLock())
			
			#IFDEF TOP
				If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aRet[nI][14]  ) ), " ", "" ) )
					If MSFILE( RetSqlName( aRet[nI][1] ),RetSqlName( aRet[nI][1] ) + "_UNQ"  )
						TcInternal( 60, RetSqlName( aRet[nI][1] ) + "|" + RetSqlName( aRet[nI][1] ) + "_UNQ" )
						cMensagem += "Foi alterada a chave única da tabela " + aRet[nI][1] + _PLINHA
					Else
						cMensagem += "Foi criada a chave única da tabela " + aRet[nI][1] + _PLINHA
					EndIf
				EndIf
			#ENDIF
			
		EndIf
	EndIf
Next nI

If !Empty(cAlias)
	cMensagem += " Adição das novas tabelas [" + cAlias + "]" + _PLINHA
EndIf

cMensagem += "Finalização do processo da inclusão das nova tabelas no SX2 " + _PLINHA 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSIXORI(aTables,cMensagem)
Função para criar um aray com os novos campos padroes do AtuSX 

@Param aTables	 - array contendo os alias para modificação
@Param cMensagem - variavel para acumular as mensagens da funções

@Return aRet - Array que deverá conter a estrutura dos novos campos para 
        atualizar o SX3.
	
@author Rene Julian
@since 19/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LJSIXORI(aTables,cMensagem,aSixOri)
Local cAliasOri 	:= aTables[1]
Local cAliasDes 	:= aTables[2]
Local cIX_Chave 	:= ""
Local aArea			:= {}
Local lIndOK		:= .T.
Local lLjVlTAFDro	:= LjVlTAFDro()

DbSelectArea("SIX")

Aadd(aArea,SIX->(GetArea()))

SIX->(DbSetOrder(1))
SIX->(DbSeek(cAliasOri))

While !SIX->(Eof()) .AND. (SIX->INDICE == cAliasOri)
	lIndOK	 := .T.
	cIX_Chave:= Upper(AllTrim(LJAtuSX3(cAliasOri,cAliasDes,SIX->CHAVE, @cMensagem)))
	
	//Para garantir que só vai converter dados do Template de Drogaria
	If lLjVlTAFDro
		//Indica um índice que pertence ao TAF
		lIndOK := !(SIX->PROPRI $ "T|U") 
	EndIf
	
	//Indices que não do template padrão, serão desconsiderados, caso haja TAF envolvido
	If lIndOK	
		AAdd(aSixOri,{	cAliasDes,;												//INDICE
						SIX->ORDEM,;											//ORDEM 
						cIX_Chave,;												//CHAVE
						SIX->DESCRICAO,;										//DESCRICAO
						SIX->DESCSPA,;											//DESCSPA
						SIX->DESCENG,;											//DESCENG
						SIX->PROPRI,;  											//PROPRI
						SIX->F3,;												//F3
						SIX->NICKNAME,;											//NICKNAME
						SIX->SHOWPESQ})											//SHOWPESQ
	EndIf
	SIX->(DbSkip())				
End	

RestArea(aArea[1])
				
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjAtuSXI(cMensagem)
Função para criar um aray com os novos campos padroes do AtuSX 

@Param cTable 		- Alias da tabela para retorno dos Indices 
@Param cMensagem 	- variavel para acumular as mensagens da funções
@Param aSIXDes 		- Array com os indices que serão criados
@Param cOrder		- ultimo order usado da tabela

@Return 
	
@author Rene Julian
@since 12/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjAtuSXI(cTable,cMensagem,aSIXDes,cOrder)
Local aRet := {}
Local nX   := 0
Local nY   := 0

cMensagem += "Iniciando a função para incluir os indices na tabela SIX." + _PLINHA

If cTable == "MHA"
	cOrder := "2"  //ultimo order 
	AAdd(aSIXDes,{	"MHA",; 													//INDICE
				"1",;															//ORDEM 
				"MHA_FILIAL+MHA_CODIGO+MHA_PATIVO",;							//CHAVE
				"Filial + Codigo + Princ Ativo.",;								//DESCRICAO
				"Filial + Codigo + Princ Ativo.",;								//DESCSPA
				"Filial + Codigo + Princ Ativo.",;								//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ
	
	AAdd(aSIXDes,{	"MHA",; 													//INDICE
				"2",;															//ORDEM 
				"MHA_FILIAL+MHA_PATIVO+MHA_CODIGO",;							//CHAVE
				"Filial  + Princ Ativo + Codigo.",;								//DESCRICAO
				"Filial  + Princ Ativo + Codigo.",;								//DESCSPA
				"Filial  + Princ Ativo + Codigo.",;								//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ
EndIf

If cTable == "MHB"
	cOrder := "2"  //ultimo order 
	AAdd(aSIXDes,{	"MHB",; 													//INDICE
				"1",;															//ORDEM 
				"MHB_FILIAL+MHB_CODAPR+MHB_APRESE",;							//CHAVE
				"Filial  + Cod. Apres + Apresent.",;							//DESCRICAO
				"Filial  + Cod. Apres + Apresent.",;							//DESCSPA
				"Filial  + Cod. Apres + Apresent.",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ	
	
	AAdd(aSIXDes,{	"MHB",; 													//INDICE
				"2",;															//ORDEM 
				"MHB_FILIAL+MHB_APRESE+MHB_CODAPR",;							//CHAVE
				"Filial  + Apresent + Cod. Apres.",;							//DESCRICAO
				"Filial  + Apresent + Cod. Apres.",;							//DESCSPA
				"Filial  + Apresent + Cod. Apres.",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ
EndIf					

If cTable == "MHC"
	cOrder := "2"  //ultimo order 
	AAdd(aSIXDes,{	"MHC",; 													//INDICE
				"1",;															//ORDEM 
				"MHC_FILIAL+MHC_CODSIM+MHC_DESIMI",;							//CHAVE
				"Filial  + Cod Simil + Similarid.",;							//DESCRICAO
				"Filial  + Cod Simil + Similarid.",;							//DESCSPA
				"Filial  + Cod Simil + Similarid.",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ				
	
	AAdd(aSIXDes,{	"MHC",; 													//INDICE
				"2",;															//ORDEM 
				"MHC_FILIAL+MHC_DESIMI+MHC_CODSIM",;							//CHAVE
				"Filial  + Similarid. + Cod Simil",;							//DESCRICAO
				"Filial  + Similarid. + Cod Simil",;							//DESCSPA
				"Filial  + Similarid. + Cod Simil",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ 
EndIf						

If cTable == "MHD"
	cOrder := "1"  //ultimo order 
	AAdd(aSIXDes,{	"MHD",; 													//INDICE
				"1",;															//ORDEM 
				"MHD_FILIAL+MHD_PRODUT",;										//CHAVE
				"Filial  + Codigo Produto Kit",;								//DESCRICAO
				"Filial  + Codigo Produto Kit",;								//DESCSPA
				"Filial  + Codigo Produto Kit",;								//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ	
EndIf

If cTable == "MHE"
	cOrder := "1"  //ultimo order 
	AAdd(aSIXDes,{	"MHE",; 													//INDICE
				"1",;															//ORDEM 
				"MHE_FILIAL+MHE_PRODUT+MHE_CODCOM+MHE_SEQUEN",;					//CHAVE
				"Filial+CodProd+CodCompon+SeqComp",;							//DESCRICAO
				"Filial+CodProd+CodCompon+SeqComp",;							//DESCSPA
				"Filial+CodProd+CodCompon+SeqComp",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ	
EndIf				

If cTable == "MHF"	
	cOrder := "1"  //ultimo order 		
	AAdd(aSIXDes,{	"MHF",; 													//INDICE
				"1",;															//ORDEM 
				"MHF_FILIAL+MHF_CODIGO",;										//CHAVE
				"Filial + Codigo Convenio.",;									//DESCRICAO
				"Filial + Codigo Convenio.",;									//DESCSPA
				"Filial + Codigo Convenio.",;									//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ
EndIf			
				
If cTable == "MHG"	
	cOrder := "3"  //ultimo order 		
	AAdd(aSIXDes,{	"MHG",; 													//INDICE
				"1",;															//ORDEM 
				"MHG_FILIAL+MHG_CODIGO+MHG_NOME",;								//CHAVE
				"Filial + Cod. Plano + Nome Plano",;							//DESCRICAO
				"Filial + Cod. Plano + Nome Plano",;							//DESCSPA
				"Filial + Cod. Plano + Nome Plano",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ	
	
	AAdd(aSIXDes,{	"MHG",; 													//INDICE
				"2",;															//ORDEM 
				"MHG_FILIAL+MHG_TIPO+MHG_CODIGO+MHG_NOME",;						//CHAVE
				"Filial+T.Plano+CodPlano+N.Plano ",;							//DESCRICAO
				"Filial+T.Plano+CodPlano+N.Plano ",;							//DESCSPA
				"Filial+T.Plano+CodPlano+N.Plano ",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ	
	
	AAdd(aSIXDes,{	"MHG",; 													//INDICE
				"3",;															//ORDEM 
				"MHG_FILIAL+MHG_CODREG+MHG_CODIGO+MHG_TIPO",;						//CHAVE
				"Filial+CodRegra+CodPlano+T.Plano ",;							//DESCRICAO
				"Filial+CodRegra+CodPlano+T.Plano ",;							//DESCSPA
				"Filial+CodRegra+CodPlano+T.Plano ",;							//DESCENG
				"S",;  															//PROPRI
				"",;															//F3
				"",;															//NICKNAME
				"S"})															//SHOWPESQ
EndIf																
			
cMensagem += "Inclusão dos indices na SIX realizado." + _PLINHA
 			
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjRetCPSX3(ctable,cMensagem)
Função para retornar a estrutura dos campo que deverão ser criados

@Param cTable	 - Tabela que deverá ser retornado os campos 
@Param cMensagem - variavel para acumular as mensagens da funções


@Return aRet - Array que deverá conter a estrutura dos novos campos para 
        atualizar o SX3.
	
@author Rene Julian
@since 12/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjRetCPSX3(cTable,cMensagem)
Local aSX3 	 		:= {}
Local aArea			:= {}
Local cOrdem 		:= "00"
Local cUsadoKey 	:= ""
Local cReservKey	:= ""
Local cUsadoObr		:= "" 
Local cReservObr	:= ""
Local cUsadoOpc		:= ""
Local cReservOpc	:= ""
Local cUsadoNao		:= ""
Local cReservNao	:= ""
Local nI            := 0 

DbSelectArea("SX3")

Aadd(aArea,SX3->(GetArea()))

cMensagem += "Inicio da função LjRetCPSX3 para a criação da estrutura dos campos de conversão." + _PLINHA

/* Obtendo valores para USADO e RESERV */
SX3->( dbSetOrder(2) )
SX3->( dbSeek( "A1_COD" ) )
cUsadoKey	:= SX3->X3_USADO
cReservKey	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_NOME" ) )
cUsadoObr	:= SX3->X3_USADO
cReservObr	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_INSCRM" ) )
cUsadoOpc	:= SX3->X3_USADO
cReservOpc	:= SX3->X3_RESERV

SX3->( dbSeek( "A1_FILIAL" ) )
cUsadoNao	:= SX3->X3_USADO
cReservNao	:= SX3->X3_RESERV

cOrdem  := Soma1(cOrdem)

//
// Campos Tabela MHA
//
If cTable == 'MHA'
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_CODIGO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Cod.Princ."                                                             	, ; //X3_TITULO
	    "Cod.Princ."	                                                          	, ; //X3_TITSPA 
	    "Cod.Princ."	                                                           	, ; //X3_TITENG
	    "Código do Principio Ativo"  				                                , ; //X3_DESCRIC
	    "Código do Principio Ativo"			                                        , ; //X3_DESCSPA
	    "Código do Principio Ativo"	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'ExistChav("MHA",M->MHA_CODIGO)'	                                       	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME    
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_PATIVO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Princ.Ativo"                                                             	, ; //X3_TITULO
	    "Princ.Ativo"	                                                          	, ; //X3_TITSPA 
	    "Princ.Ativo"	                                                           	, ; //X3_TITENG
	    "Principio Ativo"			  				                                , ; //X3_DESCRIC
	    "Principio Ativo"					                                        , ; //X3_DESCSPA
	    "Principio Ativo"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''									                                       	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME        
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_OBSALT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    150				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Obs Inc/Alt"                                                             	, ; //X3_TITULO
	    "Obs Inc/Alt"	                                                          	, ; //X3_TITSPA 
	    "Obs Inc/Alt"	                                                           	, ; //X3_TITENG
	    "Obs de Inclusao/Alteracao"  				                                , ; //X3_DESCRIC
	    "Obs de Inclusao/Alteracao"			                                        , ; //X3_DESCSPA
	    "Obs de Inclusao/Alteracao"	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''									                                       	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME  
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_USVEND'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Alterado por"                                                             	, ; //X3_TITULO
	    "Alterado por"	                                                          	, ; //X3_TITSPA 
	    "Alterado por"	                                                           	, ; //X3_TITENG
	    "Alterado pelo usuario"		  				                                , ; //X3_DESCRIC
	    "Alterado pelo usuario"				                                        , ; //X3_DESCSPA
	    "Alterado pelo usuario"	 	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''									                                       	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME   
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHA'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHA_USAPRO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Aprovado por"                                                             	, ; //X3_TITULO
	    "Aprovado por"	                                                          	, ; //X3_TITSPA 
	    "Aprovado por"	                                                           	, ; //X3_TITENG
	    "Aprovado por Usuario"		  				                                , ; //X3_DESCRIC
	    "Aprovado por Usuario"				                                        , ; //X3_DESCSPA
	    "Aprovado por Usuario"	 	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''									                                       	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME            
EndIf

If cTable ==  'MHB'
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHB
	//
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_CODAPRE'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Cod.Apresent"                                                             	, ; //X3_TITULO
	    "Cod.Apresent"	                                                          	, ; //X3_TITSPA 
	    "Cod.Apresent"	                                                           	, ; //X3_TITENG
	    "Cód. Apresentação"        					                                , ; //X3_DESCRIC
	    "Cód. Apresentação"					                                        , ; //X3_DESCSPA
	    "Cód. Apresentação"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservKey 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME          
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_APRESE'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    20				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Apresentação"                                                             	, ; //X3_TITULO
	    "Apresentação"	                                                          	, ; //X3_TITSPA 
	    "Apresentação"	                                                           	, ; //X3_TITENG
	    "Apresentação"	        					                                , ; //X3_DESCRIC
	    "Apresentação"						                                        , ; //X3_DESCSPA
	    "Apresentação"				                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME   
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_GRUPO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    4				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Grupo"		                                                             	, ; //X3_TITULO
	    "Grupo"	    		                                                      	, ; //X3_TITSPA 
	    "Grupo"	            		                                               	, ; //X3_TITENG
	    "Grupo Apresentação"	    				                                , ; //X3_DESCRIC
	    "Grupo Apresentação"				                                        , ; //X3_DESCSPA
	    "Grupo Apresentação"			                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_OBSALT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    150				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Grupo" 	                                                            	, ; //X3_TITULO
	    "Obs Alt/Inc"  		                                                      	, ; //X3_TITSPA 
	    "Obs Alt/Inc"          		                                               	, ; //X3_TITENG
	    "Obs. Alteração/Inclusão"    				                                , ; //X3_DESCRIC
	    "Obs. Alteração/Inclusão"			                                        , ; //X3_DESCSPA
	    "Obs. Alteração/Inclusão"		                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservKey 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_USVEND'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Aprovado por"                                                             	, ; //X3_TITULO
	    "Aprovado por"  		                                                   	, ; //X3_TITSPA 
	    "Aprovado por"          		                                           	, ; //X3_TITENG
	    "Alterado pelo usuario"	    				                                , ; //X3_DESCRIC
	    "Alterado pelo usuario"				                                        , ; //X3_DESCSPA
	    "Alterado pelo usuario"			                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHB'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHB_USAPRO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Aprovado por"                                                             	, ; //X3_TITULO
	    "Aprovado por"  		                                                   	, ; //X3_TITSPA 
	    "Aprovado por"          		                                           	, ; //X3_TITENG
	    "Alterado pelo usuario"	    				                                , ; //X3_DESCRIC
	    "Alterado pelo usuario"				                                        , ; //X3_DESCSPA
	    "Alterado pelo usuario"			                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
EndIf

If cTable == 'MHC'	    
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHC
	//
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME   
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_CODSIM'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Cod.Similiar"                                                             	, ; //X3_TITULO
	    "Cod.Similiar"	                                                          	, ; //X3_TITSPA 
	    "Cod.Similiar"	                                                           	, ; //X3_TITENG
	    "Codigo de Similiaridade"  					                                , ; //X3_DESCRIC
	    "Codigo de Similiaridade"			                                        , ; //X3_DESCSPA
	    "Codigo de Similiaridade"	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'ExistChav("MHC",M->MHC_CODSIM)'                                           	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservKey 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_DESIMI'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    20				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Desc.Similar"                                                             	, ; //X3_TITULO
	    "Desc.Similar"	                                                          	, ; //X3_TITSPA 
	    "Desc.Similar"	                                                           	, ; //X3_TITENG
	    "Descricao do Similar"  					                                , ; //X3_DESCRIC
	    "Descricao do Similar"				                                        , ; //X3_DESCSPA
	    "Descricao do Similar"	    	                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME     
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_DESIMI'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    20				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Desc.Similar"                                                             	, ; //X3_TITULO
	    "Desc.Similar"	                                                          	, ; //X3_TITSPA 
	    "Desc.Similar"	                                                           	, ; //X3_TITENG
	    "Descricao do Similar"  					                                , ; //X3_DESCRIC
	    "Descricao do Similar"				                                        , ; //X3_DESCSPA
	    "Descricao do Similar"	    	                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME  
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_OBSALT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    150				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Obs Inc/Alt"                                                             	, ; //X3_TITULO
	    "Obs Inc/Alt"	                                                          	, ; //X3_TITSPA 
	    "Obs Inc/Alt"	                                                           	, ; //X3_TITENG
	    "Obs de Inclusao/Alteracao"					                                , ; //X3_DESCRIC
	    "Obs de Inclusao/Alteracao"			                                        , ; //X3_DESCSPA
	    "Obs de Inclusao/Alteracao"    	                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservKey 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_USVEND'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Alterado por"                                                             	, ; //X3_TITULO
	    "Alterado por"	                                                          	, ; //X3_TITSPA 
	    "Alterado por"	                                                           	, ; //X3_TITENG
	    "Alterado pelo usuario"						                                , ; //X3_DESCRIC
	    "Alterado pelo usuario"				                                        , ; //X3_DESCSPA
	    "Alterado pelo usuario"    	                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoKey  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservKey 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME  
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHC'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHC_USAPRO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    25				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Aprovado por"                                                             	, ; //X3_TITULO
	    "Aprovado por"	                                                          	, ; //X3_TITSPA 
	    "Aprovado por"	                                                           	, ; //X3_TITENG
	    "Aprovado pelo Usuario"						                                , ; //X3_DESCRIC
	    "Aprovado pelo Usuario"				                                        , ; //X3_DESCSPA
	    "Aprovado pelo Usuario"    	                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME      
EndIf
	    
If ctable == 'MHD'    
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHD
	//
	aAdd( aSX3, { ;
	    'MHD'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHD_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	
	cOrdem  := Soma1(cOrdem)
	    
	aAdd( aSX3, { ;
	    'MHD'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHD_PRODUT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Produto"	                                                             	, ; //X3_TITULO
	    "Produto" 		                                                          	, ; //X3_TITSPA 
	    "Produto"		                                                           	, ; //X3_TITENG
	    "Código do Produto"        					                                , ; //X3_DESCRIC
	    "Código do Produto"					                                        , ; //X3_DESCSPA
	    "Código do Produto"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME  
	
	aAdd( aSX3, { ;
	    'MHD'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHD_DESCRI'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    30				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Descrição"	                                                             	, ; //X3_TITULO
	    "Descrição"		                                                          	, ; //X3_TITSPA 
	    "Descrição"		                                                           	, ; //X3_TITENG
	    "Descrição do Produto"     					                                , ; //X3_DESCRIC
	    "Descrição do Produto"				                                        , ; //X3_DESCSPA
	    "Descrição do Produto"		                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'T_A004DESCRI("MHD_DESCRI")'                                               	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    'Texto()'                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME  
EndIf

If cTable == 'MHE'
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHE
	//
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME   
	
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_PRODUT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    30				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Produto"	                                                             	, ; //X3_TITULO
	    "Produto" 		                                                          	, ; //X3_TITSPA 
	    "Produto"		                                                           	, ; //X3_TITENG
	    "Código do Produto"        					                                , ; //X3_DESCRIC
	    "Código do Produto"					                                        , ; //X3_DESCSPA
	    "Código do Produto"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''              			                                            	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    'ExistCpo("SB1")'                                                          	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME         
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_CODCOM'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    30				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Componente"	                                                           	, ; //X3_TITULO
	    "Componente" 		                                                       	, ; //X3_TITSPA 
	    "Componente"		                                                       	, ; //X3_TITENG
	    "Codigo do Componente"     					                                , ; //X3_DESCRIC
	    "Codigo do Componente"				                                        , ; //X3_DESCSPA
	    "Codigo do Componente"		                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''              			                                            	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    'ExistCpo("SB1",M->MHE_CODCOM) .And. T_A004Comp()'                         	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME                                                                                    
	        
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_SEQUEN'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Sequencia"		                                                           	, ; //X3_TITULO
	    "Sequencia" 		                                                       	, ; //X3_TITSPA 
	    "Sequencia"			                                                       	, ; //X3_TITENG
	    "Sequencia do Componente"  					                                , ; //X3_DESCRIC
	    "Sequencia do Componente"			                                        , ; //X3_DESCSPA
	    "Sequencia do Componente"	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''              			                                            	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''												                         	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME                                                                                    
	                
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_DESCRI'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    30				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Descrição"		                                                           	, ; //X3_TITULO
	    "Descrição" 		                                                       	, ; //X3_TITSPA 
	    "Descrição"			                                                       	, ; //X3_TITENG
	    "Descrição do Componente"  					                                , ; //X3_DESCRIC
	    "Descrição do Componente"			                                        , ; //X3_DESCSPA
	    "Descrição do Componente"	                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''              			                                            	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''												                         	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME          
	        
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHE'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHE_QUANT'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    9				                                                       		, ; //X3_TAMANHO
	    2         	                                                             	, ; //X3_DECIMAL
	    "Quantidade"	                                                           	, ; //X3_TITULO
	    "Quantidade"		                                                       	, ; //X3_TITSPA 
	    "Quantidade"		                                                       	, ; //X3_TITENG
	    "Quantidade Utilizada"  					                                , ; //X3_DESCRIC
	    "Quantidade Utilizada"				                                        , ; //X3_DESCSPA
	    "Quantidade Utilizada"		                                                , ; //X3_DESCENG
	    '@E 999,999.99'                                                            	, ; //X3_PICTURE
	    ''              			                                            	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'N'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''												                         	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME      
EndIf

If ctable == 'MHF' 	    
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHF
	//
	aAdd( aSX3, { ;
	    'MHF'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHF_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	    
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHF'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHF_CODIGO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Código"	                                                             	, ; //X3_TITULO
	    "Código" 		                                                          	, ; //X3_TITSPA 
	    "Código"		                                                           	, ; //X3_TITENG
	    "Código"    		    					                                , ; //X3_DESCRIC
	    "Código"							                                        , ; //X3_DESCSPA
	    "Código"			        		                                        , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'ExistChav("MHF",M->MHF_CODIGO)'                                           	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME              
	
	aAdd( aSX3, { ;
	    'MHF'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHF_NOME' 	                                                        		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    20				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Nome"		                                                             	, ; //X3_TITULO
	    "Nome" 			                                                          	, ; //X3_TITSPA 
	    "Nome"		    	                                                       	, ; //X3_TITENG
	    "Nome"    		    						                                , ; //X3_DESCRIC
	    "Nome"								                                        , ; //X3_DESCSPA
	    "Nome"			        			                                        , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'ExistChav("MHF",M->MHF_CODIGO)'                                           	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME              
EndIf

If cTable == 'MHG' 
	cOrdem  := "00"
	cOrdem  := Soma1(cOrdem)
	//
	// Campos Tabela MHG
	//
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_FILIAL'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    2				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Filial"	                                                             	, ; //X3_TITULO
	    "Filial" 		                                                          	, ; //X3_TITSPA 
	    "Filial"		                                                           	, ; //X3_TITENG
	    "Filial do Sistema"        					                                , ; //X3_DESCRIC
	    "Filial do Sistema"					                                        , ; //X3_DESCSPA
	    "Filial do Sistema"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''                                                                      	, ; //X3_VALID
		cUsadoNao  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservNao 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    '033'                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	                
	cOrdem  := Soma1(cOrdem)
	
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_CODIGO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Código Plano"	                                                           	, ; //X3_TITULO
	    "Código Plano" 	                                                          	, ; //X3_TITSPA 
	    "Código Plano"		                                                       	, ; //X3_TITENG
	    "Codigo do Plano"        					                                , ; //X3_DESCRIC
	    "Codigo do Plano"					                                        , ; //X3_DESCSPA
	    "Codigo do Plano"			                                                , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'ExistChav("SA1",M->MHG_CODIGO)'                                           	, ; //X3_VALID
		cUsadoObr  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cUsadoObr 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	
	cOrdem  := Soma1(cOrdem)
	                                
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_CODIGO'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Nome Plano"	                                                           	, ; //X3_TITULO
	    "Nome Plano" 	                                                          	, ; //X3_TITSPA 
	    "Nome Plano"		                                                       	, ; //X3_TITENG
	    "Nome do Plano"        						                                , ; //X3_DESCRIC
	    "Nome do Plano"					    	                                    , ; //X3_DESCSPA
	    "Nome do Plano"			        	                                        , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME 
	                                                                
	cOrdem  := Soma1(cOrdem)
	                                
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_CODREG'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    6				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Cod.Regra"	     	                                                      	, ; //X3_TITULO
	    "Cod.Regra" 	                                                          	, ; //X3_TITSPA 
	    "Cod.Regra"		         	                                              	, ; //X3_TITENG
	    "Codigo da Regra"      						                                , ; //X3_DESCRIC
	    "Codigo da Regra"				    	                                    , ; //X3_DESCSPA
	    "Codigo da Regra"			       	                                        , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME                                 
	                
	cOrdem  := Soma1(cOrdem)
	                                
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_REGRA'                                                         		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    30				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Regra"	     	   		                                                   	, ; //X3_TITULO
	    "Regra" 	            	                                              	, ; //X3_TITSPA 
	    "Regra"		         	    	                                          	, ; //X3_TITENG
	    "Descrição da Regra"      					                                , ; //X3_DESCRIC
	    "Descrição da Regra"				   	                                    , ; //X3_DESCSPA
	    "Descrição da Regra"			                                            , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    ''								                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'V'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME                   
	                
	cOrdem  := Soma1(cOrdem)
	                                
	aAdd( aSX3, { ;
	    'MHG'                                                                   	, ; //X3_ARQUIVO
	    cOrdem                                                                   	, ; //X3_ORDEM
	    'MHG_TIPO'        	                                                 		, ; //X3_CAMPO
	    'C'                                                                     	, ; //X3_TIPO
	    1				                                                       		, ; //X3_TAMANHO
	    0                                                                       	, ; //X3_DECIMAL
	    "Tipo Plano"	   		                                                   	, ; //X3_TITULO
	    "Tipo Plano" 	           	                                              	, ; //X3_TITSPA 
	    "Tipo Plano"		   	    	                                          	, ; //X3_TITENG
	    "Tipo de Plano"     	 					                                , ; //X3_DESCRIC
	    "Tipo de Plano"						   	                                    , ; //X3_DESCSPA
	    "Tipo de Plano"			        		                                    , ; //X3_DESCENG
	    ''     	                                                                	, ; //X3_PICTURE
	    'Pertence("1234")'				                                           	, ; //X3_VALID
		cUsadoOpc  																	, ;	//X3_USADO
	    ''                                                                      	, ; //X3_RELACAO
	    ''                                                                      	, ; //X3_F3
	    0                                                                       	, ; //X3_NIVEL
	    cReservOpc 			                                                		, ; //X3_RESERV
	    ''                                                                      	, ; //X3_CHECK
	    ''                                                                      	, ; //X3_TRIGGER
	    'S'	                                                                     	, ; //X3_PROPRI
	    'S'                                                                     	, ; //X3_BROWSE
	    'A'                                                                     	, ; //X3_VISUAL
	    'R'                                                                     	, ; //X3_CONTEXT
	    ''                                                                      	, ; //X3_OBRIGAT
	    ''                                                                      	, ; //X3_VLDUSER
	    ''                                                                      	, ; //X3_CBOX
	    ''                                                                      	, ; //X3_CBOXSPA
	    ''                                                                      	, ; //X3_CBOXENG
	    ''                                                                      	, ; //X3_PICTVAR
	    ''                                                                      	, ; //X3_WHEN
	    ''                                                                      	, ; //X3_INIBRW
	    ''                                                                      	, ; //X3_GRPSXG
	    ''                                                                      	, ; //X3_FOLDER
	    ''                                                                      	} ) //X3_PYME
EndIf
	    
cMensagem += "Fim da função LjRetCPSX3, estrutura dos campos de conversão realizado." + _PLINHA

RestArea(aArea[1])

Return aSX3

//-------------------------------------------------------------------
/*/{Protheus.doc} LjMensagem()
Função Tem o objetivo de montar um texto explicando essa funcionalidade e 
para quem deve ser atendido com essa modificação.

@Return cRet - Retorna o texto a ser apresentado na parte de baixo explicando
               a finalidade desse fonte. 

@author Rene Julian
@since 17/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LjMensagem()
Local cRet := ""

cRet := "         IMPORTATE - LEIA ANTES DE CONFIRMA OU CANCELAR." + _PLINHA + _PLINHA
cRet += "Foi encontrado a utilização do template de Drogaria, " +_PLINHA
cRet += "deverá ser realizado a conversão de algumas tabelas para que " + _PLINHA
cRet += "o Template funcione na versão P12.1.17." + _PLINHA 
cRet += "Essa funcionalidade tem como objetivo realizar a troca dessas " + _PLINHA
cRet += "tabelas pois essas não serão mais utlizadas pelo template, " + _PLINHA
cRet += "e serão utilizadas pelo TAF(Totvs Automação Fiscal)." + _PLINHA 
cRet += "As seguintes tabelas deverão de ser utilizadas e ao lado é " + _PLINHA
cRet += "apresentado as novas tabelas:" + _PLINHA
cRet += "LEK	- MHA - Genericos e Similares" + _PLINHA
cRet += "LEL	- MHB - Apresentacao" + _PLINHA
cRet += "LEM	- MHC - Similaridade" + _PLINHA
cRet += "LEQ	- MHD - Cad. do Produto Kit" + _PLINHA
cRet += "LER	- MHE - Cad. dos Itens do Kit" + _PLINHA
cRet += "LES	- MHF - Cadastro de Convenio" + _PLINHA
cRet += "LEU	- MHG - Planos de Fidelidade" + _PLINHA
cRet += "Ao final da rotina serão criadas as novas tabelas e realizaremos " +  _PLINHA
cRet += "a exclusão da tabelas anteriores." +  _PLINHA
cRet += "Qualquer duvida entre em contato com o Help Desk do Varejo." +  _PLINHA

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJAtuSX3(cAliasOri,cAliasDes,X3_VLDUSER, cMensagem)
Função Tem o objetivo retornar o conteudo do campo X3_VLDUSER com a  
modificação de Alias caso possua. 

@Param cAliasOri 	 - Alias original da Tabela que será substituido
@Param cAliasDes 	 - Alias novo que deverá substituir o alias
@Param X3_VLDUSER 	 - Array com a estrutura e contudo dos campos
@Param cMensagem	 - variavel para acumular as mensagens da funções

@Return cRet - Retorna o conteudo do campo X3_VLDUSER com a modificação
               do alias.
             

@author Rene Julian
@since 17/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LJAtuSX3(cAliasOri,cAliasDes,cVLDUSER,cMensagem)
Local cRet 		:= cVLDUSER
Local cBusca	:= ""

cMensagem += "Iniciou a função LJAtuSX3 para acerto do X3_VLDUSER" + _PLINHA

// inicia a procura do alias
cBusca := cAliasOri + "->"
If AT(cBusca,cRet)  > 0
	cRet := STRTRAN(cRet,cBusca,cAliasDes+ "->")
EndIf 
cBusca := "'"+cAliasOri+"'"
If AT(cBusca,cRet)  > 0
	cRet := STRTRAN(cRet,cBusca,"'"+cAliasDes+"'")
EndIf 
cBusca := '"'+cAliasOri+'"'
If AT(cBusca,cRet)  > 0
	cRet := STRTRAN(cRet,cBusca,'"'+cAliasDes+'"')
EndIf    
cBusca := cAliasOri+'_'
If AT(cBusca,cRet)  > 0
	cRet := STRTRAN(cRet,cBusca,cAliasDes+'_')
EndIf

cMensagem += "Finalizou a função LJAtuSX3 para acerto do X3_VLDUSER - [" + cRet + "]"+ _PLINHA

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJDrAtuDados(cMensagem)
Função Tem o objetivo inclui os registros nas tabelas novas.

@Param cMensagem	 - variavel para acumular as mensagens da funções

@Return              

@author Rene Julian
@since 23/01/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------
Static Function LJDrAtuDados(cMensagem)
Local aTables 	:= LjSxTable("4") // Retorna um array com as novas tabelas
Local cAliasDes := ""
Local cAliasOri	:= ""
Local nX  	  	:= 0
Local nI        := 0
Local nCout   	:= 0
Local nTamFld	:= 0
Local aCampOri  := {}
Local lIsTop	:= .F.
Local lIsDelet	:= .F.
Local lLjVlTAFDro:= LjVlTAFDro()
Local aArea		:= {}

#IFDEF TOP
	lIsTop := .T.
#ENDIF

cMensagem += "Inicio da Validação da função LJDrAtuDados" + _PLINHA 

DbSelectArea( "SX3" )
AAdd(aArea, SX3->(GetArea()))
nTamFld := Len(SX3->X3_CAMPO)

For nX := 1 to Len(aTables)
	cAliasOri := aTables[nX][1]	
	cAliasDes := aTables[nX][2]
	nCout := 0
	
	SX3->(DbSetOrder(1)) //X3_ARQUIVO
	If SX3->(DbSeek(cAliasOri))
		While !SX3->(Eof()) .AND. (AllTrim(SX3->X3_ARQUIVO) == cAliasOri)
			If SX3->X3_PROPRI $ "T|U"
				AADD(aCampOri, SubStr(SX3->X3_CAMPO , 4, Len(SX3->X3_CAMPO)))
			EndIf
			SX3->(DbSkip())
		End
	Else
		Loop
	EndIf	
	
	DbSelectArea( cAliasOri )
	(cAliasOri)->(DbSetOrder(1))
	(cAliasOri)->(DbGotop())
		
	nCout := IIf( (cAliasOri)->(Eof()) , 0 , 1 )
	
	If TableInDic(cAliasDes) .And. nCout > 0  // Se a tabela existir e a tabela origem contiver registros
		
		nCout := 0
		DbSelectArea( cAliasDes )
		(cAliasDes)->(DbSetOrder(1))
		(cAliasDes)->(DbGotop())
		nCout := IIf( (cAliasDes)->(Eof()) , 0 , 1 )
		
		If nCout > 0 // Caso a tabela possua registros esses devem ser excluidos
			While (cAliasDes)->(!EOF())
				cMensagem += " A tabela de destino (" + cAliasDes +") possui dados e estes serão excluídos para evitar problemas de duplicidade de registros " + _PLINHA
				Conout(" A tabela de destino (" + cAliasDes +") possui dados e estes serão excluídos para evitar problemas de duplicidade de registros ")
				RecLock(cAliasDes , .F.)
				(cAliasDes)->(DbDelete())
				(cAliasDes)->(DbCommit())
				(cAliasDes)->(MsUnLock())
				(cAliasDes)->(DbSkip())
			End
		EndIf

		(cAliasOri)->(DbGotop())
		While !(cAliasOri)->(Eof()) 
			cMensagem += " Populando a Tabela (" + cAliasDes +") " + _PLINHA
			Conout(" Populando a Tabela (" + cAliasDes +") ")
			
			RecLock(cAliasDes , .T.)
			For nI := 1 to Len(aCampOri)
				If (cAliasDes)->(ColumnPos(cAliasDes+aCampOri[nI])) > 0
					REPLACE (cAliasDes)->&(cAliasDes+aCampOri[nI]) WITH (cAliasOri)->&(cAliasOri+aCampOri[nI])
					
					If lLjVlTAFDro //Caso haja campos do TAF, devo "zerar" os campos que eram do Template
						RecLock(cAliasOri,.F.)
						If ValType((cAliasOri)->&(cAliasOri+aCampOri[nI])) $ "C|M"
							REPLACE (cAliasOri)->&(cAliasOri+aCampOri[nI]) WITH ""
						ElseIf ValType((cAliasOri)->&(cAliasOri+aCampOri[nI])) == "N"
							REPLACE (cAliasOri)->&(cAliasOri+aCampOri[nI]) WITH 0
						ElseIf ValType((cAliasOri)->&(cAliasOri+aCampOri[nI])) == "D"
							REPLACE (cAliasOri)->&(cAliasOri+aCampOri[nI]) WITH cToD("")
						ElseIf ValType((cAliasOri)->&(cAliasOri+aCampOri[nI])) == "L"
							REPLACE (cAliasOri)->&(cAliasOri+aCampOri[nI]) WITH .F.
						EndIf
						(cAliasOri)->(MsUnlock())
					EndIf
				EndIf
			Next nI	
			(cAliasDes)->(MsUnlock())
			
			/*	1- Faço a busca do antigo campo para deletar do SX3, somente quando tem TAF envolvido
				2- Quando não possui TAF, deleto toda a tabela antiga do SX3 direto	*/
			If !lLjVlTAFDro
				//Deleto o registro somente se não tiver o TAF envolvido
				cMensagem += " Deletando dado da Tabela (" + cAliasOri +") " + _PLINHA
				Conout(" Deletando dado da Tabela (" + cAliasOri +") ")
				RecLock(cAliasOri , .F.)
				(cAliasOri)->(DbDelete())
				(cAliasOri)->(DbCommit())
				(cAliasOri)->(MsUnLock())
			EndIf
			
			(cAliasOri)->(DbSkip())
		End
		
		(cAliasDes)->(DbCloseArea())
	Else
		If nCout == 0
			cMensagem += "Tabela :"+cAliasOri + " não possui informação"   + _PLINHA
		Else
			cMensagem += "Tabela :"+cAliasDes + " não pode ser criada"   + _PLINHA
		EndIf
	EndIf
	
	(cAliasOri)->(DbCloseArea())

	IF lLjVlTAFDro
		SX3->(DbSetOrder(2)) //X3_CAMPO
		For nI := 1 to Len(aCampOri)
			If SX3->((dbSeek(PadR(cAliasOri + aCampOri[nI],nTamFld)))) .And. SX3->X3_PROPRI == "T"
				RecLock("SX3",.F.)
				SX3->(DbDelete())
				SX3->(DbCommit())
				SX3->(MsUnLock())
				cMensagem += " Exclusão do campo no alias antigo [" + cOldField + "]" + _PLINHA
			EndIf
		Next nI
	Else
		If lIsTop
			//Apaga a tabela antiga do banco pois deve ser criada conforme a estrutura de tabela do TAF
			Conout(" Antes da Deleção da Tabela [" + cAliasOri + "] para o Template de Drogaria")
			cMensagem += " Antes da Deleção da Tabela [" + cAliasOri + "] para o Template de Drogaria" + _PLINHA
			
			lIsDelet := .F.
			
			If TcCanOpen(RetSQLName(cAliasOri))
				Conout(" Tenta aplicar TcDelFile ")
				lIsDelet := TCDelFile(RetSQLName(cAliasOri))
			EndIf
			
			cMensagem += " Depois da Deleção no banco da Tabela [" + cAliasOri + "] para o Template de Drogaria - Retorno : " + IIF(lIsDelet,"SIM","NÃO" + _PLINHA + TcSqlError()) + _PLINHA
			Conout(" Depois da Deleção no banco da Tabela [" + cAliasOri + "] para o Template de Drogaria - Retorno : " + IIF(lIsDelet,"SIM","NÃO" + _PLINHA + TcSqlError() ))
		Else
			//Verificar com excluir os arquivos CTREE e DBF da pasta
		EndIf
	EndIf
Next nX	

cMensagem += "Fim da Validação da função LJDrAtuDados" + _PLINHA 

For nX := 1 to Len(aArea)
	RestArea(aArea[nX])
Next nX

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjDrCriaGat(cMensagem)
Ajuste de SX7

@Param cMensagem - variavel para acumular as mensagens da funções
@author Julio.nery
@since 01/03/2018
@version P12
/*/
//-------------------------------------------------------------------
Static Function LjDrCriaGat(cMensagem)
Local aArea := {}
Local nX	:= 0
Local nTamFld := 0

DbSelectArea("SX7")

Aadd(aArea,SX7->(GetArea()))
nTamFld := Len(SX7->X7_CAMPO)

cMensagem += "Inicio da função LjDrCriaGat, ajuste da SX7" + _PLINHA

For nX := 1 To 5
	If SX7->(DbSeek(Padr("A1_CODPLF" + cValToChar(nX),nTamFld)))
		RecLock("SX7",.F.)
		REPLACE SX7->X7_REGRA WITH 'MHG->MHG_NOME'
		REPLACE SX7->X7_ALIAS WITH 'MHG'
		REPLACE SX7->X7_CHAVE WITH 'xFilia("MHG")+M->A1_CODPLF' + cValToChar(nX)
		SX7->(DbCommit())
		SX7->(MsUnLock())
	EndIf
Next nX

If SX7->(DbSeek(Padr("B1_CODAPRE",nTamFld)))
	RecLock("SX7",.F.)
	REPLACE SX7->X7_REGRA WITH 'MHG->MHG_APRESE'
	REPLACE SX7->X7_ALIAS WITH 'MHB'
	REPLACE SX7->X7_CHAVE WITH 'xFilia("MHB")+M->B1_CODAPRE'
	SX7->(DbCommit())
	SX7->(MsUnLock())
EndIf

If SX7->(DbSeek(Padr("B1_CODPRIN",nTamFld)))
	RecLock("SX7",.F.)
	REPLACE SX7->X7_REGRA WITH 'MHA->MHA_PATIVO'
	REPLACE SX7->X7_ALIAS WITH 'MHA'
	REPLACE SX7->X7_CHAVE WITH 'xFilia("MHA")+M->B1_CODPRIN'
	SX7->(DbCommit())
	SX7->(MsUnLock())
EndIf

If SX7->(DbSeek(Padr("B1_CODSMPR",nTamFld)))
	RecLock("SX7",.F.)
	REPLACE SX7->X7_REGRA WITH 'MHC->MHC_DESIMI'
	REPLACE SX7->X7_ALIAS WITH 'MHC'
	REPLACE SX7->X7_CHAVE WITH 'xFilia("MHC")+M->B1_CODSMPR'
	SX7->(DbCommit())
	SX7->(MsUnLock())
EndIf

If SX7->(DbSeek(Padr("L2_PRODUTO",nTamFld)))
	While !SX7->(Eof()) .And. AllTrim(SX7->X7_CAMPO) == "L2_PRODUTO" 
		
		If SX7->X7_PROPRI == "T"
			RecLock("SX7",.F.)
			REPLACE SX7->X7_REGRA WITH 'IIF(LA5->(DbSeek(xFilial("MHD")+M->L2_PRODUTO)),EXECTEMPLATE("TDRG001"),M->L2_PRODUTO)'
			REPLACE SX7->X7_ALIAS WITH 'MHD'
			SX7->(DbCommit())
			SX7->(MsUnLock())
		EndIf
		
		SX7->(DbSkip())
	End
EndIf

If SX7->(DbSeek(Padr("LQ_CPLFIDE",nTamFld)))
	RecLock("SX7",.F.)
	REPLACE SX7->X7_REGRA WITH 'MHG->MHG_NOME'
	REPLACE SX7->X7_ALIAS WITH 'MHG'
	REPLACE SX7->X7_CHAVE WITH 'xFilia("MHG")+M->LQ_CPLFIDE'
	SX7->(DbCommit())
	SX7->(MsUnLock())
EndIf

For nX:=1 to Len(aArea)
	RestArea(aArea[nX])
Next nX

cMensagem += "Término da função LjDrCriaGat, ajuste da SX7" + _PLINHA

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJDrClDic(cMensagem)
Limpa dicionários para permitir que o TAF crie sem interferência 
do TPL de Drogaria

@Param cMensagem - variavel para acumular as mensagens da funções
@author Julio.nery
@since 01/03/2018
@version P12
/*/
//-------------------------------------------------------------------
Static Function LJDrClDic(cMensagem)
Local aOldAls	:= LjSxTable("2")
Local aArea		:= {}
Local nX		:= 0
Local lIsTop	:= .F.

#IFDEF TOP
	lIsTop := .T.
#ENDIF

DbSelectArea("SIX")
DbSelectArea("SX2")
DbSelectArea("SX3")

Aadd(aArea,SIX->(GetArea()))
Aadd(aArea,SX2->(GetArea()))
Aadd(aArea,SX3->(GetArea()))

SX2->(DbSetOrder(1)) //X2_ALIAS
SX3->(DbSetOrder(1)) //X3_ARQUIVO

For nX := 1 to Len(aOldAls)
	SIX->(DbSeek(aOldAls[nX]))
	While !SIX->(Eof()) .And.;
	 	SIX->INDICE == aOldAls[nX] .And. SIX->PROPRI == "T"
	 	
	 	If lIsTop
			TcInternal(60,RetSqlName(SIX->INDICE) + "|" + RetSqlName(SIX->INDICE) + SIX->ORDEM) //Exclui sem precisar baixar o TOP
		Endif
		RecLock("SIX",.F.)
		SIX->(DbDelete())
		SIX->(DbCommit())
		SIX->(MsUnlock())
		
		SIX->(DbSkip())
	End	
	
	SX3->(DbSeek(aOldAls[nX]))
	While !SX3->(Eof()) .And.;
	 	SX3->X3_ARQUIVO == aOldAls[nX] .And. SX3->X3_PROPRI == "T"
	 	
		RecLock("SX3",.F.)
		SX3->(DbDelete())
		SX3->(DbCommit())
		SX3->(MsUnlock())
		
		SX3->(DbSkip())
	End	
	
	If SX2->(DbSeek(aOldAls[nX]))
		RecLock("SX2",.F.)
		SX2->(DbDelete())
		SX2->(DbCommit())
		SX2->(MsUnlock())
	EndIf
Next nX

For nX:=1 to Len(aArea)
	RestArea(aArea[nX])
Next nX

Return

/////////////////////////////////////////////////////////////////////////////