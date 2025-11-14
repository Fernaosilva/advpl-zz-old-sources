#INCLUDE "PROTHEUS.CH" 
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "GPEA1010.CH"

/*/{Protheus.doc} menudef
 menu por enquanto nao utilizado, tela sera acionada via acoes relacionadas do gpea010
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/

Static Function MenuDef()
Static cEfdAviso	:= SuperGetMv( "MV_EFDAVIS" ,NIL, "0" )
Static lIntTAF		:= ((SuperGetMv("MV_RHTAF",, .F.) == .T.) .AND. Val(SuperGetMv("MV_FASESOC",/*lHelp*/,0)) >= 1 )
Static dCgIni		:= SuperGetMv( "MV_DTCGINI" ,NIL, DDATABASE )
Local aRotina 		:= {}

ADD OPTION aRotina TITLE STR0004 ACTION "PesqBrw"         OPERATION 1 ACCESS 0  //"Pesquisar"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.GPEA018" OPERATION 2 ACCESS 0  //"Visualizar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.GPEA018" OPERATION 3 ACCESS 0  //"Incluir"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.GPEA018" OPERATION 4 ACCESS 0  //"Alterar"
ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.GPEA018" OPERATION 5 ACCESS 0  //"Excluir"

Return ( aRotina )

/*/{Protheus.doc} ModelDef
 ModelDef - model principal
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static Function ModelDef()
Local oModel	 := Nil
Local oSRAStruct := FWFormStruct(1,"SRA",{|cCampo| AllTrim(cCampo)+"|" $ "RA_FILIAL|RA_MAT|RA_NOME|"})

oStruSV7 := FwFormStruct( 1, 'SV7' )

oModel := MPFormModel():New("GPEA018",/*Pre-Validacao*/,{||FazValid()} ,{|oModel|FazCommit(oModel)},/*Cancel*/)    

osrastruct:afields[1][11] := {||SRA->RA_filial}

osrastruct:afields[2][11] := {||SRA->RA_MAT}

osrastruct:afields[3][11] := {||SRA->RA_nome}

oModel:AddFields("SRAMdField", /*cOwner*/, oSRAStruct, /*Pre-Validacao*/,/*Pos-Validacao*/  {|oModel|FazValid(oModel)} ,/*Carga*/)

oModel:AddGrid("SV7MdGrid", "SRAMdField", oStruSV7,/*LinePre*/{ |oGrid, nLine, cAction, cField| PreLineOk(oGrid, nLine, cAction, cField) } ,/*bLinePost*/{ |oGrid, nLine, cAction, cField| PostLineOk(oGrid, nLine, cAction, cField) },/*bPre*/,/*bPost*/,/*Carga*/) 

oModel:SetRelation("SV7MdGrid",{{"V7_FILIAL","xfilial('SV7')" } , {"V7_MAT",'RA_MAT' }  },SV7->(IndexKey(1)))

oModel:GetModel("SV7MdGrid"):SetOptional(.T.)

Return oModel

/*/{Protheus.doc} ViewDef
 ViewDef referente ao Model
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static Function ViewDef()
Local oModel	
Local oView	   
Local oSRAStruct 
Local oStruSV7	 := FWFormStruct(2,"SV7")

oStruSV7 := FwFormStruct( 2, 'SV7')

oView  := FWFormView():New()

oModel := FWLoadModel("GPEA018")

oView:SetModel(oModel)

oSRAStruct := FWFormStruct(2,"SRA",{|cCampo| AllTrim(cCampo)+"|" $ "FILIAL|RA_MAT|RA_NOME|"})

oSRAStruct:SetNoFolder()

oStruSV7:RemoveField("V7_FILIAL")

oStruSV7:RemoveField("V7_MAT")

oStruSV7:RemoveField("V7_STAT")

oView:AddField( 'SRAVwField' , oSRAStruct , 'SRAMdField')

oView:AddGrid ('SV7VwGrid' , oStruSV7   , 'SV7MdGrid')

oView:SetViewProperty("SRAVwField","OnlyView")

oView:CreateHorizontalBox("SUPERIOR",15)//cabecalho

oView:CreateHorizontalBox("INFERIOR",85)//grid  

oView:SetOwnerView('SRAVwField',"SUPERIOR" )

oView:SetOwnerView('SV7VwGrid' ,"INFERIOR")

oView:AddIncrementField( 'SV7VwGrid', 'V7_COD' )

oView:EnableTitleView('SRAVwField' ,oEmToAnsi(STR0354))
oView:EnableTitleView('SV7VwGrid'  ,oEmToAnsi(STR0355))

Return oView  

/*/{Protheus.doc} FazValid
 Validações do browse - tudoOk
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static function FazValid ()
Local oModel	:= FwModelActivate()
Local oSV7Model	:= oModel:GetModel("SV7MdGrid")
Local lRet      := .T.
Local nTamSV7   := oSV7Model:Length()
Local nOpc	    := oSV7Model:GETOPERATION() 
Local nX        := 0
Local aLstConvoc   := {}
Local nIndexConvoc := 0
Local nIndexDatas  := 0

DbselectArea("SV7")

for nx := 1 to nTamSV7
	oSV7Model:GoLine(nX)

	If !(oSV7Model:IsDeleted())
		

		
		nIndexConvoc  := aScan( aLstConvoc , { |x| x[2]  == oSV7Model:GetValue("V7_CONVC") } )
		nIndexDatas   := aScan( aLstConvoc , { |x| (x[3] <= oSV7Model:GetValue("V7_DTINI") .And. x[4] >= oSV7Model:GetValue("V7_DTINI")) .or. ;
											       (x[3] <= oSV7Model:GetValue("V7_DTFIM") .And. x[4] >= oSV7Model:GetValue("V7_DTFIM")) .or. ;
											       (x[3] >  oSV7Model:GetValue("V7_DTINI") .And. x[4] <  oSV7Model:GetValue("V7_DTFIM"))       } )
		
		If nIndexConvoc == 0
			Aadd ( aLstConvoc, {nx, oSV7Model:GetValue("V7_CONVC"), oSV7Model:GetValue("V7_DTINI"), oSV7Model:GetValue("V7_DTFIM") }  )
		Else
			Help("",1,"GPEA18CONVC")
			lRet := .F.
			exit
		EndIf
		
		If nIndexDatas > 0
			Help("",1,"GPEA18DTCOI")
			lRet := .F.
			exit
		EndIf
		
	EndIf
	
Next		

return lRet

/*/{Protheus.doc} Fazcommit
 Efetiva informações na Base de Dados. Obs: manter commit customizado por enquanto
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static function FazCommit (oModel)
Local nOpc	    := 0    
Local lRet      := .T.
Local oSV7Model	:= oModel:GetModel("SV7MdGrid")
Local nTamSV7   := oSV7Model:Length()
Local nX        := 0 

nOpc := oSV7Model:GETOPERATION()

DbselectArea("SV7")
DbSetOrder(1)
		
Begin Transaction

If nOpc == 3 .OR. nOpc == 4 
	for nX := 1 to nTamSV7
		oSV7Model:GoLine(nX)
	
		If !(oSV7Model:IsDeleted())
			SV7->(!DbSeek(SRA->RA_FILIAL + SRA->RA_MAT + oSV7Model:GetValue("V7_COD")  ))
		    If SV7->(!Eof() )
		    	reclock('SV7',.F.)
				SV7->V7_COD    := oSV7Model:GetValue("V7_COD")
				SV7->V7_CONVC  := oSV7Model:GetValue("V7_CONVC")
				SV7->V7_DTCON  := oSV7Model:GetValue("V7_DTCON")
				SV7->V7_ATIVI  := oSV7Model:GetValue("V7_ATIVI")
				SV7->V7_DTINI  := oSV7Model:GetValue("V7_DTINI")
				SV7->V7_DTFIM  := oSV7Model:GetValue("V7_DTFIM")
				SV7->V7_FUNC   := oSV7Model:GetValue("V7_FUNC")
				SV7->V7_CARG   := oSV7Model:GetValue("V7_CARG")
				SV7->V7_SALAR  := oSV7Model:GetValue("V7_SALAR")
				SV7->V7_TURNO  := oSV7Model:GetValue("V7_TURNO")
				SV7->V7_CCUS   := oSV7Model:GetValue("V7_CCUS")
				SV7->V7_DEPTO  := oSV7Model:GetValue("V7_DEPTO")
				SV7->V7_TPLOC  := oSV7Model:GetValue("V7_TPLOC")
				SV7->V7_LOCAL  := oSV7Model:GetValue("V7_LOCAL")
				SV7->V7_HRSDIA := oSV7Model:GetValue("V7_HRSDIA")
				If SV7->(ColumnPos( "V7_DPREVPG")) > 0
					SV7->V7_DPREVPG := oSV7Model:GetValue("V7_DPREVPG")
				EndIf				
				msUnLock()
		    Else
			    reclock('SV7',.T.)
				SV7->V7_FILIAL := SRA->RA_FILIAL
				SV7->V7_MAT    := SRA->RA_MAT
				SV7->V7_COD    := oSV7Model:GetValue("V7_COD")
				SV7->V7_CONVC  := oSV7Model:GetValue("V7_CONVC")
				SV7->V7_DTCON  := oSV7Model:GetValue("V7_DTCON")
				SV7->V7_ATIVI  := oSV7Model:GetValue("V7_ATIVI")
				SV7->V7_DTINI  := oSV7Model:GetValue("V7_DTINI")
				SV7->V7_DTFIM  := oSV7Model:GetValue("V7_DTFIM")
				SV7->V7_FUNC   := oSV7Model:GetValue("V7_FUNC")
				SV7->V7_CARG   := oSV7Model:GetValue("V7_CARG")
				SV7->V7_SALAR  := oSV7Model:GetValue("V7_SALAR")
				SV7->V7_TURNO  := oSV7Model:GetValue("V7_TURNO")
				SV7->V7_CCUS   := oSV7Model:GetValue("V7_CCUS")
				SV7->V7_DEPTO  := oSV7Model:GetValue("V7_DEPTO")
				SV7->V7_TPLOC  := oSV7Model:GetValue("V7_TPLOC")
				SV7->V7_LOCAL  := oSV7Model:GetValue("V7_LOCAL")
				SV7->V7_HRSDIA := oSV7Model:GetValue("V7_HRSDIA")
				SV7->V7_STAT   := "1"
				If SV7->(ColumnPos( "V7_DPREVPG")) > 0
					SV7->V7_DPREVPG := oSV7Model:GetValue("V7_DPREVPG")
				EndIf
				msUnLock()
		    EndIf
		Else
			SV7->(!DbSeek(SRA->RA_FILIAL + SRA->RA_MAT + oSV7Model:GetValue("V7_COD")  ))
		    If SV7->(!Eof())
		    	reclock('SV7',.F.)
		    	SV7->(DbDelete())
		    	MsUnLock()
		    EndIf
		EndIf
	Next
EndIf

End Transaction

return lRet

/*/{Protheus.doc} V7GetCargo
Gatilho Busca descricao cargo
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetCargo()     
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local cFuncao 	
Local cCc		
Local cCargo	 
Local cCodCargo	 
Local cDesCargo	   

oModSV7     := oModel:GetModel("SV7MdGrid")

cFuncao 	:= oModSV7:GetValue("V7_FUNC")
cCc		    := oModSV7:GetValue("V7_CCUS")
cCargo	    := oModSV7:GetValue("V7_CARG") 
cCodCargo	:= Iif(Empty(cCargo),fDesc("SRJ",cFuncao,"RJ_CARGO"),cCargo) 
cDesCargo	:= fDesc("SQ3",cCodCargo+cCc,"Q3_DESCSUM")   
	
cDesCargo	:= If(Empty(cDesCargo),fDesc("SQ3",cCodCargo+Space(9),"Q3_DESCSUM"),cDesCargo) 

oModSV7:SetValue("V7_DCARG", cDesCargo)

Return ( cDesCargo )   

/*/{Protheus.doc} V7GetFunc
Gatilho Busca descricao funcao
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetFunc()
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
oModSV7 := oModel:GetModel("SV7MdGrid")
oModSV7:SetValue("V7_DFUNC", SRJ->RJ_DESC)
                                                                
return SRJ->RJ_DESC

/*/{Protheus.doc} V7GetCcus
Gatilho  Busca descricao c.custos
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetCcus()
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
oModSV7             := oModel:GetModel("SV7MdGrid")
oModSV7:SetValue("V7_DCCUS", CTT->CTT_DESC01)
                                                                      
return CTT->CTT_DESC01


/*/{Protheus.doc} V7GetLocal
Gatilho  Busca descricao do local
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetLocal ()
Local cRet    :=     Posicione("SV6", 1,Fwxfilial('SV6')+M->V7_LOCAL, "V6_DESC")                                        
Return cret

/*/{Protheus.doc} V7GetCLocal
Gatilho Busca descricao funcao
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetCLocal(nPar)
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local cRet          := ''
oModSV7             := oModel:GetModel("SV7MdGrid")

If nPar == 1
	cRet := oModSV7:GetValue("V7_LOCAL")
Else
	cRet := oModSV7:GetValue("V7_DLOC")
EndIf

If M->V7_TPLOC <> "1"
	cRet := ""
EndIf

return cRet


/*/{Protheus.doc} V7GetDturno
Gatilho  Busca descricao do turno
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetDturno ()
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local cRet          := ''
oModSV7             := oModel:GetModel("SV7MdGrid")
oModSV7:SetValue("V7_DTUR", SR6->R6_DESC)

cRet := SR6->R6_DESC                                                                          
return cRet


/*/{Protheus.doc} V7GetDCarg
 Busca descricao do cargo
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Function V7GetDCarg()
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet := FDESC("SQ3",SV7->V7_CARG+SV7->V7_CCUS,"Q3_DESCSUM",,SV7->V7_FILIAL)
If Empty(cret)
	cRet := FDESC("SQ3",SV7->V7_CARG,"Q3_DESCSUM",,SV7->V7_FILIAL)
Endif

RestArea(aArea)
Return cRet


/*/{Protheus.doc} PostLineOk
 Validacoes solcitadas ate o momento:
 - Validar data inicial e final da Atividade
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static Function PostLineOk(oGrid, nLine, cAction, cField)
Local lRet 			:= .T.
Local oModel 		:= oGrid:GetModel()
Local cMsg			:= ""
Local cMsg2			:= ""

If  oGrid:GetValue("V7_DTINI")  >  oGrid:GetValue("V7_DTFIM")  
	Help("",1,"GPEA18DATAS")  //'Data Inicio de Atividade deve ser menor ou igual a Data Final desta!'
	lRet := .F.
EndIf

If  oGrid:GetValue("V7_DTINI")  <  oGrid:GetValue("V7_DTCON")  
	Help("",1,"GPEA18DTINI")  //"Data de inicio de Atividade deve ser maior ou igual a Data de Convocação!"
	lRet := .F.
EndIf

If oGrid:GetValue("V7_TPLOC") == "1"
	If Empty(oGrid:GetValue("V7_LOCAL"))
		Help("",1,"GPEA18LOCAL")//"Informe o Código do Local"
		lRet := .F.
	EndIf
EndIf

If SV7->(ColumnPos( "V7_DPREVPG")) > 0 .And. Empty(oGrid:GetValue("V7_DPREVPG")) .AND. lIntTAF .AND. dCgIni <= oGrid:GetValue("V7_DTCON")
	cMsg:= OemtoAnsi(STR0299)+CRLF			//"As seguintes regras deverao ser atendidas conforme leiaute eSocial."
	cMsg+= OemtoAnsi(STR0300)+ CRLF + CRLF	//"E conforme conteudo do parametro MV_EFDAVIS "
	
	cMsg2:= OemtoAnsi(STR0387) + CRLF 	//"O campo DtPrev.Pgto não poder estar vazio para convoções posteriores à data do parametro MV_DTCGINI"

	If cEFDAviso == "0"
		cMsg+= OemtoAnsi(STR0284) + CRLF + CRLF + cMsg2		//"mas nao sera impeditivo para a gravacao dos dados deste funcionario."
	ElseIf cEFDAviso == "1"
		cMsg+= OemtoAnsi(STR0285)+ CRLF + CRLF + cMsg2		//"e sera necessario o preenchimento dos mesmos para efetivar a gravacao dos dados deste funcionario."
		lRet := .F.
	EndIf
	
	Help( ,, OemToAnsi(STR0245),, OemToAnsi(cMsg), 1, 0 )
	
EndIf

Return lRet



/*/{Protheus.doc} PreLineOk
 Pre-validacoes
 
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static Function PreLineOk(oGrid, nLine, cAction, cField)
Local lRet 			:= .T.
Local oModel 		:= oGrid:GetModel()

If cAction == "CANSETVALUE" .or. cAction == "DELETE"
	If Gpea1809 (oGrid:GetValue("V7_COD"))
	 	lRet := .F.
	 	If cAction == "DELETE" //Mvc exige msg
	 		Help("",1,"GPEA1809DV7")//"Já existem lançamentos para este Funcionário!"
		EndIf
	EndIf
	
	If lRet .And. Gpea1808 (oGrid:GetValue("V7_COD"))  
	 	lRet := .F.
	 	If cAction == "DELETE" //Mvc exige msg
	 		Help("",1,"GPEA1808DV7")//"Já foi efetuado o cálculo de Folha (Tabelas SRD\SRC)"
		EndIf
	EndIf	

EndIf

Return lRet

/*/{Protheus.doc} Gpea1801
 Inic.Padrão descricao de func
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/                               
function Gpea1801 ()
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cret := FDESC('SRJ',SV7->V7_FUNC,'RJ_DESC',TAMSX3('RJ_DESC'),SV7->V7_FILIAL)

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet


/*/{Protheus.doc} Gpea1802
 Inic.Padrão descricao de cargo
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1802 () 
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet := FDESC("SQ3",SV7->V7_CARG+SV7->V7_CCUS,"Q3_DESCSUM",,SV7->V7_FILIAL)
If Empty(cret)
	cRet := FDESC("SQ3",SV7->V7_CARG,"Q3_DESCSUM",,SV7->V7_FILIAL)
Endif

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet


/*/{Protheus.doc} Gpea1803
 Inic.Padrão descricao de c.custo
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1803 ()                                         
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet := FDESC("CTT",SV7->V7_CCUS,"CTT_DESC01",,SV7->V7_FILIAL)

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet


/*/{Protheus.doc} Gpea1804
 Inic.Padrão descricao de depto
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1804 ()                                                                                                     
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet := FDESC('SQB',SV7->V7_DEPTO,'QB_DESCRIC')

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet


/*/{Protheus.doc} Gpea1805
 Inic.Padrão descricao de Local
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1805 ()                                                                                                     
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet := Posicione("SV6", 1,fwxfilial('SV6')+SV7->V7_LOCAL, "V6_DESC") 

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet


/*/{Protheus.doc} Gpea1806
 Inic.Padrão descricao de Turno
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1806 ()                                                                                                     
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local nTamSV7       := 0 
oModSV7 := oModel:GetModel("SV7MdGrid")

cRet :=  FDESC("SR6",SV7->V7_TURNO,"R6_DESC")

If oModSV7 <> Nil
	If oModSV7:Length() > 0 
		If Empty(SV7->V7_MAT) .And. Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. !Empty(oModSV7:GetValue("V7_FILIAL")) .And. !Empty(oModSV7:GetValue("V7_MAT")) 
			cRet := ''
		EndIf
		
		If !Empty(SV7->V7_MAT) .And. !Empty(SV7->V7_COD) .And. !Empty(oModSV7:GetValue("V7_COD")) .And. Empty(oModSV7:GetValue("V7_FILIAL")) .And. Empty(oModSV7:GetValue("V7_MAT"))
			cRet := ''
		EndIf
	EndIf
Else
	cRet := ''
EndIf

RestArea(aArea)
return cRet

/*/{Protheus.doc} Gpea1807
 Habilitar campo cod local em tela
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1807 () 
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local lWhenRet      := .F.
Local nTamSV7       := 0 
Local cTipo         := '' 
oModSV7 := oModel:GetModel("SV7MdGrid")

If oModSV7 <> Nil
	cTipo := oModSV7:GetValue("V7_TPLOC")

	If cTipo == "1"
		lWhenRet := .T.	
	EndIf
EndIf

RestArea(aArea)

return lWhenRet



/*/{Protheus.doc} Gpea1808
 Verifica se ja foi gerado SRD\SRC
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static function Gpea1808 (cConvoc) 
Local cSRDSRC   := GetNextAlias()
Local lHaSrdSrc := .F.
 
BeginSql Alias cSRDSRC
			SELECT  SRD.RD_CONVOC   FROM 	%table:SRD% SRD 
				   WHERE SRD.RD_FILIAL     = %Exp:(SRA->RA_FILIAL)%
					 AND SRD.RD_MAT        = %Exp:(SRA->RA_MAT)%
					 AND SRD.RD_CONVOC     = %Exp:(cConvoc)%
					 AND SRD.%NotDel%  
EndSql
		
If (cSRDSRC)->(!Eof())
	lHaSrdSrc := .T.
EndIf

(cSRDSRC)->(DbCloseArea())

If !lHaSrdSrc
	BeginSql Alias cSRDSRC
				SELECT  SRC.RC_CONVOC   FROM 	%table:SRC% SRC 
					   WHERE SRC.RC_FILIAL     = %Exp:(SRA->RA_FILIAL)%
						 AND SRC.RC_MAT        = %Exp:(SRA->RA_MAT)%
						 AND SRC.RC_CONVOC     = %Exp:(cConvoc)%
						 AND SRC.%NotDel%  
	EndSql
			
	If (cSRDSRC)->(!Eof())
		lHaSrdSrc := .T.
	EndIf
	
	(cSRDSRC)->(DbCloseArea())
EndIf

return lHaSrdSrc


/*/{Protheus.doc} Gpea1809
 Verifica se ja foi gerado rgb
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
Static function Gpea1809 (cConvoc) 
Local cRGBAlias   := GetNextAlias()
Local lRGB := .F.
 
BeginSql Alias cRGBAlias
			SELECT  RGB.RGB_CONVOC   FROM 	%table:RGB% RGB 
				   WHERE RGB.RGB_FILIAL     = %Exp:(SRA->RA_FILIAL)%
					 AND RGB.RGB_MAT        = %Exp:(SRA->RA_MAT)%
					 AND RGB.RGB_CONVOC     = %Exp:(cConvoc)%
					 AND RGB.%NotDel%  
EndSql
		
If (cRGBAlias)->(!Eof())
	lRGB := .T.
EndIf

(cRGBAlias)->(DbCloseArea())

return lRGB




/*/{Protheus.doc} Gpea1810
 Horas Dia 
@author Oswaldo L
@since 12/12/2017
@version P12
@param cTipoAlt, caractere
@return lResult, resultado
/*/
function Gpea1810 () 
Local aArea         := GetArea()
Local cRet	        := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local lRet          := .T.
Local nHrsDia       := 0 
 
oModSV7 := oModel:GetModel("SV7MdGrid")

If oModSV7 <> Nil
	nHrsDia := oModSV7:GetValue("V7_HRSDIA")

	If nHrsDia > 24.00
		lRet := .F.	
	EndIf
EndIf

RestArea(aArea)

return lRet

/*/{Protheus.doc} F3SV7Filtro
Constroi o filtro da consulta padrão de convicações utilizada nos lançamentos mensais - RGB
@author cicero.pereira
@since 15/12/2017
@version 12.1.17
/*/
Function F3SV7Filtro()
	
	Local cFiltro := ""
	
	cFiltro := "SV7->V7_FILIAL == SRA->RA_FILIAL "
	cFiltro += ".And. SV7->V7_MAT == SRA->RA_MAT"
	cFiltro += ".And. SV7->V7_STAT == '1' .And. (dTos(SV7->V7_DTINI) <= " +  dTos(cDataIni)
	cFiltro += ".And. dTos(SV7->V7_DTFIM) >= " + dTos(cDataIni) + ") "
	cFiltro += ".Or. ( dTos(SV7->V7_DTINI) >= " +  dTos(cDataIni)
	cFiltro += ".And. dTos(SV7->V7_DTINI) <= " + dTos(cDataFim) + ") "
	
	cFiltro := "@#" + cFiltro + "@#"

Return cFiltro


/*/{Protheus.doc} F3SV7SQ3
Constroi o filtro da consulta padrão de cargos
@author cicero.pereira
@since 15/12/2017
@version 12.1.17
/*/

Function F3SV7SQ3()
Local cFiltro := ""
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
  
oModSV7 := oModel:GetModel("SV7MdGrid")

cFiltro :=   "@#" + " SQ3->Q3_CC == '" + oModSV7:GetValue('V7_CCUS') + "' .or. SQ3->Q3_CC == Space(TAMSX3('Q3_CC')[1]) " + "@#" 

RETURN cFiltro 

/*/{Protheus.doc} FVldDPrvPg
Valid do campo V7_DPREVPG
Deve ser uma data válida e igual ou posterior à data de admissão do trabalhador 
(no caso de sucessão, igual ou posterior à data da transferência). 
@author paulo.inzonha
@since 29/03/2018
@version 12.1.17
/*/

Function FVldDPrvPg()
Local oModel		:= FwModelActivate()
Local oModSV7		:= Nil
Local dPrevPgto		:= StoD("")
Local lRet			:= .T.
Local aTrasf		:= {}
Local nPos			:= 0

oModSV7 	:= oModel:GetModel("SV7MdGrid")
dPrevPgto 	:= oModSV7:GetValue('V7_DPREVPG')

If !Empty(dPrevPgto)
	fTransf(@aTrasf,,.T.,.T.)
	nPos := aScan(aTrasf, {|X| X[5] == SRA->RA_FILIAL + SRA->RA_MAT })
	If SRA->RA_ADMISSA > dPrevPgto .OR. ( nPos > 0 .AND.aTrasf[nPos,7] > dPrevPgto )
		//"Atenção" - "Data de previsão de pagamento menor que data de Admissão/Transferência"
		Help( ,, OemToAnsi(STR0245),, OemToAnsi(STR0386 ), 1, 0 )
		lRet := .F.
	EndIf  
EndIf

RETURN lRet 

