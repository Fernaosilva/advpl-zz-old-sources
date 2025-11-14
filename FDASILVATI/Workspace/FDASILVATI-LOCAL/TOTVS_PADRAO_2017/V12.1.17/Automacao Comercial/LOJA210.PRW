#INCLUDE "LOJA210.CH"
#Include 'Protheus.ch'
#INCLUDE "FWEVENTVIEWCONSTS.CH"                            
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FWMVCDEF.CH"  

#DEFINE CRLF		CHR(10)+CHR(13)
		
Static lAmbOffLn 	:= SuperGetMv("MV_LJOFFLN", Nil, .F.) //Identifica se o ambiente esta operando em offline
Static lR7			:= GetRpoRelease("R7")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA210   ºAutor  ³Edney S. Souza      º Data ³  05/29/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Utilizado para associar varios codigos de barra a um mesmo º±±
±±º          ³ produto                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA, FRONTLOJA                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA210(aAuto, nOpcAuto) 
          
Local cDel 		:= Nil                     // Funcao a ser executada ao deletar o registro
Local lLj7210Exc 	:= ExistBlock("LJ7210EXC") // Verifica se existe o ponto de entrada LJ7210EXC
Local bAfter  	 	:= { || Iif(lAmbOffLn,LJ210AltOk(),Nil) }	//Bloco de codigo executado apos a transação de inclusao, alteracao ou exclusao
Local lAuto 		:= !Empty(aAuto)

Private aRotina := MenuDef()

//Ponto de entrada que permite realizar customizacoes na exclusao de um cod. barras
If lLj7210Exc 
	cDel := "U_LJ7210EXC()"
EndIf

If lR7   
	If lAuto
		FWMVCRotAuto(ModelDef(),"SLK",nOpcAuto,{{"LOJA210_SLK",aAuto}})
	Else	
		aRotina := MenuDef()
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('SLK')
		oBrowse:SetDescription(OemToAnsi(STR0001))
		oBrowse:Activate()	
	EndIf
Else
	AxCadastro("SLK"	, OemToAnsi(STR0001)			, cDel		, "Lj210TudOk()" 	, ; //"Codigos de barra por produto"
				NIL		, Nil	, NIL		, NIL				, ;
				bAfter  , aAuto				, nOpcAuto	, NIL				, ;
				NIL		, NIL)
EndIF

Return NIL

//-------------------------------------------------------------------
/* {Protheus.doc} MenuDef
Menu Funcional

@author Vendas & CRM
@since 02/08/2012
@version 11
@return  aRotina - Array com as opcoes de menu

*/
//-------------------------------------------------------------------
Static Function MenuDef()     
Local aRotina := {}

ADD OPTION aRotina TITLE STR0003 ACTION "PesqBrw"           OPERATION 0                           ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.LOJA210"   OPERATION MODEL_OPERATION_VIEW         ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.LOJA210"     OPERATION MODEL_OPERATION_INSERT      ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.LOJA210"     OPERATION MODEL_OPERATION_UPDATE    ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.LOJA210"     OPERATION MODEL_OPERATION_DELETE     ACCESS 0 //"Excluir"

Return aRotina

//-------------------------------------------------------------------
/* {Protheus.doc} ModelDef
Definicao do Modelo de dados

@author Vendas & CRM
@since 02/08/2012
@version 11
@return  oModel - Retorna o model com todo o conteudo dos campos preenchido

*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructSLK 	:= FWFormStruct(1,"SLK") 	//Estrutura da tabela SLK
Local oModel 		:= Nil						// Objeto do modelo de dados

//-----------------------------------------
//Monta o modelo do formulário 
//-----------------------------------------
oModel:= MPFormModel():New("LOJA210",{|oModel| Lj210Grava(oModel)}/*Pre-Validacao*/,{|oModel| Lj210TudOk(oModel)}/*Pos-Validacao*/,/*Commit*/,/*Cancel*/)
oModel:AddFields("LOJA210_SLK", Nil/*cOwner*/, oStructSLK ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("LOJA210_SLK"):SetDescription(STR0001)

Return oModel

//-------------------------------------------------------------------
/* {Protheus.doc} ViewDef
Definicao da Interface do programa.

@author		Vendas & CRM
@version	11
@since 		02/08/2012
@return		oView - Retorna o objeto que representa a interface do programa

*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView  		:= Nil						// Objeto da interface
Local oModel  		:= FWLoadModel("LOJA210")	// Objeto do modelo de dados
Local oStructSLK 	:= FWFormStruct(2,"SLK")	//Estrutura da tabela SLK

//-----------------------------------------
//Monta o modelo da interface do formulário
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)   
oView:EnableControlBar(.T.)  
oView:AddField( "LOJA210_SLK" , oStructSLK )
oView:CreateHorizontalBox( "HEADER" , 100 )
oView:SetOwnerView( "LOJA210_SLK" , "HEADER" )
                
Return oView

//-------------------------------------------------------------------
/* {Protheus.doc} Lj210Grava
Realiza a gravacao dos dados

@param		oModel - Objeto do modelo de dados
@author 	Vendas & CRM
@since 		02/08/2012
@version 	11
@return		lRet - Retorna .T. se a gravacao foi concluida com sucesso / .F. se houver qualquer tipo de falha

*/
//-------------------------------------------------------------------
Function Lj210Grava(oModel)

Local aArea		:= GetArea()								// Guarda area atual
Local lRet		:= .T.
Local lIntPOS	:= (SuperGetMV("MV_LJSYNT",,"0") == "1")	// Tratamento Integracao POS - Synthesis

Local nOpc := oModel:GetOperation()

//Integracao com o POS - Synthesis
If lIntPOS .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. SLK->(FieldPos("LK_POSFLAG") > 0) .And.;
	SLK->(FieldPos("LK_POSDTEX") > 0) .And. (SLK->LK_POSFLAG == "1")
   oModel:GetModel("LOJA210_SLK"):SetValue("LK_POSDTEX",CtoD(""))
Endif

//A cada alteração grava data e hora na SLK
If ( nOpc == 3 .OR. nOpc == 4 ) .AND. SLK->(FieldPos("LK_DTHRALT") > 0) 
   oModel:GetModel("LOJA210_SLK"):SetValue("LK_DTHRALT",DTos(Date()) + Left(Time(),8))
EndIf   

RestArea( aArea )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj210TudOkºAutor  ³Danilo Calil        º Data ³  27/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a validacao do codigo de barras. Se esta amarrado  º±±
±±º          ³ a outro produto.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj210TudOk(oModel)

Local lRet 	:= .T.			   // Retorno da funcao
Local nOpc 	:= 0			   // Numero da operacao (1: Visualizacao, 3: Inclusao, 4: Alteracao, 5: Exclusao)
Local aArea		:= GetArea() // Guarda area atual

Default oModel := Nil

If lR7
	nOpc := oModel:GetOperation()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se o codigo de barra esta cadastrado para outro³
//³produto                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 5 
	lRet := LjxValCBar( SLK->LK_CODIGO , SLK->LK_CODBAR )
Else
	lRet := LjxValCBar( M->LK_CODIGO , M->LK_CODBAR )
	If (nOpc == 3 .OR. nOpc == 4) .AND. (Alltrim(M->LK_CODIGO) = Alltrim(M->LK_CODBAR)) .AND. (M->LK_QUANT > 1)
		Help("",1,"LJ210CBAR",,STR0010 + CRLF + CRLF + STR0011,1,0) //###"O código de barras (LK_CODBAR) não deverá ser igual ao código do produto (LK_CODIGO) para quantidades (LK_QUANT) maiores que 1."###"Cadastre o código de barras diferente do código do produto."
		lRet := .F. 
	EndIf
EndIf

If ( nOpc == 3 .OR. nOpc == 4 ) .AND. lAmbOffLn 
	LJ210AltOk()
EndIf

If lRet .AND. (nOpc == 5 .OR. !lR7) .AND. ExistBlock("LJ7210EXC") 
	lRet := ExecBlock("LJ7210EXC")
	If ValType(lRet) != "L"
		lRet := .T.
	EndIf
EndIf
	
RestArea( aArea )	
	
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LJ210AltOk³ Autor ³ Vendas cliente		³ Data ³ 31/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel em enviar os dados do codigo de barra para     ³±±
±±³			 ³ integracao  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cadastro de produto	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ210AltOk()
Local cTipo 		:= ""											//Como os dados serao integrados no processo offline    
Local oProcessOff 	:= Nil											//Objeto do tipo LJCProcessoOffLine

//Verifica se o ambiente esta em off-line
If lAmbOffLn
	//Instancia o objeto LJCProcessoOffLine
	oProcessOff := LJCProcessoOffLine():New("011")
	
	//Determina o tipo de operacao 
	If INCLUI
		cTipo := "INSERT"
	ElseIf ALTERA
		cTipo := "UPDATE"
	Else
		cTipo := "DELETE"
		
		//Considera os registros deletados
		SET DELETED OFF
	EndIf
		    
	If !Empty(cTipo)
		//Insere os dados do processo (registro da tabela)
		oProcessOff:Inserir("SLK", xFilial("SLK") + SLK->LK_CODIGO + SLK->LK_CODBAR, 2, cTipo)	
			
		//Processa os dados 
		oProcessOff:Processar()	
	EndIf
	
	//Desconsidera os registros deletados
	SET DELETED ON
EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj210Integ³ Autor ³ Vendas Cliente        ³ Data ³ 14/10/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclusao do Codigo de Barras na integracao de Produtos via	³±±
±±³          ³ Mensagem Unica - MATI010.                	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cadastro de Produtos					                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Lj210Integ(nEvento, cCode, aBarCode, cMarca)

Local cValInt		:= "" //Codigo interno utilizado no De/Para de codigos - Tabela XXF
Local cValExt		:= "" //Codigo externo utilizado no De/Para de codigos - Tabela XXF
Local cAliasTmp 	:= "SLK" //Alias temporario
Local cFieldTmp  	:= "LK_CODBAR" //Campo temporario
Local cWhere 	  	:= "" //Condicao da query
Local cAliasSLK 	:= GetNextAlias() //Alias temporario
Local nI 			:= 0  //Contador
Local nOpcX			:= 3 //Opcao do ExecAuto
Local aCab			:= {} //Array contendo Codigos de Barra do Produto
Local aIntBarCode	:= {} //Array contendo InternalIds de Codigo de Barras
Local aAux			:= {} //Array auxiliar
							
Private lMsErroAuto := .F.

//Condicional para a query		
cWhere := "%"
cWhere += " LK_FILIAL = '" + xFilial("SLK") + "'"
cWhere += " AND LK_CODIGO = '" + PadR(cCode, TamSX3("B1_COD")[1]) + "'"
cWhere += " AND SLK.D_E_L_E_T_ = ''"   		   			
cWhere += "%" 

//Executa a query
BeginSql alias cAliasSLK
	SELECT 
		LK_CODBAR 
	FROM %table:SLK% SLK							
	WHERE %exp:cWhere% 			
EndSql

(cAliasSLK)->(dbGoTop()) //Posiciona no inicio do arquivo temporario

//Eventos de Inclusao/Alteracao
If nEvento <> 5		          	       	
	For nI := 1 To Len(aBarCode)			 			
		lMsErroAuto := .F.
		aCab := {} //Inicializa array
		
		//Verifica se cupom já foi integrado
		aAux := IntCodeBInt(aBarCode[nI][2], cMarca)
		
		//Se encontrou o cupom no de-para
      	If ValType(aAux) == "A" .And. Len(aAux) > 0 .And. aAux[1]
      		nOpcX := 4 //Alteracao de Codigo de Barras
      	Else
      		nOpcX := 3 //Inclusao de Codigo de Barras
      	EndIf
					
		//Armazena informacoes no array
		aAdd(aCab, {"LK_CODBAR"	, PadR(aBarCode[nI][1], TamSx3("LK_CODBAR")[1])	, Nil}) //Codigo de Barras
		aAdd(aCab, {"LK_CODIGO"	, PadR(cCode, TamSx3("LK_CODIGO")[1])				, Nil}) //Codigo do Produto					       	
		aAdd(aCab, {"LK_QUANT"	, aBarCode[nI][4]										, Nil}) //Quantidade do Produto					       	
	
		//Monta o InternalId de produto que será gravado na table XXF (de/para)
		cValInt := IntCodeBExt(/*Empresa*/, /*Filial*/, aBarCode[nI][1])[2]
		
		//Efetua o cadastro (Inclusao/Alteracao)         				         					
		MSExecAuto({|x,y| LOJA210(x,y)}, aCab, nOpcX)
			
		If !lMsErroAuto																			
			If CFGA070Mnt(cMarca, cAliasTmp, cFieldTmp, aBarCode[nI][2], cValInt)
				aAdd(aIntBarCode, {aBarCode[nI][2], cValInt}) //Armazena InternalId para retorno
			EndIf						
		EndIf					
	Next nI
	
	//Tratamento para exclusao de Codigos de Barras que nao foram enviados na integracao de alteracao
	//Deverao ser excluidos
	While (cAliasSLK)->(!EOF())
		//Compara Codigos de Barras da Base com os enviados na alteracao
		If aScan(aBarCode, {|x| AllTrim(x[1]) == AllTrim((cAliasSLK)->LK_CODBAR)}) == 0
			//Codigo de Barras nao enviado, sera excluido
			nOpcX := 5
			lMsErroAuto := .F.
			aCab := {} //Inicializa array
			
			//Armazena informacoes no array
			aAdd(aCab, {"LK_CODBAR", (cAliasSLK)->LK_CODBAR, Nil}) //Codigo de Barras
		
			//Efetua o cadastro (Exclusao)         				         					
			MSExecAuto({|x,y| LOJA210(x,y)}, aCab, nOpcX)
			
			If !lMsErroAuto
				//------------------------------------------------------------
				//Tratamento utilizando a tabela XXF com um De/Para de codigos
				//------------------------------------------------------------ 			
				cValInt := IntCodeBExt(/*Empresa*/, /*Filial*/, aCab[1][2])[2]
			
				//Busca ExternalId do Produto
				cValExt := CFGA070Ext(cMarca, cAliasTmp, cFieldTmp, cValInt)
			
				//Exclui registro da Tabela XXF (de/para)
				If CFGA070Mnt(cMarca, cAliasTmp, cFieldTmp, cValExt, cValInt, .T.)								
					//aAdd(aIntBarCode, {cValExt, cValInt}) //Armazena InternalId para retorno 				
				EndIf			
			EndIf
		EndIf	
	
		(cAliasSLK)->(dbSkip())
	EndDo	
ElseIf nEvento == 5 //Evento de Exclusao do Produto
	//Verifica Codigos de Barras existentes
	While (cAliasSLK)->(!EOF()) 	
		nOpcX := 5
		lMsErroAuto := .F.
		aCab := {} //Inicializa array
		
		//Armazena informacoes no array
		aAdd(aCab, {"LK_CODBAR", (cAliasSLK)->LK_CODBAR, Nil}) //Codigo de Barras
		
		//Efetua o cadastro (Exclusao)         				         					
		MSExecAuto({|x,y| LOJA210(x,y)}, aCab, nOpcX)
				 		
		If !lMsErroAuto					
			//------------------------------------------------------------
			//Tratamento utilizando a tabela XXF com um De/Para de codigos
			//------------------------------------------------------------ 			
			cValInt := IntCodeBExt(/*Empresa*/, /*Filial*/, aCab[1][2])[2]
		
			//Busca ExternalId do Produto
			cValExt := CFGA070Ext(cMarca, cAliasTmp, cFieldTmp, cValInt)
		
			//Exclui registro da Tabela XXF (de/para)
			If CFGA070Mnt(cMarca, cAliasTmp, cFieldTmp, cValExt, cValInt, .T.)								
				//aAdd(aIntBarCode, {cValExt, cValInt}) //Armazena InternalId para retorno				
			EndIf			
		EndIf
							
		(cAliasSLK)->(dbSkip())
	EndDo
EndIf	

//Fecha arquivo temporario
If (Select(cAliasSLK) > 0)
	(cAliasSLK)->(dbCloseArea())	
EndIf

Return aIntBarCode

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntCodeBInt

Recebe um InternalID e retorna o código de Barras Protheus

@param   cInternalID	InternalID recebido na mensagem
@param   cRefer    	Produto que enviou a mensagem 
@param   cVersao  		Versão da mensagem única (Default 1.000)

@author  Vendas Cliente      
@version P12
@since   02/10/2015
@return  Array contendo no primeiro parâmetro uma variável logica
		  indicando se o registro foi encontrado no de/para
		  No segundo parâmetro uma variável array com empresa, filial
		  e o codigo de barras.

/*/
//-------------------------------------------------------------------------------------------------

Function IntCodeBInt(cInternalID, cRefer)
   
Local aResult  := {}
Local aTemp    := {}
Local cTemp    := ""
Local cAlias   := "SLK"
Local cField   := "LK_CODBAR"

cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)
   
If Empty(cTemp)
	aAdd(aResult, .F.)
	aAdd(aResult, "Codigo de Barras" + " " + AllTrim(cInternalID) + " " + "nao encontrado no de/para!") 
Else	
	aAdd(aResult, .T.)
   	aTemp := Separa(cTemp, "|")
   	aAdd(aResult, aTemp)	     	
EndIf
  
Return aResult

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntCodeBExt

Monta o InternalID do Codigo de Barras de acordo com codigo passado

@param   cEmpresa	Código da empresa (Default cEmpAnt)
@param   cFil    	Código da Filial (Default cFilAnt) 
@param   cBarCode Código de Barras
@param   cVersao  Versao da Mensagem

@author  Vendas Cliente      
@version P12
@since   02/10/2015
@return  Array contendo no primeiro parâmetro uma variável logica
		  indicando se o registro foi encontrado
		  No segundo parâmetro uma variável string com o InternalID
		  montado              

/*/
//-------------------------------------------------------------------------------------------------

Function IntCodeBExt(cEmpresa, cFil, cBarCode)
   
Local aResult := {}

Default cEmpresa 	:= cEmpAnt
Default cFil     	:= xFilial("SLK")
Default cBarCode	:= ""

aAdd(aResult, .T.)
aAdd(aResult, cEmpresa + "|" + cFil + "|" + PadR(cBarCode, TamSx3("LK_CODBAR")[1])) 					
   
Return aResult

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Funcao de tratamento para o recebimento/envio de mensagem unica de cadastro 
de clientes. 

@sample		IntegDef( cXML, nTypeTrans, cTypeMessage )
@param		ExpC1 = Conteúdo XML 
			ExpN1 = Tipo dtransação
			ExpC2 = Tipo de Menssagem 
@return		aRet
@author		Felipe Sales Martinez    
@since		30/01/2017
@version	12.1.14
/*/
//-------------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local aRet		:= {}
Local BkpALTERA	:= .F.
Local aSB1Area	:= {}

//Posicionamos o SB1 para correto funcionamento da mensagem unica MATI010 
If nTypeTrans == "1" //Envia
	aSB1Area := SB1->(GetArea())

	SB1->(DBSetOrder(1)) //"B1_FILIAL+B1_COD"
	If SB1->(DBSeek(xFilial("SB1")+SLK->LK_CODIGO)) 
		//Tratamento ncessário para que não seja enviado uma exclusão do produto
		If !INCLUI .And. !ALTERA
			BkpALTERA	:=	ALTERA
			Altera		:=	.T.
		Else
			BkpALTERA	:=	ALTERA
		EndIf
	EndIf

EndIf

//a funcao integdef original foi transferida para o fonte mati030, conforme novas regras de mensagem unica.
aRet:= MATI010( cXml, nTypeTrans, cTypeMessage )

If Len(aSB1Area) > 0
	//Restaura o valor original
	ALTERA := BkpALTERA 
	RestArea(aSB1Area)
EndIf

Return aRet