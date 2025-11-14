#INCLUDE "PROTHEUS.CH"

Function TSM_PROCDIG(oModel,oExeculte,oView,cURL,cIdEnt,cPathNFE,cUserLogin,oPanel,lLoad)
Local cNotaName 
If __VldDigita(oModel,oView,cURL,cIdEnt)
	oView:lModify := .F.
    cNotaName := Alltrim(cUserLogin) + "_" + cIdEnt + "_"+AllTrim(oModel:GetValue("A01",	"B07")) + Alltrim(oModel:GetValue("A01",	"B08")) + ".xml"
// 	__GRAVA(cPathNFE+cNotaName,oModel:GetXMLData())
 	TSM_GRVDados(oModel)
	ProcImpostos(oModel)
	If CallXMLBuild(oModel,oExeculte,cURL,cIdEnt,cNotaName,oPanel,.T.,cPathNFE,lLoad)
		MsgAlert("Nota salva com sucesso. ","Digitador")
		NovaNFE(oView,.T.)
		lLoad := .F.		            
	Else
	//	MsgAlert("Existem itens inconsistentes, favor verificar.","Digitador")	
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna False pra nao execultar a validacao padrao pois tudo é feito aqui.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return .F.
//------------------------------------------------
Static Function __VldDigita(oModel,oView,cURL,cIdEnt)
Local nOperation := oModel:GetOperation()
Local aErro     
//Calcula o Codigo numerico
oModel:SetValue("A01","B03", GENInverte(oModel:GetValue("A01","B08")))
//Copia o Valor Total da Nota
oModel:SetValue("A01","W03",oModel:GetValue("TOTAIS","VLR_TNFE"))
oModel:SetValue("A01","W02",oModel:GetValue("TOTAIS","VLR_DESPES"))
//Remove CHR(13) do Memo
oModel:SetValue("A01","Z03",StrTRan(oModel:GetValue("A01","Z03"),CHR(10),' '))


//Processa a Grid de lacre, pois damos um memo pro cara digitar separado por ;
BuildLacre(oModel)
If oModel:lModify .Or. nOperation == MODEL_OPERATION_DELETE

	lRet := oModel:VldData()
	If !lRet
		aErro :=oView:getValidMsg()
		FwHelpShow(aErro[1],aErro[2],aErro[3],aErro[4])  
	Else
		oModel:CommitData()
	Endif 
Else
	MsgStop("Formulário não alterado, não precisa ser salvo.")			
Endif


Return lRet
//------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verfica a necessidade de cada imposto pra cada item,³
//³da nota e preenche campos do layout.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static Function ProcImpostos(oModel)
Local aKeys 
Local xValue //:= oModel:GetValue("M00","M02")
Local nX       
//Local nY       
Local nA
Local oGridModel
//ICMS sempre VAI
//	{"Y08",{"M02"}},; //ICMS                 
//aPrimeira posicao normalmente e' o valor, porem pro pis e confis ele olha codigo da sitaução pois tem caso que o valor pode ir zerado
aKeys := {{"Y09","M04",'ICMSST'},; // ICMSST
			{"Y18","M06",'IPI'},; // IPI
			{"Y33","M08",'II'},; // II          
			{"Y34","M10",'PIS'},; // PIS
			{"Y45","M12",'PISST'},; // PISST
			{"Y53","M14",'COFINS'},; // CONFIS
			{"Y61","M16",'COFINSST'},; // CONFISST
			{"Y69","M18",'ISS'}} // ISS			
oGridModel := oModel:GetModel("H01") //Grid coms os items
For nA := 1 to oGridModel:GetQTDLine()
	oGridModel:GoLine(nA)             
	For nX := 1 to Len(aKeys)
		xValue := oModel:GetValue("M00",aKeys[nX][1])
		If Empty(xValue)
			If !oModel:LoadValue("M00",aKeys[nX][2],'')	
				Conout("Erro:"+			aKeys[nX][2])
			Endif
		Else		
			If !oModel:LoadValue("M00",aKeys[nX][2],aKeys[nX][3])	
				Conout("Erro:"+			aKeys[nX][2])
			Endif
		Endif
	Next nX
Next nA

RETURN


//------------------------------------------------
Static Function CallXMLBuild(oModel,oExeculte,cURL,cIdEnt,cNotaName,oPanel,lInclui,cPathNFE,lLoad)
Local cNFe   		:= StrZero(Val(oModel:GetValue('A01','B08')),9)
Local cSerNFe		:= StrZero(Val(oModel:GetValue('A01','B07')),3)
Local lNumAuto      := .T.           

If lNumAuto .And. cNFe=="000000000" .And. cSerNFe =="000"
	// Chama Rotina de Numeracao 
	TSMNumNfe(oPanel,cIdEnt,@cSerNFe,@cNFe)      
	If Empty(cSerNFe) .Or. Empty(cNFe)
		Return(.F.)	
	EndIf
	// Renomeia o arquivo da nota 
	cNotaName := StrTran(cNotaName,RIGHT(cNotaName,16),cSerNFe+cNFe+".xml")
	// Grava o novo numero no XML 	
	oModel:SetValue("A01","B08",cNFe)
	oModel:SetValue("A01","B07",cSerNFe) 
	// Grava o XML na pasta GRAVADAS 	

Else
	cNFe   		:= StrZero(Val(oModel:GetValue('A01','B08')),9)
	cSerNFe		:= StrZero(Val(oModel:GetValue('A01','B07')),3)
EndIf
__GRAVA(cPathNFE+cNotaName,oModel:GetXMLData())    

cNotaName:= cNotaName
      
REturn TSM_GERAXMLTS(oModel,oExeculte,cURL,cIdEnt,cNFe,cSerNFe,cNotaName)



//------------------------------------------------
Static Function __GRAVA(cFilename,cXML)
Local nHandle := FCreate(cFilename)
If nHandle > -1
	FWrite(nHandle,cXML)
	FClose(nHandle)	
Endif
Return



//-------------------------------------
Function TSM_GRVDados(oModel)
Local aTables
Local nX               
Local nY           
Local aTb
Local oGrid
Local cALTER_CMPS	:=	GetSrvProfString("TSM_ALTER_CMPS_DIG","/CLI_CPF/")

aTables := TSM_GetAllTable()
For nX := 1 to Len(aTables)
	aTb := aTables[nX] 
	//Verifica se e a tabela de produto, pq se sim temos um loop a mais
	lGrid := "PROD" == aTb[1]
	//Localiza para verificar se existe o registro na base
	DbSelectArea(aTb[1])
	If lGrid//Grava os produtos
		oGrid := oModel:GetModel("H01")
		For nY:= 1 to oGrid:GetQTDLine()                   
			oGrid:GoLine(nY)
			GravaReg(aTb[1],oModel,aTb[5],aTb[4],cALTER_CMPS)			
		Next nY
	Else
		GravaReg(aTb[1],oModel,aTb[5],aTb[4],cALTER_CMPS)	
	Endif
Next nX
Return         
//-----------------------------------------------
Static Function MontaIndexKey(oModel,cIndex,aModelXField)
Local nX
Local aCamposIndex := StrTokArr(cIndex,"+")
Local cKey	:= ""         
Local nPos
//aAdd( aRet, {"A01","E02",'CLI_CNPJ'})
For nX := 1 To Len(aCamposIndex)
	If !Empty(aCamposIndex[nX])
		nPos := aScan(aModelXField,{|x|x[3] == Alltrim(aCamposIndex[nX])})
		If nPos == 0
			MsgSTop("Erro De indice ao tentar gravar")
		Else
			cKey += oModel:GetValue(aModelXField[nPos][1],aModelXField[nPos][2],aModelXField[nPos][3]) 
		Endif
	Endif
Next nX
Return cKey


Static Function BuildLacre(oModel)
Local nX,nY
Local oGridVolumes
Local oGridLacres
Local nlines                          
Local cLacres
Local aLacres := {}
Local nMAxLineLacres
oGridVolumes := oModel:GetModel("T26")
oGridLacres  := oModel:GetModel("T33")
	nLines := oGridVolumes:GetQTDLine()
For nX := 1 to nLines
	cLacres := oGridVolumes:GetValue("VirtualLacre")
	If Empty(cLacres)
	   Loop		
	Endif  
	aLacres := StrTokArr(cLacres,";")
	nMaxLineLacres := oGridLacres:GetQTDLine()
	If !Empty(aLacres)
		For nY := 1 To Len(aLacres)
			If nY > 1 .And. nMaxLineLacres < nY
				oGridLacres:AddLine()          
			Else
				oGridLacres:goLine(nY)
			Endif		             
			oGridLacres:SetValue("T33a",Alltrim(aLacres[nY]))
		Next nY
	Endif
Next nX

Return
//------------------------------------
//Grava 1 reg de uma Tabela
//------------------------------------                                      
Static Function GravaReg(cTable,oModel,aModelXField,aIndexs,cALTER_CMPS)
Local nY     
Local cIndexKey
Local lFound := .F.                                        
Local cIDModel
Local cIDField
Local cCampField
Local xValue

Default	cALTER_CMPS	:=	GetSrvProfString("TSM_ALTER_CMPS_DIG","/CLI_CPF/")

For nY := 1 To Len(aIndexs)
	DbSetOrder(nY)             
	cIndexKey := MontaIndexKey(oModel,aIndexs[nY],aModelXField)
	If !Empty(cIndexKey) //Pula seek em branco
		lFound := DbSeek(cIndexKey)
		If lFound
			Exit
		Endif
	Endif	
Next nY  
RecLock(cTable,!lFound)
For nY := 1 To Len(aModelXField)
	cIDModel  := aModelXField[nY][1]
	cIDField  := aModelXField[nY][2]
	cCampField:= aModelXField[nY][3]
	xValue := oModel:GetValue(cIDModel,cIDField,cCampField)
	If !Empty(xValue) .Or. "/"+AllTrim(cCampField)+"/"$cALTER_CMPS
		&(cCampField) := xValue			
	Endif
Next nY  
MsUnlock()
Return
