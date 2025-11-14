#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TMSA270.CH' 
#INCLUDE "FWMVCDEF.CH" 
//===========================================================================================================
/* Rotina de Composicao de Tipo de Veiculo
@author  	Katia
@version 	P11 
@build		700120420A
@since 		18/06/2013
@return	*/
//===========================================================================================================
Function TMSA270()

Local oMBrowse := Nil

Private aRotina:= MenuDef()

If cPaisLoc == "PTG"
	AjustaSX3()
	AjustaSXB()
EndIf	

oMBrowse:= FwMBrowse():New()
oMBrowse:SetAlias('DU0')
oMBrowse:SetDescription(STR0001)

oMBrowse:Activate()

Return

//===========================================================================================================
/* Retorna o Modelo de dados
@author  	Katia
@version 	P11 
@build		700120420A
@since 		18/06/2013
@return	*/
//===========================================================================================================

Static Function ModelDef()

Local oModel:= Nil

Local oStruCDU0:= FwFormStruct( 1, 'DU0',,)
Local oStruGDYP:= FwFormStruct( 1, 'DYP',,)

oModel:= MpFormModel():New( 'TMSA270', /*bPre*/,{ |oModel| PosVldMdl( oModel ) },/*bCommit*/, /*bCancel*/ )

oModel:SetDescription( STR0001 )

oModel:AddFields('MdFieldDU0', Nil, oStruCDU0)    
                                
oModel:AddGrid('MdGridDYP','MdFieldDU0',oStruGDYP)

oModel:SetRelation('MdGridDYP',{{'DYP_FILIAL', "xFilial('DYP')"},{'DYP_CODROD','DU0_CODROD'},{'DYP_SEQPDG','DU0_SEQPDG'}}, DYP->(IndexKey(1)) )

oModel:SetPrimaryKey({'DU0_FILIAL','DU0_CODROD','DU0_SEQPDG'})

oModel:GetModel("MdFieldDU0"):SetDescription(STR0001)	   

oModel:GetModel('MdGridDYP'):SetOptional(.T.)  
           
If AliasInDic('DYP') .And. DYP->(FieldPos("DYP_TIPVEI")) > 0 
	oModel:GetModel('MdGridDYP'):SetUniqueLine( { "DYP_TIPVEI" } )	 //Nao permite informar o mesmo Tipo de Veiculo
EndIf

Return(oModel)

//===========================================================================================================
/* Retorna a View
@author  	Katia
@version 	P11
@build		700120420A
@since 		18/06/2013
@return	*/
//===========================================================================================================

Static Function ViewDef()

Local oView    := Nil
Local oModel   := FwLoadModel('TMSA270')
Local oStruCDU0:= FwFormStruct( 2, 'DU0' )
Local oStruGDYP:= oStruGDYP:= FwFormStruct( 2, 'DYP' )

If AliasInDic('DYP') .And. DYP->(FieldPos("DYP_CODROD")) > 0
	
	oStruGDYP:RemoveField( 'DYP_CODROD' )
	oStruGDYP:RemoveField( 'DYP_SEQPDG' )
EndIf

oView:= FwFormView():New()
oView:SetModel( oModel )

oView:CreateHorizontalBox('Field',030)
oView:CreateHorizontalBox('Grid' ,070)

oView:AddField('VwFieldDU0',oStruCDU0, 'MdFieldDU0')

If AliasInDic('DYP') .And. DYP->(FieldPos("DYP_TIPVEI")) > 0 
	oView:AddGrid('VwGridDYP'  ,oStruGDYP, 'MdGridDYP')
EndIf

	oView:SetOwnerView('VwFieldDU0', 'Field')

If AliasInDic('DYP') .And. DYP->(FieldPos("DYP_TIPVEI")) > 0 
	oView:SetOwnerView('VwGridDYP' , 'Grid')
EndIf
	
	oView:SetCloseOnOk({|| .T. })

If AliasInDic('DYP') .And. DYP->(FieldPos("DYP_TIPVEI")) > 0 
	oView:AddIncrementField('VwGridDYP','DYP_ITEM')
EndIf

Return( oView)

//===========================================================================================================
/* Retorna as operações disponiveis 
@author  	Katia
@version 	P11 
@build		700120420A
@since 		07/02/2013
@return 	aRotina - Array com as opçoes de Menu */                                                                                                         
//===========================================================================================================
Static Function MenuDef()

Private aRotina	:= {	{ STR0002 ,'AxPesqui'  ,0,1,0,.F.},;			//'Pesquisar'
						{ STR0003 ,'VIEWDEF.TMSA270' ,0 ,2 ,0 ,NIL},;	//'Visualizar'
						{ STR0004 ,'VIEWDEF.TMSA270' ,0 ,3 ,0 ,NIL},;	//'Incluir'
						{ STR0005 ,'VIEWDEF.TMSA270' ,0 ,4 ,0 ,NIL},;	//'Alterar'
						{ STR0006 ,'VIEWDEF.TMSA270' ,0 ,5 ,0 ,NIL} }	//'Excluir'


If ExistBlock("TMA270MNU")
	ExecBlock("TMA270MNU",.F.,.F.)
EndIf
 
Return( aRotina )

//===========================================================================================================
/* PÓS validacao do Model
/* Rotina de Composicao de Tipo de Veiculo
@author  	Katia
@version 	P11 
@build		700120420A
@since 		18/06/2013
@return	    lRet */  
//===========================================================================================================
Static Function PosVldMdl( oMdl )

Local lRet  :=.T.  
Local aArea := GetArea()
Local nOpcx	:= oMdl:GetOperation()

If  nOpcx == MODEL_OPERATION_DELETE 
	DU2->( DbSetOrder( 2 ) )
	If	DU2->( MsSeek( xFilial('DU2') + M->DU0_CODROD + M->DU0_SEQPDG, .F. ) )
		Help(' ', 1, 'TMSA27001',,STR0007 + DU2->DU2_ROTA,2,7) //"Praca de pedagio relacionada a rota (DU2)." ### "Rota : "
		lRet:= .F.
	EndIf         
Endif	

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA270Seq³ Autor ³ Nava                 ³ Data ³25.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA270Seq()

Local cNextSeqPdg
Local nRecno := DU0->( Recno() )

If DU0->( MsSeek( xFilial( "DU0") + M->DU0_CODROD ) )
	DU0->( MsSeek( xFilial( "DU0") + M->DU0_CODROD + 'zz', .T. ) )                                                                   
	DU0->( DbSkip( -1 ) )
	cNextSeqPdg := DU0->( Soma1( DU0->DU0_SEQPDG ) )
Else
	cNextSeqPdg := "01"
Endif

DU0->( DbGoto( nRecno ) )

Return( cNextSeqPdg )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSA270   ºAutor  ³Fabricio Bernardo 	 º Data ³  04/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste do F3 campo "DU0_CODROD".                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aArea    := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aAreaSX2 := SX2->(GetArea())

//-- Ajusta o SX2
SX2->(DbSetOrder(1))
If SX2->(DbSeek('DTZ')) .And. Upper(AllTrim(SX2->X2_NOME)) == 'RODOVIAS'
	RecLock('SX2', .F.)
	SX2->X2_NOME := 'Estradas'
	SX2->(MsUnLock())
EndIf

//-- Ajusta o SX3
SX3->(dbSetOrder(2))
If SX3->(MsSeek("DU0_CODROD")) .AND. SX3->X3_F3 != "DTZ"
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'DTZ'
	SX3->(MsUnLock())
EndIf	

RestArea(aArea)
RestArea(aAreaSX2)
RestArea(aAreaSX3)

Return( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSA270   ºAutor  ³Fabricio Bernardo   º Data ³  04/14/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste para inclusão dos itens da tabela DTZ na tabela SXB.º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()

Local aSXB     := {}
Local aEstrut  := {}
Local cAlias   := ""
Local i        := 0
Local j        := 0
Local lSXB     := .F.
Local aArea    := GetArea()
Local cConsDTZ := PadR("DTZ",Len(SXB->XB_ALIAS))

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

dbSelectArea("SXB")
dbSetOrder(1)

If !SXB->(DbSeek(cConsDTZ)) 
	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'1',;									//Tipo
			'01',;									//Sequencia
			'DB',;									//Coluna
			'Estradas',;		   					//Descricao
			'Carreteras',;							//Descricao - Espanhol
			'Roads',;	 							//Descricao - Ingles
			'DTZ'} )								//Contem
			
	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'2',;									//Tipo
			'01',;									//Sequencia
			'01',;									//Coluna
			'Estradas',;		   					//Descricao
			'Carreteras',;							//Descricao - Espanhol
			'Roads',;	 							//Descricao - Ingles
			''} )									//Contem

	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'3',;									//Tipo
			'01',;									//Sequencia
			'01',;									//Coluna
			'Registro Novo',;						//Descricao
			'Registra Nuevo',;						//Descricao - Espanhol
			'Add New',;								//Descricao - Ingles
			'01'} )									//Contem

	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'4',;									//Tipo
			'01',;									//Sequencia
			'01',;									//Coluna
			'Estrada',;								//Descricao
			'Carretera',;							//Descricao - Espanhol
			'Road',;								//Descricao - Ingles
			'DTZ_CODROD'} )							//Contem

	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'4',;									//Tipo
			'01',;									//Sequencia
			'02',;									//Coluna
			'Nome da Estrada',;						//Descricao
			'Nombre Carretera',;					//Descricao - Espanhol
			'Road name',;							//Descricao - Ingles
			'DTZ_NOMROD'} )							//Contem

	AAdd(aSXB,{	Padr('DTZ',Len(SXB->XB_ALIAS)),;	//Alias
			'5',;									//Tipo
			'01',;									//Sequencia
			'',;									//Coluna
			'',;	 								//Descricao
			'',;									//Descricao - Espanhol
			'',;									//Descricao - Ingles
			'DTZ->DTZ_CODROD'} )					//Contem

	ProcRegua(Len(aSXB))

	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				lSXB := .T.
				RecLock("SXB",.T.)

				If !(aSXB[i,1]$cAlias)
					cAlias += aSXB[i,1]+"/"
				Endif

				For j := 1 To Len(aSXB[i])
					If !Empty(FieldName(FieldPos(aEstrut[j])))
						FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
					EndIf
				Next j

				MsUnLock()
				
			EndIf
		EndIf
	Next i
EndIf

RestArea( aArea )

Return( Nil )


