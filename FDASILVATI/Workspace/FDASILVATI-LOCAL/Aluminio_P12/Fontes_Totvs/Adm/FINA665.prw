#INCLUDE "FINA665.ch"
#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#Include 'FWEDITPANEL.CH'
#Include 'FINA665.CH'

#DEFINE _DATAINI  6
#DEFINE _DATAFIM  7
#DEFINE _CODORI   2
#DEFINE _DESORI   3
#DEFINE _CODDES   4
#DEFINE _DESDES   5

/*/{Protheus.doc}FINA665
Cadastro de Viagens - Integração Reserve.

@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/
Function FINA665()
Local oBrowse  := FWmBrowse():New()
Private aUsuario := {}
aUsuario := FN683PARTI()
If(!aUsuario[1] == 'NO')
	oBrowse:SetAlias('FL5')
	If !aUsuario[1] == 'ALL' 
		oBrowse:SetFilterDefault('F665Filtro(aUsuario)')
	End
	oBrowse:SetDescription(STR0001) // Solicitação de Viagens.
	//Adiciona Legenda                                           
	oBrowse:AddLegend("FL5_STATUS == '1' " , "GREEN" 	,STR0023		) //Aguardando Conferencia
	oBrowse:AddLegend("FL5_STATUS == '2' " , "YELLOW" 	,STR0024	) //Conferida
	oBrowse:AddLegend("FL5_STATUS == '3' " , "RED"      ,STR0025) //Fechada
	oBrowse:AddLegend("FL5_STATUS == 'X' " , "LBLUE" ,STR0005		)	//Adiantamento Bloqueado
	oBrowse:AddLegend("FL5_STATUS == '4' " , "BLACK" ,STR0004	)	//Cancelada.		
	oBrowse:Activate()
Else
	Help(" ",1,"F665ACESSO",,STR0016,1,0)	
EndIf
Return

/*/{Protheus.doc}F665Filtro
Filtros usuários com acessos.
@author William Matos Gundim Junior
@since  16/10/2013
@version 11.90
/*/
Function F665Filtro(aUsuario)
Local cFiltro		:= .F.
Local nX			:= 1
Local cQuery		:= ''
Local cUsuario		:= ''
Local cAliasTMP		:= ''
Local aArea			:= GetArea()
	For nX := 1 to Len(aUsuario)
		If nX > 1
			cUsuario += ", "
		EndIf
		cUsuario += "'"+aUsuario[nX]+"'"	
	End 
	cQuery += 'SELECT FLC_VIAGEM FROM ' + RetSqlName("FLC") + " FLC "
	cQuery += "WHERE FLC_FILIAL = '" + xFilial("FL5") + "'"
	cQuery += "AND FLC_VIAGEM = '" + FL5->FL5_VIAGEM + "' AND FLC_PARTIC IN(" + cUsuario + ") "
	cQuery += "AND D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cAliasTMP",.T.,.T.)
    dbSelectArea("cAliasTMP")
	dbGoTop()
	If !cAliasTMP->(Eof()) 
		cFiltro := .T.
	EndIf 
	cAliasTMP->(DbCloseArea())
	RestArea(aArea)
Return cFiltro

/*/{Protheus.doc}F665IncItem
Incrementa automaticamente os itens
@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/

Function F665IncItem(oModel,cCampo)
Local cRet	
	If oModel:Length() > 0 
		oModel:GoLine( oModel:Length() )
		cRet := Soma1(oModel:GetValue(cCampo))
	Else
		cRet := '01' 
	EndIf	
Return cRet 

/*/{Protheus.doc} ModelDef
Modelo de negócio do cadastro de viagens.
@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/
Static Function ModelDef()
Local oModel    := MPFormModel():New('FINA665')  // Cria objeto do modelo de dados.
Local oStruFL5  := FWFormStruct(1,'FL5')		  // FL5 - Solicitação de Viagens	
Local oStruFLC  := FWFormStruct(1,'FLC')         // FLC - Passageiros.		 
Local oStruFLD  := FWFormStruct(1,'FLD')		  // FLD - Adiantamentos.
Local oStruFl7  := FWFormStruct(1,'FL7')		  // FL7 - Passagem Aerea.
Local oStruFL9  := FWFormStruct(1,'FL9')		  // FL9 - Hospedagem.
Local oStruFL8  := FWFormStruct(1,'FL8')		  // FL8 - Rodoviario.
Local oStruFLB  := FWFormStruct(1,'FLB')		  // FLB - Locação.
Local oStruFLA  := FWFormStruct(1,'FLA')		  // FLA - Seguros.
Local oStruFLJ  := FWFormStruct(1,'FLJ')		  // FLJ - Aprovadores.
Local oStruFLH  := FWFormStruct(1,'FLH')		  // FLH - Rateio CC.
Local oStruFL6  := FWFormStruct(1,'FL6')		  // FL6 - SUP_RESERVas.
Local oStruFLU  := FWFormStruct(1,'FLU')         // FLU - Passageiro por Reserva.
Local aRelacFL6 := {}
Local aRelacFLC := {}
Local aRelacFLD := {}
Local aRelacFL7 := {}
Local aRelacFL8 := {}
Local aRelacFL9 := {}
Local aRelacFLA := {}
Local aRelacFLB := {}
Local aRelacFLJ := {}
Local aRelacFLH := {}
Local aRelacFLU := {}

oStruFL6:SetProperty('FL6_ITEM'  ,MODEL_FIELD_INIT,{|o|F665IncItem(o,'FL6_ITEM')})
oStruFL9:SetProperty('FL9_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FL9_SUBITM')})
oStruFL8:SetProperty('FL8_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FL8_SUBITM')})
oStruFLA:SetProperty('FLA_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FLA_SUBITM')})
oStruFLB:SetProperty('FLB_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FLB_SUBITM')})
oStruFLJ:SetProperty('FLJ_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FLJ_SUBITM')})
oStruFL7:SetProperty('FL7_SUBITM',MODEL_FIELD_INIT,{|o|F665IncItem(o,'FL7_SUBITM')})

//Cria campo Descricao para a tabela de centro de custo - FLH.
oStruFLH:AddField("Descrição","","Desc","C",50,0,,,,.F.,,,,.T.,)
oStruFLH:SetProperty('Desc',MODEL_FIELD_INIT,{|o|F665CTT()})
//Cria campo virtual para a FL6/FLD;
oStruFL6:AddField(' ','FL6_LEG' ,'FL6_LEG'	,'BT',1,0,/*bValid*/, /*bWhen*/,,.F.,{||F665Leg('FL6')})		
oStruFLD:AddField(' ','FLD_LEG' ,'FLD_LEG'	,'BT',1,0,/*bValid*/, /*bWhen*/,,.F.,{||F665Leg('FLD')})		

oModel:AddFields('FL5MASTER',/*Pai(cOwner)*/,oStruFL5)

oModel:AddGrid('FLCDETAIL','FL5MASTER',oStruFLC)
oModel:AddGrid('FLDDETAIL','FLCDETAIL',oStruFLD)
oModel:AddGrid('FL6DETAIL','FL5MASTER',oStruFL6)
oModel:AddGrid('FL7DETAIL','FL6DETAIL',oStruFL7)
oModel:AddGrid('FL9DETAIL','FL6DETAIL',oStruFL9)
oModel:AddGrid('FL8DETAIL','FL6DETAIL',oStruFL8)
oModel:AddGrid('FLBDETAIL','FL6DETAIL',oStruFLB)
oModel:AddGrid('FLADETAIL','FL6DETAIL',oStruFLA)
oModel:AddGrid('FLJDETAIL','FL6DETAIL',oStruFLJ)
oModel:AddGrid('FLHDETAIL','FL6DETAIL',oStruFLH)
oModel:AddGrid('FLUDETAIL','FL6DETAIL',oStruFLU)

//
oModel:SetPrimaryKey({"FL5_FILIAL", "FL5_VIAGEM"})

//Cria relacionamento FL6 -> FL5 (SUP_RESERVas X Viagem)
aAdd(aRelacFL6,{'FL6_FILIAL','xFilial("FL6")'})
aAdd(aRelacFL6,{'FL6_VIAGEM','FL5_VIAGEM'})

//Cria relacionamento FLC -> FL5 (Passageiro X Viagem)
aAdd(aRelacFLC,{'FLC_FILIAL','xFilial("FLC")'})
aAdd(aRelacFLC,{'FLC_VIAGEM','FL5_VIAGEM'})

//Cria relacionamento FLD -> FLC (Adiantamento X Passageiro)
aAdd(aRelacFLD,{'FLD_FILIAL','xFilial("FLD")'})
aAdd(aRelacFLD,{'FLD_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLD,{'FLD_PARTIC','FLC_PARTIC'})


//Cria relacionamento FL7 -> FL6 (Aerea X SUP_RESERVa)
aAdd(aRelacFL7,{'FL7_FILIAL','xFilial("FL7")'})
aAdd(aRelacFL7,{'FL7_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFL7,{'FL7_ITEM'  ,'FL6_ITEM'})

//Cria relacionamento FL8 -> FL6 (Rodoviario X SUP_RESERVa)
aAdd(aRelacFL8,{'FL8_FILIAL','xFilial("FL8")'})
aAdd(aRelacFL8,{'FL8_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFL8,{'FL8_ITEM'  ,'FL6_ITEM'  })
	
//Cria relacionamento FL9 -> FL6 (Hospedagem X SUP_RESERVa)	
aAdd(aRelacFL9,{'FL9_FILIAL','xFilial("FL9")'})
aAdd(aRelacFL9,{'FL9_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFL9,{'FL9_ITEM'  ,'FL6_ITEM'  })

//Cria relacionamento FLA -> FL6 (Seguro X SUP_RESERVa)	
aAdd(aRelacFLA,{'FLA_FILIAL','xFilial("FLA")'})
aAdd(aRelacFLA,{'FLA_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLA,{'FLA_ITEM'  ,'FL6_ITEM'  })

//Cria relacionamento FLB -> FL6 (Locação X SUP_RESERVa)	
aAdd(aRelacFLB,{'FLB_FILIAL','xFilial("FLB")'})
aAdd(aRelacFLB,{'FLB_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLB,{'FLB_ITEM'  ,'FL6_ITEM'  })

//Cria relacionamento FLU -> FL6 (Passag. Pedido X Pedidos)
aAdd(aRelacFLU,{'FLU_FILIAL','xFilial("FLU")'})
aAdd(aRelacFLU,{'FLU_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLU,{'FLU_ITEM'  ,'FL6_ITEM'  })

//Cria relacionamento FLJ -> FL6 (Aprovadores X SUP_RESERVa)	
aAdd(aRelacFLJ,{'FLJ_FILIAL','xFilial("FLJ")'})
aAdd(aRelacFLJ,{'FLJ_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLJ,{'FLJ_ITEM'  ,'FL6_ITEM'  })

//Cria relacionamento FLH -> FL6 (Rateio X SUP_RESERVa)
aAdd(aRelacFLH,{'FLH_FILIAL','xFilial("FLH")'})
aAdd(aRelacFLH,{'FLH_VIAGEM','FL5_VIAGEM'})
aAdd(aRelacFLH,{'FLH_ITEM'  ,'FL6_ITEM'  })

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'FLCDETAIL', aRelacFLC , FLC->(IndexKey(1)))
oModel:SetRelation( 'FLDDETAIL', aRelacFLD , FLD->(IndexKey(1)))
oModel:SetRelation( 'FL7DETAIL', aRelacFL7 , FL7->(IndexKey(1)))
oModel:SetRelation( 'FL8DETAIL', aRelacFL8 , FL8->(IndexKey(1)))
oModel:SetRelation( 'FL9DETAIL', aRelacFL9 , FL9->(IndexKey(1)))
oModel:SetRelation( 'FLADETAIL', aRelacFLA , FLA->(IndexKey(1)))
oModel:SetRelation( 'FLBDETAIL', aRelacFLB , FLB->(IndexKey(1)))
oModel:SetRelation( 'FLJDETAIL', aRelacFLJ , FLJ->(IndexKey(1)))
oModel:SetRelation( 'FLHDETAIL', aRelacFLH , FLH->(IndexKey(1)))
oModel:SetRelation( 'FL6DETAIL', aRelacFL6 , FL6->(IndexKey(1)))
oModel:SetRelation( 'FLUDETAIL', aRelacFLU , FLU->(IndexKey(1)))

//Deixa o preenchimento como opcional
oModel:GetModel( 'FLDDETAIL' ):SetOptional( .T. )
oModel:GetModel( 'FL7DETAIL' ):SetOptional( .T. ) // Aereo.
oModel:GetModel( 'FLHDETAIL' ):SetOptional( .T. ) // Centro de Custo.
oModel:GetModel( 'FL9DETAIL' ):SetOptional( .T. ) // Hospedagem.
oModel:GetModel( 'FL8DETAIL' ):SetOptional( .T. ) // Rodoviario.
oModel:GetModel( 'FLBDETAIL' ):SetOptional( .T. ) // Locação.
oModel:GetModel( 'FLJDETAIL' ):SetOptional( .T. ) // Aprovadores.
oModel:GetModel( 'FLADETAIL' ):SetOptional( .T. ) // Seguros.
oModel:GetModel( 'FLCDETAIL' ):SetOptional( .T. ) // Passageiro.
oModel:GetModel( 'FLUDETAIL' ):SetOptional( .T. ) // Passag. por Pedidos.

//Descricao
oModel:SetDescription(STR0001)                          //Cadastro de Viagens
oModel:GetModel('FL5MASTER'):SetDescription(STR0001) //Cadastro de Viagens
oModel:GetModel('FLCDETAIL'):SetDescription(STR0006) //Passageiros
oModel:GetModel('FLUDETAIL'):SetDescription(STR0006) //Passageiros
oModel:GetModel('FLDDETAIL'):SetDescription(STR0007) //Adiantamentos
oModel:GetModel('FL6DETAIL'):SetDescription(STR0008) //Pedidos
oModel:GetModel('FLHDETAIL'):SetDescription(STR0009) //Centro de Custo
oModel:GetModel('FLJDETAIL'):SetDescription(STR0010) //Aprovadores
Return oModel

/*/{Protheus.doc} F655Gat
Gatilho para o campo FL6_TIPO
@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/
Function F655Gat(oModel)
Local oModelFL6 := oModel:GetModel('FL6DETAIL')
Local oView   := FWViewActive()
Local nPos    := oModelFL6:GetValue('FL6_TIPO')   
Local iCount  := 1 

If !Empty(nPos) .AND. Val(nPos) > 0 
	For iCount := 0 To 5
		oView:HideFolder('PASTA_TIPOS',iCount,2) 
    End
    oView:SelectFolder('PASTA_TIPOS',Val(nPos),2)
EndIf

Return .T. 

/*/{Protheus.doc} ViewDef
Interface do cadastro de viagens.
@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/
Static Function ViewDef()
Local oModel   := FWLoadModel('FINA665')         //Carrega o model
Local oStruFL5 := FWFormStruct(2,'FL5')		  // FL5 - Solicitação de Viagens	
Local oStruFLC := FWFormStruct(2,'FLC')          // FLC - Passageiros.		 
Local oStruFLD := FWFormStruct(2,'FLD')		  // FLD - Adiantamentos.
Local oStruFL7 := FWFormStruct(2,'FL7')		  // FL7 - Passagem Aerea.
Local oStruFL9 := FWFormStruct(2,'FL9')		  // FL9 - Hospedagem.	
Local oStruFL8 := FWFormStruct(2,'FL8')		  // FL8 - Rodoviario.
Local oStruFLB := FWFormStruct(2,'FLB')		  // FLB - Locação.
Local oStruFLA := FWFormStruct(2,'FLA')		  // FLA - Seguros.
Local oStruFLJ := FWFormStruct(2,'FLJ')		  // FLJ - Aprovadores.
Local oStruFLH := FWFormStruct(2,'FLH')		  // FLH - Rateio CC.
Local oStruFL6 := FWFormStruct(2,'FL6')		  // FL6 - SUP_RESERVas.
Local oStruFLU := FWFormStruct(2,'FLU')          // FLU - Passag. por Pedido.
Local oView     := FWFormView():New()	          //Objeto da view

//Remove campos da estrutura.
oStruFLC:RemoveField( 'FLC_VIAGEM' )
oStruFLC:RemoveField( 'FLC_IDRESE' )
oStruFL7:RemoveField( 'FL7_VIAGEM' )
oStruFL7:RemoveField( 'FL7_ITEM'	)
oStruFL8:RemoveField( 'FL8_VIAGEM' )
oStruFL8:RemoveField( 'FL8_ITEM'	)
oStruFL9:RemoveField( 'FL9_VIAGEM' )
oStruFL9:RemoveField( 'FL9_ITEM'	)
oStruFLA:RemoveField( 'FLA_VIAGEM' )
oStruFLA:RemoveField( 'FLA_ITEM'	)
oStruFLB:RemoveField( 'FLB_VIAGEM' )
oStruFLB:RemoveField( 'FLB_ITEM'	)
oStruFLU:RemoveField( 'FLU_VIAGEM' )
oStruFLU:RemoveField( 'FLU_IDRESE' )
oStruFLU:RemoveField( 'FLU_ITEM'	)
oStruFLH:RemoveField( 'FLH_VIAGEM' )	
oStruFLH:RemoveField( 'FLH_ITEM'	)
oStruFLJ:RemoveField( 'FLJ_VIAGEM' )
oStruFLJ:RemoveField( 'FLJ_ITEM'	)
oStruFLD:RemoveField( 'FLD_VIAGEM' )
oStruFLD:RemoveField( 'FLD_ITEM'	)
oStruFLD:RemoveField( 'FLD_SOLIC'  )
oStruFLD:RemoveField( 'FLD_APROV'  )
oStruFLD:RemoveField( 'FLD_PARTIC' )
oStruFLD:RemoveField( 'FLD_NOMEPA' )
oStruFL6:RemoveField( 'FL6_VIAGEM' )
oStruFL6:RemoveField( 'FL6_EXTRA2' )
oStruFL6:RemoveField( 'FL6_EXTRA3' )
oStruFL5:RemoveField( 'FL5_ADIANT' )
oStruFL5:RemoveField( 'FL5_CC'	   )
oStruFL5:RemoveField( 'FL5_LICRES')
oStruFL5:RemoveField( 'FL5_IDRESE')
oStruFLC:RemoveField( 'FLC_BILHET') 
oStruFL6:RemoveField( 'FL6_LICENC')
oStruFL6:RemoveField( 'FL6_BKOFAT') 
oStruFL6:RemoveField( 'FL6_IDSOL')
oStruFL6:RemoveField( 'FL6_IDRESP')
oStruFL6:RemoveField( 'FL6_PARTSO')
oStruFL6:RemoveField( 'FL6_PARTRE')
//
oView:SetModel( oModel ) 				  //Modelo usado pela view
oView:AddField('VIEW_FL5',oStruFL5,'FL5MASTER')

oStruFLH:AddField("Desc","05",'Descrição','Descrição',,"")
//Adiciona campo legenda.
oStruFL6:AddField( 'FL6_LEG','01','','',/*aHelp*/,"BT")
oStruFLD:AddField( 'FLD_LEG','01','','',/*aHelp*/,"BT")

//-----------Cria Grid-----------------------//
oView:AddGrid('VIEW_FLC',oStruFLC,'FLCDETAIL')
oView:AddGrid('VIEW_FLD',oStruFLD,'FLDDETAIL')
oView:AddGrid('VIEW_FL7',oStruFL7,'FL7DETAIL')
oView:AddGrid('VIEW_FL9',oStruFL9,'FL9DETAIL')
oView:AddGrid('VIEW_FL8',oStruFL8,'FL8DETAIL')
oView:AddGrid('VIEW_FLB',oStruFLB,'FLBDETAIL')
oView:AddGrid('VIEW_FLU',oStruFLU,'FLUDETAIL')
oView:AddGrid('VIEW_FLA',oStruFLA,'FLADETAIL')
oView:AddGrid('VIEW_FLJ',oStruFLJ,'FLJDETAIL')
oView:AddGrid('VIEW_FLH',oStruFLH,'FLHDETAIL')
oView:AddGrid('VIEW_FL6',oStruFL6,'FL6DETAIL')

//---------Verifica tipo da viagem a cada troca de linha---------------//
oView:SetViewProperty("VIEW_FL5","SETLAYOUT",{FF_LAYOUT_VERT_DESCR_TOP ,-1})
oView:SetViewProperty("VIEW_FL6","CHANGELINE",{{||F655Gat(oModel)}})

//Define campos que terao Auto Incremento
oView:AddIncrementField( 'VIEW_FL7', 'FL7_SUBITM' )
oView:AddIncrementField( 'VIEW_FL9', 'FL9_SUBITM' )
oView:AddIncrementField( 'VIEW_FL8', 'FL8_SUBITM' )
oView:AddIncrementField( 'VIEW_FLB', 'FLB_SUBITM' )
oView:AddIncrementField( 'VIEW_FLA', 'FLA_SUBITM' )
oView:AddIncrementField( 'VIEW_FLJ', 'FLJ_SUBITM' )
oView:AddIncrementField( 'VIEW_FL6', 'FL6_ITEM'	 )
oView:AddIncrementField( 'VIEW_FLU', 'FLU_ITEM'	 )

//----------Cria Box------------------------//
oView:CreateVerticalBox( 'DIR' , 70 )
oView:CreateVerticalBox( 'ESQ' , 30 )

//----------Cria Folder na view-----------------//
oView:CreateFolder('PASTA_SUPERIOR','ESQ')
oView:CreateFolder('PASTA_DIR','DIR')

//----------Cria abas no Folder-----------------------------------------------//
oView:AddSheet( 'PASTA_DIR'  , 'ABA_PASSAG' ,STR0007) // Aba Passageiro.
oView:AddSheet( 'PASTA_DIR'  , 'ABA_SUP_RESERV' ,STR0008   ) // Aba Pedidos.

//-------------Criar box Passageiros e grids relacionados---------------------------//
oView:CreateVerticalBox(   'CONF_PASSAG'  , 100,,,'PASTA_DIR', 'ABA_PASSAG' )
oView:CreateHorizontalBox( 'DADOS_PASSAG' , 050,'CONF_PASSAG',, 'PASTA_DIR', 'ABA_PASSAG' )
oView:CreateHorizontalBox( 'ADIANT'        , 050,'CONF_PASSAG',, 'PASTA_DIR', 'ABA_PASSAG' )

//------------------------------------------------------------------------------//
oView:CreateHorizontalBox( 'SUP_RESERV', 040,,,'PASTA_DIR','ABA_SUP_RESERV')
oView:CreateHorizontalBox('MEIO_DIR' ,030 ,,,'PASTA_DIR','ABA_SUP_RESERV')
oView:CreateHorizontalBox('INF_DIR',040,'MEIO_DIR',, 'PASTA_DIR', 'ABA_SUP_RESERV' )
//----------Cria pasta Tipos de Viagem-----------------------------------//
oView:CreateFolder('PASTA_TIPOS','MEIO_DIR')

//
oView:CreateFolder('PASTA_APROV','INF_DIR')

//------------Cria abas dentro da SUP_RESERVas(Tipos Viagem)----------------//
oView:AddSheet('PASTA_TIPOS','ABA_AEREO'       ,STR0011)      // Aba Aereo.
oView:AddSheet('PASTA_TIPOS','ABA_HOSPEDAGEM' ,STR0012)      // Aba Hospedagem.
oView:AddSheet('PASTA_TIPOS','ABA_LOCAC'       ,STR0014)		 // Aba Locação.
oView:AddSheet('PASTA_TIPOS','ABA_SEG'         ,STR0015)		 // Aba Seguro.
oView:AddSheet('PASTA_TIPOS','ABA_RODOV'       ,STR0013)		 // Aba Rodoviario.     

//------------Cria abas dentro da SUP_RESERVas(Aprova/CC)-------//
oView:AddSheet('PASTA_APROV','ABA_CC'   ,STR0009)          // Aba CC.
oView:AddSheet('PASTA_APROV','ABA_APROV',STR0010)		 // Aba Aprovadores.
oView:AddSheet('PASTA_APROV','ABA_PASSAG'		 ,STR0006)		 // Aba Passageiro.

//-----------Cria box da aba SUP_RESERVA------------------------------------//
oView:CreateHorizontalBox('GRID_AEREO',100,,,'PASTA_TIPOS', 'ABA_AEREO' )
oView:CreateHorizontalBox('GRID_HOSP',100,,,'PASTA_TIPOS','ABA_HOSPEDAGEM')
oView:CreateHorizontalBox('GRID_RODOV',100,,,'PASTA_TIPOS','ABA_RODOV')
oView:CreateHorizontalBox('GRID_LOCAC',100,,,'PASTA_TIPOS','ABA_LOCAC')
oView:CreateHorizontalBox('GRID_SEG',100,,,'PASTA_TIPOS','ABA_SEG')

//-----------Cria box da Aba CC/Aprov------------------------------------//
oView:CreateHorizontalBox('GRID_CC',100,,,'PASTA_APROV', 'ABA_CC' )
oView:CreateHorizontalBox('GRID_APROV',100,,,'PASTA_APROV','ABA_APROV')
oView:CreateHorizontalBox('GRID_PASSAG',100,,,'PASTA_APROV','ABA_PASSAG')

//----------Amarra o box com id da view---------------------------------//
oView:SetOwnerView('VIEW_FL5','ESQ')	  
oView:SetOwnerView('VIEW_FLC','CONF_PASSAG')
oView:SetOwnerView('VIEW_FLC','DADOS_PASSAG')
oView:SetOwnerView('VIEW_FLD','ADIANT')
oView:SetOwnerView('VIEW_FL7','GRID_AEREO')
oView:SetOwnerView('VIEW_FL9','GRID_HOSP')
oView:SetOwnerView('VIEW_FL8','GRID_RODOV')
oView:SetOwnerView('VIEW_FLB','GRID_LOCAC')
oView:SetOwnerView('VIEW_FLU','GRID_PASSAG')
oView:SetOwnerView('VIEW_FLA','GRID_SEG')
oView:SetOwnerView('VIEW_FLJ','GRID_APROV')
oView:SetOwnerView('VIEW_FLH','GRID_CC')
oView:SetOwnerView('VIEW_FL6','SUP_RESERV')

//-----Coloca titulo----------------------//
oView:EnableTitleView( 'VIEW_FL5' )
oView:EnableTitleView( 'VIEW_FLC' )
oView:EnableTitleView( 'VIEW_FLD' )
oView:EnableTitleView( 'VIEW_FL6' )
oView:EnableTitleView( 'VIEW_FLH' )
oView:EnableTitleView( 'VIEW_FLJ' )
oView:EnableTitleView( 'VIEW_FLU' ) 
//

oView:AddUserButton('Legenda','',{|oView|F665legenda()})

Return oView

/*/{Protheus.doc} MenuDef
Menu Funcional.
@author William Matos Gundim Junior
@since  11/10/2013
@version 11.90
/*/
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0018  Action 'FN665PESQ'			OPERATION 1 ACCESS 0	//'Pesquisar'	
ADD OPTION aRotina Title STR0019  Action 'VIEWDEF.FINA665'	OPERATION 2 ACCESS 0	//'Visualizar'
ADD OPTION aRotina Title STR0020  Action 'FINA667A'			OPERATION 4 ACCESS 0	//'Solic. Adiant.'
ADD OPTION aRotina Title STR0021  Action 'FN693FAT'			OPERATION 4 ACCESS 0	//'Gerar Pedido'
ADD OPTION aRotina Title STR0026  Action 'FN693DEL'			OPERATION 5 ACCESS 0	//'Estornar Pedido' //"Estornar Pedido"

Return aRotina

/*/{Protheus.doc} F665INC
Inclusão de pedidos
@author William Matos Gundim Junior
@param aTabelas  array com valores
@param nGrupo código do grupo da viagem
@param lExcluido pedido excluido
@param lAdian Pedido com adiantamento
@since  11/10/2013
@version 11.90
/*/
Function F665INC(aTabelas,nGrupo,lExcluido,lAdian,nIdPedido)
Local nX			:= 1
Local nY			:= 1
Local nFL5			:= 1
Local nFLC			:= 2
Local oAux			:= Nil
Local oStruct		:= Nil
Local aAux			:= {}
Local aRet			:= {}
Local nPos
Local lRet			:= .T.
Local nCount		:= 0
Local lNovoReg		:= .F.
Local lInclui		:= .T.
Local cLog			:= ''
Local cPedido		:= ""
Local cHistorico	:= ""
Local cLicenc		:= ""
Local cViagem		:= ""

Default aTabelas	:= {}
Default lExcluido	:= .F.
Default lAdian		:= .F.
 
	//------------------------------ //
	//	Array[X][ ] - Nome do Model  //
	//	Array[ ][X][ ] - Nome do Campo//
	// Array[ ][ ][X] - Valor do Campo//	
	//-----------------------------	--//
	
	//-----Posiciona na viagem e define a operação.
	DbSelectArea('FL5')
	aRet := F665Busca(nGrupo) // Retorna um array com duas posições ( 1 - Encontrou | 2 - Se encontrou retorna código da viagem)
	If aRet[1]
    	nOper := 4
		DbSetOrder(1)
		DbSeek(xFilial('FL5')+ PadL(aRet[2],TamSX3('FL5_VIAGEM')[1]))
    Else
    	nOper := 3
    	lNovoReg := .T.
    EndIf
	oModel := FWLoadModel('FINA665')
	oModel:SetOperation(nOper)  // 3 - Inclusão | 4 - Alteração | 5 - Exclusão
	oModel:Activate()
	If !lExcluido // Pedidos cancelados serão processados em outra função.
		For nCount := 1 To Len(aTabelas)
	
		    //-------------Cadastro de Viagens.-----------------
			If aTabelas[nCount,1] == 'FL5MASTER'
				oAux := oModel:GetModel( aTabelas[nCount][1] )
				oStruct := oAux:GetStruct()
				aAux := oStruct:GetFields()			
				If lNovoReg
					For nY := 2 To Len(aTabelas[nCount])
						If ( nPos := aScan(aAux,{|x| AllTrim( x[3] )== AllTrim(aTabelas[nCount,nY,1]) } ) ) > 0
							oModel:SetValue(aTabelas[nCount,1],aTabelas[nCount,nY,1],If(aTabelas[nCount,nY,2] <> Nil,aTabelas[nCount,nY,2],''))
						EndIf
					End
				Else
					
					//Atualiza campos se a data de inicio do pedido for inferior.
					If (oModel:GetValue('FL5MASTER','FL5_DTINI') > aTabelas[nCount,_DATAINI,2])
						oModel:SetValue('FL5MASTER','FL5_DTINI',aTabelas[nCount,_DATAINI,2]) // Data Inicio.
						oModel:SetValue('FL5MASTER','FL5_CODORI',aTabelas[nCount,_CODORI,2]) // Cód.Origem.
						oModel:SetValue('FL5MASTER','FL5_DESORI',Left(Alltrim(aTabelas[nCount,_DESORI,2]),TamSX3("FL5_DESORI")[1])) // Des.Origem.
					EndIf
					
					//Atualiza campos se a data destino for maior que a atual.
					If (oModel:GetValue('FL5MASTER','FL5_DTFIM') < aTabelas[nCount,_DATAFIM,2])
						oModel:SetValue('FL5MASTER','FL5_DTFIM',aTabelas[nCount,_DATAFIM,2]) // Data Final.
						oModel:SetValue('FL5MASTER','FL5_CODDES',aTabelas[nCount,_CODDES,2]) // Cód.Origem.
						oModel:SetValue('FL5MASTER','FL5_DESDES',aTabelas[nCount,_DESDES,2]) // Des.Origem.
					EndIf
						
				EndIf	
			ElseIf aTabelas[nCount,1] <> 'FL5MASTER'
				oAux := oModel:GetModel( aTabelas[nCount][1] )
				oAux:GoLine(oAux:Length())
				oStruct := oAux:GetStruct()
				aAux := oStruct:GetFields()
			//Valida a existencia do passageiro.
				lRet := If(aTabelas[nCount,1] == 'FLCDETAIL',F665Reg(oModel:GetValue('FL5MASTER','FL5_VIAGEM'),aTabelas[nCount]),.T.)     
				//Acrescenta uma linha nova no model caso seja uma alteração.			
				If !oAux:IsEmpty() .and. lRet
					oAux:AddLine()
				EndIf
			    if lRet
					For nY := 2 To Len(aTabelas[nCount])
						If ( nPos := aScan(aAux,{|x| AllTrim( x[3] )== AllTrim(aTabelas[nCount,nY,1]) } ) ) > 0
							oModel:SetValue(aTabelas[nCount,1],aTabelas[nCount,nY,1],If(aTabelas[nCount,nY,2] <> Nil,aTabelas[nCount,nY,2],''))
						EndIf
					next
				endif	
			EndIf
		next
				
		lRet := oModel:VldData()
		If !lRet 
			cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - ' + cValToChar(oModel:GetErrorMessage()[6]);
					 + ' - ' + cValToChar(oModel:GetErrorMessage()[8])
		Else	
			
			oModel:CommitData()

			//-------------------------------------------
			// Atualiza o historico do pedido no Reserve
			//-------------------------------------------
			cLicenc		:= oModel:GetValue('FL6DETAIL','FL6_LICENC') //Codigo do licenciado Reserve
			cPedido		:= oModel:GetValue('FL6DETAIL','FL6_IDRESE') //Codigo do Pedido de Viagem no Reserve
			cViagem		:= oModel:GetValue('FL5MASTER','FL5_VIAGEM') //Codigo da viagem no Protheus
			cHistorico	:= I18N(STR0022,{cViagem,DToC(dDataBase),Time()}) //"Pedido incluído no Protheus sob a Viagem #1[Codigo da Viagem]# em #2[Data]# às #3[Hora]#."
			FN661Hist(cLicenc,cPedido,cHistorico)

			If FinXValPC(oModel:GetValue('FLCDETAIL','FLC_PARTIC'),.F.) //Valida se participante tem prestação de conta atrasada.
			
				//Gera Prestação de Contas.
				cLog += F677GerPC(oModel)
	  		
				//Gera adiantamento.
				If Upper(AllTrim(oModel:GetValue('FL6DETAIL','FL6_EXTRA1'))) == 'SIM'
					cLog += F667GeraAdian(oModel)
				EndIf
				
			EndIf	
		EndIf
	Else
		cLog += FNXRESCANC(oModel,nIdPedido)
	EndIf
	oModel:DeActivate()
	oModel:Destroy()
	oModel:=Nil	
Return cLog

/*/{Protheus.doc} F665Busca
Busca por pedido na FL6 - Pedidos.
@author William Matos Gundim Junior
@since  24/10/2013
@version 11.90
/*/
Function F665Busca(nGrupo)
Local cQuery := ''
Local aRet := {}
Local cFiltro := ''
Local aArea     := GetArea()
	dbSelectArea("FL6")
	dbSelectArea("FL5")
	
	cQuery += 'SELECT FL5_VIAGEM,FL5_IDRESE FROM ' + RetSqlName("FL5") + " FL5 "
	cQuery += "WHERE FL5_FILIAL = '" + xFilial("FL5") + "'"
	cQuery += "AND FL5_IDRESE = '" + cValToChar(nGrupo) + "'" 
	cQuery += "AND D_E_L_E_T_ = ' ' " 
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cFiltro",.T.,.T.)
    dbSelectArea("cFiltro")
  	dbGoTop()
	
	If cFiltro->(Eof()) //---Não encontrou nenhum pedido na viagem então busca nos pedidos para encontrar a viagem.  
    	cFiltro->(DbCloseArea())
    	cQuery := ''
    	cQuery += 'SELECT FL6_VIAGEM FROM ' + RetSqlName("FL6") + " FL6"
    	cQuery += "WHERE FL6_FILIAL = '" + xFilial("FL6") + "'"
		cQuery += "AND FL6_IDRESE = '" + cValToChar(nGrupo) + "'" 
		cQuery += "AND D_E_L_E_T_ = ' ' " 
		cQuery := ChangeQuery(cQuery)
    	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"cFiltro",.T.,.T.)
    	dbSelectArea("cFiltro")
  		dbGoTop()
  		If cFiltro->(Eof()) //--Cria nova viagem.
  			aAdd(aRet,.F.)
  		Else
  			aAdd(aRet,.T.)
    		aAdd(aRet,cFiltro->FL6_VIAGEM)
    	EndIf		
    Else
    	aAdd(aRet,.T.)
    	aAdd(aRet,cFiltro->FL5_VIAGEM)
    End		
	
	cFiltro->(DbCloseArea())
	RestArea(aArea)
	
Return aRet

/*/{Protheus.doc} F665CTT()
Preenche o campo virtual Descricao.
@author William Matos Gundim Junior
@since  07/11/2013
@version 11.90
/*/ 
Function F665CTT()
Local cDesc := ''
	cDesc := Posicione("CTT",1,xFilial('CTT')+FLH->FLH_CC,"CTT_DESC01")
Return cDesc
                 
/*/{Protheus.doc} F665Reg
Busca pelo registro para não duplicar.
@author William Matos Gundim Junior
@since  09/11/2013
@version 11.90
/*/
Function F665Reg(cViagem,aTabela)
Local lRet := .T.

DbSelectArea('FLC')
DbSetOrder(1)
If DbSeek(xFilial('FLC') + cViagem + aTabela[2,2])
       lRet := .F.
EndIf        

Return lRet

/*/{Protheus.doc} LMLegenda
Monta a legenda dos registros apresentados no Grid.
@author William Matos Gundim Junior.
@since 05/11/2013
@version 11.9
/*/
Function F665Legenda()
Local oLegenda:=FwLegend():New()

oLegenda:add('FL6->FL6_STATUS==3','RED' ,'Cancelado')		
oLegenda:add('Empty(FL6->FL6_STATUS) .OR. FL6->FL6_STATUS $ "0|1|2" ','GREEN','Disponivel')		
oLegenda:View()
oLegenda:=nil       
Return .T.

/*/{Protheus.doc} F686Leg
Monta a legenda dos registros apresentados no Grid.
@author William Matos Gundim Junior.
@since 22/08/2014
@version 12
/*/
Function F665Leg(cAlias)
Local cRet:=''

If cAlias == 'FL6'
	If (cAlias)->FL6_STATUS == '3'	 //Cancelado.
		cRet		:= 'br_vermelho'
	Else
	  cRet	:= 'br_verde'
	EndIf
Else
	If (cAlias)->FLD_STATUS == '9'	 //Cancelado.
		cRet		:= 'br_vermelho'
	Else
	  cRet	:= 'br_verde'
	EndIf
EndIf	

Return cRet

/*/{Protheus.doc} FN665PESQ
Pesquisa pelos pedidos ou viagens pelo IDReserve.
@author William Matos Gundim Junior.
@since 15/12/14
@version 12
/*/
Function FN665PESQ()
Local aSize 	:= {}
Local oPanel	:= Nil
Local oGet		:= Nil
Local cID		:= "0000000"

aSize := FwGetDialogSize(oMainWnd)          
oPanel := TDialog():New(aSize[1],aSize[2],200,975,STR0027,,,,,,,,,.T.,,,,300,100)	//
//Identificador Reserve:
TSay():New(15,04,{||STR0028},oPanel,,,,,,.T.)
//
oGet 	  := TGet():New(15,58,{|u| if( Pcount( )>0, cID := u, cID) },oPanel,40,8,"9999999999",/*bValid*/,/*Cor*/,/*Cor*/,/*oFont*/,.F.,/*oObj*/,.T.,/*C*/,.F.,/*bWhen*/,.F.,.F.,/*bChange*/,.F.,.F.,,)
//Buscar.
oButton  := TButton():New(15,100,STR0029,oPanel,{||If(FN665VIEW(cID),oPanel:End(),Nil)}, 37,10,,,.F.,.T.,.F.,,.F.,,,.F. ) 

oPanel:Activate(,,,.T.,,,)

Return 

/*/{Protheus.doc} FN665VIEW
Exibição da tela de viagens conforme a busca rapida.
@author William Matos Gundim Junior.
@since 15/12/14
@version 12
/*/
Function FN665VIEW(cID)
Local 	 lRet	:= .T.
Local	 cFilAux:= cFilAnt
Local	 lSeek	:= .F.
Default cID 	:= ""

dbSelectArea('FL5')
dbSelectArea('FL6')
FL6->(dbSetOrder(3)) //FL6_FILIAL + FL6_IDRESE
If FL6->(dbSeek(xFilial("FL6") +  PadR(cID,TamSx3("FL6_IDRESE")[1])))
	FL5->(dbSeek(xFilial("FL5") + FL6->FL6_VIAGEM))
	lSeek := .T.
Else	//Busca registro nas demais filiais
	dbSelectArea('SM0')
	SM0->(dbGoTop())
	SM0->(dbSetOrder(1))
	While !SM0->(Eof())
		If FL6->(dbSeek(xFilial("FL6",AllTrim(SM0->M0_CODFIL)) +  PadR(cID,TamSx3("FL6_IDRESE")[1])))
			FL5->(dbSeek(xFilial("FL5",AllTrim(SM0->M0_CODFIL)) + FL6->FL6_VIAGEM))
			cFilAnt := SM0->M0_CODFIL	//Posiciona na filial correta do reg p/ fazer o Relation no LoadModel
			lSeek   := .T.
			Exit
		EndIf
		SM0->(dbSkip())
	EndDo
EndIf
If !lSeek
	Help( ,,"BUSCA",,STR0030, 1, 0 )
	lRet := .F.
Else 
	FWExecView( STR0019 , 'FINA665', MODEL_OPERATION_VIEW, /*oDlg*/, {|| .T. })
EndIf
cFilAnt := cFilAux

Return lRet