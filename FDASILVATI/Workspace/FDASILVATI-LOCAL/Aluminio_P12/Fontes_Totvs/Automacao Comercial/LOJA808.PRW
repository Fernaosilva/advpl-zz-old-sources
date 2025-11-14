#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "LOJA808.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} RMS_MOVIMENTOS
Funcao pincipal do job para subida das infomacoes para o RMS

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSMOV(cCompany,cBranch)
Local aRotina	:= {} //Recebe as rotinas de exportacao

Default cCompany	:= ''  
Default cBranch	:= ''

If !Empty(cCompany) .AND. !Empty(cBranch)

	RpcSetType ( 3 )
	PREPARE ENVIRONMENT EMPRESA cCompany FILIAL cBranch
    
	LJRMSINV(cCompany,cBranch) //Movimentos
	LJRMSCAN(cCompany,cBranch) //Cancelamentos
	LJRMSLIF(cCompany,cBranch) //Sangria
	LJRMSSER(cCompany,cBranch) //Serviços
	LJRMSSUP(cCompany,cBranch) //Suprimentos
	LJRMSZRE(cCompany,cBranch) //Reducao z
	
	RESET ENVIRONMENT
	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSINV
Funcao responsavel por subida das informacoes das tabelas SL1, SL2, SL4

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSINV(cCompany,cBranch)
 
Local oDados		:= WSImportService():New() 	//Objeto de webservice para exportacao dos dados
Local aTaxas		:= {}						//Taxas
Local aTemp			:= {}						//Array temporario
Local c1SrvStruct	:= 'ImportService_ZReadTaxDTO'		//Estrutua da classe
Local c2SrvStruct	:= 'ImportService_InvoiceItemDTO'	//Estrutua da classe
Local c3SrvStruct	:= 'ImportService_TenderDTO'        //Estrutua da classe
Local cQuery 		:= ''				//Query
Local cAlias    	:= GetNextAlias() 	//Alias para query
Local cQuery2 		:= ''               //Query
Local cAlias2    	:= GetNextAlias() 	//Alias para query
Local cQuery3 		:= ''               //Query
Local cAlias3    	:= GetNextAlias() 	//Alias para query
Local x			:= 0					//Variavel de loop
Local cVendPad	:= '' //Vendedor padrao
Local cFilRms		:= '' //Filial da RMS 
Local lSlx			:= .F. //Verifica se tem slx
Local nTotDiscItem := 0 //Valor total dos descontos no item

Default cCompany := ""
Default cBranch := ""

oDados:_URL := LJRMSWS()
oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT) 

	oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	// Lista de produtos do cupom
	oDados:OWSINVOICEDTO:OWSTENDER	:= ImportService_ArrayOfTenderDTO():New() 		// Lista de formas de pagamento do cupom.
	oDados:OWSZREADDTO:OWSTAXES 	:= ImportService_ArrayOfZReadTaxDTO():New() 	// Taxas de imposto.

	cVendPad := SuperGetMv('MV_VENDPAD',,'')	

	cQuery := " SELECT       	"+CRLF 
	cQuery += " L1_CONTDOC,    	"+CRLF
	cQuery += " L1_DOC,		 	"+CRLF
	cQuery += " L1_TROCO1,	 	"+CRLF
	cQuery += " L1_CLIENTE,  	"+CRLF
	cQuery += " L1_LOJA,	 		"+CRLF
	cQuery += " L1_EMISSAO, 		"+CRLF 
	cQuery += " L1_EMISNF, 		"+CRLF	
	cQuery += " L1_EMISNF, 		"+CRLF	
	cQuery += " L1_DESCFIN, 		"+CRLF	
	cQuery += " L1_DESCONT,  	"+CRLF
	cQuery += " L1_TIPODES, 		"+CRLF 
	cQuery += " L1_HORA, 		"+CRLF 
	cQuery += " L1_VALBRUT, 		"+CRLF 
	cQuery += " L1_VLRLIQ, 		"+CRLF 
	cQuery += " L1_ESTACAO,   	"+CRLF 
	cQuery += " L1_VEND,  		"+CRLF 
	cQuery += " L1_HORA,  		"+CRLF
	cQuery += " L1_FILIAL, 	 	"+CRLF
	cQuery += " L1_OPERADO,	 	"+CRLF
	cQuery += " L1_NUM,	  		"+CRLF
	cQuery += " L1_PDV,	  		"+CRLF
	cQuery += " L1_SERIE,  		"+CRLF
	cQuery += " L1_DTMOV,  		"+CRLF
	cQuery += " L1_DTFIM,  		"+CRLF	
	cQuery += " L1_HRFIM,  		"+CRLF	
	cQuery += " R_E_C_N_O_	 	"+CRLF
	cQuery += " FROM "+RetSqlName("SL1")+" L1 "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' 		"+CRLF
	cQuery += " AND L1_SITUA <> '01' 			"+CRLF   
	cQuery += " AND L1_DOC	<> '' 				"+CRLF   
	
	If Select(cAlias) >0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())

        //Cabeçalho do cupom
		oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	// Lista de produtos do cupom
		oDados:OWSINVOICEDTO:OWSTENDER	:= ImportService_ArrayOfTenderDTO():New() 		// Lista de formas de pagamento do cupom.
		oDados:OWSZREADDTO:OWSTAXES 	:= ImportService_ArrayOfZReadTaxDTO():New() 		// Taxas de imposto.

		oDados:OWSINVOICEDTO:NCCF						:= Val((cAlias)->(L1_CONTDOC))			
		oDados:OWSINVOICEDTO:NCOO				   		:= Val((cAlias)->(L1_DOC))				
		oDados:OWSINVOICEDTO:NCHANGE					:= (cAlias)->(L1_TROCO1)			
		oDados:OWSINVOICEDTO:CDATE						:= Substr((cAlias)->(L1_EMISSAO),1,4)+'-'+Substr((cAlias)->(L1_EMISSAO),5,2)+'-'+Substr((cAlias)->(L1_EMISSAO),7,2) 		
		oDados:OWSINVOICEDTO:CINITIALISSUANCEDATE		:= Substr((cAlias)->(L1_EMISSAO),1,4)+'-'+Substr((cAlias)->(L1_EMISSAO),5,2)+'-'+Substr((cAlias)->(L1_EMISSAO),7,2)
		oDados:OWSINVOICEDTO:CENDISSUANCEDATE			:= Substr((cAlias)->(L1_DTFIM),1,4)+'-'+Substr((cAlias)->(L1_DTFIM),5,2)+'-'+Substr((cAlias)->(L1_DTFIM),7,2)
		oDados:OWSINVOICEDTO:CMOVDATE					:= Substr((cAlias)->(L1_DTMOV),1,4)+'-'+Substr((cAlias)->(L1_DTMOV),5,2)+'-'+Substr((cAlias)->(L1_DTMOV),7,2)		
		oDados:OWSINVOICEDTO:NDISCOUNTAMOUNT			:= (cAlias)->(L1_DESCONT)
		oDados:OWSINVOICEDTO:CDISCOUNTTYPE				:= '$'  			
		oDados:OWSINVOICEDTO:CENDTIME					:= (cAlias)->(L1_HRFIM)				
		oDados:OWSINVOICEDTO:NGROSSAMOUNT				:= (cAlias)->(L1_VALBRUT)			 	
		oDados:OWSINVOICEDTO:NNETAMOUNT					:= (cAlias)->(L1_VLRLIQ)		
		oDados:OWSINVOICEDTO:NPOSNUMBER					:= Val((cAlias)->(L1_ESTACAO))	
				
		lSlx := LjValidSlx((cAlias)->(L1_PDV),(cAlias)->(L1_DOC),(cAlias)->(L1_SERIE),(cAlias)->(L1_NUM)) 
		If lSlx
			oDados:OWSINVOICEDTO:LCANCELLEDFLAG := .T.
			//Atualiza a data de movimentação com a data atual pois no cancelamento não é preenchido o L1_DTMOV 
			If Empty(oDados:OWSINVOICEDTO:CMOVDATE)
				oDados:OWSINVOICEDTO:CMOVDATE := Substr(Date(),1,4)+'-'+Substr(Date(),5,2)+'-'+Substr(Date(),7,2)
			EndIf
		Else
			oDados:OWSINVOICEDTO:LCANCELLEDFLAG := .F.
		EndIf 		
		If Upper(AllTrim((cAlias)->(L1_VEND))) <> Upper(AllTrim(cVendPad))
			oDados:OWSINVOICEDTO:NSALESMANID := Val((cAlias)->(L1_VEND)) 
		EndIf		
		oDados:OWSINVOICEDTO:CSTARTTIME	:= (cAlias)->(L1_HORA) 		
		cFilRms := LjDePFilial((cAlias)->(L1_FILIAL))			
		If !Empty(cFilRms)			
			oDados:OWSINVOICEDTO:NSTORECODE := Val(cFilRms) 
		EndIf

		oDados:OWSINVOICEDTO:CCUSTOMERCRMID := ''
		oDados:OWSINVOICEDTO:CCUSTOMERADDRESS := ''
		oDados:OWSINVOICEDTO:CCUSTOMERID := ''
				
		//cancelamentos
		oDados:OWSINVOICEDTO:NCANCELLEDPRODUCTSAMOUNT	:= 0	
		
		nOperador := LjDePCaixa((cAlias)->(L1_OPERADO))
		If !Empty(nOperador) 
			oDados:OWSINVOICEDTO:NOPERATORID := Val(nOperador) 
		EndIf
		
		oDados:OWSINVOICEDTO:NADDITIONAMOUNT			:= 0	 
		oDados:OWSINVOICEDTO:NADDITIONPRODUCTSAMOUNT	:= 0

		oDados:OWSINVOICEDTO:NID						:= 0 
		oDados:OWSINVOICEDTO:LEXPORTEDFLAG			:=.F.
		oDados:OWSINVOICEDTO:CADDITIONTYPE			:= '$'

		//Itens do cupom
		aItem :={}
		
		cQuery2 := "SELECT  		"+CRLF 
		cQuery2 += " L2_DESCRI, 	"+CRLF 
		cQuery2 += " L2_UM, 		"+CRLF 
		cQuery2 += " L2_VALACRS,	"+CRLF 
		cQuery2 += " L2_CODBAR, 	"+CRLF 
		cQuery2 += " L2_PRODUTO,	"+CRLF 
		cQuery2 += " L2_DESC, 	"+CRLF 
		cQuery2 += " L2_VALDESC,	"+CRLF 
		cQuery2 += " L2_QUANT, 	"+CRLF 
		cQuery2 += " L2_ITEM, 	"+CRLF 
		cQuery2 += " L2_VLRITEM,	"+CRLF 
		cQuery2 += " L2_VRUNIT, 	"+CRLF 
		cQuery2 += " L2_EMISSAO,	"+CRLF 
		cQuery2 += " L2_VALICM, 	"+CRLF 
		cQuery2 += " L2_PRCTAB, 	"+CRLF 
		cQuery2 += " L2_BASEICM	"+CRLF 
		cQuery2 += " FROM "+RetSqlName("SL2")+" L2 	"+CRLF
		cQuery2 += " WHERE D_E_L_E_T_ = ' ' 			"+CRLF
		cQuery2 += " AND L2_DOC = '"+(cAlias)->(L1_DOC)+"'"+CRLF

		If Select(cAlias2) >0
			cAlias2->(DbCloseArea())
		EndIf		

		cQuery2 := ChangeQuery(cQuery2) 
		
		TcQuery cQuery2 New Alias (cAlias2)
		
		dbSelectArea(cAlias2)
		(cAlias2)->(dbGoTop())
		While (cAlias2)->(!EOF())

			aTemp := Array(23)

			aTemp[01]	:= (cAlias2)->(L2_DESCRI)	
			aTemp[02]	:= (cAlias2)->(L2_UM)		
			aTemp[05]	:=  0						
			
			If Empty((cAlias2)->(L2_CODBAR))
				dbSelectArea("SLK")
				SLK->(dbSetOrder(2)) //LK_FILIAL+LK_CODIGO+LK_CODBAR
				If SLK->(dbSeek(xFilial("SLK")+(cAlias2)->(L2_PRODUTO)))
					aTemp[06]	:=  Val(AllTrim(Substring(AllTrim(SLK->LK_CODBAR),1,Len(AllTrim(SLK->LK_CODBAR))-1)))	
					aTemp[07]	:=  Val(SubString(AllTrim(SLK->LK_CODBAR),Len(AllTrim(SLK->LK_CODBAR)),1))				
				EndIf
			Else
				aTemp[06]	:=  Val(AllTrim(Substring(AllTrim((cAlias2)->(L2_CODBAR)),1,Len(AllTrim((cAlias2)->(L2_CODBAR)))-1)))	
				aTemp[07]	:=  Val(Substring(AllTrim((cAlias2)->(L2_CODBAR)),Len(AllTrim((cAlias2)->(L2_CODBAR))),1))			
			EndIf
			
			aTemp[12]	:=  Val(AllTrim(Substring(AllTrim((cAlias2)->(L2_PRODUTO)),1,Len(AllTrim((cAlias2)->(L2_PRODUTO)))-1)))

          	//Produtos cancelados - inicio
          	If lSlx
				aTemp[04]	:=  .T. //Flag que determina se o produto inteiro foi ou não cancelado.
				aTemp[08]	:=  (cAlias2)->(L2_PRCTAB) * (cAlias2)->(L2_QUANT)//Valor de produtos cancelados.
				aTemp[09]	:=  (cAlias2)->(L2_QUANT) //Quantidade de produtos cancelados.
			Else
				aTemp[04]	:=  .F. //Flag que determina se o produto inteiro foi ou não cancelado.
				aTemp[08]	:=  0 //Valor de produtos cancelados.
				aTemp[09]	:=  0 //Quantidade de produtos cancelados.
			EndIf										
           //Produtos cancelados - Final
                
			//Impostos inicio
			aTemp[17]	:=  Posicione('SB0',1,(cAlias)->(L1_FILIAL)+(cAlias2)->(L2_PRODUTO),'B0_CODTRIB')		
			aTemp[03]	:=  Posicione('SB0',1,(cAlias)->(L1_FILIAL)+(cAlias2)->(L2_PRODUTO),'B0_TIPOTRI')
			aTemp[16]	:=  Posicione('SB1',1,XFilial('SB1')+(cAlias2)->(L2_PRODUTO),'B1_PICM')
			aTemp[18]	:=  (((cAlias2)->(L2_VLRITEM)*aTemp[16])/100) 
			aTemp[21]	:=  (((cAlias2)->(L2_VLRITEM)*aTemp[16])/100)		

			//Valores
			aTemp[12]	:=  Val(ALLTRIM(Substring(ALLTRIM((cAlias2)->(L2_PRODUTO)),1,Len(ALLTRIM((cAlias2)->(L2_PRODUTO)))-1)))
			aTemp[10]	:=  Val(Substring(ALLTRIM((cAlias2)->(L2_PRODUTO)),Len(ALLTRIM((cAlias2)->(L2_PRODUTO))),1))	  
			aTemp[11]	:=  (cAlias2)->(L2_VALDESC)			
			aTemp[13]	:=  0						
			aTemp[14]	:=  (cAlias2)->(L2_QUANT)
			aTemp[15]	:=  Val((cAlias2)->(L2_ITEM))						
			aTemp[19]	:=  (cAlias2)->(L2_PRCTAB) * (cAlias2)->(L2_QUANT)
			aTemp[20]	:=  (cAlias2)->(L2_PRCTAB)
			aTemp[22]	:=  Substr((cAlias2)->(L2_EMISSAO),1,4)+'-'+Substr((cAlias2)->(L2_EMISSAO),5,2)+'-'+Substr((cAlias2)->(L2_EMISSAO),7,2)	
			aTemp[23]	:=  (cAlias)->(L1_HORA) 
			
			nTotDiscItem +=  (cAlias2)->(L2_VALDESC)

			aAdd(aItem,aTemp)

			(cAlias2)->(dbSkip())
		EndDo                    
		
		(cAlias2)->(dbCloseArea())

		//Valor total dos descontos nos itens
		oDados:OWSINVOICEDTO:NDISCOUNTPRODUCTSAMOUNT := nTotDiscItem

		For x :=1 to Len(aItem)

			aAdd(oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO,(WSClassNew(c2SrvStruct)))

			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CDESCRIPTION		:=	aItem[x][01] 	//Descrição do produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CMEASUREUNIT		:=	aItem[x][02]	//Unidade de medida.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:LCANCELLEDFLAG		:=	aItem[x][04]	//Flag que determina se o produto inteiro foi ou não cancelado.		
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NADDITIONAMOUNT		:=	aItem[x][05]	//Valor de acréscimo concedido ao produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NAUTOMATIONCODE		:=	aItem[x][06]	//EAN do produto - Menos último dígitos
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NAUTOMATIONDIGIT	:= 	aItem[x][07]	//Digito Verificador (ùltimo dgito do EAN)
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NCANCELLEDAMOUNT	:=	aItem[x][08]	//Valor de produtos cancelados.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NCANCELLEDQUANTITY	:=	aItem[x][09]	//Quantidade de produtos cancelados.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NDIGITID				:=	aItem[x][10]	//Dígito interno do produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NDISCOUNTAMOUNT		:=	aItem[x][11]	//Valor do desconto concedido ao produto.				
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NID					:=	aItem[x][12]	//Código interno do produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NPACKQUANTITY		:=	aItem[x][13]	//Quantidade do produto na embalagem.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NQUANTITY			:=	aItem[x][14]	//Quantidade do produto
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NSEQ					:=	aItem[x][15]	//Sequencial do produto.						
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NTOTALAMOUNT		:=	aItem[x][19]	//Valor total do produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NUNITPRICE			:=	aItem[x][20]	//Preço unitário.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CDATE				:=	aItem[x][22]	//Data que o produto foi registrado 
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CTIME				:=	aItem[x][23]	//Hora que o produto foi registrado 

           //Impostos
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CTAXCODE				:=	aItem[x][17]	//Código do imposto.		
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:CTAXTYPE				:=	aItem[x][03] 	//Tipo do imposto.			
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NTAXPERC				:=	aItem[x][16]	//Percentual do imposto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NTAXAMOUNT			:=	aItem[x][18]	//Valor de imposto sobre o produto.
			oDados:OWSINVOICEDTO:OWSITEMS:OWSINVOICEITEMDTO[x]:NVALUETAXLAW		:=	aItem[x][21]	//Valor de imposto (IBPT) referente à impressão no cupom.			

		Next
		
		//Forma de pagamento	
		aFormPag:= {}
			
		cQuery3 := " SELECT  	"+CRLF 
		cQuery3 += " L4_VALOR, 	"+CRLF 
		cQuery3 += " L4_TIPCART,	"+CRLF 
		cQuery3 += " L4_FORMA, 	"+CRLF 
		cQuery3 += " L4_TROCO, 	"+CRLF 
		cQuery3 += " L4_CONTDOC,	"+CRLF 
		cQuery3 += " L4_INSTITU,	"+CRLF 
		cQuery3 += " L4_DATA, 	"+CRLF 
		cQuery3 += " L4_FORMA, 	"+CRLF 
		cQuery3 += " L4_NSUTEF,	"+CRLF
		cQuery3 += " L4_NUMCART 	"+CRLF 			
		cQuery3 += " FROM "+RetSqlName("SL4")+" L4 	"+CRLF
		cQuery3 += " WHERE D_E_L_E_T_ = ' ' 			"+CRLF		
		cQuery3 += " AND L4_NUM = '"+(cAlias)->(L1_NUM)+"'"+CRLF
		
		If Select(cAlias3) >0
			cAlias3->(DbCloseArea())
		EndIf
	
		cQuery3 := ChangeQuery(cQuery3) 
		
		TcQuery cQuery3 New Alias (cAlias3)

		dbSelectArea(cAlias3)
		(cAlias3)->(dbGoTop())
		nCont:= 0 
		While (cAlias3)->(!EOF())
			
			ncont++
			aTemp:=Array(15)

			aTemp[01]	:= TABELA('24',(cAlias3)->(L4_FORMA),'X5_DESCRI')	
			If lSlx		
				aTemp[02]	:= .T.
			Else
				aTemp[02]	:= .F.
			EndIf		
			aTemp[03]	:= (cAlias3)->(L4_VALOR)	
			aTemp[04]	:= Val((cAlias3)->(L4_TIPCART))	
			aTemp[05]	:= 0												


			If AllTrim((cAlias3)->(L4_FORMA))=='CD'
				aTemp[06]	:= 1	//1-Débito / 2-Crédito		
			ElseIf  AllTrim((cAlias3)->(L4_FORMA))=='CC'
				aTemp[06]	:= 2	//1-Débito / 2-Crédito		
			Else
				aTemp[06]	:= 0	//1-Débito / 2-Crédito		
			EndIf
			
			aTemp[07]	:= (cAlias3)->(L4_TROCO)	
			aTemp[08]	:= 0 						
			aTemp[09]	:= Val((cAlias3)->(L4_CONTDOC))	
			aTemp[10]	:= 0  						
			aTemp[11]	:= Val((cAlias3)->(L4_INSTITU))
			aTemp[12]	:= Val((cAlias3)->(L4_NSUTEF))	
			aTemp[13]	:= ncont					      
			aTemp[14]	:= oDados:OWSINVOICEDTO:CDATE			
			aTemp[15]	:= (cAlias3)->(L4_FORMA)	 
			 
	   		aAdd(aFormPag,aTemp)

			(cAlias3)->(dbSkip())
		EndDo                    
		
		(cAlias3)->(dbCloseArea())

		For x:=1 to Len(aFormPag)
			aAdd(oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO,(WSClassNew(c3SrvStruct)))

			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:CDESCRIPTION		:= aFormPag[x][01]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:LCANCELLEDFLAG	:= aFormPag[x][02]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NAMOUNT 			:= aFormPag[x][03]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NBANDEIRACODE	:= aFormPag[x][04]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NBINCODE			:= aFormPag[x][05]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NCARDTYPE		:= aFormPag[x][06]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NCHANGE			:= aFormPag[x][07]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NCOMPANYCODE		:= aFormPag[x][08]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NGNF				:= aFormPag[x][09]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NID				:= aFormPag[x][10]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NNETWORKCODE		:= aFormPag[x][11]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NNSUCODE			:= aFormPag[x][12]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:NSEQ				:= aFormPag[x][13]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:CDATE				:= aFormPag[x][14]
			oDados:OWSINVOICEDTO:OWSTENDER:OWSTENDERDTO[x]:CCODE           := aFormPag[x][15]
        Next

		If (oDados:SETINVOICE ())
			Conout(oDados:OWSSETINVOICERESULT:CDESCRIPTION)
			Conout(oDados:OWSSETINVOICERESULT:CERRORMESSAGE)

			If (oDados:OWSSETINVOICERESULT:NSTATUS)==1 //Entregue com sucesso

				dbSelectArea('SL1')
				dbGoTo((cAlias)->(R_E_C_N_O_))

				RecLock("SL1",.F.)
				SL1->L1_SITUA := '01'
				MsUnlock()
				
				If lSlx
					RecLock("SLX",.F.)
					SLX->LX_SITUA := '01'
					MsUnlock()					
				EndIf
				Conout(STR0001) //"#Sucesso no processamento - LJRMSINV"

			Else
				Conout(STR0002) //"#Erro de Processamento após envio - LJRMSINV"			
			EndIf			
		Else
			Conout(STR0003) //"#Erro ao enviar os dados - LJRMSINV"
		EndIf
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

	/*______________________
	Fechamento do ambiente 
	______________________*/

Else
	Conout(STR0004) //"#Não foi possivel estabelecer a conexão - LJRMSINV"
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSLIF
Funcao responsavel por subida da sangria

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSLIF(cCompany,cBranch)

Local oDados		:= WSImportService():New() //Webservice movimentos da rms
Local c1SrvStruct	:= 'ImportService_ArrayOfZReadTaxDTO' //Classe do ws da rms
Local cQuery 		:= '' //Query
Local cAlias    	:= GetNextAlias() //Novo Alias
Local cFilRms		:= '' //Filial da rms
Local nOperador 	:= "" //De/para operador x caixa

Default cCompany := ""
Default cBranch := ""

oDados:_URL := LJRMSWS()

oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	
oDados:OWSZREADDTO:OWSTAXES 	:= WSClassNew(c1SrvStruct) 

oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT)

	oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	
	oDados:OWSZREADDTO:OWSTAXES 	:= WSClassNew(c1SrvStruct) 
	
	cQuery := " SELECT       	"+CRLF
	cQuery += " E5_DTDIGIT, 		"+CRLF	
	cQuery += " E5_DATA,  		"+CRLF	 
	cQuery += " E5_VALOR,		"+CRLF	  
	cQuery += " E5_NUMERO,		"+CRLF	  
	cQuery += " E5_BANCO, 		"+CRLF	 
	cQuery += " E5_HISTOR, 		"+CRLF	
	cQuery += " 0 ESTACAO,		"+CRLF	 
	cQuery += " E5_FILIAL, 		"+CRLF	 
	cQuery += " 0 SUPERVIS,		"+CRLF	 
	cQuery += " E5_MOEDA,		"+CRLF	 
	cQuery += " R_E_C_N_O_		"+CRLF	
	cQuery += " FROM "+RetSqlName("SE5")+" E5 "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND E5_TIPODOC = 'TR' "
	cQuery += " AND E5_RECPAG = 'P' "
	cQuery += " AND E5_NATUREZ = 'SANGRIA' "
	cQuery += " AND E5_SITUA <> '01' "
	
	If Select(cAlias) >0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())
	
		oDados:OWSLIFTDTO:CDATE		:= Substr((cAlias)->(E5_DTDIGIT),1,4)+'-'+Substr((cAlias)->(E5_DTDIGIT),5,2)+'-'+Substr((cAlias)->(E5_DTDIGIT),7,2) 
		oDados:OWSLIFTDTO:CMOVDATE	:= Substr((cAlias)->(E5_DATA),1,4)+'-'+Substr((cAlias)->(E5_DATA),5,2)+'-'+Substr((cAlias)->(E5_DATA),7,2)			
		oDados:OWSLIFTDTO:NAMOUNT	:= (cAlias)->(E5_VALOR) 
		oDados:OWSLIFTDTO:NCOO  		:= Val((cAlias)->(E5_NUMERO)) 
		oDados:OWSLIFTDTO:NGNF 		:= Val((cAlias)->(E5_NUMERO))
		
		nOperador := LjDePCaixa((cAlias)->(E5_BANCO))
		If !Empty(nOperador) 
			oDados:OWSLIFTDTO:NOPERATORID := Val(nOperador)
		EndIf
		
		cFilRms := LjDePFilial((cAlias)->(E5_FILIAL))
		If !Empty(cFilRms)						
			oDados:OWSLIFTDTO:NSTORECODE 			:= Val(cFilRms)
		EndIf
		oDados:OWSLIFTDTO:CTENDERCODE			:= IIF(Empty((cAlias)->(E5_MOEDA)),'R$',(cAlias)->(E5_MOEDA))					
		oDados:OWSLIFTDTO:CTENDERDESCRIPTION 	:= TABELA('24',oDados:OWSLIFTDTO:CTENDERCODE,'X5_DESCRI') 
		oDados:OWSLIFTDTO:LEXPORTEDFLAG			:= .F.		
		oDados:OWSLIFTDTO:NPOSNUMBER			:= Val(SubStr(AllTrim((cAlias)->(E5_HISTOR)), At("-", AllTrim((cAlias)->(E5_HISTOR))) + 2)) 

		If (oDados:SetLift())
			Conout(oDados:OWSSETLIFTRESULT:CDESCRIPTION)
			Conout(oDados:OWSSETLIFTRESULT:CERRORMESSAGE)

			If (oDados:OWSSETLIFTRESULT:NSTATUS)==1 //Entregue com sucesso
				  
				dbSelectArea('SE5')
				dbGoTo((cAlias)->(R_E_C_N_O_))

				RecLock("SE5",.F.)						
				SE5->E5_SITUA := '01'
				MsUnlock()
				
				Conout(STR0005) //"#Sucesso no processamento - LJRMSLIF"
				
			Else
				Conout(STR0006) //"#Erro de Processamento após envio - LJRMSLIF"			
			EndIf			
		Else
			Conout(STR0007) //"#Erro ao enviar os dados - LJRMSLIF"
		EndIf
				
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

Else
	Conout(STR0009) //"#Não foi possivel estabelecer a conexão - LJRMSLIF"
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSSER 
Funcao responsavel por subida de servicos (recarga de celular,
correspondente bancario)

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSSER(cCompany,cBranch)

Local oDados		:= WSImportService():New() //Classe de webservice da RMS
Local aTaxas		:= {} //Taxas
Local aTemp		:= {} //Temporario
Local c1SrvStruct	:= 'ImportService_ArrayOfZReadTaxDTO' //Tipo do objeto
Local c2SrvStruct	:= 'ImportService_ZReadTaxDTO' //Tipo do objeto
Local cQuery := "" //Query
Local cAlias := GetNextAlias() //Alias para query
Local cFilRms := '' //Filial de/para
Local nOperador := "" //De/para operador x caixa

Default cCompany := ""
Default cBranch := ""

oDados:_URL := LJRMSWS()
oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT)

	oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	// Lista de produtos do cupom
	oDados:OWSZREADDTO:OWSTAXES 	:= WSClassNew(c1SrvStruct)
	
	cQuery := " SELECT       	"+CRLF 
	cQuery += " E1_FILIAL,    	"+CRLF
	cQuery += " E1_PREFIXO,    		"+CRLF
	cQuery += " E1_NUM,    	"+CRLF
	cQuery += " E1_PARCELA,    	"+CRLF
	cQuery += " E1_TIPO,    	"+CRLF
	cQuery += " E1_NATUREZ,    	"+CRLF
	cQuery += " E1_CLIENTE,    	"+CRLF
	cQuery += " E1_NOMCLI,    	"+CRLF
	cQuery += " E1_LOJA,    	"+CRLF
	cQuery += " E1_EMISSAO,    	"+CRLF
	cQuery += " E1_VENCTO,    	"+CRLF
	cQuery += " E1_VENCREA,    	"+CRLF
	cQuery += " E1_HIST,    	"+CRLF
	cQuery += " E1_MOEDA,    	"+CRLF
	cQuery += " E1_ORIGEM,    	"+CRLF
	cQuery += " E1_FLUXO,    	"+CRLF
	cQuery += " E1_VALOR,    	"+CRLF
	cQuery += " E1_PORTADO,    	"+CRLF
	cQuery += " E1_BCOCHQ,    	"+CRLF
	cQuery += " E1_AGECHQ,    	"+CRLF
	cQuery += " E1_CTACHQ,    	"+CRLF
	cQuery += " E1_DOCTEF,    	"+CRLF
	cQuery += " R_E_C_N_O_	 	"+CRLF
	cQuery += " FROM "+RetSqlName("SE1")+" E1 "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' 		"+CRLF
	cQuery += " AND E1_SITUACA <> '1' 			"+CRLF   

	If Select(cAlias) > 0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())
	
		//Serviços
		oDados:OWSSERVICEDTO:NCOO				:= Val((cAlias)->(E1_NUM)) 	
		oDados:OWSSERVICEDTO:CCPFCNPJCUSTOMER	:= '' 							
		oDados:OWSSERVICEDTO:NCHANGE			:= 0  							
		oDados:OWSSERVICEDTO:CCUSTOMERADDRESS	:= ''  						
		oDados:OWSSERVICEDTO:CCUSTOMERNAME		:= (cAlias)->(E1_NOMCLI)		
		oDados:OWSSERVICEDTO:CDATE				:= Substr((cAlias)->(E1_EMISSAO),1,4)+'-'+Substr((cAlias)->(E1_EMISSAO),5,2)+'-'+Substr((cAlias)->(E1_EMISSAO),7,2)	
		oDados:OWSSERVICEDTO:CMOVDATE			:= Substr((cAlias)->(E1_EMISSAO),1,4)+'-'+Substr((cAlias)->(E1_EMISSAO),5,2)+'-'+Substr((cAlias)->(E1_EMISSAO),7,2)							
		oDados:OWSSERVICEDTO:NDISCOUNTAMOUNT	:= 0 				
		oDados:OWSSERVICEDTO:LCANCELLEDFLAG	:= .F.  		
		oDados:OWSSERVICEDTO:NPOSNUMBER			:= Val(SubStr(AllTrim((cAlias)->(E1_HIST)), At("-", AllTrim((cAlias)->(E1_HIST))) + 2))
		nOperador := LjDePCaixa((cAlias)->(E1_PORTADO))
		If !Empty(nOperador)
			oDados:OWSSERVICEDTO:NOPERATORID := Val(nOperador)			
		EndIf
		//Tipo do serviço (1-Recarga; 2-Correspondente Bancário).
		If "RECARGA DE CELULAR" $ AllTrim((cAlias)->(E1_HIST))
			oDados:OWSSERVICEDTO:CTYPE := '1' 			
		Else
			oDados:OWSSERVICEDTO:CTYPE := '2'		
		EndIf
		oDados:OWSSERVICEDTO:NAMOUNT := (cAlias)->(E1_VALOR)	
		
		cFilRms := LjDePFilial((cAlias)->(E1_FILIAL))
		If !Empty(cFilRms)	
			oDados:OWSSERVICEDTO:NSTORECODE	 := Val(cFilRms)	
		EndIf  
	
		If (oDados:SETSERVICE())
			Conout(oDados:oWSSetServiceResult:CDESCRIPTION)
			Conout(oDados:oWSSetServiceResult:CERRORMESSAGE)

			If (oDados:oWSSetServiceResult:NSTATUS)==1 //Entregue com sucesso

				dbSelectArea('SE1')
				dbGoTo((cAlias)->(R_E_C_N_O_))

				RecLock("SE1",.F.)
				SE1->E1_SITUACA := '1'
				MsUnlock()
				
				Conout(STR0023) //"#Sucesso no processamento - LJRMSSER"

			Else
				Conout(STR0024) //"#Erro de Processamento após envio - LJRMSSER"			
			EndIf			
		Else
			Conout(STR0025) //"#Erro ao enviar os dados - LJRMSSER"
		EndIf
	
		(cAlias)->(dbSkip())
	EndDo	
	
	(cAlias)->(dbCloseArea())

Else
	Conout(STR0026) //"#Não foi possivel estabelecer a conexão - LJRMSSER"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSSUP
Funcao responsavel por subida de suprimentos.

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSSUP(cCompany,cBranch)

Local oDados		:= WSImportService():New() //Classe principal de webservice da rms
Local c1SrvStruct	:= 'ImportService_ArrayOfZReadTaxDTO' //Classe do ws da rms
Local cQuery 		:= '' //Query
Local cAlias    	:= GetNextAlias() //Novo alias
Local cFilRms		:= '' //Filial da rms
Local nOperador 	:= "" //De/para operador x caixa

Default cCompany := ""
Default cBranch := ""

oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()
oDados:OWSZREADDTO:OWSTAXES 	:= WSClassNew(c1SrvStruct) 

oDados:_URL := LJRMSWS()
oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT)

	cQuery := " SELECT       	"+CRLF
	cQuery += " E5_DTDIGIT, 		"+CRLF	
	cQuery += " E5_DATA,  		"+CRLF	 
	cQuery += " E5_VALOR,		"+CRLF	  
	cQuery += " E5_NUMERO,		"+CRLF	  
	cQuery += " E5_BANCO, 		"+CRLF	 
	cQuery += " E5_HISTOR, 		"+CRLF	
	cQuery += " 0 ESTACAO,		"+CRLF	 
	cQuery += " E5_FILIAL, 		"+CRLF	 
	cQuery += " 0 SUPERVIS,		"+CRLF	 
	cQuery += " E5_MOEDA,		"+CRLF	 
	cQuery += " R_E_C_N_O_		"+CRLF	
	cQuery += " FROM "+RetSqlName("SE5")+" E5 "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND E5_MOEDA = 'TC' "
	cQuery += " AND E5_TIPODOC = 'TR' "
	cQuery += " AND E5_RECPAG = 'R' "
	cQuery += " AND E5_SITUA <> '01' "

	If Select(cAlias) >0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())

		oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()
		oDados:OWSINVOICEDTO:OWSTENDER	:= ImportService_ArrayOfTenderDTO():New() 
		oDados:OWSZREADDTO:OWSTAXES 	:= ImportService_ArrayOfZReadTaxDTO():New()

		oDados:OWSSUPPLYDTO:CDATE		:= Substr((cAlias)->(E5_DTDIGIT),1,4)+'-'+Substr((cAlias)->(E5_DTDIGIT),5,2)+'-'+Substr((cAlias)->(E5_DTDIGIT),7,2) 	
		oDados:OWSSUPPLYDTO:CMOVDATE	:= Substr((cAlias)->(E5_DATA),1,4)+'-'+Substr((cAlias)->(E5_DATA),5,2)+'-'+Substr((cAlias)->(E5_DATA),7,2) 				
		oDados:OWSSUPPLYDTO:NAMOUNT		:= (cAlias)->(E5_VALOR)    		
		oDados:OWSSUPPLYDTO:NCOO			:= Val((cAlias)->(E5_NUMERO)) 	
					
		nOperador := LjDePCaixa((cAlias)->(E5_BANCO))
		If !Empty(nOperador) 						
			oDados:OWSSUPPLYDTO:NOPERATORID	:= Val(nOperador)
		EndIf 

		cFilRms := LjDePFilial((cAlias)->(E5_FILIAL))
		If !Empty(cFilRms)						
			oDados:OWSSUPPLYDTO:NSTORECODE := Val(cFilRms) 	
		EndIf
		oDados:OWSSUPPLYDTO:NSUPERVISORCODE	:= 0 
		oDados:OWSSUPPLYDTO:CTENDERCODE			:= 'R$'
		oDados:OWSSUPPLYDTO:LEXPORTEDFLAG		:= .F.
		oDados:OWSSUPPLYDTO:CTENDERDESCRIPTION	:= ""
		oDados:OWSSUPPLYDTO:NPOSNUMBER			:= Val(SubStr(AllTrim((cAlias)->(E5_HISTOR)), At("-", AllTrim((cAlias)->(E5_HISTOR))) + 2))

		If (oDados:SETSUPPLY())
			Conout(oDados:OWSSETSUPPLYRESULT:CDESCRIPTION)
			Conout(oDados:OWSSETSUPPLYRESULT:CERRORMESSAGE)

			If (oDados:OWSSETSUPPLYRESULT:NSTATUS)==1 //Entregue com sucesso

				dbSelectArea('SE5')
				dbGoTo((cAlias)->(R_E_C_N_O_))

				RecLock("SE5",.F.)
				SE5->E5_SITUA := '01'
				MsUnlock()
				
				Conout(STR0010) //"#Sucesso no processamento - LJRMSSUP"
				
			Else
				Conout(STR0011) //"#Erro de Processamento após envio - LJRMSSUP"			
			EndIf			
		Else
			Conout(STR0012) //"#Erro ao enviar os dados - LJRMSSUP"
		EndIf
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

Else
	Conout(STR0014) //"#Não foi possivel estabelecer a conexão - LJRMSSUP"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSZRE
Funcao responsável por exporta os dados de uma leitura Z.

@author		Varejo
@since		08/04/2014
@version	11
/*/
//-------------------------------------------------------------------                                             
Function LJRMSZRE(cCompany,cBranch)

Local oDados		:= WSImportService():New() //Classe principal do webservice da rms
Local aTaxas		:= {} //Salva as taxas da reducao z
Local aTemp		:= {} //Array temporario da reducao z
Local c1SrvStruct	:= 'ImportService_ArrayOfZReadTaxDTO' //Classe do ws da rms
Local c2SrvStruct	:= 'ImportService_ZReadTaxDTO' //Classe do ws da rms
Local cQuery 		:= '' //Query
Local cQuery2 	:= '' //Query
Local cAlias    	:= GetNextAlias() //Novo alias
Local cAlias2    	:= GetNextAlias() //Novo alias
Local x			:= 0 //Variavel de loop
Local cFilRms		:= '' //Filial da RMS

Default cCompany := ""
Default cBranch := ""

oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	
oDados:OWSZREADDTO:OWSTAXES 	:= WSClassNew(c1SrvStruct) 

oDados:_URL := LJRMSWS() 
oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT)

	oDados:OWSINVOICEDTO:OWSITEMS	:= ImportService_ArrayOfInvoiceItemDTO():New()	
	oDados:OWSINVOICEDTO:OWSTENDER	:= ImportService_ArrayOfTenderDTO():New() 		
	oDados:OWSZREADDTO:OWSTAXES 	:= ImportService_ArrayOfZReadTaxDTO():New() 	

	cQuery := " SELECT       	"+CRLF
	cQuery += " FI_DTMOVTO, 		"+CRLF
	cQuery += " FI_DTMOVTO, 		"+CRLF
	cQuery += " FI_CANCEL, 		"+CRLF
	cQuery += " FI_COO,    		"+CRLF
	cQuery += " FI_CRO,    		"+CRLF
	cQuery += " FI_NUMREDZ, 		"+CRLF
	cQuery += " FI_DESC,   		"+CRLF
	cQuery += " FI_GTFINAL, 		"+CRLF
	cQuery += " FI_VALCON, 		"+CRLF
	cQuery += " FI_GTINI,  		"+CRLF
	cQuery += " FI_PDV,    		"+CRLF
	cQuery += " FI_FILIAL,     	"+CRLF
	cQuery += " FI_IMPDEBT, 		"+CRLF
	cQuery += " FI_BAS7,   		"+CRLF
	cQuery += " FI_BAS12,  		"+CRLF
	cQuery += " FI_BAS18,  		"+CRLF
	cQuery += " FI_BAS25,  		"+CRLF
	cQuery += " FI_BAS17,  		"+CRLF
	cQuery += " FI_IMP25,  		"+CRLF
	cQuery += " FI_IMP17,  		"+CRLF			
	cQuery += " '' CODIGO, 		"+CRLF
	cQuery += " FI_SUBTRIB, 		"+CRLF
	cQuery += " FI_ISENTO, 		"+CRLF
	cQuery += " FI_NTRIB, 		"+CRLF
	cQuery += " R_E_C_N_O_ 		"+CRLF
	cQuery += " FROM "+RetSqlName("SFI")+" FI"+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND FI_SITUA <> '01'" 

	If Select(cAlias) >0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())
		oDados:OWSZREADDTO:CDATE					:= Substr((cAlias)->(FI_DTMOVTO),1,4)+'-'+Substr((cAlias)->(FI_DTMOVTO),5,2)+'-'+Substr((cAlias)->(FI_DTMOVTO),7,2) 
		oDados:OWSZREADDTO:CMOVDATE				:= Substr((cAlias)->(FI_DTMOVTO),1,4)+'-'+Substr((cAlias)->(FI_DTMOVTO),5,2)+'-'+Substr((cAlias)->(FI_DTMOVTO),7,2) 
		oDados:OWSZREADDTO:NCANCELLEDAMOUNT	:= (cAlias)->(FI_CANCEL)   		
		oDados:OWSZREADDTO:NCOO					:= Val((cAlias)->(FI_COO)) 		
		oDados:OWSZREADDTO:NCRO					:= val((cAlias)->(FI_CRO))		
		oDados:OWSZREADDTO:NCRZ					:= val((cAlias)->(FI_NUMREDZ))	
		oDados:OWSZREADDTO:NDISCOUNTAMOUNT		:= (cAlias)->(FI_DESC)  		
		oDados:OWSZREADDTO:NFINALGT				:= (cAlias)->(FI_GTFINAL) 	
		oDados:OWSZREADDTO:NGROSSAMOUNT			:= (cAlias)->(FI_VALCON) + (cAlias)->(FI_DESC) + (cAlias)->(FI_CANCEL) 	
		oDados:OWSZREADDTO:NINITIALGT 			:= (cAlias)->(FI_GTINI) 	
		oDados:OWSZREADDTO:NPOSNUMBER			:= Val((cAlias)->(FI_PDV))			
		
		cFilRms := LjDePFilial((cAlias)->(FI_FILIAL))
		If !Empty(cFilRms)								
			oDados:OWSZREADDTO:NSTORECODE := Val(cFilRms)	
		EndIf		
		oDados:OWSZREADDTO:NID					:= 0 

		aTaxas :={}

		cTabela 	:= 'SFI'
		aTributos 	:= {}
		
		aAdd(aTributos,{"FI_IMPDEBT NAMOUNT","FI_ISENTO NBASECALC"	,"0 NID","0 NPERCENTAGE","'I' CTYPE","FI_ISENTO"})
		aAdd(aTributos,{"FI_IMPDEBT NAMOUNT","FI_NTRIB NBASECALC"	,"0 NID","0 NPERCENTAGE","'N' CTYPE","FI_NTRIB"})
		aAdd(aTributos,{"FI_IMPDEBT NAMOUNT","FI_SUBTRIB NBASECALC"	,"0 NID","0 NPERCENTAGE","'F' CTYPE","FI_SUBTRIB"})
		aAdd(aTributos,{"FI_IMPDEBT NAMOUNT","FI_ISS NBASECALC"		,"0 NID","0 NPERCENTAGE","'X' CTYPE","FI_ISS"})

		cAlias2 := GetNextAlias()		
		aTemp := Array(6)		 

		dbSelectArea(cTabela)
		
		aStru:= (cTabela)->(dbStruct())
		
		Asort(aStru,,,{|x,y|x[1]<y[1]})
		
		nPos:= aScan(aStru,{|x| SubStr(x[1],1,6)==PrefixoCpo(cTabela)+'_BAS'})
		
		If nPos>0
			For x:=nPos to Len(aStru)
				If SubStr(aStru[x][1],1,6)==PrefixoCpo(cTabela)+'_BAS'
					aAdd(aTributos,{"FI_IMP" + SubStr(aStru[x][1],7) + " NAMOUNT",aStru[x][1]+" NBASECALC","0 NID",cvaltochar(Val(SubStr(aStru[x][1],7,Len(aStru[x][1]))))+" NPERCENTAGE","'T' CTYPE",aStru[x][1]})
				Else
					Exit
				EndIf
			Next
		EndIf
		
		For x:=1  to Len(aTributos)
			cQuery2 := " SELECT "+CRLF
			cQuery2 += aTributos[x][1]+","+CRLF
			cQuery2 += aTributos[x][2]+","+CRLF
			cQuery2 += aTributos[x][3]+","+CRLF
			cQuery2 += aTributos[x][4]+","+CRLF
			cQuery2 += aTributos[x][5]+CRLF
			cQuery2 += " FROM "+RetSqlName("SFI")+" FI"+CRLF
			cQuery2 += " WHERE D_E_L_E_T_ = ' ' "+CRLF
			cQuery2 += " AND R_E_C_N_O_ ="+cvaltochar((cAlias)->(R_E_C_N_O_))
			cQuery2 += " AND "+aTributos[x][6]+" > 0"+CRLF
			cQuery2 += " AND FI_SITUA<>'01'"+CRLF
			
			If Select(cAlias2) >0
				cAlias2->(DbCloseArea())
			EndIf
			
			cQuery2 := ChangeQuery(cQuery2) 
			
			TcQuery cQuery2 New Alias (cAlias2)
			
			dbSelectArea(cAlias2)
			(cAlias2)->(dbGoTop())
			While (cAlias2)->(!EOF())
	
				aTemp[01]	:= (cAlias2)->&('NAMOUNT')                                   
				aTemp[02]	:= (cAlias2)->&('NBASECALC')
				aTemp[03]	:= (cAlias2)->&('NID') 		
				aTemp[04]	:= (cAlias2)->&('NPERCENTAGE') 
				aTemp[05]	:= (cAlias2)->&('CTYPE') 
		
				If CHKFILE('MG5')
					dbSelectArea('MG5')
					dbSetOrder(2)//Filial+Tipo de Tributacao+Aliquota
	
					If dbSeek(XFilial('MG5')+(cAlias2)->&('CTYPE')+cValtochar((cAlias2)->&('NPERCENTAGE')))
						aTemp[06]	:= Val(MG5->MG5_CODTRI)
					Else 
						aTemp[06]	:= 0
					EndIf
				Else
					aTemp[06]	:= 0                
                EndIf
				
				aAdd(aTaxas,aTemp)                             
				aTemp:= Array(6)		 
				
				(cAlias2)->(dbSkip())
			EndDo
	
			(cAlias2)->(dbCloseArea())

		Next

		For x:=1 to Len(aTaxas)

			If !(ValType(oDados:OWSZREADDTO:OWSTAXES) == "O")
				oDados:OWSZREADDTO:OWSTAXES := ImportService_ArrayOfZReadTaxDTO():New() 
			EndIf
			
			aAdd(oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO,(WSClassNew(c2SrvStruct)))
			If aTaxas[x][04] > 0
				oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NAMOUNT := aTaxas[x][01] // Valor
			Else
				oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NAMOUNT := 0
			EndIf				
			oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NBASECALC 	:= aTaxas[x][02] // Base de cálculo.
			oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NID			:= aTaxas[x][03] // Código. 			
			oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NPERCENTAGE	:= aTaxas[x][04] // Percentual da alíquota. 
			oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:CTYPE 			:= aTaxas[x][05] // Tipo da alíquota. 
			oDados:OWSZREADDTO:OWSTAXES:OWSZREADTAXDTO[x]:NCODE			:= aTaxas[x][06] // codigo da tributação 
		Next

		If (oDados:SETZREAD())
			Conout(oDados:OWSSETZREADRESULT:CDESCRIPTION)
			Conout(oDados:OWSSETZREADRESULT:CERRORMESSAGE)

			If (oDados:OWSSETZREADRESULT:NSTATUS)==1 //Entregue com sucesso

				dbselectarea('SFI')
				dbgoto((cAlias)->(R_E_C_N_O_)) 

				RecLock("SFI",.F.)
				SFI->FI_SITUA := '01'
				MsUnlock()

				Conout(STR0015) //"#Sucesso no processamento - LJRMSZRE"
			Else
				Conout(STR0016) //"#Erro de Processamento após envio - LJRMSZRE"			
			EndIf			
		Else
			Conout(STR0017) //"#Erro ao enviar os dados - LJRMSZRE"
		EndIf

		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->(dbCloseArea())

Else
	Conout(STR0018) //"#Não foi possivel estabelecer a conexão - LJRMSZRE"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjDePFilial
Funcao para pesquisar a filial de/para

@author	Varejo
@since		16/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjDePFilial(cFilPrt)

Local cFilialRms := '' //Variavel de retorno

Default cFilPrt := ''

If !Empty(cFilPrt)

	dbSelectArea('MGL')
	MGL->(dbSetOrder(2)) //MGL_FILIAL+MGL_FILPRT
	If MGL->(dbSeek(xFilial('MGL')+cFilPrt))
		cFilialRms := MGL->MGL_FILRMS
	EndIf

EndIf

Return cFilialRms


//-------------------------------------------------------------------
/*/{Protheus.doc} LjDePCaixa
Funcao para pesquisar o caixa de/para

@author	Varejo
@since		16/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjDePCaixa(cOper)

Local cOperRms := '' //Operador da RMS

Default cOper := ''

If !Empty(cOper)

	dbSelectArea('MGJ')
	MGJ->(dbSetOrder(1)) //MGJ_FILIAL+MGJ_CAIXA
	If MGJ->(dbSeek(xFilial('MGJ')+cOper))
		cOperRms := MGJ->MGJ_OPERAD
	EndIf

EndIf

Return cOperRms

//-------------------------------------------------------------------
/*/{Protheus.doc} LjValidSlx
Verifica se a venda foi cancelada.

@author	Varejo
@since		16/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LjValidSlx(cPdv,cDoc,cSerie,cNum)

Local lRet := .F. //Variavel de retorno

Default cPdv := ''
Default cDoc := ''
Default cSerie := ''
Default cNum := ''

dbSelectArea("SLX")
SLX->(dbSetOrder(1)) //LX_FILIAL+LX_PDV+LX_CUPOM+LX_SERIE+LX_ITEM+LX_HORA
If SLX->(dbSeek(xFilial("SLX")+cPdv+cDoc+cSerie))
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSCAN
Envia as vendas canceladas

@author	Varejo
@since		19/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Function LJRMSCAN(cCompany,cBranch)

Local oDados := WSImportService():New() //Objeto de webservice para exportacao dos dados
Local cQuery := '' //Query
Local cAlias := GetNextAlias() //Alias para query
Local cFilRms:= '' //Filial da RMS

Default cCompany := ""
Default cBranch := ""

oDados:_URL := LJRMSWS()
oDados:TestConnectionService()
	
If (oDados:LTESTCONNECTIONSERVICERESULT) 

	cQuery := " SELECT       	"+CRLF 
	cQuery += " LX_FILIAL,    	"+CRLF
	cQuery += " LX_PDV,    		"+CRLF
	cQuery += " LX_OPERADO,    	"+CRLF
	cQuery += " LX_DTMOVTO,    	"+CRLF
	cQuery += " LX_CUPOM,    	"+CRLF
	cQuery += " LX_SERIE,    	"+CRLF
	cQuery += " R_E_C_N_O_	 	"+CRLF
	cQuery += " FROM "+RetSqlName("SLX")+" LX "+CRLF
	cQuery += " WHERE D_E_L_E_T_ = ' ' 		"+CRLF
	cQuery += " AND LX_SITUA <> '01' 			"+CRLF   

	If Select(cAlias) > 0
		cAlias->(DbCloseArea())
	EndIf
	
	cQuery := ChangeQuery(cQuery) 
	
	TcQuery cQuery New Alias (cAlias)
	
	dbSelectArea(cAlias)
	(cAlias)->(dbGoTop())
	While (cAlias)->(!EOF())
		cFilRms := LjDePFilial((cAlias)->(LX_FILIAL))
		If !Empty(cFilRms)
			oDados:npStoreCode := Val(cFilRms)
		EndIf 
		oDados:cpDate 		:= Substr((cAlias)->(LX_DTMOVTO),1,4)+'-'+Substr((cAlias)->(LX_DTMOVTO),5,2)+'-'+Substr((cAlias)->(LX_DTMOVTO),7,2)
		oDados:npPOSNumber 	:= Val((cAlias)->(LX_PDV))
		oDados:npCOO 			:= Val((cAlias)->(LX_CUPOM))

		If (oDados:SETCANCELLEDINVOICE())
			Conout(oDados:oWSSetCancelledInvoiceResult:CDESCRIPTION)
			Conout(oDados:oWSSetCancelledInvoiceResult:CERRORMESSAGE)

			If (oDados:oWSSetCancelledInvoiceResult:nStatus) == 1 //Entregue com sucesso

				dbSelectArea('SLX')
				dbGoTo((cAlias)->(R_E_C_N_O_))

				RecLock("SLX",.F.)
				SLX->LX_SITUA := '01'
				MsUnlock()					
				Conout(STR0019) //"#Sucesso no processamento - LJRMSCAN"

			Else
				Conout(STR0020) //"#Erro de Processamento após envio - LJRMSCAN"			
			EndIf			
		Else
			Conout(STR0021) //"#Erro ao enviar os dados - LJRMSCAN"
		EndIf
		(cAlias)->(dbSkip())
	EndDo
	
	(cAlias)->(dbCloseArea())
Else
	Conout(STR0022) //"#Não foi possivel estabelecer a conexão - LJRMSCAN"
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LJRMSWS
Retorna o caminho do web service

@author	Varejo
@since		19/08/2014
@version	11
/*/
//-------------------------------------------------------------------
Static Function LJRMSWS()

Local cPatchWs := '' //Caminho do webservice da rsm

If !Empty(AllTrim(SuperGetMv("MV_LJWSPOR",,"")))
	cPatchWs := 'http://' + AllTrim(SuperGetMv("MV_LJWSRMS",,"")) + ':' + AllTrim(SuperGetMv("MV_LJWSPOR",,"")) + '/RMS.WS.Import/Service/ImportService.svc'
Else
	cPatchWs := 'http://' + AllTrim(SuperGetMv("MV_LJWSRMS",,"")) + '/RMS.WS.Import/Service/ImportService.svc'
EndIf

Return cPatchWs
