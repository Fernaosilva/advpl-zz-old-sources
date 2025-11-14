#INCLUDE "TURA006.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA006()

CADASTRO DE ENTIDADES ADICIONAIS - SIGATUR

@sample 	TURA006()admin
@return                             
@author  	Fanny Mieko Suzuki 
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Function TURA006()

Local oBrowse	:= Nil
 
 dbSelectArea('G3F')

// Cria o Browse 
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('G3F')
oBrowse:AddLegend	( "G3F_MSBLQL=='1'", "GRAY"  , STR0008 )// "Bloqueado"
oBrowse:AddLegend	( "G3F_MSBLQL=='2'", "GREEN" , STR0009 )// "Ativo"
oBrowse:SetDescription(STR0001) // "Cadastro de Entidades Adicionais"
oBrowse:Activate()

Return(.T.)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()

CADASTRO DE ENTIDADES ADICIONAIS - DEFINE MODELO DE DADOS (MVC) 

@sample 	TURA006()
@return  	oModel                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

// CRIA ESTRUTURA DO OBJETO
Local oModel
Local oStruG3F := FWFormStruct(1,'G3F',/*bAvalCampo*/,/*lViewUsado*/)
Local oStruG3G := FWFormStruct(1,'G3G',/*bAvalCampo*/,/*lViewUsado*/)

//oStruG3F:SetProperty('G3F_VALIDA',MODEL_FIELD_VALID,{|oModel| TR6VALIDA(oModel)/*:GetModel( 'G3FMASTER' ),oModel:GetModel( 'G3GDETAIL' )*/})

// CRIA OBJETO DO MODELO DE DADOS
oModel:= MPFormModel():New('TUR006',,{|oModel|TR6VALCHAV(oModel, oModel:GetModel( 'G3FMASTER' ),oModel:GetModel( 'G3GDETAIL' ))},/*CANCEL*/,/*CANCEL*/)
                                          
// ADICIONA AO MODELO ESTRUTURA DE FORMULÁRIO DE EDIÇÃO POR CAMPOS
oModel:AddFields('G3FMASTER',/*cOwner*/,oStruG3F,/*Criptog()*/,{|oModel|TR6VLSEG(oModel:GetModel( 'G3FMASTER' ))},/*bCarga*/)

// ADICIONA AO MODELO ESTRUTURA DE FORMULÁRIO DE EDIÇÃO DE GRID
oModel:AddGrid( 'G3GDETAIL', 'G3FMASTER', oStruG3G, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/,/*bPosValidacao*/ , /*BLoad*/ )

// Define a inserção de um item no grid como .F.
oModel:GetModel( 'G3GDETAIL' ):SetOptional( .T. )

// ALTERA PROPRIEDADE DO CAMPO PARA NÃO OBRIGATÓRIO
oStruG3G:SetProperty( 'G3G_CLIENT' ,	MODEL_FIELD_OBRIGAT,.F.)
oStruG3G:SetProperty( 'G3G_LOJA' , 	MODEL_FIELD_OBRIGAT,.F.)
oStruG3G:SetProperty( 'G3G_TIPO' , 	MODEL_FIELD_OBRIGAT,.F.)

// FAZ RELACIONAMENTO ENTRE COMPONENTES DO MODEL
oModel:SetRelation( 'G3GDETAIL', { { 'G3G_FILIAL', 'xFilial( "G3G" )' }, { 'G3G_CLIENT', 'G3F_CODCLI' },{ 'G3G_LOJA', 'G3F_LOJA' },{ 'G3G_TIPO', 'G3F_TIPO' } }, G3G->( IndexKey( 1 ) ) )// G3G_FILIAL+G3G_CLIENT+G3G_LOJA+G3G_TIPO

// ADICIONA A DESCRIÇÃO DO MODELO DE DADO
oModel:SetDescription(STR0001) // "Cadastro de Entidades Adicionais"

// ADICIONA A DESCRIÇÃO DO COMPONENTE DO MODELO DE DADOS
oModel:GetModel( 'G3FMASTER' ):SetDescription( STR0001 ) // "Cadastro de Entidades Adicionais"
oModel:GetModel( 'G3GDETAIL' ):SetDescription( STR0002 )// "Itens - Entidades Adicionais"

//oModel:SetPrimaryKey({})
//oModel:SetPrimaryKey( {'G3F_FILIAL', 'G3F_CODCLI', 'G3F_LOJA', 'G3F_TIPO'} )
oModel:SetPrimaryKey({"G3G_CLIENT","G3G_LOJA","G3G_TIPO","G3G_ITEM"})

oModel:GetModel("G3GDETAIL"):SetUniqueLine({"G3G_ITEM"})


Return(oModel)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()

CADASTRO DE ENTIDADES ADICIONAIS - DEFINE A INTERFACE DO CADASTRO (MVC) 

@sample 	TURA006()
@return   	oView                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

// CRIA ESTRUTURA A SER USADA NA VIEW
Local oView
Local oModel  	:= FWLoadModel('TURA006')
// CRIA OBJETO DE MODELO DE DADOS BASEADO NA MODELDEF
Local oStruG3F 	:= FWFormStruct(2,'G3F')
Local oStruG3G 	:= FWFormStruct(2,'G3G')

// REMOVE CAMPOS DO GRID
oStruG3G:RemoveField("G3G_CLIENT")
oStruG3G:RemoveField("G3G_LOJA")
oStruG3G:RemoveField("G3G_TIPO")

// CRIA OBJETO DA VIEW
oView:= FWFormView():New()

// DEFINE QUAL MODELO DE DADOS SERÁ UTILIZADO
oView:SetModel(oModel)

// ADICIONA VIEW DE CONTROLE DO TIPO FORMFIELDS
oView:AddField('VIEW_G3F', oStruG3F,'G3FMASTER')

// ADICIONA VIEW DE CONTROLE DO TIPO FORMGRID
oView:AddGrid(  'VIEW_G3G', oStruG3G, 'G3GDETAIL' )

// CRIA BOX HORIZONTAL
oView:CreateHorizontalBox( 'SUPERIOR', 40 )
oView:CreateHorizontalBox( 'INFERIOR', 60 )

// RELACIONA O ID DA VIEW COM BOX DE EXIBIÇÃO
oView:SetOwnerView( 'VIEW_G3F', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_G3G', 'INFERIOR' )

// CRIA BOTÃO PARA IMPORTAR ITENS NA TELA DO REGISTRO
oView:AddUserButton(STR0010, "", { |oView| TA006Impt(oView,oModel:GetModel( 'G3GDETAIL' ))},,,{MODEL_OPERATION_UPDATE}) // "Importa Itens"

Return(oView)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

CADASTRO DE ENTIDADES ADICIONAIS - DEFINE AROTINA (MVC) 

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	25/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}
Local aArea   := GetArea()

// ADICIONA MENU
ADD OPTION aRotina TITLE STR0003  ACTION 'PesqBrw' 			OPERATION 1  ACCESS 0 // "Pesquisar"
ADD OPTION aRotina TITLE STR0004  ACTION 'VIEWDEF.TURA006'	OPERATION 2  ACCESS 0 // "Visualizar"
ADD OPTION aRotina TITLE STR0005  ACTION 'VIEWDEF.TURA006'	OPERATION 3  ACCESS 0 // "Incluir"
ADD OPTION aRotina TITLE STR0006  ACTION 'VIEWDEF.TURA006'	OPERATION 4  ACCESS 0 // "Alterar"
ADD OPTION aRotina TITLE STR0007  ACTION 'VIEWDEF.TURA006'	OPERATION 5  ACCESS 0 // "Excluir"

RestArea(aArea)

Return(aRotina)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA006Impt(oView)

TELA DE IMPORTAÇÃO DE ARQUIVO DE ENTIDADE ADICIONAL  

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------

Static Function TA006Impt(oView, oModDet)

Local aArea      	:= GetArea()
Local cAlias   	:= GetNextAlias()	//Abre tabela qd utilizar query
Local cTitulo	   	:= STR0041 		// "Importação - Itens da Entidade Adicional"
Local lAchou		:= .F.				// Verifica se achou o registro da tela no arquivo de importação
Local lBloq   	:= .F.				// Bloquea não encontrados
Local lContinua  	:= .F.				// Verifica se importa ou não o Arquivo
Local aDados 	 	:= {} 				// Carrega o arquivo selecionado
Local aImport		:= {}				// Registros importados
Local aNImport	:= {}				// Registros não importados
Local aDelet		:= {}				// Registros excluidos
Local aBloq		:= {}				// Registros bloqueados
Local cLocal     	:= ""				// Caminho do Arquivo a ser importado
Local cCodCli	 	:= ""
Local cLoja 	 	:= ""
Local cFilG3F		:= ""
Local cCodCli		:= ""
Local cTipo		:= ""
Local cItem		:= ""
Local cDescr		:= ""
Local cTxtCsv		:= ""
Local cRootPath	:= GetSrvProfString("ROOTPATH","")+'\' // Caminho do Protheus_Data
Local cArquivo	:= ""
Local nHandCre 	:= 0
Local nHandOp		:= 0
Local nLength		:= 0
Local nI		 	:= 1
Local nX 		 	:= 1
Local nY			:= 1
Local nB		 	:= 1
Local nD		 	:= 1
Local nA			:= 1
Local lNImport	:= .F.
Local cData		:= Date()

Private oMark


// MONTA TELA DE PARAMETROS PARA IMPORTAÇÃO DE ARQUIVO
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0, 0 TO 180, 700 PIXEL

// CAMINHO DO ARQUIVO A SER IMPORTADO
@ 15, 15  Say    STR0011 	OF oDlg PIXEL // "Arquivo para Importação ? "
@ 15, 85  MsGet  oLocal Var cLocal Size 180, 10 OF oDlg PIXEL Valid(cLocal := Alltrim(cLocal))
@ 15, 270 BUTTON STR0015	SIZE 50, 12 ACTION (cLocal := cGetFile( "Arquivo CSV|*.csv|Arquivo TXT|*.txt", STR0016, 2, , .T., ,.F., .T. ) ) OF oDlg PIXEL Valid IIF(cLocal == "",cLocal := Space(50),) // "Procurar" / "Selecione o arquivo (.CSV ou .TXT)"

// INFORMA SE BLOQUEIA NÃO ENCONTRADOS
@ 35, 15 CheckBox olBloq Var lBloq Prompt STR0012  Size 150,9 Pixel Of oDlg // "Bloquear não encontrados ? "   

// BOTÃO CONTINUA
@ 55, 120  BUTTON STR0017 SIZE 50, 11 ACTION ( Iif(ExistArq(cLocal),(lContinua:= .T.,oDlg:End()),) )	OF oDlg PIXEL // "Ok"

// BOTÃO CANCELA
@ 55, 180 BUTTON STR0018 SIZE 50, 11 ACTION (lContinua := .F.,oDlg:End()) OF oDlg PIXEL // "Cancelar"

ACTIVATE MSDIALOG oDlg CENTERED 
  
// SE BOTÃO CONTINUA  
IF lContinua

	cFilG3F	:= G3F->G3F_FILIAL
	cCodCli	:= G3F->G3F_CODCLI
	cLoja		:= G3F->G3F_LOJA
	cTipo		:= G3F->G3F_TIPO
	
	// CRIA ARQUIVO DE LOG
	cArquivo := DTOS(dDatabase) + "_" + Substr(time(),1,2) + "_" + Substr(time(),4,2) + "_" + cCodCli + "_" + cLoja +".TXT"
	nHandCre := FCREATE(cRootPath + cArquivo, 0)
	
	// VERIFICA SE ARQUIVO DE LOG FOI CRIADO
	IF nHandCre < 0
		Help( "TA006Impt", 1, STR0022, , STR0030, 1, 0) // "Atenção" - "Não foi possível criar arquivo de log da importação"	 
		RETURN .F.
	ENDIF

	// VALIDA SE CODIGO DO CLIENTE, LOJA E TIPO FORAM INFORMADOS
	IF cCodCli == "" .OR. cLoja == "" .OR. cTipo == ""
		Help( "TA006Impt", 1, STR0022, , STR0019, 1, 0) // "Atenção" - "Informar o Código do cliente, a Loja e o Tipo de Entidade para que os itens possam ser importados"	 
	ELSE
		// SELECIONA ARQUIVO
		FT_FUSE(cLocal)
		
		// VAI PARA INICIO DO ARQUIVO
		FT_FGOTOP()
		
		// GUARDA ARQUIVO EM ARRAY SEPARADO POR ;
		WHILE !FT_FEOF()
			cLinha := FT_FReadLn()
			aAdd(aDados,{})
			aDados[Len(aDados)]:= STRTOKARR(cLinha, ";")
			FT_FSKIP()
		END
		
		// FECHA ARQUIVO
		FT_FUSE()
	
		// PERCORRE ITENS DO MODEL
		FOR nX := 1 to oModDet:Length()
			oModDet:GoLine(nX)
			lAchou := .F.		
			
			// PERCORRE ITENS DO ARQUIVO
			FOR nI := 1 to Len(aDados)
			
				// SE ITEM DO MODEL E DO ARQUIVO FOREM ==
				IF (AllTrim(oModDet:GetValue("G3G_ITEM"))) == (AllTrim(aDados[nI][1]))
					lAchou := .T.
					EXIT	
				ENDIF    
	    	NEXT
	    	
	    	// Procura na tabela de movimentações deste registro se ele foi utilizando, caso sim não poderá ser excluído, tabela a ser informada
	    	// DbSelectArea("G3H")
			// G3H->(dbSetOrder(1))	    
			
			// VERIFICA SE ITEM TEVE MOVIMENTAÇÃO OU SE NÃO É BLOQUEADO
	    	IF /*!G3G->(DbSeek( FWxFilial( "G3G" )+ (oModel[nX]:GetValue("G3G_ITEM")) .AND.  */!lAchou .AND. !lBloq .AND. oModDet:GetValue("G3G_MSBLQL")== "2"
	    		// DELETA REGISTRO DE ITEM
	    		aAdd(aDelet,{})
	    		aDelet[len(aDelet)]:= { oModDet:GetValue("G3G_ITEM") , oModDet:GetValue("G3G_DESCR")} 
				oModDet:DeleteLine()
			// SE ITEM DO ARQUIVO E MODEL FOR <>
			ELSE 
				// BLOQUEADOS OU COM MOVIMENTAÇÃO
	    		aAdd(aBloq,{})
	    		aBloq[len(aBloq)]:= { oModDet:GetValue("G3G_ITEM"), oModDet:GetValue("G3G_DESCR")} 
				oModDet:SetValue( "G3G_MSBLQL", "1")	
			ENDIF	    
    	NEXT nX	    
    	
		// PERCORRE ITENS DO ARQUIVO
		FOR nY := 1 To len(aDados)
			cItem	:= AllTrim(aDados[nY][1])
			cDescr	:= AllTrim(aDados[nY][2])
			
			lAchou   := .F.
			lNImport := .F.
			
			// VALIDA TAM DOS CAMPOS A SEREM IMPORTADOS
			IF (Len(aDados[ny][1])) >= 1 .AND. (Len(aDados[nY][1])) <= 6 .AND. (Len(aDados[nY][2])) >= 1 .AND. (Len(aDados[nY][2]))<= 40
			
				// PERCORRE ITENS DO MODEL
				FOR nX := 1 To oModDet:Length()
					
					oModDet:GoLine(nX)
					
					// VERIFICA SE NÃO É DELETADO
					IF !oModDet:IsDeleted()
						// SE ITENS FOREM = 	
						IF (AllTrim(oModDet:GetValue("G3G_ITEM"))) == (AllTrim(aDados[nY][1]))
							// SE DESCRIÇÃO FOR <>
							IF (AllTrim(oModDet:GetValue("G3G_DESCR"))) <> (AllTrim(aDados[nY][2])) 
								lAchou := .T.
							ELSE
								// SE DESCRIÇÃO FOR =
								lNImport := .T.
							ENDIF
							EXIT
						ENDIF
					ENDIF
				NEXT nX
				
				IF lAchou
					// ADICIONA ITEM IMPORTADO/ATUALIZADO
					aAdd(aImport,{})
					aImport[Len(aImport)]:= { cItem + space(TamSX3("G3G_ITEM")[1]-Len(cItem)), cDescr + space(TamSX3("G3G_DESCR")[1]-Len(cDescr))} 
																	
					// ATUALIZA DESCRIÇÃO NO MODEL
					oModDet:SetValue( "G3G_DESCR", 	cDescr)				
				ELSE
					IF lNImport
						//ADICIONA ITEM NÃO IMPORTADO
						aAdd(aNImport, {})
						aNImport[Len(aNImport)]:= { cItem + space(TamSX3("G3G_ITEM")[1]-Len(cItem)), cDescr + space(TamSX3("G3G_DESCR")[1]-Len(cDescr))}  			
					ELSE
						// ADICIONA ITEM IMPORTADO
						aAdd(aImport,{})
						aImport[Len(aImport)]:= { cItem + space(TamSX3("G3G_ITEM")[1]-Len(cItem)), cDescr + space(TamSX3("G3G_DESCR")[1]-Len(cDescr))} 
						
						// INSERI REGISTRO NO MODEL
						oModDet:AddLine()
						oModDet:SetValue( "G3G_CLIENT",	cCodCli)
						oModDet:SetValue( "G3G_LOJA", 	cLoja)
						oModDet:SetValue( "G3G_TIPO", 	cTipo)
						oModDet:SetValue( "G3G_ITEM", 	cItem)
						oModDet:SetValue( "G3G_DESCR", 	cDescr)
						oModDet:SetValue( "G3G_MSBLQL",	"2")						
					ENDIF				
				ENDIF
			ELSE
				// NÃO IMPORTADO -  FORA DA ESTRUTURA
				cItem	:= Substr(cItem,1,6)
				cDescr := Substr(cDescr,1,40)
				aAdd(aNImport, {})
				aNImport[Len(aNImport)]:= { cItem + space(TamSX3("G3G_ITEM")[1]-Len(cItem)), cDescr + space(TamSX3("G3G_DESCR")[1]-Len(cDescr))} 			
			ENDIF	
		NEXT nY
	ENDIF
	// CABEÇALHO DO ARQUIVO
	FSEEK(nHandCre, 0, FS_END)
	FWRITE(nHandCre, STR0025 + CRLF + CRLF) // "RELATÓRIO DE IMPORTAÇÃO DE ITENS DE ENTIDADE ADICIONAL"
	FWRITE(nHandCre, STR0031 + cCodCli + STR0032 +  cLoja + STR0033 + cTipo + STR0034 + DTOS(cData) + CRLF + CRLF) // " Código do Cliente "	/ " Loja " / " Tipo " / " Data "
	
	// ADICIONA NO ARQUIVO DE LOG DOS DELETADOS
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre, STR0035 + STR0028 + CRLF) // " DELETADOS: " - "Item da Entidade sem movimentação"
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre,  STR0023 + space(TamSX3("G3G_ITEM")[1]-Len(STR0023)) +" ; "+ STR0024 + space(TamSX3("G3G_DESCR")[1]-Len(STR0024)) + CRLF) // "ITEM" / "DESCRIÇÃO" 
	                  
	FOR nD := 1 To Len(aDelet) 
		FWRITE( nHandCre, aDelet[nD][1] +" ; "+ aDelet[nD][2] + CRLF)
	NEXT nD
	FWRITE( nHandCre, + CRLF + CRLF)
	
	// ADICIONA NO ARQUIVO DE LOG DOS BLOQUEADOS
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre, STR0036 + STR0027 + CRLF) // " BLOQUEADOS: " - "Item da Entidade não deletado - com movimentação ou bloqueado"
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre,  STR0023 + space(TamSX3("G3G_ITEM")[1]-Len(STR0023)) +" ; "+ STR0024 + space(TamSX3("G3G_DESCR")[1]-Len(STR0024)) + CRLF) // "ITEM" / "DESCRIÇÃO" 
	
	FOR nB := 1 To Len(aBloq) 
		FWRITE( nHandCre, aBloq[nB][1] +" ; "+ aBloq[nB][2] + CRLF )
	NEXT nB
	FWRITE( nHandCre, + CRLF + CRLF)
	
	// ADICIONA NO ARQUIVO DE LOG OS IMPORTADOS
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre, STR0037 + STR0026 + CRLF) // " IMPORTADOS: " - "Item da entidade importado ou atualizado"
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre,  STR0023 + space(TamSX3("G3G_ITEM")[1]-Len(STR0023)) +" ; "+ STR0024 + space(TamSX3("G3G_DESCR")[1]-Len(STR0024)) + CRLF) // "ITEM" / "DESCRIÇÃO" 
	FOR nI := 1 To Len(aImport) 
		FSEEK(nHandCre, 0, FS_END)
		FWRITE( nHandCre, aImport[nI][1] +" ; "+ aImport[nI][2] + CRLF )
	NEXT nI
	FWRITE( nHandCre, + CRLF + CRLF)
	
	// ADICIONA NO ARQUIVO DE LOG OS NÃO IMPORTADOS
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre, STR0038 + STR0029 + CRLF) // " NÃO IMPORTADOS: " - "Registro a ser importado fora da formatação (Item(06); e Descrição(40))"
	FWRITE( nHandCre, "====================================================================================================== "+ CRLF)
	FWRITE( nHandCre,  STR0023 + space(TamSX3("G3G_ITEM")[1]-Len(STR0023)) +" ; "+ STR0024 + space(TamSX3("G3G_DESCR")[1]-Len(STR0024)) + CRLF) // "ITEM" / "DESCRIÇÃO" 
	FOR nX := 1 To Len(aNImport) 
		FWRITE( nHandCre, aNImport[nX][1] +" ; "+ aNImport[nX][2] + CRLF )
	NEXT nX
	
	FCLOSE(nHandCre)
	Help( "TA006Impt", 1, STR0022, STR0039, cRootPath + cArquivo, 1, 0 ) // "Atenção" - " Arquivo de log de importação gerado! "	
 // Help( cHelp,    Linha,Titulo,  uPar4     ,cMensagem,      nLinMen,nColMen)
 
ENDIF	
	
Return NIL


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExistArq()

VERIFICA EXISTENCIA DO ARQUIVO SELECIONADO E PARAMETROS PARA IMPORTAÇÃO DO ITEM

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
@param		cLocal - Caminho do arquivo CSV
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function ExistArq(cLocal)

Local lRet 	:= .T.
Local cCodCli := G3F->G3F_CODCLI
Local cLoja 	:= G3F->G3F_LOJA
Local cTipo 	:= G3F->G3F_TIPO

IF cCodCli == "" .OR. cLoja == "" .OR. cTipo == ""
	Help( "TA006Impt", 1, STR0022, , STR0021, 1, 0) // "Atenção" - "Informar o Código do cliente, a Loja e o Tipo de Entidade para que os itens possam ser importados"	 
	
	IF Alltrim(cLocal) != ""
	//Verifica extensão
		IF !(Lower(RIGHT(cLocal, 3)) $ "csv|txt")
			Help( "TA006Impt", 1, STR0022, , STR0019, 1, 0) // "Atenção" - "Extensão do arquivo deve ser .CSV ou .TXT"
			lRet := .F.
		ENDIF
		//Verifica se o arquivo existe
		IF !FILE(cLocal,,.F.)
			Help( "TA006Impt", 1, STR0022, , STR0020, 1, 0) // "Atenção" - "Informar um caminho valido para abertura do arquivo .CSV ou .TXT!"
			lRet := .F.
		ENDIF
	ELSE
		Help( "TA006Impt", 1, STR0022, , STR0019, 1, 0) // "Atenção" - "Informar um caminho valido para abertura do arquivo .CSV ou .TXT!"
		lRet := .F.
	ENDIF
ENDIF

Return lRet        

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR6VALCHAV(oModG3F,oModG3G)

VALIDA CHAVE DOS CAMPOS NA TABELA G3F

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
@param		cLocal - Caminho do arquivo CSV
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function TR6VALCHAV(oModel,oG3FMASTER, oG3GDETAIL)

Local lRet 		:= .T.
Local nX			:= 0
Local nOperation	:= oModel:GetOperation()

// VERIFICA SE É INCLUSÃO OU ATUALIZAÇÃO
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// FUNÇÃO QUE RETORNA F CASO CHAVE JÁ EXISTA
	lRet := ExistChav('G3F',FwFldGet('G3F_CODCLI')+FwFldGet('G3F_LOJA')+FwFldGet('G3F_TIPO'),1)  
ENDIF	

// CHAMA FUNÇÃO PARA VALIDAR SE ITEM É OBRIGATORIO 
IF lRet == .T.
	lRet := TR6VALIDA(oG3FMASTER, oG3GDETAIL)
ENDIF


Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR6VALIDA(oG3FMASTER, oG3GDETAIL)

VALIDA SE OBRIGATORIO ITEM 

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
@param		cLocal - Caminho do arquivo CSV
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function TR6VALIDA(oG3FMASTER, oG3GDETAIL)

Local nOperation	:= 0
Local cValid 		:= ""
Local lRet 		:= .T.


// INFORMA SE ITEM DEVE OU NÃO SER VALIDADO
cValid 		:= FwFldGet("G3F_VALIDA")

// VERIFICAR QUAL O TIPO DE OPERAÇÃO ESTA SENDO REALIZADA
nOperation 	:= oG3FMASTER:GetOperation()

// VERIFICA SE É INCLUSÃO OU ALTERAÇÃO?
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// VALIDA SE TEM ITEM?
	IF cValid == "1"
		// SE ITEM NÃO FOR VAZIO
		IF ! oG3GDETAIL:IsEmpty() 
			lRet:= .T.
		// CASO VAZIO ABRE TELA DE HELP
		ELSE
			Help( "TR6VALIDA", 1, STR0022, , STR0040, 1, 0) // "Atenção" - "Campo Validação = Sim. - Obritatório ter pelo menos um item cadastrado!"
			lRet:= .F.
		ENDIF	
	ENDIF
ENDIF

Return lRet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TR6VLSEG(oG3FMASTER)

VALIDA SE FOI SELECIONADO ALGUM SEGMENTO PARA ESTA ENTIDADE

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
@param		cLocal - Caminho do arquivo CSV
@return 	lRet
/*/
//------------------------------------------------------------------------------------------

Static Function TR6VLSEG(oG3FMASTER)

Local nOperation	:= 0
Local lLazer		:= ""
Local lCorpor		:= ""
Local lEvento		:= ""
Local cValid 		:= ""
Local lRet 		:= .T.



// VERIFICAR QUAL O TIPO DE OPERAÇÃO ESTA SENDO REALIZADA
nOperation 	:= oG3FMASTER:GetOperation()

lCorpor 	:= FwFldGet("G3F_CORP")
lEvento 	:= FwFldGet("G3F_EVENTO")
lLazer 	:= FwFldGet("G3F_LAZER")

// VERIFICA SE É INCLUSÃO OU ALTERAÇÃO?
IF nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	// VALIDA SE NENHUM SEGMENTO FOI SELECIONADO PARA ESTA ENTIDADE
	IF lCorpor == .F. .AND. lEvento == .F. .AND. lLazer == .F.
		Help( "TR6VLSEG", 1, STR0022, , STR0042, 1, 0) // "Atenção" - "É necessário selecionar pelo menos um segmento para esta Entidade."
		lRet:= .F.
	ENDIF
ENDIF

Return lRet


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA006MASC()     

PASSA A MASCARA A SER UTILIZADA NO ITEM DO GRID

@sample 	TURA006()
@return  	aRotina                       
@author  	Fanny Mieko Suzuki
@since   	27/02/2015
@version  	P12
@return 	cMascara
/*/
//------------------------------------------------------------------------------------------

Function TA006MASC()     
Local cMascara	:= "@!"
Local oModel 		:= FWModelActive()
Local nOperation := oModel:GetOperation()

IF nOperation <> MODEL_OPERATION_INSERT .OR. !Empty (oModel:GetValue('G3FMASTER','G3F_MASCAR'))
	cMascara:= oModel:GetValue('G3FMASTER','G3F_MASCAR')
ENDIF
	
Return cMascara
