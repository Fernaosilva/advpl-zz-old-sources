#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"    
#INCLUDE "TOTVS.CH"    
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "topconn.ch"

User Function tstXMLNF(cSerie,cDoc) 
cIdEnt := GetIdEnt()
cRetNota :=  Bt3NFeMnt(cIdEnt,(cSerie+cDoc),1,.f.,'57')    
//Bt3NFeMnt(cIdEnt,aListBox[ oListBox:nAT,2 ],,lUsaColab,cModel)
memowrite("teste.xml",cRetNota)
MsgAlert(cRetNota)
Return Nil



//-----------------------------------------------------------------------
/*/{Protheus.doc} Bt3NFeMnt
Função que faz validação de schema do XML da NFe.

@author Henrique Brugugnoli
@since 26/01/2011
@version 1.0 

@param	cIdEnt	Codigo da entidade
		cIdNFe	Id da NFe que será feito a validação de schema
 
@return	.T.
/*/
//-----------------------------------------------------------------------
Static Function Bt3NFeMnt(cIdEnt,cIdNFe,nTipo,lUsaColab,cModelo,lAutomato)

Local cURL     := PadR(GetNewPar("MV_SPEDURL","http://"),250)  
Local cMsg     := ""

Local oWS
Private oDoc		:= Nil

DEFAULT nTipo  := 1
DEFAULT lUsaColab := .F.
DEFAULT cModelo	:= "55"
DEFAULT lAutomato := .F.

if !lUsaColab
	
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN        := "TOTVS"
	oWS:cID_ENT           := cIdEnt
	oWS:oWSNFEID          := NFESBRA_NFES2():New()
	oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
	oWS:nDIASPARAEXCLUSAO := 0
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			
	

	If oWS:RETORNANOTAS()
		If Len(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3) > 0
			If nTipo == 1
				Do Case
					Case oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
						If !lAutomato
							Aviso("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML,{"STR0114"},3)
						Else
							MemoWrite(GetSrvProfString("RootPath","") + "\baseline\TSSRecXML.xml", oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML)
						EndIf
					OtherWise
						If !lAutomato
							Aviso("SPED",oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML,{"STR0114"},3)	
						Else
							MemoWrite(GetSrvProfString("RootPath","") + "\baseline\TSSRecXML.xml", oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
						EndIf
				EndCase
			Else
				cMsg := AllTrim(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
				
				If !Empty(cMsg)
					If !lAutomato
						Aviso("SPED",@cMsg,{"STR0114"},3,/*cCaption2*/,/*nRotAutDefault*/,/*cBitmap*/,.T.)		
					Else
						MemoWrite(GetSrvProfString("RootPath","") + "\baseline\TSSSchema.txt", cMsg)		
					EndIf
					oWS:= WSNFeSBRA():New()
					oWS:cUSERTOKEN     := "TOTVS"
					oWS:cID_ENT        := cIdEnt
					oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
					aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
					oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
					oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cMsg)
					oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
					
					If oWS:Schema()
						If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
							Aviso("SPED","STR0091",{"STR0114"})
						Else  
							If !lAutomato										
								If ( MsgYesNo("STR0343") ) //"Schema com erro. Deseja visualizar as possibilidades que podem ter causado o erro?"
									ViewSchemaMsg( oWS:oWSSCHEMARESULT:oWSNFES4[1]:oWsSchemaMsg:oWsSchemaError )
								Else
									Aviso("SPED",IIF(Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),"STR0091",oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),{"STR0114"},3)
								EndIf
							Else	
								MemoWrite(GetSrvProfString("RootPath","") + "\baseline\TSSSchemaErro.txt", IIF(Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),"STR0091",oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM))															
							EndIf
																								
						EndIf
					Else
						Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"STR0114"},3)
					EndIf
				EndIf
			EndIf
		EndIf
	Else
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"STR0114"},3)
	EndIf
else
	oDoc 			:= ColaboracaoDocumentos():new()		
	oDoc:cModelo	:= IIf(cModelo=="55","NFE",IIf(cModelo=="57","CTE",IIf(cModelo=="58","MDF","")))
	oDoc:cTipoMov	:= "1"									
	oDoc:cIDERP	:= cIdNFe + FwGrpCompany()+FwCodFil()
	
	if odoc:consultar()
		If nTipo == 1
			if !Empty(oDoc:cXmlRet)
				Aviso("SPED",DecodeUtf8(oDoc:cXmlRet),{"STR0114"},3)
			else
				Aviso("SPED",oDoc:cXml,{"STR0114"},3)
			endif
		
		else
			Aviso("SPED","Validação de Schema indisponível para TOTVS Colaboração - 2.0",{"STR0114"},3)
		endif
	else	
		Aviso("SPED",oDoc:cCodErr+" - "+oDoc:cMsgErr,{"STR0114"},3)
	endif
	oDoc := Nil
	DelClassIntF()
endif

Return .T.


Static Function GetIdEnt(lUsaColab)

local cIdEnt := ""
local cError := ""

Default lUsaColab := .F.

If !lUsaColab

	cIdEnt := getCfgEntidade(@cError)

	if(empty(cIdEnt))
		Aviso("SPED", cError, {"STR0114"}, 3)

	endif	

else
	if !( ColCheckUpd() )
		Aviso("SPED","UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0",{"STR0114"},3)
	else
		cIdEnt := "000000"
	endif	 
endIf	

Return(cIdEnt)













