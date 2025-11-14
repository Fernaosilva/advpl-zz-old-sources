#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao chamada no gatilho dos campos de valores e quantidade³
//³dos items da nota para calcular o total.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function TSMDigCalcT(oModelGrid,cFieldID,xValue,d)
Local nTotLinha
Local cOtherField := Iif(cFieldID=="I10","I10A","I10")
//Calcula o Total da linha atual primeiro
//o modelGrid ja esta posicionado na linha atual
nTotLinha := oModelGrid:GetValue(cOtherField) * xValue
RETURN nTotLinha


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que recalcula o total das notas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function TSMTotalNFE(oModelGrid,b,c,d)
Local nX  
Local nTotalNota := 0
Local oModelTotal                             
Local oModel := oModelGrid:GetModel()                 
Local nTotLinha
Local nQtd
Local nVlr
Local nTotalItem 
nQtd := oModelGrid:GetValue("I10") 
nVlr := oModelGrid:GetValue("I10A") 
nTotLinha := nQtd * nVlr            
oModelGrid:SetValue("I11",nTotLinha) 
//Copia a qtd e vlr para o qtd vlr tributavel
oModelGrid:SetValue("I14",nQtd) 
oModelGrid:SetValue("I14a",nVlr) 
For nX := 1 To oModelGrid:GetQTDLine()
	If !oModelGrid:IsDeleted(nX) .And. oModelGrid:GetValue("I17b",nX)=="1"
		nTotalItem  := oModelGrid:GetValue("I11",nX) 		
					//(Valor Total do Item) + (Frete)                + (Seguro)                       - (Desconto)			           + (Outras Despesas)
		nTotalNota	+= nTotalItem   + oModelGrid:GetValue("I15",nX) + oModelGrid:GetValue("I16",nX) - oModelGrid:GetValue("I17",nX) + oModelGrid:GetValue("I17a",nX)  
		
	Endif
Next nX                                 
nTotalNota += oModel:GetValue("A01","W02") //dESPESA
oModelTotal := oModel:GetModel("TOTAIS")
oModelTotal:SetValue("VLR_TNFE",nTotalNota)
SumarizaImposto(oModel)
RETURN .T.     


FUNCTION TSMDespesa(oModel,b,c,d)
Local oModelGrid := oModel:GetModel():GetModel("H01")
RETURN TSMTotalNFE(oModelGrid,b,c,d)

//--------------------------------------------


Static Function SumarizaImposto(oModel)
Local oModelGrid :=oModel:GetModel("H01")
Local nX            
Local nSaveLine := oModelGrid:nLine 
Local aImpostos := getImpostos()
Local nQtdImpots:= Len(aImpostos)
Local aTotais	:= aFill(Array(nQtdImpots),0)
Local nY
For nX := 1 To oModelGrid:GetQTDLine()
	If !oModelGrid:IsDeleted(nX) .And. oModelGrid:GetValue("I17b",nX)=="1"
		oModelGrid:GoLine(nX)   
		For nY := 1 To nQtdImpots
			aTotais[nY] += oModel:GetValue("M00",aImpostos[nY][4])			
		Next nY
	Endif
Next nX
oModelGrid:GoLine(nSaveLine)

oModelTotal := oModel:GetModel("TOTAIS")
For nY := 1 To nQtdImpots
	oModelTotal:SetValue(aImpostos[nY][5],aTotais[nY])
Next nY
Return                                  

//--------------------------------------------------------------------------
//Tudo OK da Enchoice de Imposto chamada pra cada linha do grid de produto  
//--------------------------------------------------------------------------
Function TSMImposTOK(oModelField)
Local lRet                  
Local bBloco                
Local bICMSST := {|x|ValidICMSST(x)}
//bBloco := {|x|FWFormAfter(x,bICMSST)}
lRet := ValidICMS(oModelField)
If lRet
	lRet := ValidICMSST(oModelField)
Endif
REturn lRet
//----------------------------------------------------------------------------------------------
// Funcao Generica chamada em todo campo aliquota e valor de imposta, para calcular totais 
//----------------------------------------------------------------------------------------------

Function TSMVLDIMP(oFieldModel,cFieldID,C,D)   
Local aImpostos := getImpostos()
Local nX
Local nPos
Local nTotImpost := 0
Local lRet := .T.
nPos := aScan(aImpostos,{|x| x[2] == cFieldID .Or. x[3] == cFieldID  }) 
If nPos > 0 
	nTotImpost := Round(oFieldModel:GetValue(aImpostos[nPos][2]) * (oFieldModel:GetValue(aImpostos[nPos][3]) /100),2)
	oFieldModel:SetValue(aImpostos[nPos][4],nTotImpost)
Endif  
SumarizaImposto(oFieldModel:GetModel())
Return lRet
//----------------------------------------
//Valid Para preencher o valor total do imposto
//----------------------------------------     
Function TSMVldTImp(oFieldModel,cFieldID,C,D)
SumarizaImposto(oFieldModel:GetModel())
RETURN .T.

Static Function getImpostos()
Local aImpostos := {}
/*Formato do Array
[1] - Codigo do Imposto
[2] - Campo com a Base do Impos
[3] - Campo com a Aliquota
[4] - Campo do Valor   
[5] - Campo no totalizador
*/    
aAdd(aImpostos,{"ICMS","Y04","Y05","Y08","VLR_ICMS"})
aAdd(aImpostos,{"ICMSST","Y12","Y13","Y17","VLR_ICMSST"})
aAdd(aImpostos,{"IPI","Y21","Y22","Y25","VLR_IPI"})
aAdd(aImpostos,{"II","Y29","Y30","Y33","VLR_II"})
aAdd(aImpostos,{"PIS","Y40","Y41","Y44","VLR_PIS"})
aAdd(aImpostos,{"PISST","Y48","Y49","Y52","VLR_PISST"})
aAdd(aImpostos,{"COFINS","Y56","Y57","Y60","VLR_COFINS"})
aAdd(aImpostos,{"COFINSST","Y64","Y65","Y68","VLR_CONFST"})
aAdd(aImpostos,{"ISS","Y72","Y73","Y76","VLR_ISS"})

Return aImpostos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³WHEN PARA BLOQUEAR EMITENT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FUNCTION TSMWhenEMit(oModel)
Local lRet := oModel:GetValue("EMITRET") == "N"
RETURN lRet

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³WHEN PARA BLOQUEAR ENTRADA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FUNCTION TSMWhenEntr(oModel)
Local lRet := oModel:GetValue("DESENTR") == "N"
RETURN lRet
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao que copia para o Remetente as informações do Emitente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
Function TSM_CPYEMI(oModel,cField,xValue)
Local aCampos
aCampos := {{'F02','C02'},;		//CNPJ
			{'F03','C06'},;		//lOGRADOURO
			{'F04','C07'},;		//NUMERO
			{'F05','C08'},;		//Complemento
			{'F06','C09'},;		//Bairro
			{'F07','C10'},;		//Codigo munic
			{'F08','C11'}}		//nome do municipio
//			{'F09','C12'}}		//sigauf
If xValue == "S"
	aAdd(aCampos,{'F09','C12'})
	CopyFields(oModel,aCampos)	
Else
  	CopyFields(oModel,aCampos,.T.)
  	oModel:SetValue('F09','')
Endif

RETURN .T. 

Function TSM_CPYDES(oModel,cField,xValue)
Local aCampos
aCampos := {{'G02','E02'},;		//CNPJ
			{'G02A','E03'},;		//CPF
			{'G03','E06'},;		//lOGRADOURO
			{'G04','E07'},;		//NUMERO
			{'G05','E08'},;		//Complemento
			{'G06','E09'},;		//Bairro
			{'G07','E10'},;		//Codigo munic
			{'G08','E11'}}		//nome do municipio
//			{'G09','E12'}}		//sigauf
If xValue == "S"        
	aAdd(aCampos,{'G09','E12'})
	CopyFields(oModel,aCampos)	
Else
  	CopyFields(oModel,aCampos,.T.)
  	oModel:SetValue('G09','')
Endif 
//Conout("XIII")
RETURN .T.
*/
 

/*
Static Function CopyFields(oModel,aCampos,lLimpa)
Local nX                                  
Default lLimpa := .F.
For nX := 1 to Len(aCampos)
	If lLimpa
		If !oModel:ClearField(aCampos[nX][1])			
			MsgStop("Erro ao limpar campo :" + aCampos[nX][1])
		Endif
	Else
		If !oModel:SetValue(aCampos[nX][1],oModel:GetValue(aCampos[nX][2]))
			MsgStop("Erro a copiar field:" +aCampos[nX][1])
		Endif                                              
	Endif
Next nX
RETURN      
*/
//-------------------------------------------------
//Validação do ICMSSST
//-------------------------------------------------
Function ValidICMSST(oModelField)
Local lRet := .T.
Local cCodSitTrib
Local cModalidade
Local nAliquota
Local nValorBase                 
Local oModel
                                          
If oModelField:GetValue("Y09") $ "10,30,60,70,90"
	oModelField:SetValue("Y09",oModelField:GetValue("Y01"))
EndIf
                                                                              
Do Case
	Case  oModelField:GetValue("Y09") == "60"

		oModelField:SetValue("Y02","3") 
		oModelField:SetValue("Y10","0") 
		cCodSitTrib := oModelField:GetValue("Y09")
		cModalidade := oModelField:GetValue("Y02")
		nValorBase  := oModelField:GetValue("Y12")
		nAliquota   := oModelField:GetValue("Y13")
		
		//----------------------------------------------------------------------------------
		// Verifica se o cara selecionou Imposto ICMSST e valida para ver se o valor nao 0
		//----------------------------------------------------------------------------------
/*
		lRet :=  (Empty(cCodSitTrib) .And.  Empty(nValorBase) )
		If !lRet  
			lRet :=  (!Empty(cCodSitTrib) .And. !Empty(nValorBase))
		
			If !lRet         
				oModel := oModelField:GetModel()
				oModel:SetErrorMessage(  , , "Y09", "Y09" , "OBRIGAT" , "Caso use ICMSST 60 é necessário informar base de calculo e valor do imposto.")
			Endif
		Endif
*/
	OtherWise
		cCodSitTrib := oModelField:GetValue("Y09")
		cModalidade := oModelField:GetValue("Y10")
		nValorBase  := oModelField:GetValue("Y12")
		nAliquota   := oModelField:GetValue("Y13")
		
		//----------------------------------------------------------------------------------
		// Verifica se o cara selecionou Imposto ICMSST e valida para ver se o valor nao 0
		//----------------------------------------------------------------------------------
		lRet :=  (Empty(cCodSitTrib) .And. Empty(cModalidade) .And. Empty(nValorBase) .And. Empty(nAliquota))
		If !lRet  
			lRet :=  (!Empty(cCodSitTrib) .And. !Empty(cModalidade) .And. !Empty(nValorBase) .And. !Empty(nAliquota))
		
			If !lRet         
				oModel := oModelField:GetModel()
				oModel:SetErrorMessage(  , , "Y09", "Y09" , "OBRIGAT" , "Caso use ICMSST é necessário informar Codigo da Situação tributária, Modalidade  ,valor e aliquota.")
		//		oModel:SetErrorMessage(  , , "Y09", "Y09" , "OBRIGAT" , "Existem campos necessarios que nao foram informados.Para instrucoes de preenchimento consulte o manual do contribuinte da SEFAZ.")
			Endif
		Endif	
EndCase	

RETURN lRet
//----------------------------------------------------
// Copia Unidade comercial para Unidade Tributavel
//---------------------------------------------------
Function TMSCPYUC(oModelGrid,b,xValue,d)   
oModelGrid:SetValue("I13",xValue) 
RETURN .T.

//-------------------------------------------------
//Validação do ICMS
//-------------------------------------------------
Function ValidICMS(oModelField)
Local lRet := .T.
Local cCodSitTrib
//Local cModalidade
Local nAliquota
Local nValorBase                 
Local oModel      
//
cCodSitTrib := oModelField:GetValue("Y01")
nValorBase  := oModelField:GetValue("Y04")
nAliquota   := oModelField:GetValue("Y05")
//aImposto[nX]:_Tributo:_CST:TEXT$"00,10,20,70,90" .Or. (aImposto[nX]:_Tributo:_CST:TEXT == "51" .And. cVersao>="1.08")
If cCodSitTrib $ "00,10,20,70,90" 
	lRet :=  nValorBase >= 0 .And. nAliquota >=0
	If !lRet
		oModel := oModelField:GetModel()
		oModel:SetErrorMessage(  , , "Y04", "Y04" , "OBRIGAT" , "Para Situação Tributaria do tipo 00,10,20,70 e 90 é necessário preencher Valor base e aliquota ")	
	Endif
Endif

RETURN lRet
