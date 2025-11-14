#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"                            
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "POSCSS.CH"
#INCLUDE "STIPAYCARD.CH"
#INCLUDE "STPOS.CH"

Static lCard		:= .F.		//Informa se a venda teve transacao em cartao
Static oModel 		:= Nil 		//Model de forma de pagamento cartao	
Static cCboAdmFin	:= ''		//Administradora financeira			
Static lPAFECF		:= STBIsPAF() //Verifica se È PAF-ECF
Static lHomolPaf	:= FindFunction("STBHomolPaf") .AND.  STBHomolPaf() //HomologaÁ„o PAF-ECF
Static lContTef 	:= .F.		//Se ira utilizar a contingencia de passar no POS
Static nCards		:= 1		// Contador para quando importar um orÁamento com pagamento em mais de um cart„o

Static oLblData 	:= Nil              //Objeto de Label Data
Static oGetData 	:= Nil              //Objeto de Get Data
Static cGetData		:= ''        		//Recebe valor de oGetData
Static oLblValor	:= Nil              //Objeto de Label Valor
Static oGetValor	:= Nil              //Objeto de Get Valor
Static cGetVal		:= STBCalcSald("1") //Apresenta o saldo restante do pagamento e recebe valor de oGetValor 
Static oLblParcels	:= Nil              //Objeto de Label Parcelas
Static oGetParcels	:= Nil              //Objeto de Get Parcelas
Static nGetParc		:= 1                //Recebe valor de oGetParcels
Static oBtnOk		:= Nil              //Objeto do botao Ok
Static oBtnCa		:= Nil              //Objeto do botao Cancelar 
Static oLblAdmFin	:= Nil				//Objeto de Label Adm Financeira
Static oCboAdmFin	:= Nil				//Objeto de Combo Adm Financiera
Static oLblNSU		:= Nil				//Objeto de Label NSU 
Static oGetNSU		:= Nil				//Objeto de Get NSU
Static cGetNSU		:= Space(TAMSx3("L4_NSUTEF")[1])		//Vaiavel Get NSU
Static oLblAutoiz	:= Nil				//Objeto de Label AutorizaÁ„o 
Static oGetAutoriz	:= Nil				//Objeto de Get AutorizaÁ„o
Static cGetAutoriz	:= Space(TAMSx3("L4_AUTORIZ")[1])		//Vaiavel Get AutorizaÁ„o
Static aAdmFin		:= {}				//Array onde carrega as administradoras financeiras
Static lReadOnly	:= FindFunction("STIGetPayRO") .AND. STIGetPayRO()	//indica se os campos de pagamento est„o como Somente Leitura (permiss„o Alterar Parcelas do caixa)	 


//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*{Protheus.doc} STIPayCard

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	28/01/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STIPayCard(oPnlAdconal,cTypeCard,nValue, nParcels)

Default nValue 		:= 0
Default nParcels	:= 1                //Recebe valor de oGetParcels

cGetVal		:= STBCalcSald("1")
cGetNSU		:= Space(TAMSx3("L4_NSUTEF")[1])
cGetAutoriz	:= Space(TAMSx3("L4_AUTORIZ")[1])

If nValue > 0
	cGetVal := nValue
EndIf

If nParcels > 0
	nGetParc := nParcels
Else
	nParcels := 1
EndIf

If lContTef .OR. !STWChkTef("CC")
	If cTypeCard == 'CC'
		cGetData := dDataBase + IIF(ValType(SuperGetMV("MV_LJINTER",Nil,'')) <> 'N',30,SuperGetMV("MV_LJINTER"))
		aAdmFin := STDAdmFinan('CC')
	ElseIf cTypeCard == 'CD'
		cGetData := dDataBase
		aAdmFin := STDAdmFinan('CD')
	EndIf
Else
	If cTypeCard == 'CC'
		cGetData := dDataBase + IIF(ValType(SuperGetMV("MV_LJINTER",Nil,'')) <> 'N',30,SuperGetMV("MV_LJINTER"))
	ElseIf cTypeCard == 'CD'
		cGetData := dDataBase
	EndIf
EndIf

If lContTef .Or. nCards == 1
	
	If oLblData <> Nil
		STIClnVar(.F.)
	EndIf
	
	 /* Label e Get: Data */
	oLblData := TSay():New(POSVERT_PAYLABEL1, POSHOR_PAYCOL1, {||STR0001}, oPnlAdconal,, ,,,,.T.,,,,8)
	oGetData := TGet():New(POSVERT_PAYGET1,POSHOR_PAYCOL1,{|u| If(PCount()>0,cGetData:=u,cGetData)},oPnlAdconal,LARG_GET_DATE,ALTURAGET,,,,,,,,.T.,,,{||.F.},,,,,,,,,,,,.T.)
	
	oLblData:SetCSS( POSCSS (GetClassName(oLblData), CSS_LABEL_FOCAL )) 
	oGetData:SetCSS( POSCSS (GetClassName(oGetData), CSS_GET_NORMAL )) 
	
	 /* Label e Get: Valor */
	oLblValor := TSay():New(POSVERT_PAYLABEL1, POSHOR_PAYCOL2, {||STR0002}, oPnlAdconal,, ,,,,.T.,,,,8)
	oGetValor := TGet():New(POSVERT_PAYGET1,POSHOR_PAYCOL2,{|u| If(PCount()>0,cGetVal:=u,cGetVal)},oPnlAdconal,LARG_GET_VALOR,ALTURAGET,"@E 99,999,999.99",,,,,,,.T.,,,,,,,lReadOnly,,,,,,,,.T.)
	
	oLblValor:SetCSS( POSCSS (GetClassName(oLblValor), CSS_LABEL_FOCAL )) 
	oGetValor:SetCSS( POSCSS (GetClassName(oGetValor), CSS_GET_NORMAL )) 
	
	If lContTef .OR. !STWChkTef("CC")
	
		/* Label e Get: Parcelas */
		oLblParcels := TSay():New(POSVERT_PAYLABEL1, oPnlAdconal:nWidth/2.5, {||STR0003}, oPnlAdconal,, ,,,,.T.,,,,8)
		oGetParcels := TGet():New(POSVERT_PAYGET1,oPnlAdconal:nWidth/2.5,{|u| If(PCount()>0,nGetParc:=u,nGetParc)},oPnlAdconal,40,ALTURAGET,"@E 9999",,,,,,,.T.,,,,,,,lReadOnly,,,,,,,,.T.)
		
		oLblParcels:SetCSS( POSCSS (GetClassName(oLblParcels), CSS_LABEL_FOCAL )) 
		oGetParcels:SetCSS( POSCSS (GetClassName(oGetParcels), CSS_GET_NORMAL )) 
	
		//so exibe combo da administradora se estiver cadastrada
		If Len(aAdmFin) > 0
		
			/* Label e Get: Administradora Financeira */
			oLblAdmFin := TSay():New(POSVERT_PAYLABEL2, POSHOR_PAYCOL1, {||STR0007}, oPnlAdconal,, ,,,,.T.,,,,8) //'Adm.Financeira'
			oCboAdmFin := TComboBox():New(	POSVERT_PAYGET2	, POSHOR_PAYCOL1, {|u| If(PCount()>0,cCboAdmFin:=u,cCboAdmFin)}	, aAdmFin		,;
											LARG_GET_DATE+40, 100			, oPnlAdconal									, Nil			,; 
											/* bChange */	, /* bValid*/	, /* nClrBack*/									, /* nClrText*/	,;
											.T./* lPixel*/	,  				, Nil											, Nil			,;
											/* bWhen*/		, Nil			, Nil											, Nil			,; 
											Nil				, cCboAdmFin	, /* cLabelText*/ 								,/* nLabelPos*/	,;
											Nil				, /*nLabelColor*/  )
			
		
			oLblAdmFin:SetCSS( POSCSS (GetClassName(oLblAdmFin), CSS_LABEL_FOCAL )) 
			oCboAdmFin:SetCSS( POSCSS (GetClassName(oCboAdmFin), CSS_GET_NORMAL )) 
			
			oCboAdmFin:SetItems(aAdmFin)
	
		EndIf	
		
		
		/* NSU */ 
		oLblNSU := TSay():New(POSVERT_PAYLABEL2, POSHOR_PAYCOL2, {||STR0011}, oPnlAdconal,, ,,,,.T.,,,,8) // "NSU" 
		oGetNSU := TGet():New(POSVERT_PAYGET2,POSHOR_PAYCOL2,{|u| If(PCount()>0,cGetNSU:=u,cGetNSU)},oPnlAdconal,80,ALTURAGET,"@E " + Replicate("9",Len(cGetNSU)),,,,,,,.T.,,,,,,,,,,,,,,,.T.)
		
		oLblNSU:SetCSS( POSCSS (GetClassName(oLblNSU), CSS_LABEL_FOCAL )) 
		oGetNSU:SetCSS( POSCSS (GetClassName(oGetNSU), CSS_GET_NORMAL )) 
		
		/* AutorizaÁ„o */
		oLblAutoiz := TSay():New(POSVERT_PAYLABEL2, oPnlAdconal:nWidth/2.5, {|| STR0012}, oPnlAdconal,, ,,,,.T.,,,,8) // "AutorizaÁ„o" 
		oGetAutoriz := TGet():New(POSVERT_PAYGET2,oPnlAdconal:nWidth/2.5,{|u| If(PCount()>0,cGetAutoriz:=u,cGetAutoriz)},oPnlAdconal,40,ALTURAGET,"@E " + Replicate("9",Len(cGetAutoriz)),,,,,,,.T.,,,,,,,,,,,,,,,.T.)
		
		oLblAutoiz:SetCSS(  POSCSS (GetClassName(oLblAutoiz), CSS_LABEL_FOCAL )) 
		oGetAutoriz:SetCSS( POSCSS (GetClassName(oGetAutoriz), CSS_GET_NORMAL ))
		
	EndIf
	
	/* Button: Cancelar */
	oBtnCa	:= TButton():New(POSVERT_BTNPAY,00,STR0005,oPnlAdconal,{|| STIPayCancel(), STISetContTef(.F.) },LARGBTN,ALTURABTN,,,,.T.)
	oBtnCa:SetCSS( POSCSS (GetClassName(oBtnCa), CSS_BTN_ATIVO ))

EndIf

/* Button: OK */
oBtnOk := TButton():New(POSVERT_BTNPAY,POSHOR_BTNCONFPAY,STR0004,oPnlAdconal,{|| IIf( !FindFunctio("STBValFormPay") .Or. STBValFormPay(cTypeCard,cGetVal,nGetParc), STICCConfPay(oGetData, oGetValor, oGetParcels, oPnlAdconal, cTypeCard , lContTef , cGetNSU , cGetAutoriz, nGetParc), Nil) },LARGBTN,ALTURABTN,,,,.T.)
oBtnOk:SetCSS( POSCSS (GetClassName(oBtnOk), CSS_BTN_FOCAL )) 

If lContTef .AND. Len(aAdmFin) = 0
	STIPayCancel()
	STFMessage(ProcName(),"STOP",STR0024)  //"N„o foi encontrado Administradora para a Forma de Pagamento Informada."
	STFShowMessage(ProcName())
EndIf

oGetValor:SetFocus()

Return .T.

//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} ModelDef

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	28/01/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function ModelCard()

Local oStruMst 	:= FWFormModelStruct():New()//Variavel para criar a estrutura da tabela

oModel := MPFormModel():New('STIPayCard')
oModel:SetDescription("Cartao")

oStruMst:AddTable("SL4",{"L4_FILIAL"},"Cartao")

oStruMst := STIStruMod(oStruMst)
oModel:AddFields( 'CARDMASTER', Nil, oStruMst)

Return oModel

//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STIStruMod
Estrutura do Model

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	29/01/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Static Function STIStruMod(oStru)

Default oStru := Nil

oStru:AddField(	STR0006		,; //[01] Titulo do campo
					STR0006		,; //[02] Desc do campo
					"L4_FILIAL"	,; //[03] Id do Field
					"C"				,; //[04] Tipo do campo
					8				,; //[05] Tamanho do campo
					0				,; //[06] Decimal do campo
					Nil				,; //[07] Code-block de validacao do campo
					Nil				,; //[08] Code-block de validacao When do campo
					Nil				,; //[09] Lista de valores permitido do campo
					Nil				,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil				,; //[11] Code-block de inicializacao do campo
					Nil				,; //[12] Indica se trata-se de um campo chave
					Nil				,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.				)  //[14] Indica se o campo e virtual

oStru:AddField(	STR0001		,; //[01] Titulo do campo
					STR0001		,; //[02] Desc do campo
					"L4_DATA"	,; //[03] Id do Field
					"D"			,; //[04] Tipo do campo
					8			,; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					FwBuildFeature( STRUCT_FEATURE_INIPAD,"dDataBase" ),; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual

oStru:AddField(	STR0002	,; //[01] Titulo do campo
					STR0002	,; //[02] Desc do campo
					"L4_VALOR"	,; //[03] Id do Field
					"N"			,; //[04] Tipo do campo
					16			,; //[05] Tamanho do campo
					2			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual

oStru:AddField(	STR0003	,; //[01] Titulo do campo
					STR0003	,; //[02] Desc do campo
					"L4_PARC"	,; //[03] Id do Field
					"N"			,; //[04] Tipo do campo
					10			,; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual

oStru:AddField(	STR0008 ,; //[01] Titulo do campo   //'Adm.Finan'
					STR0008 ,; //[02] Desc do campo  	//'Adm.Finan'
					"L4_ADMINIS",; //[03] Id do Field
					"C"			,; //[04] Tipo do campo
					TamSx3('L4_ADMINIS')[1],; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual
					
oStru:AddField(		STR0011 	,; //[01] Titulo do campo   //"NSU"	
					STR0011 	,; //[02] Desc do campo  	//"NSU"
					"L4_NSUTEF"	,; //[03] Id do Field
					"C"			,; //[04] Tipo do campo
					TamSx3('L4_NSUTEF')[1],; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual
					
oStru:AddField(		STR0012 	,; //[01] Titulo do campo   //"AutorizaÁ„o" 
					STR0012 	,; //[02] Desc do campo  	//"AutorizaÁ„o"
					"L4_AUTORIZ",; //[03] Id do Field
					"C"			,; //[04] Tipo do campo
					TamSx3('L4_AUTORIZ')[1],; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual
					
oStru:AddField(		STR0020					,; //[01] Titulo do campo   //'ID Cart‰o' 
					STR0021 				,; //[02] Desc do campo  	//'Identific. Cart‰o'
					"L4_FORMAID"			,; //[03] Id do Field
					"C"						,; //[04] Tipo do campo
					TamSX3('L4_FORMAID')[1]	,; //[05] Tamanho do campo
					0			,; //[06] Decimal do campo
					Nil			,; //[07] Code-block de validacao do campo
					Nil			,; //[08] Code-block de validacao When do campo
					Nil			,; //[09] Lista de valores permitido do campo
					Nil			,; //[10] Indica se o campo tem preenchimento obrigatorio
					Nil			,; //[11] Code-block de inicializacao do campo
					Nil			,; //[12] Indica se trata-se de um campo chave
					Nil			,; //[13] Indica se o campo pode receber valor em uma operacao de update.
					.T.			)  //[14] Indica se o campo e virtual
					

Return oStru

//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STICCConfPay
Confirma o pagamento da transacao

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	29/01/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STICCConfPay(	oGetData	, 	oGetValor	, oGetParcels	, oPnlAdconal, ;
						cTypeCard 	,	lPContTef	, cGetNSU 		, cGetAutoriz, ;
						nParcel 	) 

Local oMdl 			:= Nil								//Recupera o model ativo
Local oTEF20		:= Nil								//Obj TEF
Local lRet			:= .T.								//Retorno da ValidaÁ„o
Local nTotPago	 	:= 0								//total Pago
Local nTotVenda 	:= 0								//total da Venda
Local lRecebTitle 	:= STIGetRecTit()					//Indica se eh recebimento de titulos
Local lValidaNSU	:= SuperGetMv( "MV_LJNSU",,.T. )	//NSU e AutorizaÁ„o obrigatÛrios para Cart„o de CrÈdito
Local aCallADM		:= {}								//Array com os dados de pagamento do orÁamento importado 
Local lConfPay		:= .T.								//Valida se o pagamento com TEF foi efetuado com sucesso

Default lPContTef 	:= .F.
Default cGetNSU 	:= ""
Default cGetAutoriz := ""
Default nParcel 	:= IIF(ValType(oGetParcels) == 'O', Val(oGetParcels:cText) , 1)

//Parcela tem que ser 1 - mesmo se for a vista
If nParcel < 1
	nParcel := 1
EndIf

ModelCard()
oMdl := oModel:GetModel("CARDMASTER")

oMdl:DeActivate()
oMdl:Activate()

oMdl:LoadValue("L4_FILIAL", xFilial("SL4"))
oMdl:LoadValue("L4_DATA", oGetData:cText)
oMdl:LoadValue("L4_VALOR", oGetValor:cText)
oMdl:LoadValue("L4_PARC", nParcel)
oMdl:LoadValue("L4_ADMINIS", SubStr(cCboAdmFin,1,TamSx3('L4_ADMINIS')[1]))

If !Empty(cGetNSU)
	oMdl:LoadValue("L4_NSUTEF", cGetNSU)
EndIf
If !Empty(cGetAutoriz)
	oMdl:LoadValue("L4_AUTORIZ", cGetAutoriz)
EndIf

nTotPago  := STIGetTotal() + oGetValor:cText //Retorna o Total Pago
nTotVenda := STDGPBasket( "SL1" , "L1_VLRTOT" )
                     

//Nao permite troco em cartao, em caso de homologacao de PAF, dever· ser realizado tratamento por meio de lHomolog
If !lRecebTitle .AND. nTotPago > nTotVenda
	If ((STWChkTef("CC") .Or. cTypeCard == "CC") .Or. (STWChkTef("CD") .Or. cTypeCard == "CD"))
		lRet := .F.
		STFMessage(ProcName(),"STOP",STR0009 )	// "Valor informado superior ao saldo a pagar. N„o È permitido troco em cart„o."
		STFShowMessage(ProcName())	
		STFCleanMessage(ProcName())
	EndIf		
EndIf

If lValidaNSU .AND. (lPContTef .OR. !STWChkTef("CC")) .AND. (Empty(cGetNSU) .OR. Empty(cGetAutoriz))
	lRet := .F.
	STFMessage(ProcName(),"STOP",STR0022) //"Por favor, preencha o cÛdigo NSU e o cÛdigo de autorizaÁ„o!"
	STFShowMessage(ProcName())	
EndIf

If lRet
	
	If lHomolPaf
		STFCleanInterfaceMessage()
	EndIf
	
	oTEF20 := STBGetTEF()

	//Verifica se a transacao foi realizada com sucesso
	lConfPay := STWTypeTran(oMdl, oTEF20, cTypeCard, nParcel, lPContTef)
	
	aCallADM := STIGetaCallADM()
	
	If STBIsImpOrc() .And. Len(aCallADM) > 1 .And. (nCards < Len(aCallADM) .Or. !lConfPay) .And. (  aCallADM[nCards + IIF(lConfPay, 1, 0) ,5] $ "CC|CD" )  
		If lConfPay
			nCards += 1
		EndIf
		
		// Atualiza os valores do Painel para o proximo Cart„o
		STIPayCard(oPnlAdconal, aCallAdm[nCards][5], aCallAdm[nCards][2], aCallAdm[nCards][3])
	Else
		// Limpa objetos da tela de cart„o
		STIClnVar(.T.)
		
		nCards := 1
		oPnlAdconal:Hide()
		STIEnblPaymentOptions()
	EndIf
EndIf
		
Return lRet


//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STIGetCard
Retorna que teve transacao TEF

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	08/02/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STIGetCard()
Return lCard

//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STISetCard
Seta a variavel lCard para .F.

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	08/02/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STISetCard(lCartao)

Default lCartao := .F.

lCard := lCartao

Return

//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STISetTef
Set no objeto do TEF

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	27/03/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STISetTef(oTEF)
oTEF20 := oTEF
Return .T.


//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STICardOrc
Chamada somente quando for importacao de orcamento

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	08/02/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STICardOrc(dDate, nValor, nParcels, cAdm, cTypeCard)

Local oMdl 	:= Nil		//Recupera o model ativo
Local oTEF20	:= Nil		//Obj TEF

Default nParcels := 1

//Parcela tem que ser 1 - mesmo se for a vista
If nParcels < 1
	nParcels := 1
EndIf

ModelCard()
oMdl := oModel:GetModel("CARDMASTER")

oMdl:DeActivate()
oMdl:Activate()

oMdl:LoadValue("L4_FILIAL", xFilial("SL4"))
oMdl:LoadValue("L4_DATA", dDate)
oMdl:LoadValue("L4_VALOR", nValor)
oMdl:LoadValue("L4_PARC", nParcels)
oMdl:LoadValue("L4_ADMINIS", cAdm)

oTEF20 := STBGetTEF()

STWTypeTran(oMdl, oTEF20, cTypeCard)

Return .T.
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STISetContTef
Informa a variavel Static que o usuario quer passar o 

@param   	
@author  	Vendas & CRM
@version 	P12
@since   	08/02/2013
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Function STISetContTef(lCont)
lContTef := lCont
Return .T.


//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STICrdSlAdm
SeleÁ„o da administradora Financeira
@param  aAdmSel - Array das Administradoras com as formas de pagamento
@param  nValor - Valor do pagamento
@param 	cAdmin - Administradora Financeira
@author  	Vendas & CRM
@version 	P12
@since   	24/02/2015
@return  	aRet - Array com os dados da adminsitradora Financeira selecionada
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹

Function STICrdSlAdm(aAdmSel, nValor, cAdmin, lIsCard)

Local aRet := {} //Retorno da Rotina
Local nPosAdm	:= 0 //Retorna a Adm selecionada
Local aCoordAdms    := MsAdvSize(.T.)  //Vetor com as coordenadas da tela
Local oDlgAdms      := Nil  //Objeto com a tela de escolha das Administradoras
Local oListAdms     := Nil  //Listbox com as administradoras cadastradas
Local cTitle		:= "" //Titulo da Tela
Local cMsgTela 		:= "" //mensagem da Tela
Local aAdmTmp		:= {} //Array temporario
Local oBtnAdm		:= NIL
Local oFont 		:= "" //Font
Local oSay1 		:= NIL //Say
Local cGetList 		:= "" //Lista de GEt
Local oListFont 	:= TFont():New("Courier New") 	// Fonte utilizada no listbox
Local lMobile		:= STFGetCfg("lMobile", .F.)	//Smart Client Mobile  //rafael

lMobile := ValType(lMobile) == "L" .AND. lMobile  //rafael

DEFAULT	aAdmSel	:= {}
Default nValor 	:= 0
Default cAdmin 	:= ""
Default lIsCard := .T. //Define se È selecao de Adm. Financeira para Cart„o ou N„o

If lIsCard
	cTitle   := STR0014 //"SeleÁ„o da Administradora de Cart„o de CrÈdito/DÈbito"
	cMsgTela := STR0013 + cAdmin//"Selecione a administradora do cart„o: "
Else
	cTitle   := STR0019 //"Selecione a administradora"
	cMsgTela := STR0019 //"Selecione a administradora"
EndIf

If !lMobile
	Aeval(aAdmSel, { | l | aAdd(aAdmTmp, {.f.,  l[1], l[2], l[3] })})
Else
	Aeval(aAdmSel, { | l | aAdd(aAdmTmp, RTrim(l[3]) + " / " + Rtrim(l[2]) ) })
EndIf

//Se nao foi identificada a Administradora, obriga que usuario selecione uma das administradoras validas
While nPosAdm <= 0
	If !lMobile		

		oDlgAdms := TDialog():New(000,000,aCoordAdms[6]/2,aCoordAdms[5]/2,OemToAnsi(cTitle),,,,,,,,oMainWnd,.T.)
			TSay():New(005,003,{|| cMsgTela },oDlgAdms,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,oDlgAdms:nClientWidth/2-7,008)
			TGroup():New(015,003,oDlgAdms:nClientHeight/2-30,oDlgAdms:nClientWidth/2-7,STR0015,oDlgAdms,,,.T.,.F. ) //"Lista das Administradoras Cadastradas"
				oListAdms := TWBrowse():New(025,005,oDlgAdms:nClientWidth/2-15,oDlgAdms:nClientHeight/2-58,,{" ",STR0016, STR0017,STR0018,},,oDlgAdms,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Codigo"#"Tipo"#"Administradora"
					oListAdms:SetArray(aAdmTmp)
					oListAdms:bLDblClick := {||	STICrdLblClick(@oListAdms,@aAdmTmp,@nPosAdm) }
	
					oListAdms:bLine := {||{ IIf(aAdmTmp[oListAdms:nAt][1],LoadBitmap( GetResources(), "CHECKED" ),LoadBitmap( GetResources(), "UNCHECKED" )),;
											aAdmTmp[oListAdms:nAt][2],;
											aAdmTmp[oListAdms:nAt][3],;
											aAdmTmp[oListAdms:nAt][4] }}
			TButton():New(oDlgAdms:nClientHeight/2-27,003,OemToAnsi("&Ok"),oDlgAdms,{|| oDlgAdms:End() },040,010,,,,.T.,,,,{|| })
		oDlgAdms:Activate(,,,.T.)
		Else
			DEFINE FONT oFont NAME "Courier New" SIZE 09,20
			DEFINE MSDIALOG oDlgAdms TITLE cTitle FROM 323, 412  TO 823, 912 COLORS 0, 12632256 PIXEL  STYLE DS_MODALFRAME STATUS
	
	
					oSay1 := TSay():New(010,003, {|| STR0023 }, oDlgAdms,,,,,,.T.)  // "Adminsitradora / Tipo "
					oSay1:SetCSS( POSCSS (GetClassName(oSay1), CSS_LABEL_FOCAL )) 

					oListAdms := 	TListBox():Create(oDlgAdms, 025, 005, {|u| If(PCount()>0,cGetList:=u,cGetList)}, , (200-005) , (220-025) ,{|o| nPosAdm :=  oListAdms:GetPos()  },,,,.T.,,{|o| nPosAdm :=  oListAdms:GetPos()  },oListFont)
						oListAdms:SetCSS( POSCSS (GetClassName(oListAdms), CSS_LISTBOX )) 
		
						oListAdms:SetArray(aAdmTmp)
				oBtnAdm := TButton():New(231,275/1.75,OemToAnsi("&Ok"),oDlgAdms,{|| oDlgAdms:End() },060,020,,,,.T.,,,,{|| })
				oBtnAdm:SetCSS( POSCSS (GetClassName(oBtnAdm), CSS_BTN_FOCAL))
			ACTIVATE MSDIALOG oDlgAdms CENTERED 
		
		EndIf

EndDo

If nPosAdm > 0
	aRet := aAdd(aRet, {aClone(aAdmSel[nPosAdm])})
EndIf

Return aRet	


//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
/*/{Protheus.doc} STICrdLblClick
FunÁ„o associada ao evento duploclique do grid de administradoras
@param  oListAdms - Array das Administradoras com as formas de pagamento
@param  aListAdms - Array de administradoras financeiras
@param 	nPosAdm - Posicao da administradora selecionada
@author  	Vendas & CRM
@version 	P12
@since   	24/02/2015
@return  	
@obs     
@sample
/*/
//‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
Static Function STICrdLblClick(oListAdms,aListAdms,nPosAdm)
Local nI := 0 //contador

Default oListAdms := NIL
Default aListAdms := {}
Default nPosAdm := 0

aListAdms[oListAdms:nAt,1] := !aListAdms[oListAdms:nAt,1]

For nI := 1 To Len(aListAdms)
	If nI <> oListAdms:nAt
		aListAdms[nI,1] := .F.
	EndIf
Next nI

nPosAdm := oListAdms:nAt                  
oListAdms:Refresh()

Return(Nil)

//------------------------------------------------------------------------------
/*{Protheus.doc} STIClnVar
FunÁ„o para limpar os objetos Static da criaÁ„o da tela de cart„o
@param   	
@author  	eduardo.sales
@version 	P11
@since   	02/02/2017
@return  	Nil
@obs     
@sample
/*/
//------------------------------------------------------------------------------
Static Function STIClnVar(lAll) 

oLblData 		:= Nil
oGetData 		:= Nil
oLblValor		:= Nil
oGetValor		:= Nil
oLblParcels		:= Nil
oGetParcels		:= Nil
oBtnOk			:= Nil
oBtnCa			:= Nil
oLblAdmFin		:= Nil
oCboAdmFin		:= Nil
oLblNSU			:= Nil
oGetNSU			:= Nil
oLblAutoiz		:= Nil
oGetAutoriz		:= Nil			

If lAll
	cGetData	:= ""
	cGetVal		:= ""
	cGetNSU		:= ""
	cGetAutoriz	:= ""
	nGetParc	:= 1
	aAdmFin		:= {}
EndIf

Return .T.

//------------------------------------------------------------------------------
/*{Protheus.doc} STISetnCards
FunÁ„o para Setar a vari·vel contadora de cart„o
@param   	
@author  	fabiana.silva
@version 	P11
@since   	19/04/2017
@return  	nCards
@obs     
@sample
/*/
//------------------------------------------------------------------------------
Function STISetnCards(nCard)
Default nCard := 1

nCards := nCard

Return nCards