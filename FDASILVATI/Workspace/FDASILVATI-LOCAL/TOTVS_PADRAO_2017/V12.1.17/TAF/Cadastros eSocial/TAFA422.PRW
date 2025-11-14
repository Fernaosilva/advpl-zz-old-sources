#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE "TAFA422.CH"


//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA422

Imposto de Renda Retido na Fonte - Evento S-5002

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA422()
Local oBrw := FwMBrowse():New()

//Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado()
	oBrw:SetDescription(STR0019) //"Imposto de Renda Retido na Fonte"
	oBrw:SetAlias("T2G")
	oBrw:SetMenuDef("TAFA422")

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T2G","TAFA422","S-5002"))
	Else
		oBrw:SetFilterDefault( "T2G_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf
	
	oBrw:AddLegend( "T2G_EVENTO == 'I' ", "GREEN" , STR0020 ) //"Registro Incluído"
	oBrw:AddLegend( "T2G_EVENTO == 'E' ", "RED"   , STR0021 ) //"Registro Excluído"
	
	oBrw:Activate()
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao  as array 
Local aRotina  as array
Local nI	   as numeric

aFuncao := {}
aRotina := {}
nI	     := 0

Aadd( aFuncao, { "" , "TAF422Xml" , "1" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T2G' , 'TAFA422' )", "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'T2G', 'S-5002' , 'evtIrrfBenef' , 'TAF422Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T2G' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA422' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA422" , , aFuncao)
	
	nPosDel	:=	aScan( aRotina , { | aX | AllTrim( aX[ 1 ] ) == "Exibir Histórico de Alterações" } )
	If nPosDel > 0
		aDel( aRotina , nPosDel )
		aSize( aRotina , Len( aRotina ) - 1 )
	EndIf
			
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruT2G as object
Local oStruT2H as object
Local oStruT2I as object
Local oStruT2J as object 
Local oModel   as object

oStruT2G := FwFormStruct(1,"T2G")
oStruT2H := FwFormStruct(1,"T2H")
oStruT2I := FwFormStruct(1,"T2I")
oStruT2J := FwFormStruct(1,"T2J") 
oModel   := MpFormModel():New("TAFA422",,,{|oModel| SaveModel(oModel)})// Modelo de dados que será construído

// Adiciona ao modelo um componente de formulário
lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT2G:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T2G",/*cOwner*/,oStruT2G)

//Informações relativas ao Imposto de Renda Retido na Fonte do Trabalhador e suas bases de cálculo.
oModel:AddGrid("MODEL_T2H", "MODEL_T2G", oStruT2H)
oModel:GetModel( "MODEL_T2H" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T2H" ):SetUniqueLine( { "T2H_CODCAT" } )
oModel:GetModel('MODEL_T2H'):SetUniqueLine({'T2H_SEQUEN', 'T2H_CODCAT', 'T2H_INDRES'})
oModel:GetModel('MODEL_T2H'):SetMaxLine(9) 

//Bases, deduções, isenções e retenções do IRRF
oModel:AddGrid("MODEL_T2I", "MODEL_T2H", oStruT2I)
oModel:GetModel( "MODEL_T2I" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T2I" ):SetUniqueLine( { "T2I_CTPVAL" } )
oModel:GetModel('MODEL_T2I'):SetMaxLine(99) //Informa quantida maxima de linhas na Grid

//Informações relativas ao Imposto de Renda Retido na Fonte
oModel:AddGrid("MODEL_T2J", "MODEL_T2H", oStruT2J)
oModel:GetModel( "MODEL_T2J" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T2J" ):SetUniqueLine( { "T2J_CTPCR" } )
oModel:GetModel('MODEL_T2J'):SetMaxLine(20) //Informa quantida maxima de linhas na  ) )

oModel:SetRelation("MODEL_T2H",{ {"T2H_FILIAL","xFilial('T2H')"}, {"T2H_ID","T2G_ID"}, {"T2H_VERSAO","T2G_VERSAO"} },T2H->(IndexKey(1)) )
oModel:SetRelation("MODEL_T2I",{ {"T2I_FILIAL","xFilial('T2I')"}, {"T2I_ID","T2G_ID"}, {"T2I_VERSAO","T2G_VERSAO"},	{"T2I_SEQUEN","T2H_SEQUEN"} ,{"T2I_CODCAT","T2H_CODCAT"},{"T2I_INDRES","T2H_INDRES"} },T2I->(IndexKey(1)) )
oModel:SetRelation("MODEL_T2J",{ {"T2J_FILIAL","xFilial('T2J')"}, {"T2J_ID","T2G_ID"}, {"T2J_VERSAO","T2G_VERSAO"},	{"T2J_SEQUEN","T2H_SEQUEN"} ,{"T2J_CODCAT","T2H_CODCAT"},{"T2J_INDRES","T2H_INDRES"} },T2J->(IndexKey(1)) )

oModel:GetModel("MODEL_T2G"):SetPrimaryKey({"T2G_PERAPU","T2G_CPFTRA"})

Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()
Local oModel   		as object 
Local oStruT2Ga 	as object
Local oStruT2Gb  	as object
Local oStruT2Gc  	as object
Local oStruT2Gd  	as object
Local oStruT2H 		as object
Local oStruT2I 		as object
Local oStruT2J 		as object
Local oView	   		as object
Local cCmpFil   	as char

oModel   	:= FWLoadModel( 'TAFA422' )
oStruT2Ga	:= Nil
oStruT2Gb	:= Nil
oStruT2Gc	:= Nil
oStruT2Gd	:= Nil
oStruT2H 	:= FWFormStruct(2,'T2H' )
oStruT2I 	:= FWFormStruct(2,'T2I' )
oStruT2J 	:= FWFormStruct(2,'T2J' )
oView	   	:= FWFormView():New()
cCmpFil	:= ""
	
oView:SetModel(oModel)
oView:SetContinuousForm(.T.)

//Campos do folder Identificação do evento de retorno
cCmpFil	:= "T2G_ID|T2G_VERSAO|T2G_RECBAS|T2G_PERAPU|"
oStruT2Ga	:= FwFormStruct(2,"T2G",{|x| AllTrim(x) + "|" $ cCmpFil })

//Campos do folder Identificação do trabalhador
cCmpFil 	:= "T2G_CPFTRA|"
oStruT2Gb	:= FwFormStruct(2,"T2G",{|x| AllTrim(x) + "|" $ cCmpFil })

//Campos do folder Identificação do trabalhador
cCmpFil 	:= "T2G_VRDEDD|"
oStruT2Gc	:= FwFormStruct(2,"T2G",{|x| AllTrim(x) + "|" $ cCmpFil })

// Campos do folder do número do ultimo protocolo
cCmpFil	:= "T2G_PROTUL|"
oStruT2Gd	:= FwFormStruct( 2, 'T2G', {|x| AllTrim( x ) + "|" $ cCmpFil } )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT2Gd,"T2G")
EndIf

/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/

oView:AddField( 'VIEW_T2Ga' , oStruT2Ga, 'MODEL_T2G' )
oView:EnableTitleView("VIEW_T2Ga",STR0004) //Id. do Evento de Retorno

oView:AddField( 'VIEW_T2Gb' , oStruT2Gb, 'MODEL_T2G' )
oView:EnableTitleView("VIEW_T2Gb",STR0005) //Id. do Trabalhador

oView:AddField( 'VIEW_T2Gc', oStruT2Gc, 'MODEL_T2G' )
oView:EnableTitleView( 'VIEW_T2Gc', STR0022 ) // "Inf. Dependentes do Beneficiário do Pagamento."  

oView:AddField( 'VIEW_T2Gd', oStruT2Gd, 'MODEL_T2G' )


If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T2Gd', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"
Else
	oView:EnableTitleView( 'VIEW_T2Gd', STR0007 ) // "Protocolo da última Transmissão"
EndIf 

oView:AddGrid ( 'VIEW_T2H' , oStruT2H, 'MODEL_T2H' )
oView:EnableTitleView( 'VIEW_T2H', STR0023 ) // "Inf. IRRF do Trabalhador e Complementares do Benef. Resid. Ext."  
oView:AddIncrementField( 'VIEW_T2H', 'T2H_SEQUEN' ) 

oView:AddGrid ( 'VIEW_T2I' , oStruT2I, 'MODEL_T2I' )
oView:EnableTitleView( 'VIEW_T2I', STR0017 ) // "Bases, deduções, isenções e retenções do IRRF"  

oView:AddGrid ( 'VIEW_T2J' , oStruT2J, 'MODEL_T2J' )
oView:EnableTitleView( 'VIEW_T2J', STR0015 ) // "Inf. Relativas ao Imposto de Renda Retido na Fonte"  


/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )
oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0024 ) //"Imp. de Renda Retido do Benef. do Rendimento"

oView:CreateHorizontalBox( 'T2Ga', 012,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T2Gb', 012,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T2Gc', 012,,, 'FOLDER_SUPERIOR', 'ABA01' )

oView:CreateHorizontalBox("PAINEL_INFERIOR",064,,,"FOLDER_SUPERIOR","ABA01")
oView:CreateFolder( 'FOLDER_IRRF', 'PAINEL_INFERIOR' )

oView:AddSheet( 'FOLDER_IRRF', 'ABA01', STR0025) //"Inf. do IRRF"

oView:CreateHorizontalBox( 'T2H', 50,,, 'FOLDER_IRRF', 'ABA01' )

oView:CreateHorizontalBox  ( 'PAINEL_INFO_IRRF', 50,,, 'FOLDER_IRRF', 'ABA01' )	
oView:CreateFolder( 'FOLDER_INFO_IRRF', 'PAINEL_INFO_IRRF' )

oView:AddSheet( 'FOLDER_INFO_IRRF', 'ABA01', STR0026) //"Bases do IRRF"
oView:CreateHorizontalBox( 'T2I', 100,,, 'FOLDER_INFO_IRRF', 'ABA01' )

oView:AddSheet( 'FOLDER_INFO_IRRF', 'ABA02', STR0027) //"IRRF"
oView:CreateHorizontalBox( 'T2J', 100,,, 'FOLDER_INFO_IRRF', 'ABA02' )

If FindFunction("TafNmFolder")
	oView:AddSheet('FOLDER_SUPERIOR', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0016 ) //"Protocolo"
EndIf

oView:CreateHorizontalBox( 'T2Gd', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:SetOwnerView( 'VIEW_T2Ga' , 'T2Ga')
oView:SetOwnerView( 'VIEW_T2Gb' , 'T2Gb')
oView:SetOwnerView( 'VIEW_T2Gc' , 'T2Gc')
oView:SetOwnerView( 'VIEW_T2Gd' , 'T2Gd')
oView:SetOwnerView( 'VIEW_T2H'  , 'T2H' )
oView:SetOwnerView( 'VIEW_T2I'  , 'T2I' )
oView:SetOwnerView( 'VIEW_T2J'  , 'T2J' )

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT2Ga,"T2G")
	xFunRmFStr(@oStruT2Gb,"T2G")
	xFunRmFStr(@oStruT2Gc,"T2G")
	xFunRmFStr(@oStruT2Gd,"T2G")
	xFunRmFStr(@oStruT2H,"T2H")
	xFunRmFStr(@oStruT2I,"T2I")
	xFunRmFStr(@oStruT2J,"T2J")
	
	oStruT2H:RemoveField('T2H_ID')
	oStruT2I:RemoveField('T2I_ID')
	oStruT2J:RemoveField('T2J_ID')
	
	oStruT2I:RemoveField("T2I_CODCAT")
	oStruT2J:RemoveField("T2J_CODCAT")

Endif

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@author Daniel Schmidt
@since 29/05/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel as object )

Local nOperation as numeric
Local oModelT2G  as object
Local lRetorno   as logical 

nOperation := oModel:GetOperation()
oModelT2G  := Nil
lRetorno   := .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T2G', 'T2G_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE
		TAFAltStat( 'T2G', " " ) 
		FwFormCommit( oModel )				
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		oModel:DeActivate()
		oModel:SetOperation( 5 ) 	
		oModel:Activate()

		FwFormCommit( oModel )
	EndIf
End Transaction 

Return ( lRetorno )



//-------------------------------------------------------------------
/*/{Protheus.doc} TAF422Grv    

Funcao de gravacao para atender o registro S-5011

@Param:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF422Grv( cLayout as char, nOpc as numeric, cFilEv as char, oXML as object)

Local cCmpsNoUpd 	as char
Local cCabec      	as char
Local cT3XPath    	as char
Local cIdCnpj	  	as char
Local cPeriodo		as char
Local cInconMsg		as char
Local cTpValor  	as char
Local cIdTpValor 	as char
Local nI         	as numeric
Local nX          	as numeric
Local nSeqErrGrv	as numeric
Local lRet        	as logical
Local aIncons     	as array
Local aRules      	as array
Local aChave      	as array
Local oModel      	as object

cCmpsNoUpd 		:= "|T2G_FILIAL|T2G_ID|T2G_VERSAO|T2G_VERANT|T2G_PROTUL|T2G_PROTPN|T2G_EVENTO|T2G_STATUS|T2G_ATIVO|"
cCabec      	:= "/eSocial/evtIrrfBenef/"
cT3XPath    	:= ""
cIdCnpj	  		:= ""
cPeriodo		:=	""
cInconMsg		:= ""
cTpValor  		:= ""
cIdTpValor 		:= ""
nSeqErrGrv		:= 0
nI         		:= 0
nX          	:= 0
lRet        	:= .F.
aIncons     	:= {}
aRules      	:= {}
aChave      	:= {}
oModel      	:= Nil

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

//Para o cadastro de complemento de empresa a chave de busca         
//de informacoes na tabela eh o codigo da filial, nao se considera a 
//data inicial e final constante no layout do E-Social               

cPeriodo  := FTafGetVal(  cCabec + "ideEvento/perApur", "C", .F., @aIncons, .F. )
	
If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T2G_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
Else
	Aadd( aChave, {"C", "T2G_PERAPU", cPeriodo  , .T.} ) 
EndIf

Aadd( aChave, { "C", "T2G_CPFTRA", FTafGetVal( cCabec + "ideTrabalhador/cpfTrab" , "C", .F., @aIncons, .F. ), .T. } )
			
Begin Transaction
		//Funcao para validar se a operacao desejada pode ser realizada
		If FTafVldOpe( 'T2G', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA422', cCmpsNoUpd )
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF422Rul()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5

				oModel:LoadValue( "MODEL_T2G", "T2G_FILIAL", T2G->T2G_FILIAL )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 to Len( aRules )
				 	oModel:LoadValue( "MODEL_T2G", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
				Next nI

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao, deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				/*----------------------------------------
				T2H - Informações relativas a existência de dependentes do beneficiário do pagamento.
				------------------------------------------*/
				nT2H := 1
				cT2HPath := cCabec + "infoIrrf[" + AllTrim(Str(nT2H)) + "]"

				If nT2H == 4 .and. oDados:XPathHasNode( cT2HPath )
					For nX := 1 to oModel:GetModel( "MODEL_T2H" ):Length()
						oModel:GetModel( "MODEL_T2H" ):GoLine(nX)
						oModel:GetModel( "MODEL_T2H" ):DeleteLine()
					Next nX
				EndIf
				
				nT2H := 1
				While oDados:XPathHasNode(cT2HPath)

					oModel:GetModel( "MODEL_T2H" ):lValid:= .T.
					
					If nOpc == 4 .Or. nT2H > 1
						oModel:GetModel( "MODEL_T2H" ):AddLine()
					EndIf
		
					oModel:LoadValue( "MODEL_T2H", "T2H_SEQUEN", STRZERO(nT2H,3) )	
					
 					oModel:LoadValue( "MODEL_T2H", "T2H_CODCAT", FGetIdInt( "codCateg", "", cT2HPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv))
 					oModel:LoadValue( "MODEL_T2H", "T2H_INDRES", FTafGetVal( cT2HPath + "/indResBr" , "C", .F., @aIncons, .F. ) )	
 					oModel:LoadValue( "MODEL_T2H", "T2H_IDPAIS", FGetIdInt( "codPais", "",  cT2HPath + "/idePgtoExt/idePais/codPais" ,,,,@cInconMsg, @nSeqErrGrv))
 					oModel:LoadValue( "MODEL_T2H", "T2H_INDNIF", FTafGetVal( cT2HPath + "/idePgtoExt/idePais/indNIF" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_NIFBEN", FTafGetVal( cT2HPath + "/idePgtoExt/idePais/nifBenef" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_DLOUGR", FTafGetVal( cT2HPath + "/idePgtoExt/endExt/dscLograd" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_NUMLOG", FTafGetVal( cT2HPath + "/idePgtoExt/endExt/nrLograd" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_COMPLE", FTafGetVal( cT2HPath + "/idePgtoExt/endExt/complem" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_BAIRRO", FTafGetVal( cT2HPath + "/idePgtoExt/endExt/bairro" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_CIDADE", FTafGetVal( cT2HPath + "/idePgtoExt/endExt/nmCid" , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_T2H", "T2H_CEP",    FTafGetVal( cT2HPath + "/idePgtoExt/endExt/codPostal" , "C", .F., @aIncons, .F. ) )

					/*----------------------------------------
					T2I - Bases, deduções, isenções e retenções do IRRF
					------------------------------------------*/	 					 			
 					 			
 					nT2I := 1
					cT2IPath := cT2HPath + "/basesIrrf[" + AllTrim(Str(nT2I)) + "]"
	
					If nT2I == 4 .and. oDados:XPathHasNode( cT2IPath )
						For nX := 1 to oModel:GetModel( "MODEL_T2I" ):Length()
							oModel:GetModel( "MODEL_T2I" ):GoLine(nX)
							oModel:GetModel( "MODEL_T2I" ):DeleteLine()
						Next nX
					EndIf
					
					nT2I := 1
					While oDados:XPathHasNode(cT2IPath)
	
						oModel:GetModel( "MODEL_T2I" ):lValid:= .T.
	
						If nOpc == 4 .Or. nT2I > 1
							oModel:GetModel( "MODEL_T2I" ):AddLine()
						EndIf
						
						cTpValor  := FTafGetVal(cT2IPath + "/tpValor", "C", .F.,, .F. )
						
						If Len(cTpValor) < 2
							cTpValor := '0' + cTpValor
						EndIf
						
						cIdTpValor :=	Posicione("C8U", 2, xFilial("C8U") + cTpValor ,"C8U_ID")	
						
						oModel:LoadValue( "MODEL_T2I", "T2I_CTPVAL", cIdTpValor)
	 					oModel:LoadValue( "MODEL_T2I", "T2I_VLIRRF", FTafGetVal( cT2IPath + "/valor" , "N", .F., @aIncons, .F. ) )
	 					 					 					
						nT2I++
						cT2IPath := cT2HPath + "/basesIrrf[" + AllTrim(Str(nT2I)) + "]"
					EndDo
 					
					/*----------------------------------------
					T2I - Informações relativas ao Imposto de Renda Retido na Fonte
					------------------------------------------*/	 	
 					 
 					nT2J := 1
					cT2JPath := cT2HPath + "/irrf[" + AllTrim(Str(nT2J)) + "]"
	
					If nT2J == 4 .and. oDados:XPathHasNode( cT2JPath )
						For nX := 1 to oModel:GetModel( "MODEL_T2J" ):Length()
							oModel:GetModel( "MODEL_T2J" ):GoLine(nX)
							oModel:GetModel( "MODEL_T2J" ):DeleteLine()
						Next nX
					EndIf
					
					nT2J := 1
					While oDados:XPathHasNode(cT2JPath)
	
						oModel:GetModel( "MODEL_T2J" ):lValid:= .T.
									
						If nOpc == 4 .Or. nT2J > 1
							oModel:GetModel( "MODEL_T2J" ):AddLine()
						EndIf

	 					oModel:LoadValue( "MODEL_T2J", "T2J_CTPCR", FGetIdInt( "tpCR", "", cT2JPath + "/tpCR",,,,@cInconMsg, @nSeqErrGrv)	)
	 					oModel:LoadValue( "MODEL_T2J", "T2J_VLDESC", FTafGetVal( cT2JPath + "/vrIrrfDesc" , "N", .F., @aIncons, .F. ) )
	 					 					 					
						nT2J++
						cT2JPath := cT2HPath + "/irrf[" + AllTrim(Str(nT2J)) + "]"
					EndDo
 					 
 					 						 								 					
					nT2H++
					cT2HPath := cCabec + "infoIrrf[" + AllTrim(Str(nT2H)) + "]"
				EndDo					
				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cInconMsg)			
				If TafFormCommit( oModel )
					Aadd(aIncons, "ERRO19")
				Else
					lRet := .T.
				EndIf	 
			Else			
				Aadd(aIncons, cInconMsg)		
			EndIf	
			oModel:DeActivate()
			
		Endif
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF422Rul

Regras para gravacao dos Imposto de Renda Retido na Fonte S-5002 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF422Rul()

Local aRull		as array
Local cCabec	as char
Local cPeriodo	as char

aRull		:= {}
cCabec		:= "/eSocial/evtIrrfBenef/"
cPeriodo	:= FTafGetVal(  cCabec + "ideEvento/perApur", "C", .F.,, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aRull, {"T2G_RECBAS", FTafGetVal(cCabec + "ideEvento/nrRecArqBase"	, "C", .F.,, .F. ) 		, "C", .T.} )

If At("-", cPeriodo) > 0
	aAdd( aRull, {"T2G_PERAPU",  StrTran(cPeriodo, "-", "" ), "C", .T.} )
Else
	aAdd( aRull, {"T2G_PERAPU",  cPeriodo						, "C", .T.} )
EndIf
	
Aadd( aRull, {"T2G_CPFTRA",  FTafGetVal(cCabec + "ideTrabalhador/cpfTrab"	, "C", .F.,, .F. ), "C", .T. } )
aAdd( aRull, {"T2G_VRDEDD",  FTafGetVal(cCabec + "infoDep/vrDedDep", "N", .F.,, .F. ), "N", .T.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF422Xml
Funcao de geracao do XML para atender o registro S-5002
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-5002

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF422Xml(cAlias as char, nRecno as numeric, nOpc as numeric, lJob as logical)

Local cXml		 	as char
Local cLayout	 	as char
Local cReg		 	as char
Local aMensal	 	as array
Local cCodSusp	as char
Local cXmlendExt	as char
Local cXmlidePais	as char
Local cXmlidePgE	as char

cXml		 	:= ""
cLayout	 	:= "5002"
cReg		 	:= "IrrfBenef"
aMensal	 	:= {}
cXmlendExt		:= ""
cXmlidePais	:= ""
cXmlidePgE		:= ""

Default cAlias := "T2G"
	
DBSelectArea("T2H")
T2H->(DbSetOrder(1))

DBSelectArea("T2I")  
T2I->( DbSetOrder( 1 ) )	   

DBSelectArea("T2J")  
T2J->( DbSetOrder( 1 ) )	   

AADD(aMensal,T2G->T2G_RECBAS) 

If Len(Alltrim(T2G->T2G_PERAPU)) <= 4
	AADD(aMensal,T2G->T2G_PERAPU)  
Else
	AADD(aMensal,substr(T2G->T2G_PERAPU, 1, 4) + '-' + substr(T2G->T2G_PERAPU, 5, 2) )
EndIf   
	  

cXml +=	"<ideTrabalhador>"
cXml +=		xTafTag("cpfTrab",T2G->T2G_CPFTRA)
cXml +=	"</ideTrabalhador>"

xTafTagGroup("infoDep"	,{	{ "vrDedDep", T2G->T2G_VRDEDD,,.F.} };
							,	@cXml)                         
                         
If T2H->( MsSeek( xFilial("T2H")+T2G->(T2G_ID+T2G_VERSAO) ) )    				
	While !T2H->(Eof()) .And. AllTrim(T2H->(T2H_ID+T2H_VERSAO)) == AllTrim(T2G->(T2G_ID+T2G_VERSAO))	 
	
		cXml +=	"<infoIrrf>"
		cXml += 		xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+T2H->T2H_CODCAT,"C87_CODIGO"),, .T.)
		cXml +=		xTafTag("indResBr",T2H->T2H_INDRES)
    	
		If T2I->( MsSeek( xFilial("T2I")+T2H->(T2H_ID+T2H_VERSAO+T2H_SEQUEN+T2H_CODCAT+T2H_INDRES) ) )    				
			While !T2I->(Eof()) .And. AllTrim(T2I->(T2I_ID+T2I_VERSAO+T2I_SEQUEN+T2I_CODCAT+T2I_INDRES)) == AllTrim(T2H->(T2H_ID+T2H_VERSAO+T2H_SEQUEN+T2H_CODCAT+T2H_INDRES))	
					
				cXml +=	"<basesIrrf>"
				cXml +=		xTafTag("tpValor",POSICIONE("C8U",1, xFilial("C8U")+T2I->T2I_CTPVAL,"C8U_CODIGO"))
				cXml +=		xTafTag("valor",T2I->T2I_VLIRRF	 )							
				cXml +=	"</basesIrrf>"
	
				T2I->(DbSkip())
			EndDo
		EndIf
			
		If T2J->( MsSeek( xFilial("T2J")+T2H->(T2H_ID+T2H_VERSAO+T2H_SEQUEN+T2H_CODCAT+T2H_INDRES) ) )    				
			While !T2J->(Eof()) .And. AllTrim(T2J->(T2J_ID+T2J_VERSAO+T2J_SEQUEN+T2J_CODCAT+T2J_INDRES)) == AllTrim(T2H->(T2H_ID+T2H_VERSAO+T2H_SEQUEN+T2H_CODCAT+T2H_INDRES))	
		
				cXml +=	"<irrf>"
				cXml +=		xTafTag("tpCR",POSICIONE("C6R",3, xFilial("C6R")+T2J	->T2J_CTPCR ,"C6R_CODIGO"))
				cXml +=		xTafTag("vrIrrfDesc",T2J->T2J_VLDESC)
				cXml +=	"</irrf>"
				
				T2J->(DbSkip())
			EndDo
		EndIf
	
	
		xTafTagGroup("endExt"	,{	{ "dscLograd", T2H->T2H_DLOUGR,,.F.};
									, 	{ "nrLograd",	 T2H->T2H_NUMLOG,,.T.};	
									, 	{ "complem",	 T2H->T2H_COMPLE,,.T.};
									, 	{ "bairro", 	 T2H->T2H_BAIRRO,,.T.};		
									, 	{ "nmCid", 	 T2H->T2H_CIDADE,,.F.};		
									, 	{ "codPostal", T2H->T2H_CEP   ,,.T.}};
									,	@cXmlendExt )                         
       
       xTafTagGroup("idePais"	,{	{ "codPais", 	 Posicione("C08",3,xFilial("C08")+T2H->T2H_IDPAIS,"C08_PAISSX"),,.F.};
       							,	{ "indNIF", 	 T2H->T2H_INDNIF,,.F.};
       							,	{ "nifBenef",	 T2H->T2H_NIFBEN,,.T.}};
									,	@cXmlidePais )                         
        
       cXmlidePgE := cXmlidePais + cXmlendExt 
          
		If !Empty(cXmlidePais)
			cXml += "<idePgtoExt>"
			cXml += cXmlidePgE
			cXml += "</idePgtoExt>"
		EndIf	
					
		cXmlidePgE		:= ""
		cXmlendExt		:= ""
		cXmlidePais	:= ""
		
	   cXml +=	"</infoIrrf>"
	   						
		T2H->(DbSkip())
	EndDo
EndIf		
            
T2J->(DbCloseArea())
T2I->(DbCloseArea())
T2H->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T2G",cLayout,cReg,aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)   
