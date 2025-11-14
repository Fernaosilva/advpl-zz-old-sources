#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA469.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA469
Cadastro MVC para atender o evento S-2400 - Cadastro de Benefícios Previdenciários - RPPS

@author denis.oliveira
@since 06/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA469() 

Local oBrw		as object

oBrw	:= FWmBrowse():New()

//Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado()

	oBrw:SetDescription(STR0001) //"Cadastro de Benefícios Previdenciários - RPPS"
	oBrw:SetAlias("T5T")
	oBrw:SetMenuDef("TAFA469")

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T5T","TAFA469","S-2400"))
	Else
		oBrw:SetFilterDefault( "T5T_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
	EndIf

	oBrw:AddLegend( "T5T_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
	oBrw:AddLegend( "T5T_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
	oBrw:AddLegend( "T5T_EVENTO == 'E' ", "RED"   , STR0008 ) //"Registro Excluído"
	
	oBrw:Activate()

EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author denis.oliveira
@since 06/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF469Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF469Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T5T' , 'TAFA469' )", "3"} )
Aadd( aFuncao, { "" , "TAFXmlLote( 'T5T', 'S-2400' , 'evtCdBenPrRP' , 'TAF469Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T5T' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA469' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA469" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author denis.oliveira
@since 06/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruT5T 	as object
Local oModel		as object

oStruT5T  := FwFormStruct(1,"T5T")
oModel    := MPFormModel():New("TAFA469",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT5T:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T5T",/*cOwner*/,oStruT5T)

oModel:GetModel("MODEL_T5T"):SetPrimaryKey({"T5T_FILIAL","T5T_ID","T5T_VERSAO","T5T_CPF"})
	
Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author denis.oliveira
@since 06/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   		as object
Local oStruT5T		as object
Local oStruT5Ta 	as object
Local oStruT5Tb 	as object
Local oStruT5Tc 	as object
Local oStruT5Td 	as object
Local oView			as object

Local cCmpFil   	as character

oModel   	:= FwLoadModel("TAFA469")
oStruT5T	:= Nil
oStruT5Ta 	:= Nil
oStruT5Tb 	:= Nil
oStruT5Tc 	:= Nil
oStruT5Td 	:= Nil
oView    	:= FwFormView():New()

cCmpFil   	:= ""

/*-------------------------------------------
		     Esrutura da View
---------------------------------------------*/
oView:SetModel(oModel)


cCmpFil	:= 'T5T_ID|T5T_VERSAO|T5T_CPF|T5T_NOME|'
oStruT5T	:= FwFormStruct( 2, 'T5T', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Cabeçalho

cCmpFil	:= 'T5T_DTNASC|T5T_CODPAI|T5T_DCODPA|T5T_CODUF|T5T_DCODUF|T5T_CODMUN|T5T_DCODMU|T5T_PAINAC|T5T_DPAINA|T5T_NOMMAE|T5T_NOMPAI|'
oStruT5Ta	:= FwFormStruct( 2, 'T5T', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Dados Nascimento

cCmpFil	:= 'T5T_PAIS|T5T_DPAIS|T5T_TPLOGR|T5T_DTPLOG|T5T_LOGRAD|T5T_NRLOG|T5T_COMLOG|T5T_BAIRRO|T5T_UF|T5T_DUF|T5T_MUN|T5T_DMUN|T5T_CEP|T5T_NOMCID|T5T_CXPOST|'
oStruT5Tb	:= FwFormStruct( 2, 'T5T', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Endereço

cCmpFil	:= 'T5T_TPPLRP|T5T_TPBENE|T5T_DTPBEN|T5T_NUMBEN|T5T_DTINIB|T5T_VLRBEN|T5T_IDQUOT|T5T_CPFINS|T5T_DTFIMB|T5T_MTVFIM|T5T_DMTVFI|'
oStruT5Tc	:= FwFormStruct( 2, 'T5T', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações Beneficio

cCmpFil 	:= 'T5T_PROTUL|'
oStruT5Td	:= FwFormStruct( 2, 'T5T', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT5Td,"T5T")
EndIf

oView:AddField( 'VIEW_T5T' , oStruT5T,  'MODEL_T5T' )
oView:AddField( 'VIEW_T5Ta', oStruT5Ta, 'MODEL_T5T' )
oView:AddField( 'VIEW_T5Tb', oStruT5Tb, 'MODEL_T5T' )
oView:AddField( 'VIEW_T5Tc', oStruT5Tc, 'MODEL_T5T' )
oView:AddField( 'VIEW_T5Td', oStruT5Td, 'MODEL_T5T' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T5Td', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

/*-----------------------------------------
		   Estrutura do Folder
-------------------------------------------*/
oView:CreateHorizontalBox( 'MAIN', 100 ) 
oView:CreateFolder("FOLDER_MAIN","MAIN") 

oView:AddSheet("FOLDER_MAIN","ABA01",STR0001)	//"Cadastro de Benefícios Previdenciários - RPPS"
oView:CreateHorizontalBox( 'FIELDSCABEC',30,,,"FOLDER_MAIN","ABA01") //Cabeçalho
oView:CreateHorizontalBox( 'FIELDSABAS' ,70,,,"FOLDER_MAIN","ABA01") //Abas

If FindFunction("TafNmFolder")
	oView:AddSheet('FOLDER_MAIN', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet("FOLDER_MAIN","ABA02" ,STR0012)	//"Protocolo de Transmissão"
EndIf

oView:CreateHorizontalBox( 'FIELDSPROT' ,100,,,"FOLDER_MAIN","ABA02")

oView:EnableTitleView("VIEW_T5T", STR0013)	//"Dados do Beneficiário"
//----------------------------------------------------------------------
oView:CreateFolder("FOLDER_ABAS","FIELDSABAS") 

oView:AddSheet("FOLDER_ABAS","ABA01",STR0014)	//"Dados Nascimento"
oView:CreateHorizontalBox("PAINEL_T5Ta",100,,,"FOLDER_ABAS","ABA01")

oView:AddSheet("FOLDER_ABAS","ABA02",STR0015)	//"Endereço"
oView:CreateHorizontalBox("PAINEL_T5Tb",100,,,"FOLDER_ABAS","ABA02")

oView:AddSheet("FOLDER_ABAS","ABA03",STR0016)	//"Informações Benefício"
oView:CreateHorizontalBox("PAINEL_T5Tc",100,,,"FOLDER_ABAS","ABA03")

/*-----------------------------------------
  Amarração para exibição das informações
-------------------------------------------*/
oView:SetOwnerView( 'VIEW_T5T' , 'FIELDSCABEC' )
oView:SetOwnerView( 'VIEW_T5Td', 'FIELDSPROT'  ) 
oView:SetOwnerView( 'VIEW_T5Ta', 'PAINEL_T5Ta' ) 
oView:SetOwnerView( 'VIEW_T5Tb', 'PAINEL_T5Tb' ) 
oView:SetOwnerView( 'VIEW_T5Tc', 'PAINEL_T5Tc' )

/*-----------------------------------------------------------------------------------
Esconde campos de controle interno
-------------------------------------------------------------------------------------*/
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT5T,"T5T")
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author denis.oliveira
@Since 06/08/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt		as character
Local cProtocolo	as character
Local cEvento		as character
Local cVersao		as character
Local cChvRegAnt	as character

Local nOperation	as numeric
Local nT5T			as numeric

Local aGrava		as array
Local oModelT5T	as object
Local lRetorno	as logical

Default oModel	:= Nil

cVerAnt		:= ""
cProtocolo		:= ""
cEvento		:= ""
cVersao		:= ""
cChvRegAnt		:= ""

nOperation		:= oModel:GetOperation()
nT5T			:= 0

aGrava			:= {}
oModelT5T		:= Nil
lRetorno		:= .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
					
		oModel:LoadValue( "MODEL_T5T", "T5T_VERSAO" , xFunGetVer() )
		
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta posicionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		T5T->( DbSetOrder( 3 ) )
		If T5T->( MsSeek( xFilial( 'T5T' ) + FwFldGet('T5T_ID') + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If T5T->T5T_STATUS == "4"
	
				oModelT5T := oModel:GetModel( "MODEL_T5T" )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelT5T:GetValue( "T5T_VERSAO" )
				cProtocolo := oModelT5T:GetValue( "T5T_PROTUL" )
				cEvento    := oModelT5T:GetValue( "T5T_EVENTO" )
		
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E"
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nT5T := 1 to Len( oModelT5T:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelT5T:aDataModel[ 1, nT5T, 1 ], oModelT5T:aDataModel[ 1, nT5T, 2 ] } )
					Next nT5T

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'T5T', '2' )
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model como Inclusao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 )
					oModel:Activate()
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nT5T := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_T5T", aGrava[ nT5T, 1 ], aGrava[ nT5T, 2 ] )
					Next nT5T

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:LoadValue( "MODEL_T5T", "T5T_VERSAO", cVersao )
					oModel:LoadValue( "MODEL_T5T", "T5T_VERANT", cVerAnt )
					oModel:LoadValue( "MODEL_T5T", "T5T_PROTPN", cProtocolo )
					oModel:LoadValue( "MODEL_T5T", "T5T_PROTUL", "" )
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "T5T"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf
					
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_T5T', 'T5T_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_T5T', 'T5T_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_T5T', 'T5T_EVENTO', "A" )
					EndIf
					FwFormCommit( oModel )
					
				EndIf
			
			Elseif T5T->T5T_STATUS == "2"
				
				TAFMsgVldOp( oModel, "2" ) //Não é possível alterar um registro com aguardando validação
				lRetorno := .F.
			
			ElseIf T5T->T5T_STATUS == "6"
			
				TAFMsgVldOp( oModel, "6" ) //"Registro não pode ser alterado. Aguardando processo de transmissão do evento de Exclusão S-3000"
				lRetorno := .F.
			
			ElseIf T5T->T5T_STATUS == "7"
			
				TAFMsgVldOp( oModel, "7" ) //"Registro não pode ser alterado, pois o evento de exclusão já se encontra na base do RET"
				lRetorno := .F.
			
			Else
			
				TAFAltStat( "T5T", " " )
				FwFormCommit( oModel )			
			EndIf
			
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o registro nao tenha sido transmitido ainda, gravo sua chave³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChvRegAnt	:=	T5T->( T5T_ID + T5T_VERANT )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No caso de um evento de Exclusao deve-se perguntar ao usuario se ele realmente deseja realizar a exclusao.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If T5T->T5T_EVENTO == "E"
				If nOperation == MODEL_OPERATION_DELETE
					If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
						cChvRegAnt := ""
					EndIf
				Else
					oModel:LoadValue( "MODEL_T5T", "T5T_EVENTO", "A" )
				EndIf
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executo a operacao escolhida³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty( cChvRegAnt )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao responsavel por setar o Status do registro para Branco³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TAFAltStat( "T5T", " " )
				FwFormCommit( oModel )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso a operacao seja uma exclusao...³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOperation == MODEL_OPERATION_DELETE
					//Funcao para setar o registro anterior como Ativo
					TAFRastro( "T5T", 1, cChvRegAnt, .T. )
				EndIf
	
			EndIf
	
		EndIf
			
	EndIf

End Transaction

Return( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF469Grv
Funcao de gravacao para atender o evento S-2400 (Cadastro de Benefícios Previdenciários - RPPS)

@Parametros:
cLayout 	- Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
           	  alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
              tratamentos de acordo com o layout que esta sendo enviado.
nOpc   		- Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv 		- Filial do ERP, de onde as informacoes deverao ser importadas
oXML   		- Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet		- Variavel que indica se a importacao foi realizada, ou seja, se as
              informacoes foram gravadas no banco de dados
aIncons	- Array com as inconsistencias encontradas durante a importacao

@author denis.oliveira
@since 06/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF469Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    

Local cCabec     	as character
Local cCmpsNoUpd 	as character
Local cValorXml	as character
Local cInconMsg  	as character
Local cAlias		as character
Local cChave		as character
Local cCodEvent  	as character

Local nIndChv    	as numeric
Local nIndIDVer  	as numeric
Local nlI        	as numeric
Local nSeqErrGrv 	as numeric

Local lRet       	as logical

Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array

Local oModel   	as object

Private lVldModel	as logical //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados   	as object

Default cLayout  	:= ""
Default nOpc 	 	:= 1 			
Default cFilEv   	:= ""			
Default oXML	 	:= Nil 	
Default cOwner	:= "" 			

cCabec     	:= "/eSocial/evtCdBenPrRP"
cCmpsNoUpd 	:= "|T5T_FILIAL|T5T_ID|T5T_VERSAO|T5T_VERANT|T5T_PROTUL|T5T_PROTPN|T5T_EVENTO|T5T_STATUS|T5T_ATIVO|"
cValorXml		:= ""
cInconMsg  	:= ""
cAlias			:= "T5T"
cChave			:= ""
cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nIndChv    	:= 2
nIndIDVer  	:= 1
nlI        	:= 0
nSeqErrGrv 	:= 0

lRet       	:= .F.

aIncons    	:= {}
aRules     	:= {}
aChave     	:= {}

oModel   		:= Nil 

lVldModel		:= .T.
oDados 		:= oXML


Aadd( aChave, { "C", "T5T_CPF", cCabec + "/ideBenef/cpfBenef", .F. } )
	
//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cChave := FTafGetVal( aChave[1,3], 'C', .F., @aIncons, .F., '', '' )

("T5T")->( DbSetOrder( 2 ) )
If ("T5T")->( MsSeek( xFilial("T5T") + cChave + '1' ) )
	If !T5T->T5T_STATUS $ ( "2|4|6" )
		nOpc := 4
	EndIf
EndIf

Begin Transaction		
									
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "T5T", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA469", cCmpsNoUpd, nIndIDVer )
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF469Rul( @cInconMsg, @nSeqErrGrv, @oModel, cCodEvent, cOwner )

		   	oModel:LoadValue( "MODEL_T5T", "T5T_FILIAL", T5T->T5T_FILIAL )
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	cValorXml := FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., , aRules[ nlI, 01 ] )
			 	oModel:LoadValue( "MODEL_T5T", aRules[ nlI, 01 ], cValorXml )
			Next			        							
		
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
			DisarmTransaction()	
		EndIf						 			   
		
		oModel:DeActivate()	
		If FindFunction('TafClearModel')
			TafClearModel(oModel)
		EndIf	         			    							

	EndIf  

End Transaction  	 				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF469Rul
Regras para gravacao das informacoes do registro S-2400 do E-Social

@Param
cTagOper - Tag de indicacao da operacao

@Return
aRull - Regras para a gravacao das informacoes

@author denis.oliveira
@since 06/08/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF469Rul( cInconMsg, nSeqErrGrv, oModel, cCodEvent, cOwner )

Local aRull  as array
Local cCabec as character

Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default oModel		:= Nil
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull  := {}
cCabec := "/eSocial/evtCdBenPrRP"

//-- ideBenef
If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "/ideBenef/cpfBenef"))
	aAdd( aRull, { "T5T_CPF", cCabec + "/ideBenef/cpfBenef", "C", .F. } ) //cpfBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, ( cCabec + "/ideBenef/nmBenefic"))
	aAdd( aRull, { "T5T_NOME", cCabec + "/ideBenef/nmBenefic", "C", .F. } ) //nmBenefic
EndIf

//-- dadosBenef
//dadosNasc
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/dtNascto"))
	aAdd( aRull, { "T5T_DTNASC", cCabec + "/ideBenef/dadosBenef/dadosNasc/dtNascto", "D", .F. } ) //dtNascto
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/uf")) .OR. TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/codMunic")) 
	aAdd( aRull, { "T5T_CODMUN", FGetIdInt( "uf", "codMunic", cCabec + "/ideBenef/dadosBenef/dadosNasc/uf",;
	                                        cCabec + "/ideBenef/dadosBenef/dadosNasc/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} ) //codMunic	
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/uf"))
	aAdd( aRull, { "T5T_CODUF", FGetIdInt( "uf", "",cCabec + "/ideBenef/dadosBenef/dadosNasc/uf",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //uf
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/paisNascto"))
	aAdd( aRull, { "T5T_CODPAI", FGetIdInt( "paisNascto", "", cCabec + "/ideBenef/dadosBenef/dadosNasc/paisNascto",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //paisNascto
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/paisNac"))
	aAdd( aRull, { "T5T_PAINAC", FGetIdInt( "paisNac", "", cCabec + "/ideBenef/dadosBenef/dadosNasc/paisNac",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //paisNac
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/nmMae"))
	aAdd( aRull, { "T5T_NOMMAE", cCabec + "/ideBenef/dadosBenef/dadosNasc/nmMae", "C", .F. } ) //nmMae
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/dadosNasc/nmPai"))
	aAdd( aRull, { "T5T_NOMPAI", cCabec + "/ideBenef/dadosBenef/dadosNasc/nmPai", "C", .F. } ) //nmPai
EndIf		

//-- endereco
//brasil
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/tpLograd"))
	aAdd( aRull, { "T5T_TPLOGR", FGetIdInt( "tpLograd", "", cCabec + "/ideBenef/dadosBenef/endereco/brasil/tpLograd",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } ) //tpLograd"
	oModel:LoadValue( "MODEL_T5T", "T5T_PAIS", "000001" ) //Gravo o país como Brasil
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/dscLograd"))
	aAdd( aRull, { "T5T_LOGRAD", cCabec + "/ideBenef/dadosBenef/endereco/brasil/dscLograd", "C", .F. } ) //dscLograd
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/nrLograd"))
	aAdd( aRull, { "T5T_NRLOG", cCabec + "/ideBenef/dadosBenef/endereco/brasil/nrLograd", "C", .F. } ) //nrLograd
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/complemento"))
	aAdd( aRull, { "T5T_COMLOG", cCabec + "/ideBenef/dadosBenef/endereco/brasil/complemento", "C", .F. } ) //complemento
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/bairro"))
	aAdd( aRull, { "T5T_BAIRRO", cCabec + "/ideBenef/dadosBenef/endereco/brasil/bairro", "C", .F. } ) //bairro
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/cep"))
	aAdd( aRull, { "T5T_CEP", cCabec + "/ideBenef/dadosBenef/endereco/brasil/cep", "C", .F. } ) //cep
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/uf")) .OR. TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/codMunic"))	
	aAdd( aRull, { "T5T_MUN", FGetIdInt( "uf", "codMunic", cCabec + "/ideBenef/dadosBenef/endereco/brasil/uf",;
	                                        cCabec + "/ideBenef/dadosBenef/endereco/brasil/codMunic",,,@cInconMsg, @nSeqErrGrv ), "C", .T.} ) //codMunic
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/brasil/uf"))
	aAdd( aRull, { "T5T_UF", FGetIdInt( "uf", "",cCabec + "/ideBenef/dadosBenef/endereco/brasil/uf",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //uf
EndIf	 

//exterior
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/paisResid"))
	aAdd( aRull, { "T5T_PAIS", FGetIdInt( "paisResid", "", cCabec + "/ideBenef/dadosBenef/endereco/exterior/paisResid",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //paisResid
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/dscLograd"))
	aAdd( aRull, { "T5T_LOGRAD", cCabec + "/ideBenef/dadosBenef/endereco/exterior/dscLograd", "C", .F. } ) //dscLograd
EndIf	

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/nrLograd"))
	aAdd( aRull, { "T5T_NRLOG" , cCabec + "/ideBenef/dadosBenef/endereco/exterior/nrLograd", "C", .F. } ) //nrLograd
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/complemento"))
	aAdd( aRull, { "T5T_COMLOG", cCabec + "/ideBenef/dadosBenef/endereco/exterior/complemento", "C", .F. } ) //complemento
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/bairro"))
	aAdd( aRull, { "T5T_BAIRRO", cCabec + "/ideBenef/dadosBenef/endereco/exterior/bairro", "C", .F. } ) //bairro
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/nmCid"))
	aAdd( aRull, { "T5T_NOMCID", cCabec + "/ideBenef/dadosBenef/endereco/exterior/nmCid", "C", .F. } ) //nmCid
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/ideBenef/dadosBenef/endereco/exterior/codPostal"))
	aAdd( aRull, { "T5T_CXPOST", cCabec + "/ideBenef/dadosBenef/endereco/exterior/codPostal", "C", .F. } ) //codPostal
EndIf

//-- infoBeneficio
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/tpPlanRP"))
	aAdd( aRull, { "T5T_TPPLRP", cCabec + "/infoBeneficio/tpPlanRP", "C", .F. } ) //tpPlanRP
EndIf

//-- iniBeneficio
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/tpBenef"))
	aAdd( aRull, { "T5T_TPBENE", FGetIdInt( "tpBenef", "", cCabec + "/infoBeneficio/iniBeneficio/tpBenef",,,,@cInconMsg, @nSeqErrGrv),"C", .T.} ) //tpBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/nrBenefic"))
	aAdd( aRull, { "T5T_NUMBEN", cCabec + "/infoBeneficio/iniBeneficio/nrBenefic", "C", .F. } ) //nrBenefic
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/dtIniBenef"))
	aAdd( aRull, { "T5T_DTINIB", cCabec + "/infoBeneficio/iniBeneficio/dtIniBenef", "D", .F. } ) //dtIniBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/vrBenef"))
	aAdd( aRull, { "T5T_VLRBEN", cCabec + "/infoBeneficio/iniBeneficio/vrBenef", "N", .F. } ) //vrBenef
EndIf

//-- infoPenMorte
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/infoPenMorte/idQuota"))
	aAdd( aRull, { "T5T_IDQUOT", cCabec + "/infoBeneficio/iniBeneficio/infoPenMorte/idQuota", "C", .F. } ) //idQuota
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/iniBeneficio/infoPenMorte/cpfInst"))
	aAdd( aRull, { "T5T_CPFINS", cCabec + "/infoBeneficio/iniBeneficio/infoPenMorte/cpfInst", "C", .F. } ) //cpfInst
EndIf

//-- altBeneficio
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/tpBenef"))
	aAdd( aRull, { "T5T_TPBENE", FGetIdInt( "tpBenef", "", cCabec + "/infoBeneficio/altBeneficio/tpBenef",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //tpBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/nrBenefic"))
	aAdd( aRull, { "T5T_NUMBEN", cCabec + "/infoBeneficio/altBeneficio/nrBenefic", "C", .F. } ) //nrBenefic
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/dtIniBenef"))
	aAdd( aRull, { "T5T_DTINIB", cCabec + "/infoBeneficio/altBeneficio/dtIniBenef", "D", .F. } ) //dtIniBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/vrBenef"))
	aAdd( aRull, { "T5T_VLRBEN", cCabec + "/infoBeneficio/altBeneficio/vrBenef", "N", .F. } ) //vrBenef
EndIf

//-- infoPenMorte
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/infoPenMorte/idQuota"))
	aAdd( aRull, { "T5T_IDQUOT", cCabec + "/infoBeneficio/altBeneficio/infoPenMorte/idQuota", "C", .F. } ) //idQuota
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/altBeneficio/infoPenMorte/cpfInst"))	
	aAdd( aRull, { "T5T_CPFINS", cCabec + "/infoBeneficio/altBeneficio/infoPenMorte/cpfInst", "C", .F. } ) //cpfInst
EndIf

//-- fimBeneficio
If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/fimBeneficio/tpBenef"))
	aAdd( aRull, { "T5T_TPBENE", FGetIdInt( "tpBenef", "", cCabec + "/infoBeneficio/fimBeneficio/tpBenef",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //tpBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/fimBeneficio/nrBenefic"))
	aAdd( aRull, { "T5T_NUMBEN", cCabec + "/infoBeneficio/fimBeneficio/nrBenefic", "C", .F. } ) //nrBenefic
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/fimBeneficio/dtFimBenef"))
	aAdd( aRull, { "T5T_DTFIMB", cCabec + "/infoBeneficio/fimBeneficio/dtFimBenef", "D", .F. } ) //dtIniBenef
EndIf

If TafXNode( oDados , cCodEvent, cOwner, (cCabec + "/infoBeneficio/fimBeneficio/mtvFim"))
	aAdd( aRull, { "T5T_MTVFIM", FGetIdInt( "mtvFim", "", cCabec + "/infoBeneficio/fimBeneficio/mtvFim",,,,@cInconMsg, @nSeqErrGrv), "C", .T.} ) //mtvFim
EndIf


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF469Xml
Funcao de geracao do XML para atender o registro S-2400
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2400

@author denis.oliveira
@since 06/08/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF469Xml( cAlias, nRecno, nOpc, lJob )

Local cXml     	as character
Local cLayout  	as character
Local cReg     	as character
Local cXmlPenMor	as character
Local cId      	as character
Local cVerAnt  	as character

Local aAreaT5T 	as array

Default cAlias	:= ""
Default nRecno	:= 0
Default nOpc		:= 1
Default lJob		:= .F.

cXml     	:= ""
cLayout  	:= "2400"
cReg     	:= "CdBenPrRP"
cXmlPenMor	:= ""
cId      	:= ""
cVerAnt  	:= ""

aAreaT5T 	:= {}

//-- Abro as tabelas
DBSelectArea( "C09" )
C09->( DBSetOrder( 3 ))

DBSelectArea( "C08" )
C08->( DBSetOrder( 3 ))

DBSelectArea( "C07" )
C07->(DBSetOrder( 3 ))

DBSelectArea( "C06" )
C06->( DBSetOrder( 3 ))

DBSelectArea( "T5G" )
T5G->( DBSetOrder( 1 ))

DBSelectArea( "T5H" )
T5H->(DBSetOrder( 1 ))

//*******************
//-- ideBenef
//*******************
cXml +=	"<ideBenef>"
cXml +=		xTafTag("cpfBenef"	,T5T->T5T_CPF)
cXml +=		xTafTag("nmBenefic"	,T5T->T5T_NOME)
//*******************
//-- dadosBenef
//*******************
cXml +=		"<dadosBenef>"
//*******************
//-- dadosNasc
//*******************
cXml +=			"<dadosNasc>"
cXml +=				xTafTag("dtNascto" 	,T5T->T5T_DTNASC)
cXml +=				xTafTag("codMunic"	,Posicione("C09",3,xFilial("C09")+T5T->T5T_CODUF,"C09_CODIGO") + Posicione("C07",3, xFilial("C07")+T5T->T5T_CODMUN,"C07_CODIGO"),,.T.)
cXml +=				xTafTag("uf" 			,Posicione("C09",3,xFilial("C09")+T5T->T5T_CODUF,"C09_UF"),,.T.)
cXml +=				xTafTag("paisNascto"	,Posicione("C08",3,xFilial("C08")+T5T->T5T_CODPAI,"C08_PAISSX"))
cXml +=				xTafTag("paisNac" 	,Posicione("C08",3,xFilial("C08")+T5T->T5T_PAINAC,"C08_PAISSX"))
cXml +=				xTafTag("nmMae"		,T5T->T5T_NOMMAE,,.T.)
cXml +=				xTafTag("nmPai" 		,T5T->T5T_NOMPAI,,.T.)
cXml +=			"</dadosNasc>"
//*******************
//-- endereco
//*******************
cXml +=			"<endereco>"

//-- Busca o País 
cPais := Posicione("C08",3,xFilial("C08")+T5T->T5T_PAIS, "C08_PAISSX")

If !Empty(cPais)
	
	If Alltrim(cPais) == "105"
	
	//*******************
	// brasil
	//*******************
		cXml +=			"<brasil>"
		cXml +=				xTafTag("tpLograd" 	,Posicione("C06",3,xFilial("C06")+T5T->T5T_TPLOGR,"C06_CESOCI"))
		cXml +=				xTafTag("dscLograd"	,T5T->T5T_LOGRAD) 
		cXml +=				xTafTag("nrLograd"	,T5T->T5T_NRLOG)
		cXml +=				xTafTag("complemento",T5T->T5T_COMLOG,,.T.)
		cXml +=				xTafTag("bairro" 		,T5T->T5T_BAIRRO,,.T.)
		cXml +=				xTafTag("cep"			,T5T->T5T_CEP)
		cXml +=				xTafTag("codMunic"	,Posicione("C09",3,xFilial("C09")+T5T->T5T_UF,"C09_CODIGO") + Posicione("C07",3, xFilial("C07")+T5T->T5T_MUN,"C07_CODIGO"))
		cXml +=				xTafTag("uf"			,Posicione("C09",3,xFilial("C09")+T5T->T5T_UF,"C09_UF"))
		cXml +=			"</brasil>"
	Else
	//*******************
	// exterior
	//*******************
		cXml +=			"<exterior>"
		cXml +=				xTafTag("paisResid" 	,Posicione("C08",3,xFilial("C08")+T5T->T5T_PAIS,"C08_PAISSX"))
		cXml +=				xTafTag("dscLograd"	,T5T->T5T_LOGRAD)
		cXml +=				xTafTag("nrLograd"	,T5T->T5T_NRLOG)
		cXml +=				xTafTag("complemento",T5T->T5T_COMLOG,,.T.)
		cXml +=				xTafTag("bairro"	 	,T5T->T5T_BAIRRO,,.T.)
		cXml +=				xTafTag("nmCid"		,T5T->T5T_NOMCID)
		cXml +=				xTafTag("codPostal"	,T5T->T5T_CXPOST,,.T.)
		cXml +=			"</exterior>"
	EndIf

EndIf

cXml +=					"</endereco>"

cXml +=				"</dadosBenef>"

cXml +=			"</ideBenef>"
//*******************
//-- infoBeneficio
//*******************
cXml +=			"<infoBeneficio>"
cXml +=				xTafTag("tpPlanRP"	,T5T->T5T_TPPLRP)

If T5T->T5T_EVENTO == "I"
	
	xTafTagGroup("infoPenMorte"	, {{"idQuota",T5T->T5T_IDQUOT,,.F.};
									,  {"cpfInst",T5T->T5T_CPFINS,,.F.}};
									, @cXmlPenMor)
	
	xTafTagGroup("iniBeneficio"	,{{"tpBenef",   Posicione("T5G",1,xFilial("T5G")+T5T->T5T_TPBENE,"T5G_CODIGO"),,.F.};
									, {"nrBenefic", T5T->T5T_NUMBEN,,.F.};
									, {"dtIniBenef",T5T->T5T_DTINIB,,.F.};
									, {"vrBenef",	  T5T->T5T_VLRBEN,,.F.}};
									, @cXml, {{"infoPenMorte",cXmlPenMor,0}})


ElseIf T5T->T5T_EVENTO == "A" .AND. ( Empty(T5T->T5T_DTFIMB) .OR. Empty(T5T->T5T_MTVFIM) )

		
	xTafTagGroup("infoPenMorte"	, {{"idQuota",T5T->T5T_IDQUOT,,.F.};
									,  {"cpfInst",T5T->T5T_CPFINS,,.F.}};
									, @cXmlPenMor)
	
	xTafTagGroup("altBeneficio"	,{{"tpBenef",   Posicione("T5G",1,xFilial("T5G")+T5T->T5T_TPBENE,"T5G_CODIGO"),,.F.};
									, {"nrBenefic", T5T->T5T_NUMBEN,,.F.};
									, {"dtIniBenef",T5T->T5T_DTINIB,,.F.};
									, {"vrBenef",	  T5T->T5T_VLRBEN,,.F.}};
									, @cXml, {{"infoPenMorte",cXmlPenMor,0}})
		
	
Else
	
	xTafTagGroup("fimBeneficio"	,{{"tpBenef",   Posicione("T5G",1,xFilial("T5G")+T5T->T5T_TPBENE,"T5G_CODIGO"),,.F.};
									, {"nrBenefic", T5T->T5T_NUMBEN,,.F.};
									, {"dtFimBenef",T5T->T5T_DTFIMB,,.F.};
									, {"mtvFim",	  Posicione("T5H",1,xFilial("T5H")+T5T->T5T_MTVFIM,"T5H_CODIGO"),,.F.}};
									, @cXml )
EndIf

cXml +=			"</infoBeneficio>"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T5T",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf


Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF469Vld
Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author denis.oliveira
@since 06/08/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF469Vld( cAlias, nRecno, nOpc, lJob )

Local cChave   	as character
Local cStatus  	as character
Local cT10Key		as character
Local cT11Key		as character

Local aLogErro 	as array
Local aDadosUtil	as array

Local lValida  	as logical

Default cAlias	:= ""
Default nRecno	:= ""
Default nOpc		:= 1
Default lJob		:= .F.

cChave		:= ""
cStatus  	:= ""
cT10Key	:= ""
cT11Key	:= ""

aLogErro 	:= {}
aDadosUtil	:= {}

lValida  	:= .T.

//-- Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T5T->( Recno() )

lValida := ( T5T->T5T_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T5T_ID", "000305", "T5T", nRecno }) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else

	//-- "REGRA_EVENTO_EXT_SEM_IMPACTO_FOPAG" nao foi desenvolvida pois ela se trata apenas de um
	//alerta de que as acoes no evento apos o fechamento da folha, nao terao impacto na propria folha.
			
	//-- "REGRA_EXISTE_INFO_EMPREGADOR" não foi desenvolvida porque o cadastro não possui as informações necessárias para a validação
	aDadosUtil := {}
	aAdd(aDadosUtil, { T5T->T5T_DTINIB, T5T->T5T_DTFIMB, T5T->T5T_FILIAL })
	xVldRegra( "C1E", "REGRA_EXISTE_INFO_EMPREGADOR"		, @aLogErro, aDadosUtil, "T5T")	
	
	//-- "REGRA_RETIFICA_MESMO_VINCULO" não foi desenvolvida porque o cadastro não possui as informações necessárias para a validação
	
	//-- "REGRA_TSV_ATIVO_NA_DTEVENTO" não foi desenvolvida porque o cadastro não possui as informações necessárias para a validação
	
	//-- "REGRA_VINCULO_ATIVO_NA_DTEVENTO" não foi desenvolvida porque o cadastro não possui as informações necessárias para a validação
     
      
	//********************************************
	//eSocial/.../ideBenef
	//********************************************
	//cpfBenef
	If Empty(T5T->T5T_CPF)
		aAdd(aLogErro,{"T5T_DESCRI","000010","T5T",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If !CGC(T5T->T5T_CPF,,.F.)
			aAdd(aLogErro,{"T5T->T5T_CPF","000646","T5T",nRecno}) //"O CPF é inválido."
		EndIF
	EndIf    
	
	//nmBenefic
	If Empty(T5T->T5T_NOME) 
		aAdd(aLogErro,{"T5T_NOME","000010","T5T",nRecno}) //"Campo Inconsistente ou Vazio"    
	Else
		if !TafLayESoc("02_04_02")
			xVldRegra( "T5T", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { T5T->T5T_NOME, "T5T_NOME", "T5T" }, "T5T" )    
		endif
	EndIf

	//********************************************
	//eSocial/.../nascimento
	//********************************************
	//dtNascto
	If Empty(T5T->T5T_DTNASC)
		aAdd( aLogErro, { "T5T_DTNASC", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	//codMunic
	If T5T->T5T_PAINAC == "000001" .AND. Empty(T5T->T5T_CODMUN)
		aAdd( aLogErro, { "T5T_CODMUN", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	ElseIf !Empty(T5T->T5T_CODMUN)
		xValRegTab( "C07", T5T->T5T_CODMUN, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_CODMUN", nRecno } )
	EndIf
	//uf
	If !Empty(T5T->T5T_CODUF)
		xValRegTab( "C09", T5T->T5T_CODUF, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_CODUF", nRecno } )
	EndIf
	//paisNascto
	If Empty(T5T->T5T_CODPAI)
		aAdd( aLogErro, { "T5T_CODPAI", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", T5T->T5T_CODPAI, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_CODPAI", nRecno } )
	EndIf
	//paisNac
	If Empty(T5T->T5T_PAINAC)
		aAdd( aLogErro, { "T5T_PAINAC", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		xValRegTab( "C08", T5T->T5T_PAINAC, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_PAINAC", nRecno } )
	Endif
	//nmMae
	If ! Empty(T5T->T5T_NOMMAE) 
		if !TafLayESoc("02_04_02")
			xVldRegra( "T5T", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { T5T->T5T_NOMMAE, "T5T_NOMMAE", "T5T" }, "T5T" )
		endif
	EndIf
	//nmPai
	If ! Empty(T5T->T5T_NOMPAI) 
		if !TafLayESoc("02_04_02")
			xVldRegra( "T5T", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { T5T->T5T_NOMPAI, "T5T_NOMPAI", "T5T" }, "T5T" )
		endif
	EndIf
	
	//********************************************
	//eSocial/.../endereco
	//********************************************
	cPaisResiden := POSICIONE("C08",3, xFilial("C08")+T5T->T5T_PAIS,"C08_CODIGO")
	If cPaisResiden == "01058" 
		//eSocial/.../endereco/brasil
		If !Empty(T5T->T5T_PAIS) .OR. !Empty(T5T->T5T_TPLOGR) .OR. !Empty(T5T->T5T_LOGRAD) .OR. !Empty(T5T->T5T_NRLOG) .OR. !Empty(T5T->T5T_COMLOG) .OR. !Empty(T5T->T5T_BAIRRO) .OR. !Empty(T5T->T5T_CEP) .OR. !Empty(T5T->T5T_MUN) .OR. !Empty(T5T->T5T_UF)   
			//tpLograd
			If Empty(T5T->T5T_TPLOGR)
				aAdd( aLogErro, { "T5T_TPLOGR", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C06", T5T->T5T_TPLOGR, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_TPLOGR", nRecno } )
			EndIf
			//dscLograd
			If Empty(T5T->T5T_LOGRAD)
				aAdd( aLogErro, { "T5T_LOGRAD", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//nrLograd
			If Empty(T5T->T5T_NRLOG)
				aAdd( aLogErro, { "T5T_NRLOG", "000632", "T5T", nRecno } ) //STR0632 - Se não houver número a ser informado, preencher com "S/N"
			EndIf
			//complemento -> Sem validação
			//bairro -> Sem validação
			//cep
			If Empty(T5T->T5T_CEP)
				aAdd( aLogErro, { "T5T_CEP", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//uf
			If Empty(T5T->T5T_UF)
				aAdd( aLogErro, { "T5T_UF", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C09", T5T->T5T_UF, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_UF", nRecno } )
			EndIf
			//codMunic
			If Empty(T5T->T5T_MUN)
				aAdd( aLogErro, { "T5T_MUN", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C07", T5T->T5T_MUN, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_MUN", nRecno } )
			EndIf
			
			//-- Não preencher
			//nmCid
			If ! Empty(T5T->T5T_NOMCID)
				aAdd( aLogErro, { "T5T_NOMCID", "000915", "T5T", nRecno } ) //STR0915 - Para beneficiário residente no Brasil, não informar 'Nome Cid Ext'
			EndIf
			//codPostal
			If ! Empty(T5T->T5T_CXPOST)
				aAdd( aLogErro, { "T5T_CXPOST", "000916", "T5T", nRecno } ) //STR0916 - Para beneficiário residente no Brasil, não informar 'Caixa Postal'
			EndIf
			
		EndIf
	Else
		//eSocial/.../endereco/exterior
		If !Empty(T5T->T5T_PAIS) .OR. !Empty(T5T->T5T_LOGRAD) .OR. !Empty(T5T->T5T_NRLOG) .OR. !Empty(T5T->T5T_COMLOG) .OR. !Empty(T5T->T5T_BAIRRO) .OR. !Empty(T5T->T5T_NOMCID) .OR. !Empty(T5T->T5T_CXPOST)  
			//paisResid
			If Empty(T5T->T5T_PAIS)
				aAdd( aLogErro, { "T5T_PAIS", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "C08", T5T->T5T_PAIS, 3, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_PAIS", nRecno } )
			EndIf
			//dscLograd
			If Empty(T5T->T5T_LOGRAD)
				aAdd( aLogErro, { "T5T_LOGRAD", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//nrLograd
			If Empty(T5T->T5T_NRLOG)
				aAdd( aLogErro, { "T5T_NRLOG", "000632", "T5T", nRecno } ) //STR0632 - Se não houver número a ser informado, preencher com "S/N"
			EndIf
			//complemento -> Sem validação
			//bairro -> Sem validação
			//nmCid
			If Empty(T5T->T5T_NOMCID)
				aAdd( aLogErro, { "T5T_NOMCID", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			//codPostal  -> Sem validação
			
			//-- Não preencher
			//tpLograd
			If ! Empty(T5T->T5T_TPLOGR)
				aAdd( aLogErro, { "T5T_TPLOGR", "000917", "T5T", nRecno } ) //STR0917 - Para beneficiário residente no Exterior, não informar 'Id. Tp. Log.'
			EndIf
			//cep
			If ! Empty(T5T->T5T_CEP)
				aAdd( aLogErro, { "T5T_CEP", "000918", "T5T", nRecno } ) //STR0918 - Para beneficiário residente no Exterior, não informar 'CEP'
			EndIf
			//uf
			If ! Empty(T5T->T5T_UF)
				aAdd( aLogErro, { "T5T_UF", "000919", "T5T", nRecno } ) //STR0919 - Para beneficiário residente no Exterior, não informar 'Id. UF End.'
			EndIf
			//codMunic
			If ! Empty(T5T->T5T_MUN)
				aAdd( aLogErro, { "T5T_MUN", "000920", "T5T", nRecno } ) //STR0920 - Para beneficiário residente no Exterior, não informar 'Id. Mun. End'
			EndIf
	
		EndIf
	EndIf
	
	//********************************************
	//eSocial/.../infoBeneficio
	//********************************************
	//tpPlanRP
	If Empty(T5T->T5T_TPPLRP)
		aAdd(aLogErro,{"T5T_TPPLRP","000010","T5T",nRecno } ) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If ! T5T->T5T_TPPLRP $ "1|2|"
			aAdd(aLogErro,{"T5T_TPPLRP","000006","T5T",nRecno } ) //STR0006 - Conteúdo do campo não condiz com as opções possíveis
		EndIF
		
		//eSocial/.../infoBeneficio/iniBeneficio-altBeneficio-fimBeneficio
		If !Empty(T5T->T5T_TPBENE) .OR. !Empty(T5T->T5T_NUMBEN) .OR. !Empty(T5T->T5T_DTINIB) .OR. !Empty(T5T->T5T_VLRBEN)
			//tpBenef
			If Empty(T5T->T5T_TPBENE)
				aAdd( aLogErro, { "T5T_TPBENE", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			Else
				xValRegTab( "T5G", T5T->T5T_TPBENE, 1, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_TPBENE", nRecno } )
			EndIf
			//nrBenefic
			If Empty(T5T->T5T_NUMBEN)
				aAdd( aLogErro, { "T5T_NUMBEN", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
			EndIf
			If T5T->T5T_EVENTO == "I" 
				//dtIniBenef
				If Empty(T5T->T5T_DTINIB)
					aAdd( aLogErro, { "T5T_DTINIB", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
				//vrBenef
				If Empty(T5T->T5T_VLRBEN)
					aAdd( aLogErro, { "T5T_VLRBEN", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
			EndIf
			
			//eSocial/.../infoBeneficio/fimBeneficio	
			If !Empty(T5T->T5T_DTFIMB) .OR. !Empty(T5T->T5T_MTVFIM) 
				If T5T->T5T_EVENTO == "I" 
					//dtFimBenef
					If ! Empty(T5T->T5T_DTFIMB)
						aAdd( aLogErro, { "T5T_DTFIMB", "000921", "T5T", nRecno } ) //STR0921 - O campo 'Dt Fim Benef' não pode ser informado na operação de inclusão, somente no término do benefício previdenciário.
					EndIf
					//mtvFim
					If ! Empty(T5T->T5T_MTVFIM)
						aAdd( aLogErro, { "T5T_MTVFIM", "000922", "T5T", nRecno } ) //STR0922 - O campo 'Motivo Fim' não pode ser informado na operação de inclusão, somente no término do benefício previdenciário.
					EndIf    			
				Else
					//dtFimBenef
					If Empty(T5T->T5T_DTFIMB)
						aAdd( aLogErro, { "T5T_DTFIMB", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					EndIf
					//mtvFim
					If Empty(T5T->T5T_MTVFIM)
						aAdd( aLogErro, { "T5T_MTVFIM", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
					Else
						xValRegTab( "T5H", T5T->T5T_MTVFIM, 1, , @aLogErro, /*Data validacao periodo*/, { "T5T", "T5T_MTVFIM", nRecno } )
					EndIf    
				EndIf
			EndIf
			
			//eSocial/.../infoBeneficio/.../infoPenMorte	
			If ( !Empty(T5T->T5T_IDQUOT) .OR. !Empty(T5T->T5T_CPFINS) ) .AND. Empty(T5T->T5T_DTFIMB)
				//idQuota
				If Empty(T5T->T5T_IDQUOT)
					aAdd( aLogErro, { "T5T_IDQUOT", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
				//cpfInst
				If Empty(T5T->T5T_CPFINS)
					aAdd( aLogErro, { "T5T_CPFINS", "000010", "T5T", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				Else
					If !CGC(T5T->T5T_CPFINS,,.F.)
						aAdd(aLogErro,{"T5T->T5T_CPFINS","000646","T5T",nRecno}) //"STR0646 - O CPF é inválido."
					EndIF
				EndIf    			
			EndIf
			
		EndIf	
		
	EndIf 
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	Begin Transaction
		If RecLock("T5T",.F.)
			T5T->T5T_STATUS := cStatus
			T5T->(MsUnlock())
		EndIf
	End Transaction 
		
EndIf

//Nao apresento o alert quando utilizo o JOB para validar³
If !lJob
	xValLogEr(aLogErro)
EndIf


Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author denis.oliveira
@since 06/08/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as character 
Local cProtocolo 	as character
Local cVersao    	as character
Local cEvento	 	as character
Local cId		 	as character

Local nlY        	as numeric
Local nlI			as numeric

Local aCampos    	as array
Local aGrava     	as array
Local aGravaT5T  	as array

Local oModelT5T  	as objetc

Local lRetorno	as logical

Default oModel	:= Nil
Default nRecno	:= 0
Default lRotExc	:= .F.

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= ""
cId		 	:= ""

nlY       	:= 0
nlI			:= 0

aCampos	:= {}
aGrava		:= {}
aGravaT5T	:= {}

oModelT5T 	:= Nil

lRetorno	:= .T.

Begin Transaction

	//Posiciona o item
	("T5T")->( DBGoTo( nRecno ) )
	
	oModelT5T := oModel:GetModel( 'MODEL_T5T' )       
										
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt   	:= oModelT5T:GetValue( "T5T_VERSAO" )				
	cProtocolo	:= oModelT5T:GetValue( "T5T_PROTUL" )
	cEvento	:= oModelT5T:GetValue( "T5T_EVENTO" )		
	
	       		        						
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelT5T:aDataModel[ nlI ] )			
			Aadd( aGrava, { oModelT5T:aDataModel[ nlI, nlY, 1 ], oModelT5T:aDataModel[ nlI, nlY, 2 ] } )									
		Next
	Next 
	  																									                                                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³ 
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'T5T', '2' )   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu preciso setar a operacao do model³
	//³como Inclusao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:DeActivate()
	oModel:SetOperation( 3 ) 	
	oModel:Activate()		
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu realizo a inclusao do novo registro ja³
	//³contemplando as informacoes alteradas pelo usuario     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To Len( aGrava )	
		oModel:LoadValue( 'MODEL_T5T', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
	Next        
						         
	//Busco a nova versao do registro
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T5T", "T5T_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T5T", "T5T_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T5T", "T5T_PROTPN", cProtocolo )
	
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T5T", "T5T_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T5T", "T5T_ATIVO" , "1" )
		
	//Gravo	
	FwFormCommit( oModel )
	TAFAltStat( 'T5T',"6" )
	

End Transaction


Return ( .T. )
   