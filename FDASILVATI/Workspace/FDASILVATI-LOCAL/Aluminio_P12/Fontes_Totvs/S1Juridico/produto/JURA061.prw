#INCLUDE "JURA061.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA061
Forma de Correção

@author Juliana Iwayama Velho
@since 18/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA061()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0001 ) 
oBrowse:SetAlias( "NW7" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NW7" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Juliana Iwayama Velho
@since 18/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } )  //"Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA061", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA061", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA061", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA061", 0, 5, 0, NIL } ) //"Excluir"
aAdd( aRotina, { STR0007, "VIEWDEF.JURA061", 0, 8, 0, NIL } ) //"Imprimir"   
aAdd( aRotina, { STR0010, "JA061CONFG"     , 0, 3, 0, NIL } ) // "Config. Inicial"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Forma de Correção

@author Juliana Iwayama Velho
@since 18/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA061" )
Local oStruct := FWFormStruct( 2, "NW7" )

JurSetAgrp( "NW7",, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA061", oStruct, "NW7MASTER"  )
oView:CreateHorizontalBox( "NW7MASTER" , 100 )
oView:SetOwnerView( "JURA061", "NW7MASTER" )

oView:SetDescription( STR0001 )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Forma de Correção

@author Juliana Iwayama Velho
@since 18/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel  := NIL
Local oStruct := FWFormStruct( 1, "NW7" )
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA061", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NW7MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) 

oModel:GetModel( "NW7MASTER" ):SetDescription( STR0009 )

JurSetRules( oModel, "NW7MASTER",, "NW7" )

Return oModel                       

//-------------------------------------------------------------------
/*/{Protheus.doc} JA061CONFG
Realiza a carga inicial da configuração de índices

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 06/03/10
@version 1.0

/*/
//------------------------------------------------------------------- 
Function JA061CONFG()
Local lRet     := .T.
Local oModel   := ModelDef()
Local aArea    := GetArea()
//Local aAreaNW7 := NW7->( GetArea() )
Local aDados   := {} 
Local aErro    := {}
Local nI       := 0    


cTabela := RetSqlName("NW7")
cAlias := "TMP"
USE (cTabela) ALIAS (cAlias) EXCLUSIVE NEW VIA "TOPCONN"

If NetErr()
   //MsgStop("Nao foi possivel abrir "+cTabela+" em modo EXCLUSIVO.")   
Else
   ZAP
   USE
//   MsgStop("Registros da tabela "+cTabela+" eliminados com sucesso.")
Endif

	aDados := {}
	/*aAdd( aDados, {'01', 'JUROS/S'   ,"(1+((FN_QTDEMESES(#DTFIM,#DTJUROS)-1)*(0.5/100)))" 									   				 } )
	aAdd( aDados, {'02', 'JUROS/M'   ,"FN_JMISTO(#DTJUROS,'20021130',#DTFIM )"          									   				 } )	
	aAdd( aDados, {'03', 'JUROS/P'   ,"(1+(FN_SE_VALOR(FN_QTDEDIAS(#DTFIM,#DTJUROS)-30>0,(((FN_QTDEDIAS(#DTFIM,#DTJUROS)-30)/30)/100),0)))"  } )	
	aAdd( aDados, {'04', 'TJ'        ,"FN_SE_TEXTO(#DTINI<#DTATUAL,(#VALOR/FN_VALORINDICE('01',#DTINI))*FN_VALORINDICE('01',#DTFIM),#VALOR)" } )	
	aAdd( aDados, {'05', 'TJ/JUROS/S',"{04}*{01}"                                         									   				 } )
	aAdd( aDados, {'06', 'TJ/JUROS/M',"{04}*{02}"                                         									   				 } )	
	aAdd( aDados, {'07', 'TJ/JUROS/P',"{04}*{03}"                                         									   				 } )	
	aAdd( aDados, {'08', 'TRT02'     ,"#VALOR*FN_VALORINDICE('06',#DTINI)"              									   				 } )
	aAdd( aDados, {'09', 'SELIC'     ,"(#VALOR*(FN_MESAMES(#DTINI,#DTFIM,'05')/100))+#VALOR" 								   				 } )
	aAdd( aDados, {'10', 'TRIB/FED'  ,"FN_PROV26(#DTINI,'19920101','19951231',#DTFIM,'01','04','05',#VALOR)"			       				 } )
	aAdd( aDados, {'11', 'TRIB/EST'  ,"FN_PROV26(#DTINI,'19890401','19981231',#DTFIM,'01','07','05',#VALOR)"			       				 } )
	aAdd( aDados, {'12', 'TRIB/MUN'  ,"FN_SE_TEXTO(#DTINI >= '20000101',#VALOR*(1+ (FN_VALORINDICE('08',#DTINI)/100)),#VALOR)" 				 } ) 
	aAdd( aDados, {'13', 'IPCA-E  '  ,"(#VALOR*(FN_VALORINDICE('09',#DTINI)))" 				 } ) 	 
	aAdd( aDados, {'14', 'Juros 1.0%',"(1+(FN_QTDEMESES(#DTFIM,#DTJUROS)*0.01))"			 } ) 	 					
	aAdd( aDados, {'15', 'IPCA-E c/J',"{13}*{14}"	                                     } ) 	 		
	aAdd( aDados, {'16', 'AutEst-DF' ,"((#VALOR/(FN_VALORINDICE('10',#DTINI)))*(FN_VALORINDICE('10',#DTFIM)))*{14}"		 } )			
	aAdd( aDados, {'17', 'AutEst-RJ' ,"((#VALOR/(FN_VALORINDICE('04',#DTINI)))*(FN_VALORINDICE('04',#DTFIM)))*{14}"		 } )	
	aAdd( aDados, {'18', 'AutMun-SP' ,"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'08',)*{14}"   } )
	aAdd( aDados, {'19', 'TR-3% a.a.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',3)"   } )
	aAdd( aDados, {'20', 'TR-6% a.a.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',6)"   } )
	aAdd( aDados, {'21', 'TR-1% a.m.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',12)"  } )
	aAdd( aDados, {'22', 'JF-CGSelic',"FN_VALORTJ(#DTINI,#VALOR,'11','12')"        } )
	aAdd( aDados, {'23', 'JF-IndTrib',"FN_VALORTJ(#DTINI,#VALOR,'13','14')"        } )	
	aAdd( aDados, {'24', 'JF-Previd ',"(#VALOR*(FN_VALORINDICE('15',#DTINI)))"     } )
	aAdd( aDados, {'25', 'JF-Desapro',"(#VALOR*(FN_VALORINDICE('16',#DTINI)))"     } )	
	aAdd( aDados, {'26', 'AutFederal',"FN_VALORAF(#DTINI,#VALOR,'17',#DTJUROS)"    } )			
	aAdd( aDados, {'27', 'INPC/IBGE',"(#VALOR*(FN_INDICEPLUS('18',#DTINI,-1)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'18',-1))"    } )			
	aAdd( aDados, {'28', 'IGPM-Acum',"(#VALOR*(FN_INDICEPLUS('19',#DTINI,0)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'19',0))"    } )			*/
	
	aAdd( aDados, {'01', 'JUROS/S'   ,"(1+((FN_QTDEMESES(#DTFIM,#DTJUROS)-1)*(0.5/100)))" 									   				 } )
	aAdd( aDados, {'02', 'JUROS/M'   ,"FN_JMISTO(#DTJUROS,'20021130',#DTFIM )" 									   				 } )
	aAdd( aDados, {'03', 'JUROS/P'   ,"(1+(FN_SE_VALOR(FN_QTDEDIAS(#DTFIM,#DTJUROS)-30>0,(((FN_QTDEDIAS(#DTFIM,#DTJUROS)-30)/30)/100),0)))" 									   				 } )
	aAdd( aDados, {'04', 'TJ'        ,"FN_SE_TEXTO(#DTINI<#DTATUAL,(#VALOR/FN_VALORINDICE('01',#DTINI))*FN_VALORINDICE('01',#DTFIM),#VALOR)" 									   				 } )
	aAdd( aDados, {'05', 'TJ/JUROS/S',"FN_VALORPTJ(#DTINI,#VALOR,#DTFIM,'01',0.01,'S',#DTJUROS)" 									   				 } )
	aAdd( aDados, {'06', 'TJ/JUROS/M',"FN_VALORPTJ(#DTINI,#VALOR,#DTFIM,'01',0.01,'M',#DTJUROS)" 									   				 } )
	aAdd( aDados, {'07', 'TJ/JUROS/P',"FN_VALORPTJ(#DTINI,#VALOR,#DTFIM,'01',0.01,'C',#DTJUROS)" 									   				 } )
	aAdd( aDados, {'08', 'TST'       ,"(#VALOR*(FN_INDICEPLUS('06',#DTINI,0)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.005,'06',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'09', 'SELIC'     ,"(#VALOR*FN_VALORINDICE('05',#DTINI))+#VALOR" 									   				 } )
	aAdd( aDados, {'10', 'TRIB/FED'  ,"FN_PROV26(#DTINI,'19920101','19951231',#DTFIM,'01','04','05',#VALOR)" 									   				 } )
	aAdd( aDados, {'11', 'TRIB/EST'  ,"FN_PROV26(#DTINI,'19890401','19981231',#DTFIM,'01','07','05',#VALOR)" 									   				 } )
	aAdd( aDados, {'12', 'TRIB/MUN'  ,"FN_SE_TEXTO(#DTINI >= '20000101',#VALOR*(1+ (FN_VALORINDICE('08',#DTINI)/100)),#VALOR)" 									   				 } )
	aAdd( aDados, {'13', 'IPCA-E'    ,"(#VALOR*(FN_VALORINDICE('09',#DTINI)))" 									   				 } )
	aAdd( aDados, {'14', 'Juros 1.0%',"(1+(FN_QTDEMESES(#DTFIM,#DTJUROS)*0.01))" 									   				 } )
	aAdd( aDados, {'15', 'IPCA-E c/J',"{13}+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'09',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'16', 'AutEst-DF' ,"FN_VALORAF(#DTINI,#VALOR,'10',#DTFIM,-1,#VLRMULTA,0.01,DF,#DTJUROS,#DTMULTA)" 									   				 } )
	aAdd( aDados, {'17', 'AutEst-RJ' ,"FN_VALORAF(#DTINI,#VALOR,'22',#DTFIM,0,#VLRMULTA,0.01,RJ,#DTJUROS,#DTMULTA)" 									   				 } )
	aAdd( aDados, {'18', 'AutMun-SP' ,"FN_VALORAF(#DTINI,#VALOR,'23',#DTFIM,+1,#VLRMULTA,0.01,SP,#DTJUROS,#DTMULTA)" 									   				 } )
	aAdd( aDados, {'19', 'TR-3% a.a.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',0.25,#DTJUROS)" 									   				 } )
	aAdd( aDados, {'20', 'TR-6% a.a.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',0.5,#DTJUROS)" 									   				 } )
	aAdd( aDados, {'21', 'TR-1% a.m.',"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',1.0,#DTJUROS)" 									   				 } )
	aAdd( aDados, {'22', 'JF-CGeral' ,"(#VALOR*(FN_VALORINDICE('11',#DTINI)))" 									   				 } )
	aAdd( aDados, {'23', 'JF-IndTrib',"FN_VALORIND(#DTINI,#VALOR,#DTFIM,0,'13','14')" 									   				 } )
	aAdd( aDados, {'24', 'JF-Previd' ,"(#VALOR*(FN_VALORINDICE('15',#DTINI)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.005,'15',0, #DTJUROS))" 									   				 } )
	aAdd( aDados, {'25', 'JF-Desapro',"(#VALOR*(FN_VALORINDICE('16',#DTINI)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.005,'16',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'26', 'JF-CGSelic',"FN_VALORCGS(#DTINI,#VALOR,#DTFIM,0.005,'12','21')" 									   				 } )
	aAdd( aDados, {'27', 'INPC/IBGE' ,"(#VALOR*(FN_INDICEPLUS('18',#DTINI,0)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'18',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'28', 'IGPM-Acum' ,"(#VALOR*(FN_INDICEPLUS('19',#DTINI,0)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'19',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'29', 'IPCA-Acum' ,"(#VALOR*(FN_INDICEPLUS('23',#DTINI,0)))+(FN_VALORPRO(#DTINI,#VALOR,#DTFIM,0.01,'23',0,#DTJUROS))" 									   				 } )
	aAdd( aDados, {'30', 'AutEst-SP' ,"FN_VALORASP(#DTINI,#VALOR,#DTFIM,'25',#DTJUROS)" 									   				 } )
	aAdd( aDados, {'31', 'TR'        ,"FN_COMPOSTO(#DTINI,#VALOR,#DTFIM,'03',0,#DTJUROS)" 									   				 } )
	aAdd( aDados, {'32', 'AutFederal',"FN_VALORAF(#DTINI,#VALOR,'05',#DTFIM,-1,#VLRMULTA,0,AF,#DTJUROS,#DTMULTA)" 									   				 } )

Dbselectarea("NW7")	
DbSetOrder(1)

For nI := 1 To Len( aDados )
	If !DbSeek(xFilial("NW7")+aDados[nI][1])	
		oModel:SetOperation( 3 )
		oModel:Activate()		
	
		If !oModel:SetValue("NW7MASTER",'NW7_COD',aDados[nI][1]) .Or. !oModel:SetValue("NW7MASTER",'NW7_DESC',aDados[nI][2]) .Or.;
			!oModel:SetValue("NW7MASTER",'NW7_FORMUL',aDados[nI][3]) 
			lRet := .F.
			JurMsgErro( STR0012 )
			Exit
		EndIf
		
		If	lRet
			If ( lRet := oModel:VldData() )
				oModel:CommitData()				
				If __lSX8
					ConfirmSX8()
				EndIf
			Else
				aErro := oModel:GetErrorMessage()
				JurMsgErro(aErro[6])				
			EndIf
		EndIf
			


	oModel:DeActivate()
	
	Else
		lRet := .F.
  		//	JurMsgErro( STR0011 )
	EndIf
Next
//RestArea(aAreaNW7)
RestArea(aArea)

Return lRet
                
