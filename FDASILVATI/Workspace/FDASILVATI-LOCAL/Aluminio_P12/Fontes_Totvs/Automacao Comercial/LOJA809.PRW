#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "LOJA809.CH"

#DEFINE FILE_ERROR_NAME "\TSMStartImp\Processed\Error\tsmimpj.lck"

Static aFiliais := {} //Armazena as filias que são processadas na importação do xml

//-------------------------------------------------------------------
/*/{Protheus.doc} LjRmsStartInt
Rotina responsvel pelo  processamento dos XML´s de importação

@author	Totvs Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------

Function LjRmsStartInt()
Local x := 0 //variavel de loop

For x:= 1 to 5
	StartJob("LjRmsImportadados",GetEnvServer(),.F.) //Executa o arquivo 
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjRmsImportaDados
Rotina de importacao generica

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCodEmp],Caractere,Codigo da empresa (OPC)
@param		[cCodFil],Caractere,Codigo da filial (OPC)
@param		[cFile],Caracter,Arquivo que será importado (OPC)
/*/
//-------------------------------------------------------------------

Function LjRmsImportaDados(cCodEmp,cCodFil,cFile)

Local aXmlLayout:= {} //Array com o layout do xml
Local aXml      := {} //Xml
Local cCompany  := "" //Empresa
Local cBranch   := "" //Filial
Local cXMLBranch := "" //Auxiliar Filial
Local cLockXml  := "" //Xml bloqueado
Local cErro     := "" //Mensagem de erro
Local cAviso    := "" //Mensagem de aviso
Local cRotina   := "" //Rotina
Local cVersao   := "" //Versao
Local cID       := "" //Id
Local cModelFile:= "" //Arquivo
Local lLockXml  := .F. //Bloqueado xml
Local lErroXml  := .F. //Se houve erro
Local nLockXml  := 0 //Xml bloqueado
Local bError    := Nil //Bloco de codigo
Local nLenVar   := SetVarNameLen(255) //LenVar
Local nHandle   := 0 //Handle
Local nX        := 0 //Variavel de loop
Local nLay		:= 0 //nLay
Local cLocal	:= "" //Caminho do arquivo
Local oXml := Nil //Objeto de xml
Local lProcessado := .F. //Se foi processado
Local aFileLck := {} //Armazena o nome dos arquivos LKC

Default cCodEmp := ""
Default cCodFil := ""
Default cFile := "*.XML"

ConOut('Inicio '+Time())

//Cria os diretorios padroes da rotina                                    
LjTSMStartDir()

cLocal	:= "\TSMStartImp\Receive\"
aXml	:= Directory(cLocal+cFile)

For nX := 1 To Len(aXml)
	aadd(aXml[nX],cLocal)
Next nX

For nX := 1 To Len(aXml)
	lProcessado    := .F.
	
	//Todo arquivo de vendedor não deixamos importar
	//devido a um erro do RMS. "PROVISORIO"
	//Inicio
	If 'SLM' $ Upper(aXml[nX][1])
		Sleep(1000)
		FErase("\TSMStartImp\Receive\" + aXml[nX][1])
	Else
		//Verifica se ha XML a processar
		cLockXml := StrTran(aXml[nX][6]+aXml[nX][1],".XML",".LCK")
		
		If (nLockXml := FCreate(cLockXml,2)) < 0
			lLockXml := .F.
		Else
			lLockXml := .T.
		EndIf
		If lLockXml
			
			//Efetua a leitura do documento XML
			lErroXml := .F.
			cCompany := ""
			cBranch  := ""
			cRotina  := ""
			cVersao  := ""
			cID      := ""
			cErro    := ""
			cAviso   := ""
			oXML 	  := XmlParserFile(aXml[nX][6]+aXml[nX][1],"_",@cErro,@cAviso) 
	
			/*_____________________________________________
			Identificacao do cabecalho da mensagem XML
			_____________________________________________*/
	
			If ( Empty(cErro) .And. Empty(cAviso) .And. oXml <> Nil)
				bError := ErrorBlock({|| lErroXml := .T.})
				Begin Sequence
					cCompany := IIf(Empty(cCodEmp),oXml:_MSDoc:_DocCompany:TEXT,cCodEmp)
					cBranch  := IIf(Empty(cCodFil),oXml:_MSDoc:_DocBranch:TEXT,cCodFil)
					
					If XmlChildEx ( oXml:_MSDoc:_MESSAGE, "_TSM_AUTO" ) <> Nil 
						
						If XmlChildEx ( oXml:_MSDoc:_MESSAGE:_TSM_AUTO, "_IDENTIFIER") <> Nil .AND. ValType(oXml:_MSDoc:_MESSAGE:_TSM_AUTO) <> "A"
							cXMLBranch := AllTrim(oXml:_MSDoc:_MESSAGE:_TSM_AUTO:_IDENTIFIER:TEXT)
						Else
						 	cXMLBranch := AllTrim(oXml:_MSDoc:_MESSAGE:_TSM_AUTO[1]:_IDENTIFIER:TEXT)
						EndIf
						
					ElseIf XmlChildEx ( oXml:_MSDoc:_MESSAGE, "_TSM_SYNC" ) <> Nil  
	
						If XmlChildEx ( oXml:_MSDoc:_MESSAGE:_TSM_SYNC, "_TABLERECORD") <> Nil .AND. ValType(oXml:_MSDoc:_MESSAGE:_TSM_SYNC) <> "A"
							cXMLBranch := AllTrim(oXml:_MSDoc:_MESSAGE:_TSM_SYNC:_TABLERECORD:_DATAITEM:_DATA[1]:_FIELDDATA:TEXT)
						Else
						 	cXMLBranch := AllTrim(oXml:_MSDoc:_MESSAGE:_TSM_SYNC[1]:_TABLERECORD:_DATAITEM:_DATA[1]:_FIELDDATA:TEXT)
						EndIf
	
					Else
						cXMLBranch := "  "
					EndIf
					
					If !Empty(cXMLBranch)
						lErroXml := .F.
					EndIf
									
					cRotina  := oXml:_MSDoc:_GlobalDocumentFunctionCode:TEXT
					cVersao  := oXml:_MSDoc:_DocVersion:TEXT
					cID      := oXml:_MSDoc:_DocIdentifier:TEXT
				End Sequence
				ErrorBlock(bError)
			Else
				lErroXml := .T.
			EndIf
	
			/*____________________________________________________________
			Execucao da rotina identificada no cabecalho da mensagem               
			____________________________________________________________*/
			If !lErroXml
	
				/*_________________________________
				Preparando o ambiente para execucao
				__________________________________*/                                     
				Do Case
					Case cRotina == "TSM_AUTO"
						LjTsmAuto(cCompany,cBranch,cVersao,cID,oXML,cXMLBranch)					
						lProcessado := .T.
					Case cRotina == "TSM_SYNC"
						LjTsmSync(cCompany,cBranch,cVersao,cID,oXML,cXMLBranch)
						lProcessado := .T.
				EndCase
				
			Else
	
				/*__________________
				Tratamento de erro
				___________________*/
				If !Empty(cErro)
					CoNout(cErro)
					LJTSMmsg(cCompany,cBranch,cID,"Exception",cRotina,"XML Parser error: "+cErro)
				EndIf
				If !Empty(cAviso)
					LJTSMmsg(cCompany,cBranch,cID,"Warning",cRotina,"XML Parser warning:"+cAviso)
				EndIf
				
			EndIf
	
	        /*___________________________________________________________
			O arquivo é movido para o diretorio de arquivos processados 
	        ___________________________________________________________*/
	
			If !(cRotina == "MS_XML_LAYOUT")
				If lProcessado
					
					FErase("\TSMStartImp\PROCESSED\"+aXml[nX][1])
					FRename("\TSMStartImp\RECEIVE\"+aXml[nX][1],"\TSMStartImp\PROCESSED\"+aXml[nX][1])
							
					If FClose(nLockXml)					
						If File (cLockXml)				
							FErase(cLockXml)
						EndIf
					EndIf
	
			      /*____________________________
					Remove o semaforo de execucao  
					____________________________*/
			
					oXml := Nil
					DelClassIntF()
				EndIf			
	        EndIf
		EndIf
	  	
	  	//Quando houver muitos arquivos o interessante é não
	  	//processar todos de uma unica vez por conta de
	  	//estouro de memoria.
	  	If nX == 400
	  		Exit
	  	EndIf
	EndIf
  	  	
Next nX

SetVarNameLen(nLenVar)

//Apaga os arquivos .LCK que nao conseguiram apagar anteriormente.
Sleep(4000)
cLocal		:= "\TSMStartImp\Receive\"
aFileLck	:= Directory(cLocal+"*.LCK")
If Len(aFileLck) > 0
	For nX := 1 To Len(aFileLck)
		FErase(cLocal + aFileLck[nX][1])
	Next nX
EndIf

aFiliais := {} //Zera array das filiais

Conout('Final '+Time())

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} LjTSMStartDir
Funcao de criacao dos diretorios da rotina de importacao generica

@author	Totvs Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------             
Function LjTSMStartDir()

//Cria os diretórios de controle de Importação                            
MakeDir("\TSMStartImp\")
MakeDir("\TSMStartImp\Receive")
MakeDir("\TSMStartImp\Send")
MakeDir("\TSMStartImp\Processed")
MakeDir("\TSMStartImp\Processed\Error")
MakeDir("\TSMStartImp\Layout")

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} LjTsmAuto
Rotina automatica - XML

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCompany]],caractere,Empresa             
@param		[cBranch],caractere,Filial            
@param		[cVersao],caractere,Versao           
@param		[cID],caractere,ID               
@param		[Objeto XML],Objeto,Objeto XML      
/*/
//-------------------------------------------------------------------

Function LjTsmAuto(cCompany,cBranch,cVersao,cID,oXML,cXmlBranch)

Local cRotina  := "" //Rotina a ser executada
Local cRotAuto := "" //Rotina a ser executada automaticamente
Local cIdItem  := "" //Id do item 
Local lErroXml := .F. //Variavel de retorno do xml
Local lAutoMs  := .F. //Variavel para saber se executa automatico ou nao
Local aParam   := {} //Array dos dados
Local bError   := ErrorBlock({|o| lErroXml:=.T.,Aviso(cCompany,cBranch,cID,"Exception",cRotina,"XML definition error: "+o:Description,cIdItem),IIf(!IsBlind(),.T.,MS_QUIT())}) //Bloco de codigo
Local nX       := 0 //Variavel de loop
Local nY       := 0 //Variavel de loop
Local nZ       := 0 //Variavel de loop
Local nParam   := 0 //Numero do parametro
Local nXml     := 0 //Numero do xml
Local nMaxXml  := 0 //Valor maximo do xml
Local nTry	   	 := 0 //Controle de erro
Local oAuto    := Nil //Recebe o xml
Local cPrtBranch := "" // Filial da RMS convertida para o Protheus
Local lLoja210 := .T. //Verifica se cadastra ou nao o SLK
Local lContinue := .F. //Variavel para saber se continua com o processamento ou nao

PRIVATE lMsErroAuto    := .F.

/*___________________________________________________
Verifica o numero de rotinas automaticas a processar 
____________________________________________________*/

Begin Sequence
nMaxXml := IIf(ValType(oXml:_MsDoc:_Message:_TSM_AUTO)=="A",Len(oXml:_MsDoc:_Message:_TSM_AUTO),1)
End Sequence

/*___________________________________________________
Loop quando ha mais de uma rotina para sincronizar                      
___________________________________________________*/

For nXml := 1 To nMaxXml
	Begin Sequence
	aParam := {}
	
	If ValType(oXml) == "O"
		lContinue := .T.
	Else
		lContinue := .F.
	EndIf
	
	If lContinue
		If nMaxXml == 1
			oAuto := oXml:_MsDoc:_Message:_TSM_AUTO
		Else
			oAuto := oXml:_MsDoc:_Message:_TSM_AUTO[nXml]
		EndIf
	EndIf
	/*__________________________________
	Identificacao da Rotina automatica
	__________________________________*/
	If lContinue
		cIdItem  := oAuto:_Identifier:Text
		cRotAuto := oAuto:_RoutineCode:Text
		cRotina  := AllTrim(cRotAuto)
	EndIf
	
	/*___________________________________________
	Analisa os parametros da rotina automatica 
	___________________________________________*/
	If lContinue
		For nX := 1 To Len(oAuto:_Parameters:_ParametersCollection)
		    aadd(aParam,{})
		    If SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_DataType:Text,1,1) == "A"
		    	If AllTrim(cVersao) == "1.0.2" .And. SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_FormatType:Text,1,1) == "A"
		    		If ValType(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection) == "A"	    		
			    		For nZ := 1 To Len(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection)
				    		nParam := Len(aParam)
				    		aadd(aParam[nParam],{})		    		
					   		For nY := 1 To Len(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection[nZ]:_DATA)
					   			aadd(Atail(aParam[nParam]),{oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection[nZ]:_Data[nY]:_FieldName:Text,;
					   								LjTSMAutoConv(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection[nZ]:_Data[nY]:_FieldData:Text,SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection[nZ]:_Data[nY]:_FieldType:Text,1,1)),;
					   								Nil})
					   		Next nY	    		
			    		Next nZ
			    	Else
			    		nParam := Len(aParam)
			    		aadd(aParam[nParam],{})		    	
						For nY := 1 To Len(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_DATA)
				   			aadd(Atail(aParam)[1],{oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldName:Text,;
					   								LjTSMAutoConv(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldData:Text,SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldType:Text,1,1)),;
					   								Nil})
					 	Next nY	    		
			    	EndIf
		    	Else
			   		For nY := 1 To Len(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_DATA)
			   			aadd(Atail(aParam),{oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldName:Text,;
			   								LjTSMAutoConv(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldData:Text,SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_DataCollection:_Data[nY]:_FieldType:Text,1,1)),;
			   								Nil})
			   		Next nY
			   	EndIf
			Else
		   		Atail(aParam) := LjTSMAutoConv(oAuto:_Parameters:_ParametersCollection[nX]:_DataValue:Text,SubStr(oAuto:_Parameters:_ParametersCollection[nX]:_DataType:Text,1,1))
			EndIf
		Next nX
	EndIf
	/*____________________________
	Tratamento de erro no parser
	____________________________*/

	End Sequence
	ErrorBlock(bError)	

	/*____________________________
	Chamada da rotina automatica
	____________________________*/ 
	
	// Abrir somente na primeira leitura daquele XML
	If nXml = 1 .AND. lContinue
		RpcSetType ( 3 )
		PREPARE ENVIRONMENT EMPRESA cCompany FILIAL cBranch
		cAlias:= ''
	
		cPrtBranch := LjRmsDPFilial(cXmlBranch)
	
		If cBranch <> cPrtBranch .AND. Len(Alltrim(cPrtBranch)) > 0 
			RESET ENVIRONMENT
			RpcSetType( 3 )
			PREPARE ENVIRONMENT EMPRESA cCompany FILIAL cPrtBranch
		EndIf
	EndIf
	
	If lContinue
		Do Case
			Case cRotina == "LOJA210" //Codigo de Barras
				cAlias:='SLK'
				nIndex:=1
				
				//Corrige os espacos em branco dos codigos
				aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='LK_CODBAR'})][2] := PadR(AllTrim(aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='LK_CODBAR'})][2]),Len(CriaVar('LK_CODBAR',.F.)),'')
				aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='LK_CODIGO'})][2] := PadR(AllTrim(aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='LK_CODIGO'})][2]),Len(CriaVar('LK_CODIGO',.F.)),'')
							
				cChave:= XFilial(cAlias) + aParam[1][Ascan(aParam[1],{|j|ALLTRIM(j[1])=='LK_CODBAR'})][2]
			Case cRotina == "MATA010"  //Produtos						
				cAlias:='SB1'
				nIndex:=1			
	
				//Corrige os espacos em branco dos codigos
				aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='B1_COD'})][2] := PadR(AllTrim(aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='B1_COD'})][2]),Len(CriaVar('B1_COD',.F.)),'')
				
				cChave:= XFilial(cAlias) + aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='B1_COD'})][2]                                                                                                                                                
			Case cRotina == "MATA030" //Clientes
				cAlias:='SA1'       
				nIndex:=1	
				
				//Corrige os espacos em branco dos codigos
				aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_COD'})][2] := PadR(AllTrim(aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_COD'})][2]),Len(CriaVar("A1_COD",.F.)),'')
				aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_LOJA'})][2] := PadR(AllTrim(aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_LOJA'})][2]),Len(CriaVar("A1_LOJA",.F.)),'')
									
				cChave:= XFilial(cAlias) + aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_COD'})][2] + aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='A1_LOJA'})][2]
			Case cRotina == "MATA040" //Vendedores
				cAlias:='SA3'       
				nIndex:=1						
				cChave:= XFilial(cAlias)+ALLTRIM(aParam[1][Ascan(aParam[1],{|j|ALLTRIM(j[1])=='A3_COD'})][2])
			Case 	cRotina == "MATA080" //TES
				cAlias:='SF4'       
				nIndex:=1						
				cChave:= XFilial(cAlias)+ALLTRIM(aParam[1][Ascan(aParam[1],{|j|ALLTRIM(j[1])=='F4_CODIGO'})][2])
		EndCase
	
		//Chama a rotina para deletar o registro na tabela.
		//Se o campo D_E_L_E_T_ vir como 1 entao e para deletar
		If Ascan(aParam[1],{|j|AllTrim(j[1])=='D_E_L_E_T_'}) > 0 .AND.;
		   aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1]) == 'D_E_L_E_T_'})][2] == 1
		   CoNout('1 - Encontrou o campo D_E_L_E_T_ e o campo esta com valor de 1')
			If LjDelReg(cChave, cAlias, nIndex)
				LjTsmMsg(cCompany,cBranch,cID,"Success",cRotina,"Exclusão do registro realizada com sucesso!",cIdItem,.F.) //"Exclusão do registro realizada com sucesso!"			
			Else
				LjTsmMsg(cCompany,cBranch,cID,"Exception",cRotina,"Não foi possível fazer a exclusão do registro!",cIDItem,.F.) //"Não foi possível fazer a exclusão do registro!"
			EndIf			
		Else
			If cRotina == "LOJA210"
				dbSelectArea("SB1")
				SB1->(dbSetOrder(1))
				If SB1->(dbSeek(xFilial('SB1')+aParam[1][Ascan(aParam[1],{|j|AllTrim(j[1])=='LK_CODIGO'})][2]))
					lLoja210 := .T.
				Else
					lLoja210 := .F.
				EndIf		
			Else
				lLoja210 := .T.	
			EndIf
		
		
			If !Empty(cAlias) .AND. lLoja210
				dbselectArea(cAlias)
				(cAlias)->(dbsetorder(nIndex))
				(cAlias)->(dbgotop())
				lSeek:= (cAlias)->(Dbseek(cChave))
				
				If lSeek
					aParam[2]:= 4 //nOpc:= Alteração
				Else
					aParam[2]:= 3 //nOpc:= Inclusão
				EndIf
			EndIf
		
			/*____________________________
			Chamada da rotina automatica
			____________________________*/
			
			If !lErroXml .AND. lLoja210
				If FindFunction(cRotina) .And. !Empty(aParam)
					LjTsmAutoExec(cCompany,cBranch,cID,cIdItem,cRotina,aParam,cPrtBranch)
				Else		
					LjTsmMsg(cCompany,cBranch,cID,"Exception",cRotina,STR0001,cIDItem) //"A rotina automatica não foi encontrada ou os parametros não foram informados" 
				EndIf
			EndIf
		EndIf
	EndIf
Next nXml
ErrorBlock(bError)
Return(lAutoMs)

//-------------------------------------------------------------------------------------------
/*/{Protheus.doc} LjTsmAutoConv
Rotina de conversao de tipo

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cValor],caractere,Valor de partida
@param		[cTipo],caractere,Tipo,"N" - Numerico | "C" - Caracter | "D" - Data |"L" - Logico  

@return		xValor,Valor convertido
/*/
//--------------------------------------------------------------------------------------------

Static Function LjTsmAutoConv(cValor,cTipo)

Local xValor := cValor //Valor do parametro

Default cTipo := ''

Do Case 
	Case cTipo == "N"
		xValor := Val(cValor)
	Case cTipo == "D"
		xValor := Stod(cValor)
	Case cTipo == "L"
		If SubStr(cValor,1,1) == "."
			xValor := &(cValor)
		Else
			If cValor == "T"
				xValor := .T.
			Else
				xValor := .F.
			EndIf
		EndIf
EndCase

Return(xValor)

//-------------------------------------------------------------------------------------------
/*/{Protheus.doc} LjTsmAutoExec
Execucao da rotina automatica

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCompany],caractere,Empresa                                         
@param		[cBranch],caractere,Filial                                          
@param		[cID],caractere,ID de identificacao do documento               
@param		[cIDItem],caractere,ID de identificacao do item                    
@param		[cRotina],caractere,Rotina                                       
@param		[aParam],caractere,Parametros                                

/*/
//--------------------------------------------------------------------------------------------

Function LjTsmAutoExec(cCompany,cBranch,cID,cIDItem,cRotina,aParam)

Local bExecute := Nil //Bloco de codigo
Local cExecute := "" //Execute
Local cErro    := "" //Codigo do erro
Local aErro    := {} //Array para retorno do erro
Local nX       := 0 //Variavel de loop
Local lPrepare := .F. //Inicializa ambiente
Local nHandle  := 0 //Arquivo
Local x := 0 //Variavel de loop
Local y := 0 //Variavel de loop

PRIVATE lMsErroAuto    := .F.
PRIVATE lAutoErrNoFile := .T.
PRIVATE aVariables     := {}
PRIVATE aRotina		  := {} //compatibilidade com MVC do código de barras
PRIVATE aBotoes		  := {} //compatibilidade com Rotina de gravação de Preços
PRIVATE MsGetDados	  	
PRIVATE cB1_CODTRIB	  := ''
PRIVATE cB1_TIPOTRI	  := ''

PRIVATE INCLUI := .T.		// Loja210 - Código de Barras
PRIVATE ALTERA := .F.		// Loja210 - Código de Barras

Default cCompany := ''
Default cBranch := ''
Default cID := ''
Default cIDItem := ''
Default cRotina := ''
Default aParam := {}


If AllTrim(Upper(cRotina)) $ 'MATA010' //Atualização de produtos
	
	For x:=1 to len(aParam)
		If ValType(aParam[x])=='A'
			nPos:= Ascan(aParam[x],{|j|AllTrim(j[1])=='B1_CODTRI'})
			If nPos>0
				cB1_CODTRIB:= cValToChar(aParam[x][nPos][2])
				aDel(aParam[x],nPos)					
				aSize(aParam[x],Len(aParam[x])-1)
				Exit
			EndIf					
    	EndIf
	Next
	   
	For x:=1 to Len(aParam)
		If ValType(aParam[x])=='A'
			nPos:= Ascan(aParam[x],{|j|AllTrim(j[1])=='B1_TIPOTRI'})
			If nPos>0
				cB1_TIPOTRI:= cValToChar(aParam[x][nPos][2])
				aDel(aParam[x],nPos)					
				aSize(aParam[x],Len(aParam[x])-1)
				Exit
			EndIf
		EndIf					
	Next
EndIf	

aVariables := aClone(aParam)

/*________________________________________
Montagem da chamada da rotina automatica                                
________________________________________*/

For nX := 1 To Len(aVariables)
	cExecute += ",aVariables["+StrZero(nX,2)+"]"
Next nX

If cRotina == "MATA010"
	LjIncProdManu(aVariables)
	
	If !Empty(aVariables[1][1][2])
		dbSelectArea("SB0")
		dbSetOrder(1)
		If !MsSeek(Space(FWSizeFilial(cBranch)) + aVariables[1][1][2])
			LjGrvTrib(aVariables)
		EndIf
	EndIf
	
	Return(Nil)
ElseIf cRotina == "LOJA210"
	LjIncSlk(aVariables)
	Return(Nil)
Else
	cExecute := cRotina+"("+SubStr(cExecute,2)+")"
EndIf

bExecute := &("{|| "+cExecute+"}")

/*_____________________________
//Chamada da rotina automatica  
_____________________________*/
Eval(bExecute)

/*________________________________________
Tratamento de erro da rotina automatica                                 
________________________________________*/

If lMsErroAuto

	If !File(FILE_ERROR_NAME)
		nHandle	:= FCreate(FILE_ERROR_NAME,0)
	Else 
		nHandle	:= FOpen(FILE_ERROR_NAME,2)
	EndIf

	cErro:= ''
	aErro := GetAutoGRLog()

	For nX := 1 To Len(aErro)
		cErro += aErro[nX] + CRLF
	Next nX

	FSEEK(nHandle,0,2)
	FWRITE(nHandle,cErro)
	fClose(nHandle)
	
	CoNout(cErro)
	
	LjTsmMsg(cCompany,cBranch,cID,"Exception",cRotina,cErro,cIdItem)
	
	//Log	
	LjGrvLog( cRotina, cErro, Nil )
Else
	LjTsmMsg(cCompany,cBranch,cID,"Success",cRotina,STR0002,cIdItem,.F.) //"Rotina automatica processada com sucesso"

	If AllTrim(Upper(cRotina))=='MATA010' //Atualização de produtos
		
		For x:=1 To Len(aParam)
			If ValType(aParam[x])=='A'

				cProduto	:= AllTrim(aParam[X][Ascan(aParam[x],{|j|AllTrim(j[1])=='B1_COD'})][2])
				cCampo 	:= 'B0_PRV'+cValToChar(Val(SUPERGETMV('MV_TABPAD',.F.,'1')))
			
				dbSelectArea('SB1')
				dbSetOrder(1)
				
				If SB1->(dbSeek(Xfilial('SB1')+cProduto))

					dbSelectArea('SB0')

					SB0->(dbsetorder(1))	
					SB0->(dbgotop())
					lSeek:= (SB0->(dbSeek(Xfilial('SB0')+cProduto)))

					RecLock("SB0",!lSeek)
					FieldPut(FieldPos('B0_COD'),cProduto)
					FieldPut(FieldPos('B0_CODTRIB'),cB1_CODTRIB)
					FieldPut(FieldPos('B0_TIPOTRI'),cB1_TIPOTRI)

					// Grava como valor zero, mas quem faz o papel
					// de alteração de preços é o SB0 no TSM_SYNC.
					If (aParam[2]==3) //Inclusão
						If FieldPos(cCampo)>0
							FieldPut(FieldPos(cCampo),0)
						EndIf
					EndIf
					MsUnlock()						

					//Grava tributacao da RMS
					LjTsGrvTribu(cB1_CODTRIB,cB1_TIPOTRI,SB1->B1_PICM)					
				EndIf
			EndIf
		Next	
	EndIf
EndIf

Return(Nil)

//-------------------------------------------------------------------------------------------
/*/{Protheus.doc} LjTsmMsg
Funcao de criacao do XML de controle de aviso

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCompany],caractere,Codigo da Empresa
@param		[cBranch],caractere,Codigo da filial
@param		[cID],caractere,ID
@param		[cType],caractere,Tipo de aviso 
@param		[cRotina],caractere,Codigo da Rotina
@param		[cMensagem],caractere,Mensagem de aviso
@param		[cIDMsg],caractere,Id do item da mensagem
@param		[lShowMsg],logico,indica se exibe a mensagem em tela
/*/
//--------------------------------------------------------------------------------------------

Function LjTsmMsg(cCompany,cBranch,cID,cType,cRotina,cMensagem,cIDMsg,lShowMsg)

Local aMsgXml  := {} //Array de mensagens do xml
Local nX       := 0 //Variavel de loop
Local nXml     := 0 //Numero do xml
Local cXml     := "" //cXml
Local cRetorno := "" //Variavel de retorno

Default cCompany := ""
Default cBranch := ""
Default cID := ""
Default cType := ""
Default cRotina := ""
Default cMensagem := ""
Default cIDMsg 	:= ""
Default lShowMsg 	:= .T.

aadd(aMsgXml,'<?xml version="1.0" encoding="ISO-8859-1" ?>')
aadd(aMsgXml,'<MsDoc>')
aadd(aMsgXml,'<GlobalDocumentFunctionCode>MS_RETURN</GlobalDocumentFunctionCode> ')
aadd(aMsgXml,'<DocVersion>1.01.001</DocVersion> ')
aadd(aMsgXml,'<DocDateTime>'+Dtoc(MsDate())+' '+Time()+'</DocDateTime>')
aadd(aMsgXml,'<DocIdentifier>'+cID+'</DocIdentifier>')
aadd(aMsgXml,'<DocCompany>'+cCompany+'</DocCompany>')
aadd(aMsgXml,'<DocBranch>'+cBranch+'</DocBranch>')
aadd(aMsgXml,'<Message>')
aadd(aMsgXml,'<ReturnMsg>')
aadd(aMsgXml,'<Identifier>'+cIDMsg+'</Identifier>')
aadd(aMsgXml,'<MessageType>'+cType+'</MessageType>')
aadd(aMsgXml,'<FunctionCode>'+cRotina+'</FunctionCode>')
aadd(aMsgXml,'<MsgDescription><![CDATA['+cMensagem+']]></MsgDescription>')
aadd(aMsgXml,'</ReturnMsg>')
aadd(aMsgXml,'</Message>')
aadd(aMsgXml,'</MsDoc>')

For nX := 1 To Len(aMsgXml)
	cRetorno += aMsgXml[nX]+CRLF
Next nX

cXml := "\TSMStartImp\SEND\"+SX6->(CriaTrab(,.F.))+".xml"
If (nXml := FCreate(cXml,1)) > 0
	FWrite(nXml,cRetorno,Len(cRetorno))
	FClose(nXml)
EndIf

If !IsBlind() .and. lShowMsg
	Aviso(STR0003,cMensagem,{STR0004}) //"Atenção" # "Ok" 
EndIf

Return(.T.)

//-------------------------------------------------------------------------------------------
/*/{Protheus.doc} LjTsmSync
Importação de tabelas - XML

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCompany]],caractere,Empresa             
@param		[cBranch],caractere,Filial            
@param		[cVersao],caractere,Versao           
@param		[cID],caractere,ID               
@param		[Objeto XML],Objeto,Objeto XML 
/*/
//--------------------------------------------------------------------------------------------

Function LjTsmSync(cCompany,cBranch,cVersao,cID,oXML,cXMLBranch)

Local aRecord  := {} //Registros
Local cTabela  := "" //Nome da tabela
Local cIdItem  := "" //Codigo do item
Local lErroXml := .F. //Retorno do xml
Local bError   := ErrorBlock({|o| lErroXml := .T.,LjTSMmsg(cCompany,cBranch,cID,"Exception","TSM_SYNC","XML definition error: "+o:Description,cIDItem),IIf(!IsBlind(),.T.,MS_QUIT())}) //Bloco de codigo 
Local nX       := 0 //Variavel de loop
Local nY       := 0 //Variavel de loop
Local nXml     := 0 //nXml
Local nMaxXml  := 1 //nMaxXml
Local lSb0		 := .T. //Verifica se continua com a gravacao da SB0 ou nao
Local lContinue := .F. //Variavel para saber se continua com o processamento ou nao

PRIVATE oSync     //Retorno do xml
PRIVATE lMsErroAuto    := .F.

Default cCompany := ""
Default cBranch := ""
Default cVersao := ""
Default cID := ""

/*_____________________________________________
Verifica o numero de tabelas para sincronizar                           
_____________________________________________*/

Begin Sequence
nMaxXml := IIf(ValType(oXml:_MsDoc:_Message:_TSM_SYNC)=="A",Len(oXml:_MsDoc:_Message:_TSM_SYNC),1)
End Sequence

/*___________________________________________________
Loop quando ha mais de uma tabela para sincronizar                      
__________________________________________________*/ 

For nXml := 1 To nMaxXml
	aRecord := {}
	cTabela := ""
	Begin Sequence
	
	If ValType(oXml) == "O"
		lContinue := .T.
	Else
		lContinue := .F.
	EndIf	
	
	If lContinue
	
		If nMaxXml == 1
			oSync := oXml:_MsDoc:_Message:_TSM_SYNC
		Else
			oSync := oXml:_MsDoc:_Message:_TSM_SYNC[nXml]
		EndIf	
	
		/*_________________________________________
		Identificação da tabela de importação 
		_________________________________________*/ 
		
		cTabela := oSync:_TableAlias:Text
		cIdItem := oSync:_Identifier:Text
	
		/*_________________________________________
		Identificação dos registros de importação                               
		_________________________________________*/ 
	
		If ValType(oSync:_TableRecord)=="A"
			For nX := 1 To Len(oSync:_TableRecord)
				aadd(aRecord,{})
				aadd(aRecord[nX],{})
				aadd(aRecord[nX],{})
				aadd(aRecord[nX][1],"")
				aadd(aRecord[nX][1],"")
				aadd(aRecord[nX][1],"")		
				aRecord[nX][1][1] := Val(oSync:_TableRecord[nX]:_UniqueKey:_OrderKey:TEXT)
				aRecord[nX][1][2] := oSync:_TableRecord[nX]:_UniqueKey:_Key:TEXT
				If Type("oSync:_TableRecord[nX]:_OperationType")=="U"
					aRecord[nX][1][3] := 1
				Else
					aRecord[nX][1][3] := Val(oSync:_TableRecord[nX]:_OperationType)
				EndIf			
				For nY := 1 To Len(oSync:_TableRecord[nX]:_DataItem:_Data)
					aadd(aRecord[nX][2],{oSync:_TableRecord[nX]:_DataItem:_Data[nY]:_FieldName:TEXT,;
											oSync:_TableRecord[nX]:_DataItem:_Data[nY]:_FieldData:TEXT})
				Next nY
			Next nX
		Else
			nX := 1
			aadd(aRecord,{})
			aadd(aRecord[nX],{})
			aadd(aRecord[nX],{})
			aadd(aRecord[nX][1],"")
			aadd(aRecord[nX][1],"")
			aadd(aRecord[nX][1],"")		
			
			aRecord[nX][1][1] := Val(oSync:_TableRecord:_UniqueKey:_OrderKey:TEXT)
			aRecord[nX][1][2] := oSync:_TABLERECORD:_UNIQUEKEY:_KEY:TEXT
			
			If Type("oSync:_TableRecord[nX]:_OperationType")=="U"
				aRecord[nX][1][3] := 1
			Else
				aRecord[nX][1][3] := Val(oSync:_TableRecord[nX]:_OperationType)
			EndIf	
	
			For nY := 1 To Len(oSync:_TableRecord:_DataItem:_Data)
				aadd(aRecord[nX][2],{oSync:_TableRecord:_DataItem:_Data[nY]:_FieldName:TEXT,;
										oSync:_TableRecord:_DataItem:_Data[nY]:_FieldData:TEXT})					
			Next nY
			
		EndIf
		
	EndIf
	/*________________________________
	Tratamento de erro no parser                                            
    ________________________________*/
    
	End Sequence
	ErrorBlock(bError)
	
	If nXml = 1 .AND. lContinue
		RpcSetType ( 3 )
		PREPARE ENVIRONMENT EMPRESA cCompany FILIAL cBranch
		cAlias:= ''
	
		cPrtBranch := LjRmsDPFilial(cXmlBranch)
	
		If cBranch <> cPrtBranch .AND. Len(Alltrim(cPrtBranch)) > 0 
			RESET ENVIRONMENT
			RpcSetType( 3 )
			PREPARE ENVIRONMENT EMPRESA cCompany FILIAL cPrtBranch
		EndIf
		
		//Adiciona as filiais em um array
		aAdd(aFiliais,cPrtBranch)
		
	EndIf	

	If lContinue
		If AllTrim(cTabela) == "SB0"
			dbSelectArea("SB1")
			SB1->(dbSetOrder(1))
			If SB1->(dbSeek(xFilial('SB1') + PadR(AllTrim(aRecord[1][2][2][2]),Len(CriaVar('B1_COD',.F.)),'')))
				lSb0 := .T.
			Else
				lSb0 := .F.
			EndIf		
		Else
			lSb0 := .T.
		EndIf
	
	    /*________________________________
	
		Chamada da rotina de importação 
	    ________________________________*/
	    
		If !lErroXml .AND. lSb0
			If !Empty(aRecord) .And. !Empty(cTabela)
				LjTsmAutoSync(cCompany,cBranch,cID,cIdItem,cTabela,aRecord,cXmlBranch,cPrtBranch)
			Else
				LjTSMmsg(cCompany,cBranch,cID,"Exception","TSM_SYNC",STR0005,cIdItem) //"Não há registros a serem importados"
			EndIf
		EndIf
	EndIf
	
Next nXml
ErrorBlock(bError)
Return(Nil)

//-------------------------------------------------------------------------------------------

/*/{Protheus.doc} LjTsmAutoSync
Execucao da importação automatica

@author	Totvs Varejo
@since		08/04/2014
@version	11

@param		[cCompany],caractere,Empresa                                         
@param		[cBranch],caractere,Filial                                          
@param		[cID],caractere,ID de identificacao do documento               
@param		[cIDItem],caractere,ID de identificacao do item                    
@param		[cTabela],caractere, Tabela
@param		[aRecord],Array, Registros
				[x][1][1]: ParamN1: Ordem de pesquisa  
				[x][1][2]: ParamC2: Chave de pesquisa 
				[x][2][y][1]:ParamC3: Nome do campo  
				[x][2][y][2]:ParamC4: Conteudo do campo  
/*/
//--------------------------------------------------------------------------------------------

Function LjTsmAutoSync(cCompany,cBranch,cID,cIdItem,cTabela,aRecord,cXMLBranch,cPrtBranch)

Local nX       := 0 //Variavel de loop
Local nY       := 0 //Variavel de loop
Local nZ       := 0 //Variavel de loop
Local nA	   := 0 //Variavel de loop
Local nI	   := 0 //Variavel de loop
Local aStru    := {} //Array da estrutura
Local lFilial  := .F. //Filial
Local lPrepare := .F. //Prepare
Local lOk      := .F. //lOk
Local bError	 := Nil //Bloco de codigo
Local lError	 := .F. //Se deu erro volta .T.
Local cBranchAnt := cBranch  // Filial anterior
Local aArea		:= {} //Armazenar area
Local cCodTrib	:= "" //Codigo tributacao
Local cTipoTri	:= "" //Tipo tributacao
Local cQuery		:= "" //query
Local cAliasSB0	:= GetNextAlias()	//Alias da tabela SB0
Local lContinue	:= .F. //Validacao para pesquisa sem filial


Default cCompany := ""
Default cBranch := ""
Default cID := ""
Default cIdItem := ""
Default cTabela := ""
Default aRecord := {}
Default cXmlBranch := ""
Default cPrtBranch := ""

/*____________________
Abertura do ambiente                                                   
_____________________*/

DbSelectArea(cTabela)
DbSetOrder(1)
If Len(Alltrim(xFilial(cTabela))) = 0  //Acesso Compartilhado
	cPrtBranch := xFilial(cTabela)
EndIf	

cBranch := cPrtBranch	

/*__________________________
Verifica se a tabela existe                                             
__________________________*/
	
dbSelectArea("SX2")
dbSetOrder(1)
If MsSeek(cTabela)
	bError := ErrorBlock({|e| lError := .T., MsgAlert( e:Description )})

	BEGIN SEQUENCE
	Begin Transaction

	/*__________________________
	Atualizacao da tabela                                                   
	__________________________*/
	
	dbSelectArea(cTabela)
	aStru := (cTabela)->(dbStruct())
	lFilial := aScan(aStru,{|x| AllTrim(x[1]) == PrefixoCpo(cTabela)+"_FILIAL"})<>0
	nPos	:= aScan(aStru,{|x| AllTrim(x[1]) == PrefixoCpo(cTabela)+"_FILIAL"})
	
	For nX := 1 To Len(aRecord)
		lOk := .T.
		dbSetOrder(aRecord[nX][1][1])
		
		If cTabela == "SB0"
			/* Busca apenas pelo código do produto */
			lContinue := MsSeek(Space(FWSizeFilial(cBranch)) + aRecord[nX][1][2])
		EndIf
		
		If !lContinue
			/* Valida se o registro já existe para a filial informada */
			lContinue := MsSeek(PadR(cBranch,TamSx3(PrefixoCpo(cTabela)+"_FILIAL")[1]) + aRecord[nX][1][2])
		EndIf 
		
		If lContinue 
			If aRecord[nX][1][3]<>2
				RecLock(cTabela,.F.)
				
				If cTabela == "SB0" .AND. Empty(SB0->B0_FILIAL)
					SB0->B0_FILIAL := cBranch
				EndIf
				
			Else
				lOk := .F.
			EndIf
		Else
			If aRecord[nX][1][3]<>3
				RecLock(cTabela,.T.)
				If lFilial
					FieldPut(FieldPos(PrefixoCpo(cTabela)+"_FILIAL"),IIF(Empty(cBranch),xFilial("SB0"),cBranch))
				EndIf
			Else
				lOk := .F.
			EndIf
		EndIf
		
		If lOk
			For nY := 1 To Len(aRecord[nX][2])
				If At( "_FILIAL", Alltrim(aRecord[nX][2][nY][1]) ) = 0
					nZ := aScan(aStru,{|x| AllTrim(x[1]) == Alltrim(aRecord[nX][2][nY][1])})
					If nZ <> 0
						FieldPut(FieldPos(Alltrim(aRecord[nX][2][nY][1])),LjTSMAutoConv(Alltrim(aRecord[nX][2][nY][2]),aStru[nZ][2]))
						
						/* Validacao para recuperar os valores CODTRIB e TIPOTRI ja inseridos e alimentar nos novos registros da tabela para o mesmo codigo de produto */
				   		If cTabela == "SB0" .AND. At( "_COD", Alltrim(aRecord[nX][2][nY][1]) ) > 0 .AND. ;
				   			Empty(SB0->B0_CODTRIB) .AND. Empty(SB0->B0_TIPOTRI)
				   		
				   			If Len(aFiliais) > 0 .AND. aFiliais[1] <> cBranch
				   				
				   				aArea := SB0->(GetArea())
				   				
				   				//Recupera as informções B0_CODTRIB e B0_TIPOTRI das filiais anteriores inseridas
					   			For nI := 1 To Len(aFiliais)
					   				If MsSeek(PadR(aFiliais[nI],TamSx3("B0_FILIAL")[1]) + LjTSMAutoConv(Alltrim(aRecord[nX][2][nY][2]),aStru[nZ][2]) )
					   					If !Empty(SB0->B0_CODTRIB) .AND. !Empty(SB0->B0_TIPOTRI)
											cCodTrib := SB0->B0_CODTRIB
											cTipoTri := SB0->B0_TIPOTRI
											EXIT
					   					EndIf
					   				EndIf
					   			Next nI
					   			
			   					RestArea(aArea)
			   					//Salva no registro atual os valor B0_CODTRIB e B0_TIPOTRI recuperados
			   					If !Empty(cCodTrib) .AND. !Empty(cTipoTri) 
				   					SB0->B0_CODTRIB := cCodTrib
				   					SB0->B0_TIPOTRI := cTipoTri
				   				EndIf
				   			
				   			Else
				   				
				   				aArea := SB0->(GetArea())
				   				
				   				//Busca pelos campos B0_CODTRIB e B0_TIPOTRI dos produtos registrados
								cQuery := "SELECT B0_CODTRIB, B0_TIPOTRI " + ;
								          "FROM "+ RetSQLName("SB0") + ;
								          " WHERE B0_COD = " + LjTSMAutoConv(Alltrim(aRecord[nX][2][nY][2]),aStru[nZ][2])
								cQuery := ChangeQuery(cQuery)
								
								dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB0,.F.,.F.)
								
								RestArea(aArea)
								
								(cAliasSB0)->(dbGoTop())
								//Caso encontre algum resultado atualiza o registro atual 
								If (cAliasSB0)->(!Eof())
									SB0->B0_CODTRIB := (cAliasSB0)->B0_CODTRIB
									SB0->B0_TIPOTRI := (cAliasSB0)->B0_TIPOTRI															
								EndIf
								
								(cAliasSB0)->( dbCloseArea() )
								
				   			EndIf		
				   			
				   		EndIf						
						
		   			EndIf
		   		EndIf
		   		
			Next nY
		EndIf
		MsUnlock()
	Next nX	
	End Transaction
	
	END SEQUENCE
	
Else
	LjTSMmsg(cCompany,cBranch,cID,"Exception","TSM_SYNC",STR0007,cIdItem)  //"Tabela não encontrada"
	lError := .T.
EndIf
		
cBranch := cBranchAnt

If !(lError)
	LjTSMmsg(cCompany,cBranch,cID,"Success","TSM_SYNC",STR0006,cIdItem) //"Tabela sincronizada com sucesso" 
EndIf
	
Return(Nil)


//-------------------------------------------------------------------------------------------

/*/{Protheus.doc} LjTsGrvTribu
Grava tributação automatica

@author	Varejo
@since		08/04/2014
@version	11
@param		[cCodTri] Codigo da tributacao
@param		[cTipoTr] Tipo da tributacao
@param		[nAliquo] Aliquota de icms                                     
 
/*/
//--------------------------------------------------------------------------------------------
Static Function LjTsGrvTribu(cCodTri,cTipoTr,nAliquo)

Default cCodTri := ""
Default cTipoTr := ""
Default nAliquo := 0

If !Empty(cCodTri) .AND. !Empty(cTipoTr) 
	cCodTri := PadR(cCodTri,Len(CriaVar("MG5_CODTRI",.F.)),'')
	cTipoTr := PadR(cTipoTr,Len(CriaVar("MG5_TIPOTR",.F.)),'')
	dbSelectArea("MG5")
	MG5->(dbSetOrder(1)) //MG5_FILIAL+MG5_CODTRI+MG5_TIPOTR+MG5_ALIQUO
	If !MG5->(dbSeek(xFilial("MG5")+cCodTri+cTipoTr+Str(nAliquo,14,2)))
		RecLock("MG5",.T.)
		FieldPut(FieldPos('MG5_FILIAL'),xFilial('MG5'))
		FieldPut(FieldPos('MG5_CODIGO'),GETSXENUM("MG5","MG5_CODIGO"))
		FieldPut(FieldPos('MG5_CODTRI'),cCodTri)
		FieldPut(FieldPos('MG5_TIPOTR'),cTipoTr)
		FieldPut(FieldPos('MG5_ALIQUO'),nAliquo)
		MsUnlock()
		ConfirmSX8()
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LjRmsDPFilial
Funcao para pesquisar a filial de/para

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjRmsDPFilial(cFilRms)

Local cFilialPrt := '' //Variavel de retorno

Default cFilRms := ''

If !Empty(cFilRms)

	DbSelectArea("MGL")
	MGL->(dbSetOrder(3)) //MGL_FILIAL+MGL_FILRMS
	If MGL->(dbSeek(xFilial("MGL")+cFilRms))
		cFilialPrt := Alltrim(MGL->MGL_FILPRT)
	EndIf

EndIf

Return cFilialPrt

//-------------------------------------------------------------------
/*/{Protheus.doc} LjIncProdManu
Inclusao manual do cadastro de produto

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjIncProdManu(aProds)

Local nX := 0 //Variavel de loop
Local nOpc := 0 //Tipo de operacao
Local cTipo := PadR(AllTrim(aProds[1][Ascan(aProds[1],{|j|AllTrim(j[1])=='B1_TIPO'})][2]),Len(CriaVar('B1_TIPO',.F.)),'') //Tipo do produto
Local cUm := PadR(AllTrim(aProds[1][Ascan(aProds[1],{|j|AllTrim(j[1])=='B1_UM'})][2]),Len(CriaVar('B1_UM',.F.)),'') //Unidade de medida do produto
Local cLocal := PadR(AllTrim(aProds[1][Ascan(aProds[1],{|j|AllTrim(j[1])=='B1_LOCPAD'})][2]),Len(CriaVar('B1_LOCPAD',.F.)),'') //Local do produto

Default aProds := {}

If Len(aProds) > 0 .AND. Len(aProds[1]) > 0 
	
	//Valida se existe o tipo do produto
	If LjVldTipo(cTipo)
		//Valida se existe a unidade de medida
		If LjVldUm(cUm)
			//Valida se existe o local
			If LjVldLocal(cLocal)
		
				RecLock("SB1",IIF(aProds[2] == 4, .F., .T.))
				SB1->B1_FILIAL := xFilial("SB1")
				For nX := 1 To Len(aProds[1])
					FieldPut(FieldPos(aProds[1][nX][1]),aProds[1][nX][2])
				Next Nx 
				
				SB1->(MsUnlock())
			Else
				CoNout("Não existe o local de estoque cadastrado!")
			EndIf
		Else
			CoNout("Não existe a unidade de medida cadastrada!")
		EndIf
	Else
		CoNout("Não existe o tipo cadastrado!")
	EndIf
	
EndIf

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} LjImp
Funcao para caso de reprocessamento dos arquivos recebidos da RMS. 

@author	Varejo
@since		08/10/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjImp(cEmp,cFil)
Local nX := 0 //Variavel de loop

Default cEmp := ""
Default cFil := ""

StartJob("LjRmsImportaDados",GetEnvServer(),.F.,cEmp,cFil) //Executa o arquivo 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LjIncSlk
Inclusao manual do codigo de barra do produto

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjIncSlk(aSlk)

Local nX := 0 //Variavel de loop
Local nOpc := 0 //Tipo de operacao

Default aSlk := {}

If Len(aSlk) > 0 .AND. Len(aSlk[1]) > 0 
	
	RecLock("SLK",IIF(aSlk[2] == 4, .F., .T.))
	SLK->LK_FILIAL := xFilial("SLK")
	For nX := 1 To Len(aSlk[1])
		FieldPut(FieldPos(aSlk[1][nX][1]),aSlk[1][nX][2])
	Next Nx 
	
	SLK->(MsUnlock())
	
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldTipo
Valida se existe o tipo do produto

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function LjVldTipo(cTipo)

Local lRet := .F. //Variavel de retorno

Default cTipo := ""

dbSelectArea("SX5")
If SX5->(dbSeek(xFilial("SX5")+"02"+cTipo))
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldUm
Valida se existe a unidade de medida

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function LjVldUm(cUm)

Local lRet := .F. //Variavel de retorno

Default cUm := ""

dbSelectArea("SAH")
SAH->(dbSetOrder(1)) //AH_FILIAL+AH_UNIMED
If SAH->(dbSeek(xFilial("SAH")+cUm))
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldLocal
Valida se existe o local de estoque

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function LjVldLocal(cLocal)

Local lRet := .F. //Variavel de retorno

Default cLocal := ""

dbSelectArea("NNR")
NNR->(dbSetOrder(1)) //NNR_FILIAL+NNR_CODIGO
If NNR->(dbSeek(xFilial("NNR")+cLocal))
	lRet := .T.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldLocal
Valida se existe o local de estoque

@author	Varejo
@since		29/09/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjGrvTrib(aParam)

Local nX := 0 //Variavel de loop
Local cProduto := "" //Codigo do produto
Local cCampo := "" //Campo da B0

Default aParam := {}

For nX := 1 To Len(aParam)
	If ValType(aParam[nX])=='A'

		cProduto	:= PadR(AllTrim(aParam[nX][Ascan(aParam[nX],{|j|AllTrim(j[1])=='B1_COD'})][2]),Len(CriaVar('B1_COD',.F.)),'')
		cCampo 	:= 'B0_PRV'+cValToChar(Val(SUPERGETMV('MV_TABPAD',.F.,'1')))
	
		dbSelectArea('SB1')
		dbSetOrder(1)
		
		If SB1->(dbSeek(xFilial('SB1')+cProduto))
			dbSelectArea('SB0')

			SB0->(dbsetorder(1))	
			SB0->(dbgotop())
			lSeek:= (SB0->(dbSeek(Xfilial('SB0')+cProduto)))

			RecLock("SB0",!lSeek)			
			FieldPut(FieldPos('B0_COD'),cProduto)
			FieldPut(FieldPos('B0_CODTRIB'),cB1_CODTRIB)
			FieldPut(FieldPos('B0_TIPOTRI'),cB1_TIPOTRI)

			// Grava como valor zero, mas quem faz o papel
			// de alteração de preços é o SB0 no TSM_SYNC.
			If (aParam[2]==3) //Inclusão
				If FieldPos(cCampo)>0
					FieldPut(FieldPos(cCampo),0)
				EndIf
			EndIf
			MsUnlock()						

			//Grava tributacao da RMS
			LjTsGrvTribu(cB1_CODTRIB,cB1_TIPOTRI,SB1->B1_PICM)					
		EndIf
	EndIf
Next

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} LjDelReg
Deleta o registro do cAlias conforme o campo D_E_L_E_T_

@author	Varejo
@since		18/09/2015
@version	11
/*/
//-------------------------------------------------------------------
Function LjDelReg(cChave, cTab, nIndice)

Local aArea := GetArea()	//Guarda area 
Local lRet := .F. //Variavel de retorno

Default cChave := ""
Default cTab := ""
Default nIndice := 1

If !Empty(cChave) .AND. !Empty(cTab)
	CoNout('2 - Entrou para deletar o registro. Chave: ' + cChave + ' Tabela: ' + cTab + ' Indice: ' + AllTrim(Str(nIndice))) 	
	dbSelectArea(cTab)
	(cTab)->(dbSetOrder(nIndice))
	If (cTab)->(dbSeek(cChave)) 
		CoNout('3 - Encontrou o registro para deletar')
		RecLock(cTab,.F.)
		(cTab)->( DbDelete() )
		MsUnlock()
		lRet := .T.
		CoNout('4 - Encontrou o registro para deletar')						
	Else
		lRet := .F.
		CoNout('3 - Nao encontrou o registro para deletar')
	EndIf	
EndIf

RestArea(aArea)

Return lRet
