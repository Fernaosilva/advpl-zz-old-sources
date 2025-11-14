#INCLUDE "SM3M040.ch"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------
/*/{Protheus.doc} SM3M040MVC()
	Programa de manutecao das Movimentacoes Internas

@sample 	SM3M040MVC() 
@since		04/12/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Function SM3M040MVC()

Local oBrowse
Private cFilSD3  := xFilial("SD3")
Private cFilSD4  := xFilial("SD4")
Private nOpcao   := 0
Private aCols    := {}
Private aHeader  := {}
Private N		 := 1
Private aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE := {}

oBrowse=FWMBrowse():New()
oBrowse:setAlias('SD3')
oBrowse:setDescription(STR0005) //"Movimentacoes Internas"
oBrowse:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Criacao do ModelDef.

@sample 	Menudef() 
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		04/12/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruSD3 := FWFormStruct( 1, 'SD3')
Local oModel

oStruSD3:SetProperty("D3_OP",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_QUANT",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_UNSVEN",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_PARCTOT",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_DOC",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_VALOR",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_TRT",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_DTFABRI",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )
oStruSD3:SetProperty("D3_DTVALID",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )

oModel := MPFormModel():New('SM3M040MVC',/*bPreValid*/, { |oMdl| posvalid( oMdl ) }, /*bCommit*/{ |oMdl| commit( oMdl ) } /*bCancel*/ )
oModel:AddFields( 'SD3MASTER', /*cOwner*/, oStruSD3)
oModel:SetVldActivate({ |oMdl| preactivate( oMdl ) })
oModel:SetDescription(STR0005) //"Movimentacoes Internas"

Return oModel                             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Definição da interface

@since   	30/11/2015
@version 	P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := modeldef()
Local oStruSD3 := FWFormStruct( 2, 'SD3' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_SD3', oStruSD3, 'SD3MASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_SD3', 'TELA' )
oView:SetCloseOnOk({|| .T.})

Return oView

/*
MenuDef
*/
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.SM3M040MVC' OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.SM3M040MVC' OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0052 ACTION 'VIEWDEF.SM3M040MVC' OPERATION 4 ACCESS 0 //"Alterar" 

Return aRotina

//------------------------------------------------------------------------------
/*/{Protheus.doc} preactivate
	Validação do cadastro

@sample 	preactivate(oMdl) 
@param		oMdl : Modelo
@return	 	Logico
@since		04/12/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function preactivate(oMdl)

Local nOpcx		:= oMdl:GetOperation()
Local lRet		:= .T.

If nOpcx == MODEL_OPERATION_UPDATE

	//verificar se movimentacao se é oriundo de inventario ou transferencia
	If SD3->D3_CODTM == "499" .Or. SD3->D3_CODTM == "999"
		Help(2,"preactivate",STR0053) // "Não será possível realizar a alteração desse lancamento pois pertencente a movimentações do sistema." 
		Return
	Endif

EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} PosValid
	Pós Validação do cadastro

@sample 	posvalid(oMdl) 
@param		oMdl : Modelo
@return	 	Logico
@since		04/12/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function posvalid(oMdl)
Local nOpcx		:= oMdl:GetOperation()
Local lRet		:= .T.
local aArea 	:= {}
Local aEstru    := {}
Local nQuant    := 0
Local nPesq     := 0
Local nCount    := 0
Local nSalEst   := 0
Local cCodUM    := oMdl:GetValue("SD3MASTER","D3_CODUM")
Local aProd     := {}
Local aAreaSF5	:= SF5->(GetArea())
Local aAreaSD4	:= SD4->(GetArea())
Local aAreaSB2	:= SB2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSC2	:= SC2->(GetArea())
Local cChave	:= oMdl:GetModel("SD3MASTER"):GetValue("D3_OP")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD")
Local cOP		:= oMdl:GetModel("SD3MASTER"):GetValue("D3_OP")
Local nLastRec	:= 0
Local nx		:= 0
Local nCntFor	:= 0
Local oTLogger	:= SmGetTbLogger("database")
Local bCampo 	:= {|n| FieldName(n) }
Local lRatElim	:= .F.

If ( nOpcx == MODEL_OPERATION_INSERT)
	Pergunte("M3M060",.F.)//carrega os perguntes da OP para função M060Estru não retornar erro
	lRet := M3M040Qtd(oMdl)
	
	//----------------------------------------
	// Valida unidade de midida do produto
	//----------------------------------------
	If cCodUM <> Posicione("SB1",1,oMdl:GetValue("SD3MASTER","D3_CODPROD"),"B1_CODUM")
		Help(2,"posvalid","Unidade de medida inválida !","Verifique o valor no cadastro do produto.")
		lRet := .F.
	EndIf
	
	If lRet .And. ValDataEst("SD3",oMdl:GetModel("SD3MASTER"):GetValue("D3_EMISSAO"), oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
		If oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM") <= "500"          
			SF5->(dbSetOrder(1))//Filial+Codigo do tipo de movimento
			If SF5->(SMSeek(xFilial("SF5")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM")))
				If SF5->F5_TIPO == "1"
					If Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
						Help(2,"M040NAOGR",STR0017,STR0018) //"O número da OP está em branco e este campo é obrigatório nas produções."###"Digite o número da OP."
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf	
	SF5->(dbSetOrder(1))//Filial+Codigo do tipo de movimento
	If lRet .And. GetMv("Mv_EstNeg") == "2" .And. SF5->(SMSeek(xFilial("SF5")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM")))
		If SF5->F5_Tipo == "1" .And. SF5->F5_AtuEmp == "1"
			SD4->(dbSetOrder(2))
			SD4->(SMSeek(xFilial("SD4")+oMdl:GetModel("SD3MASTER"):GetValue("D3_OP")))
		    aArea:=getArea()  
			SB1->(dbSetOrder(1))	    
			While SD4->( !EoF() .And. SD4->D4_Filial == xFilial("SD4") .And. ;
									  SD4->D4_OP == oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))								  
					SB2->(dbSetOrder(1))//Filial+Produto+Armazem+Lote
					SB2->(SMSeek(xFilial("SB2")+SD4->D4_CodProd+SD4->D4_Local+SD4->D4_LOTE))
					SB1->(SMSeek(xFilial("SB1")+SD4->D4_CodProd))
	                If 	SD4->D4_QUANT > SB2->B2_QAtu .and. (val(SB1->B1_TIPO)!=4) .And. oMdl:GetModel("SD3MASTER"):GetValue("D3_PARCTOT") == "2" // se for saída de produtos e não for intermediário...
	                	Help(2,"ESTNEG",STR0021+"PRODUTO:"+Trim(SD4->D4_CodProd),STR0022)
	                	lRet := .F.                      
	                	Exit	
	                EndIf
				SD4->(dbSkip())
			EndDo
			restArea(aArea)
		ElseIf SF5->(SMSeek(xFilial("SF5")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM"))) .And. SF5->F5_Tipo $ "2|3" 
			
			SB2->(dbSetOrder(1))//Filial+Produto+Armazem+Lote
			SB2->(SMSeek(xFilial("SB2")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD")+oMdl:GetModel("SD3MASTER"):GetValue("D3_LOCAL")+oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE")))
			
			If oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT") > SB2->B2_QAtu  .and. (val(oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM")) > 500) // se for saída de produtos ou ordem de produção
	        	Help(2,"ESTNEG",STR0021+"PRODUTO:"+Trim(oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD")),STR0022)
	         	lRet := .F.
			EndIf
	                		
		EndIf
	EndIf        
	
	If lRet
		dbSelectArea("SC2")
		dbSetOrder(1)
		
		If lRet
			SMSeek(xFilial("SC2")+oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
			If SC2->(!Eof()) .And. AllTrim(SC2->C2_LOTE) <> AllTrim(oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE")) .And. SC2->C2_CODPROD == oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD") .And. ( SB1->(SMSeek(xFilial("SB1")+ oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD") )) .And. SB1->B1_TIPO <> '4' )
				Help(2,"CTRLLOTE",STR0036,STR0037+oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE")+CHR(13)+CHR(10)+;
					STR0038+SC2->C2_LOTE) //#"O lote escolhido no apontamento é diferente do lote da OP!" #"Lote Apontamento: " # "Lote OP: "
				lRet := .F.
			EndIf
		EndIf
	EndIf
	If lRet .And. SF5->(SMSeek(xFilial("SF5")+oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM"))) .And. SF5->F5_Tipo == "1" .And. SF5->F5_AtuEmp == "1"
		aEstru := M060Estru(oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD"),oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT"),oMdl:GetModel("SD3MASTER"):GetValue("D3_EMISSAO"))
		dbSelectArea("SD4")
		dbSetOrder(2)
		SMSeek(xFilial("SD4")+oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
		While SD4->( !EoF() .And. SD4->D4_Filial == xFilial("SD4") .And.  SD4->D4_OP == oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
			nPesq   := ASCAN(aProd,{|x| x[1] == SD4->D4_CODPROD })
			If SmUseLote(SD4->D4_CODPROD) $ "L/F"  .And. Empty(SD4->D4_LOTE)
				nSalEst	:= 0
			Else
				nSalEst := SmSldLot(xFilial("SB2"),SD4->D4_CODPROD, SD4->D4_LOCAL , SD4->D4_LOTE )
			EndIf
			If nPesq > 0
				aProd[nPesq,2] += nSalEst
			Else
				Aadd(aProd, { SD4->D4_CODPROD, nSalEst } )
			EndIf
			SD4->(dbSkip())
		EndDo
		For nCount := 1 To Len(aProd)
			nPos   :=  ASCAN(aEstru,{|x| x[1] == aProd[nCount,1] })
	
			If nPos > 0
				nQuant := aEstru[ nPos ,2 ]
				
				If nQuant > aProd[nCount,2] .And. ( SmUseLote(aProd[nCount,1]) $ "L/F" .Or. GetMv("MV_ESTNEG") == "2" )
	
					Help(2,STR0029,STR0030,STR0031+aProd[nCount,1] + " - "  +Str(aProd[nCount,2])+Chr(10)+Chr(13)+; //"LOTENEG"###"Saldo em estoque menor que o saldo solicitado."###"Saldo em estoque para o produto: "
					STR0032+ Str(nQuant)) //"Quantidade solicitada: "
	
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nCount
	EndIf   
	
	If lRet .And. SmUseLote(oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD")) $ "L/F" 
		If Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE")) .Or. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_DTVALID")) .Or. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_DTFABRI"))
			Help(2,"CTRL_LOTE",STR0054,STR0055) //"Este produto possui controle de lote ou FIFO."###"A data de fabricação, data de validade e código do lote devem ser preenchidos."
			lRet := .F.
		Endif
	
		If lRet .And. oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM") >= "500" .And. !SmLoteNeg(oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD"),oMdl:GetModel("SD3MASTER"):GetValue("D3_LOCAL"),"",oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT"))
			lRet := .F.
		EndIf
	ElseIf lRet .And. !(Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE")) .And. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_DTVALID")) .And. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_DTFABRI")))
		Help(2,"CTRL_LOTE",STR0056,STR0057) //"Este produto não possui controle de lote ou FIFO."###"A data de fabricação, data de validade e código do lote não devem ser preenchidos."
		lRet := .F.
	EndIf       
	
	If lRet
		If oMdl:GetModel("SD3MASTER"):GetValue("D3_CODTM") >= "500" .And. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_OP"))
			lRet := FValEstNe(oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT"), oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD"), oMdl:GetModel("SD3MASTER"):GetValue("D3_LOCAL"), oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE"))
		EndIf
	EndIf

EndIf

RestArea(aAreaSF5)
RestArea(aAreaSD4)
RestArea(aAreaSB2)
RestArea(aAreaSB1)
RestArea(aAreaSC2)

Return lRet

/*
commit
*/
Static Function commit(oMdl)

Local lRet      := .T.
Local nOpcx		:= oMdl:GetOperation()
Local oTLogger	:= SmGetTbLogger("database")
Local aSnapShot
Local lEnc      	:= nOpcx == 6 // Encerrar
Local nCntFor		:= 0
Local nCount		:= 0
Local cSinal		:= ''
Local cCodOP		:= ''
Local aArraySD4  	:= {}
Local nLastRec    	:= 0
Local cSeqPai     	:= ""
Local nQuant		:= 0
Local nQuantBxSD4	:= 0
Local nSalOP      	:= 0
Local dEmissao
Local lGeraDev		:=.F.
Local nBaixaBxSD4	:= 0
Local lProdTot		:=.T.
Local nIndice		:= 1
Local aEstru      	:= {}
Local cProduto    	:= ""
Local aAreaSD4    	:= {}
Local nPrC		  	:= 0
Local lGerPI     	:= .F.
Local cFilSD4		:= xFilial("SD4")
Local cFilSD3		:= xFilial("SD3")
Local aAreaSD3      := {}
Local cNumSeq

IF nOpcx == MODEL_OPERATION_INSERT

	IF (lRet:= oMdl:Vlddata())
		lRet := FWFormCommit( oMdl ) // Salva o Model
	
		aAreaSD3 := GetArea()
	
		IF lRet
			oTLogger:Insert("SD3")
		ENDIF
	ENDIF
EndIf
	
If nOpcx == MODEL_OPERATION_UPDATE

	IF (lRet:= oMdl:Vlddata())
		lRet := FWFormCommit( oMdl ) // Salva o Model
	
		aAreaSD3 := GetArea()
	
		IF lRet
			aSnapShot := SmTabSnapShot("SD3")
			oTLogger:Update("SD3", aSnapShot)
		ENDIF
		
		RestArea(aAreaSD3)
	ENDIF
Else
	IF nOpcx == MODEL_OPERATION_VIEW
		aAreaSD3 := GetArea()
	ENDIF

	Pergunte("M3M060",.F.)//carrega os perguntes da OP para função M060Estru não retornar erro
	aEstru := M060Estru(SD3->D3_CODPROD,SD3->D3_QUANT,SD3->D3_EMISSAO)
	If SD3->D3_CODTM <= "500"
		If SF5->(SMSeek(xFilial("SF5")+SD3->D3_CODTM))
			If SF5->F5_TIPO == "1"                      // .And. SF5->F5_ATUEMP == "1"
				lProdTot := IIF(SD3->D3_PARCTOT == "2",.T.,.F.)
				
				If !lEnc
					aSnapShot := SmTabSnapShot("SD3")
					Reclock("SD3",.F.)  
					SD3->D3_CF 	:= "PR0"
					SD3->D3_NUMSEQ	:= ProxNum()
					MsUnlock()
					oTLogger:Update("SD3", aSnapShot)
				EndIF
				cSeqPai := SD3->D3_NUMSEQ
				nQtdeSD4 := SD3->D3_QUANT
				dEmissao := SD3->D3_EMISSAO
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a quantidade no SB2                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lEnc
					//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"+",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
					SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, dEmissao, D3_NUMSEQ, D3_QUANT))
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a quantidade da OP                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC2")
				dbSetOrder(1)
				If SMSeek(xFilial("SC2")+SD3->D3_OP)
					aSnapShot := SmTabSnapShot("SC2")
					RecLock("SC2",.F.)
					If !lEnc
						nSalOP          := SC2->C2_QUANT-SC2->C2_QUJE
						SC2->C2_QUJE	:= SC2->C2_QUJE + SD3->D3_QUANT
					EndIf
					//Daniel Matos em 05/03/09 a variavel deve ser calculada tanto para apontamento parcial quanto para total
					nIndice			:= Min(1,(SD3->D3_QUANT  / SC2->C2_QUANT))
					If !lProdTot				
						SC2->C2_DATRF	:= Ctod("  /  /  ")
					Else
						SC2->C2_DATRF	:= SD3->D3_EMISSAO
					EndIf
					MsUnlock()
					oTLogger:Update("SC2", aSnapShot)
				EndIf                        		                  		
	   			
				SD4->( SMSeek(xFilial("SD4")+SD3->D3_OP) )
							
				If !lEnc
					SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, If(nSalOP > SD3->D3_QUANT, SD3->D3_QUANT, nSalOP),"E",2,	SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
				EndIf
				
				If lProdTot .And. SC2->C2_QUANT-SC2->C2_QUJE > 0 
					SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SC2->C2_QUANT-SC2->C2_QUJE ,"E",2,SC2->C2_LOTE,SC2->C2_DTVALID,SC2->C2_DTFABRI)
				EndIf
				If SF5->F5_ATUEMP == "1"
	
					If SmUseLote(SD3->D3_CODPROD) $ "L/F" .And. SB1->( SMSeek(xFilial("SB1") + SD3->D3_CODPROD ) ) .And. SB1->B1_TIPO == '4' .And. !lEnc
		
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",2,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
						SMAvalOP(SD3->D3_CODPROD,SD3->D3_LOCAL, SD3->D3_QUANT ,"S",1,SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
		
						cOpOrig := SC2->C2_NUM + SC2->C2_ITEM + StrZero( ( Val(SC2->C2_SEQUEN) - 1 ), Len(SC2->C2_SEQUEN ))
						aAreaSD4:= SD4->( GetArea() )
						SD4->( DbSetOrder(2) )
						If SD4->( SMSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SC2->C2_LOTE ) )
		
					   	//carga no array com campos
					   	aRegSD4 := {}
					   	For nCntFor := 1 TO SD4->( FCount() )
					   		aAdd( aRegSD4, SD4->( FieldGet(nCntFor) ) )
							Next nCntFor
							
							aSnapShot := SmTabSnapShot("SD4")
							Reclock("SD4",.F.)
							If SD4->D4_QUANT - SD3->D3_QUANT == 0
								SD4->( DbDelete() )
							Else
								SD4->D4_QUANT -= SD3->D3_QUANT
							EndIf
							SD4->( MsUnLock() )
							oTLogger:Update("SD4", aSnapShot)
							
							If SD4->( SMSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SD3->D3_LOTE ) )
								aSnapShot := SmTabSnapShot("SD4")
								Reclock("SD4",.F.)
								SD4->D4_QUANT   += SD3->D3_QUANT
								SD4->D4_QTDEORI += SD3->D3_QUANT
								SD4->( MsUnLock() )
								oTLogger:Update("SD4", aSnapShot)
							Else
								RecLock("SD4",.T.)
								For nCntFor := 1 TO FCount()
									FieldPut( nCntFor, aRegSD4[nCntFor] )
								Next nCntFor
			
								SD4->D4_LOTE    := SD3->D3_LOTE
								SD4->D4_DTFABRI := SD3->D3_DTFABRI
								SD4->D4_DTVALID := SD3->D3_DTVALID
								SD4->D4_QUANT   := SD3->D3_QUANT
								SD4->D4_QTDEORI := SD3->D3_QUANT
								SD4->( MsUnlock() )
								oTLogger:Insert("SD4")
							EndIf	
		
						ElseIf SD4->( SMSeek(xFilial("SD4") + cOpOrig + SD3->D3_CODPROD + SD3->D3_LOCAL + SD3->D3_LOTE ) )
							aSnapShot := SmTabSnapShot("SD4")
							Reclock("SD4",.F.)
							SD4->D4_QUANT -= SD3->D3_QUANT
							SD4->( MsUnLock() )
							oTLogger:Update("SD4", aSnapShot)
							
						EndIf
		
						RestArea(aAreaSD4)
					EndIf
	
					SD4->(dbSetOrder(2))
					If SD4->( SMSeek(xFilial("SD4")+SD3->D3_OP) )
						cCodOP := SD4->D4_OP
						While SD4->( !Eof() .And. D4_Filial == cFilSD4 .And. cCodOP == D4_OP )
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Nao baixa se quantidade estiver zerada                             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If QtdComp(SD4->D4_QUANT)=QtdComp(0)
								SD4->( dbSkip() )
								Loop
							EndIf
							//Verificação comentada pois impactava nas OPs da seguinte forma: PA=Controlando Lote; PI=Sem Lote; MP=Sem Lote. Nesse caso não deduzia o PI do estoque
							/*If !lEnc .and. SmUseLote(SD3->D3_CODPROD) $ "L/F" .And. SB1->( SMSeek(xFilial("SB1") + SD4->D4_CODPROD ) ) .And. SB1->B1_TIPO == '4' .And. Empty(SD4->D4_LOTE)
								SD4->( dbSkip() )
								Loop
							EndIf*/
							AADD(aArraySD4,{SD4->(Recno()),;
							SD4->D4_QUANT,;
							SD4->D4_CODPROD,;
							SD4->D4_QUANT,;
							SD4->D4_TRT,;
							SD4->D4_LOTE,;
							SD4->D4_DTVALID})
							
							SD4->( dbSkip() )
							
						EndDo
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica quais empenhos serao baixados primeiro                 ³
						//³ Caso seja produto que controle lote, primeiro os lotes com data ³
						//³ de validade menor.                                              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
						ASort(aArraySD4,,,{|x,y| x[3]+Dtos(x[7])+x[6] < y[3]+Dtos(y[7])+y[6]  })
	
						If !lProdTot
							For nCount := 1 to Len(aArraySD4)       					
		
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifico a quantidade necessaria do componente, para a quantidade digitada, para retirar do lote com menor data de validade³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aArraySD4[nCount,2] := 0
								If Empty(cProduto) .Or. cProduto <> aArraySD4[nCount,3]
									cProduto  := aArraySD4[nCount,3]
									nEstru    := ASCAN(aEstru,{|x| x[1] == aArraySD4[nCount,3] })
									If nEstru > 0
										nQuantBxSD4 := QtdComp(aEstru[nEstru,2])
									Else
										nPrc		:= nQtdeSD4/SC2->C2_QUANT
										nQuantBxSD4	:= INT(aArraySD4[nCount,4]*nPrc)
										nQuantBxSD4 := Iif(nQuantBxSD4<1,1,nQuantBxSD4)
									EndIf
								EndIf
		
								If QtdComp(aArraySD4[nCount,4]) > nQuantBxSD4 .And. nQuantBxSD4 > 0
									aArraySD4[nCount,2] := nQuantBxSD4
									nQuantBxSD          -= aArraySD4[nCount,4]
								ElseIf nQuantBxSD4 > 0
									nQuantBxSD4         -= aArraySD4[nCount,4]
									aArraySD4[nCount,2] := aArraySD4[nCount,4]
								EndIf
								
							Next nCount
						EndIf
	
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Percorre array para atualizar empenho .        ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nCount:=1 to Len(aArraySD4)
	
							If aArraySD4[nCount,2] != 0
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Posiciona no registro corrente .               ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								dbSelectArea("SD4")
								dbGoto(aArraySD4[nCount,1])
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Baixa apenas o saldo quando for ficar negativa ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nQuant := aArraySD4[nCount,2]
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Variavel utilizada para gerar devolucao qdo usa qtd negativa ³
								//³ na estrutura.                                                ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								lGeraDev:=IIF(SD4->D4_QUANT>0,.F.,.T.)
	
								//Função inserida por Daniel Matos em 05/03/09
								//Quando apontamento total será atualizado a quantidade suspensa
								If lProdTot
									M3040Susp(.T.,IF(lEnc, SD4->D4_QUANT, (SD4->D4_QUANT - nQuant)) )
								EndIf
															
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica o tipo de baixa do material de acordo  ³
								//³com o campo B1_TIPODEC                          ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
								cSinal := IIF(lGeraDev,"+","-")
								nQuant := M040AvalQt(nQuant, SD4->D4_CODPROD) 
								If !lEnc
									//AtuSB2  (SD4->D4_CODPROD,SD4->D4_LOCAL,nQuant,cSinal,SD4->D4_LOTE,SD4->D4_DTVALID,SD4->D4_DTFABRI)
									cNumSeq := ProxNum()
									SD3->(SmAtuEst(D4_CODPROD, D4_LOCAL, D4_LOTE, D4_DTVALID, D4_DTFABRI, dEmissao, cNumSeq, nQuant))
								EndIf
								SMAvalOP(SD4->D4_CODPROD,SD4->D4_LOCAL,IF(lEnc, SD4->D4_QSUSP,If(lProdTot, nQuant+ SD4->D4_QSUSP, nQuant)),"S",2,SD4->D4_LOTE,SD4->D4_DTVALID,SD4->D4_DTFABRI)
								aSnapShot := SmTabSnapShot("SD4")
								RecLock("SD4",.F.)
								SD4->D4_QUANT	:= Iif(!lProdTot,SD4->D4_QUANT - nQuant,0)
								MsUnlock()							
								oTLogger:Update("SD4", aSnapShot)
								
					 			If !lEnc
	
									dbSelectArea("SB1")
									SMSeek(xFilial("SB1")+SD4->D4_CODPROD)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera requisicao automatica               ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									RecLock("SD3",.T.)
									SD3->D3_FILIAL       := xFilial("SD3")
									SD3->D3_CODPROD      := SD4->D4_CODPROD
									SD3->D3_DESCRI       := SB1->B1_DESCRI
									SD3->D3_OP           := SD4->D4_OP
									SD3->D3_LOCAL        := SD4->D4_LOCAL
									SD3->D3_EMISSAO      := dEmissao
									SD3->D3_CODUM        := SB1->B1_CODUM
									If SD3->D3_VALOR == "1"
										SD3->D3_CF        := IIF(lGeraDev,"DE6","RE6")
									Else
										SD3->D3_CF        := IIF(lGeraDev,"DE1","RE1")
									EndIf
									SD3->D3_QUANT        := ABS(nQuant)
									SD3->D3_CODTM        := IIF(lGeraDev,"499","999")
									SD3->D3_VALOR        := "2" 
									SD3->D3_IDENT        := cSeqPai
									SD3->D3_TRT          := SD4->D4_TRT
									SD3->D3_ESTORNO      := "2"
									SD3->D3_NUMSEQ       := cNumSeq
									SD3->D3_DTDIGIT      := dDataBase()
									SD3->D3_LOTE		 := SD4->D4_LOTE
									SD3->D3_DTVALID		 := SD4->D4_DTVALID
									SD3->D3_DTFABRI		 := SD4->D4_DTFABRI
									MsUnlock()
									oTLogger:Insert("SD3")
									
									//Inclui rateio
									M3M040Gra(nOpcx)
									lGerPI := .T.
									
								Else
									DbSelectArea("SD3")
									DbSetOrder(3)//D3_FILIAL+D3_OP+D3_CODPROD
									
									If SMSeek(xFilial("SD3")+SD4->(D4_OP+D4_CODPROD))
										While !Eof() .and. xFilial("SD3")+SD4->(D4_OP+D4_CODPROD) == D3_FILIAL+D3_OP+D3_CODPROD
										
											If AllTrim(D3_CF) == IIF(SD3->D3_VALOR == "1",IIF(lGeraDev,"DE6","RE6"),IIF(lGeraDev,"DE1","RE1"))
												nLastRec := Recno()
											EndIf
											
											DbSkip()
										EndDo
									EndIf
									
									SD3->( DbGoTo(nLastRec))
								EndIf
	
	  	            	EndIf
	
						Next nCount
						
					EndIf
	
					dbSelectArea("SD4")
					dbSetOrder(1)
				EndIf
				If !lGerPI
					//Inclui rateio
					M3M040Gra(nOpcx)
				EndIf
			Else
				aSnapShot := SmTabSnapShot("SD3")
				Reclock("SD3")
				If SD3->D3_VALOR == "1"
					SD3->D3_CF 	:= "DE6"
				Else
					SD3->D3_CF 	:= "DE0"
				EndIf
				SD3->D3_NUMSEQ	:= ProxNum()
				MsUnlock()
				oTLogger:Update("SD3", aSnapShot)
				If SF5->(SMSeek(xFilial("SF5")+SD3->D3_CODTM))
					If SF5->F5_ATUEMP == "1" .And. !Empty(SD3->D3_OP)
						nQtdeSD4 := SD3->D3_QUANT
						dbSelectArea("SD4")
						dbSetOrder(1)
						If SMSeek(xFilial("SD4")+SD3->D3_CODPROD+SD3->D3_OP+SD3->D3_TRT)
							If SD4->D4_QUANT - nQtdeSD4 < 0
								nQtdeSD4 := SD4->D4_QUANT
							EndIf
							aSnapShot := SmTabSnapShot("SD4")
							RecLock("SD4",.F.)
							SD4->D4_QUANT	:= SD4->D4_QUANT - nQtdeSD4
							MsUnlock()
							oTLogger:Update("SD4", aSnapShot)
						EndIf
					EndIf
				EndIf
				//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"+",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
				SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, D3_EMISSAO, D3_NUMSEQ, D3_QUANT))
				If !lGerPI
					//Inclui rateio
					M3M040Gra(nOpcx)
				EndIf
			EndIf
		EndIf
	Else
		aSnapShot := SmTabSnapShot("SD3")
		Reclock("SD3",.F.)  
		If SD3->D3_VALOR == "1"
			SD3->D3_CF	:= "RE6"
		Else
			SD3->D3_CF	:= "RE0"	
		EndIf
		SD3->D3_NUMSEQ	:= ProxNum()
		MsUnlock()
		oTLogger:Update("SD3", aSnapShot)
		If SF5->(SMSeek(xFilial("SF5")+SD3->D3_CODTM))
			If SF5->F5_ATUEMP == "1" .And. !Empty(SD3->D3_OP)
				nQtdeSD4 := SD3->D3_QUANT
				dbSelectArea("SD4")
				dbSetOrder(1)
				If SMSeek(xFilial("SD4")+SD3->D3_CODPROD+SD3->D3_OP+SD3->D3_TRT)
					If SD4->D4_QUANT - nQtdeSD4 < 0
						nQtdeSD4 := SD4->D4_QTDEORI - SD4->D4_QUANT
					EndIf
					aSnapShot := SmTabSnapShot("SD4")
					Reclock("SD4",.F.)  
					SD4->D4_QUANT	:= SD4->D4_QUANT - nQtdeSD4
					MsUnlock()
					oTLogger:Update("SD4", aSnapShot)
				EndIf
			EndIf
		EndIf
		//AtuSB2(SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,"-",SD3->D3_LOTE,SD3->D3_DTVALID,SD3->D3_DTFABRI)
		SD3->(SmAtuEst(D3_CODPROD, D3_LOCAL, D3_LOTE, D3_DTVALID, D3_DTFABRI, D3_EMISSAO, D3_NUMSEQ, -D3_QUANT))
		If !lGerPI
			//Inclui rateio
			M3M040Gra(nOpcx)
		EndIf
	EndIf
	RestArea(aAreaSD3)
Endif

Return lRet

/*
M3M040Qtd
*/
Static Function M3M040Qtd(oMdl)
Local lRet := .F.

If oMdl:GetModel("SD3MASTER"):GetValue("D3_VALOR") == "1"
			   
	If (oMdl:GetModel("SD3MASTER"):GetValue("D3_CUSTO1") + oMdl:GetModel("SD3MASTER"):GetValue("D3_CUSTO2") + oMdl:GetModel("SD3MASTER"):GetValue("D3_CUSTO3") + oMdl:GetModel("SD3MASTER"):GetValue("D3_CUSTO4") + oMdl:GetModel("SD3MASTER"):GetValue("D3_CUSTO5")) == 0
		Help(2,"NOPROD",STR0041,STR0042) //"Movimento Interno com valorização, deve-se informar ao menos um campo com valor maior que zero."###"Informe a valorização desse movimento."
		lRet := .F.
	Else
		lRet := .T.
	EndIf

	// Verificar se há saldo em estoque para valorizar
	
	If lRet .and. Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT"))
		// Função pesquisa item com lote e sem lote.
		If SmSldLot(,oMdl:GetModel("SD3MASTER"):GetValue("D3_CODPROD"),oMdl:GetModel("SD3MASTER"):GetValue("D3_LOCAL"),IIF(!Empty(Alltrim(oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE"))),oMdl:GetModel("SD3MASTER"):GetValue("D3_LOTE"),""),0,.F.) <= 0
			Help(2,"NOPROD",STR0045,STR0046) //"Não é permitido movimentação interna para produtos que não possuem saldo."###"Informe um produto com saldo em estoque."
			lRet := .F.
		Else
			lRet := .T.
		EndIf
	EndIf
Else

	If Empty(oMdl:GetModel("SD3MASTER"):GetValue("D3_QUANT"))
		Help(2,"NOPROD",STR0043,STR0044) //"Movimento Interno com quantidade igual a zero."###"Informe uma quantidade."
		lRet := .F.
	Else
		lRet := .T.
	EndIf
	
Endif

Return(lRet)

/*
M040AvalQt
Verifica a qtd a ser movimentada ou produzida
*/
Static Function M040AvalQt(nQuant,cProduto)
Local aAreaSB1	:={}
Local lOK		:=.T.
Local lSeek		:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso necessario posiciona produto               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SB1->B1_CODPROD != cProduto
	aAreaSB1:=SB1->(GetArea())
	lSeek:=.T.
	lOk:=SB1->(SMSeek(xFilial("SB1")+cProduto))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o tipo de baixa do material de acordo  ³
//³com o campo B1_TIPODEC                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk .And. (SB1->B1_TIPODEC == "2")
	nQuant := Round( nQuant,0 )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Volta status original no arquivo SB1            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSeek
	RestArea(aAreaSB1)
EndIf
Return nQuant