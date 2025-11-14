#Include "PROTHEUS.ch"
#Include "FWMVCDEF.CH"
#Include "FWADAPTEREAI.CH"
#include 'CTBI420.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBI420
Mensagem unica de exportacao Txt de Movimentos Contabeis - EXPORTOFACCOUNTMOVEMENTS

@param cXml Xml passado para a rotina
@param nType Determina se e uma mensagem a ser enviada/recebida ( TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS,EAI_MESSAGE_RESPONSE,EAI_MESSAGE_BUSINESS)

@return lRet indica se a mensagem foi processada com sucesso
@return cXmlRet Xml de retorno da funcao

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------
Function CTBI420( cXml, nType, cTypeMsg ) 
Local cXmlRet				:= ''
Local cErroXml			:= ""
Local cWarnXml			:= ""
Local aAutoCab			:={}
Local aErroAuto			:= {}
Local oXmlCtba420:=''
Local nCount:=0
Local nPorta:=0
Local nPonto:=0
Local cAdress:=''
Local cUser:=''
Local cPassw:=''
Local cFile:=''
Local lRet:=.T.
Local cMarca := ""
Local cAuxDePara := ""
Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.

Do Case 
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	Case  nType == TRANS_SEND  //Nesta mensagem nao sera tratado o envio, apenas o recebimento.
		
	Case  nType == TRANS_RECEIVE 
		If (cTypeMsg == EAI_MESSAGE_WHOIS )
				cXmlRet := '1.000|1.001|1.002'
		ElseIF ( cTypeMsg == EAI_MESSAGE_RESPONSE )
		
		ElseIF ( cTypeMsg == EAI_MESSAGE_BUSINESS )
			If FindFunction("CFGA070INT")	
				oXmlCtba420 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
				If oXmlCtba420 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
					If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FTPADRESS') != Nil
						nPonto:=AT(":",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FTPAdress:Text)//vem IP:Porta
						nPorta:=Val(SubSTR(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FTPAdress:Text,nPonto+1))
						cAdress:=SubSTR(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FTPAdress:Text,1,nPonto-1)
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FTPUSER') != Nil
							cUser:=oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FTPUser:Text
							If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FTPPASSWORD') != Nil
								cPassw:=oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FTPPassWord:Text
							Else
								cXmlRet+='<Message type="ERROR" code="c2">'+STR0001+'</Message>'//É obrigatório informar a senha do  usuario FTP para gravação do arquivo TXT.
								lRet:=.F.
							Endif
						Else
							cXmlRet+='<Message type="ERROR" code="c2">'+STR0002+'</Message>'//É obrigatório informar o usuario FTP para gravação do arquivo TXT.
							lRet:=.F.
						Endif
					Else
						cXmlRet+='<Message type="ERROR" code="c2">'+STR0003+'</Message>'//É obrigatório informar o endereço FTP para gravação do arquivo TXT.
						lRet:=.F.
					Endif
					If lRet							
						If Type("oXmlCtba420:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
							cMarca := oXmlCtba420:_TotvsMessage:_MessageInformation:_Product:_Name:Text
						EndIf    
						  
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALDATE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR01",StoD(STRTran(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialDate:Text,'-'))})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALDATE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR02",StoD(STRtran(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalDate:Text,'-'))})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_EXPOTYPE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR03",Val(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_ExpoType:Text)})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_SLDTYPE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR04",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_SldType:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALBRANCHINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialBranchInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'SM0', 'M0_FILIAL', PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialBranchInternalId:Text,Len(cFilAnt)))
								aAdd(aAutoCab,{"MV_PAR05", cAuxDePara})
							Else
							 	If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALBRANCH') != Nil
							 		aAdd(aAutoCab,{"MV_PAR05",PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialBranch:Text,Len(cFilAnt))})
							 	Endif
							Endif
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALBRANCH') != Nil
						  	aAdd(aAutoCab,{"MV_PAR05",PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialBranch:Text,Len(cFilAnt))})
						Endif										
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALBRANCHINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalBranchInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'SM0', 'M0_FILIAL', PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalBranchInternalId:Text,Len(cFilAnt)))
								aAdd(aAutoCab,{"MV_PAR06", cAuxDePara}) 	
							Else
								If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALBRANCH') != Nil
						  			aAdd(aAutoCab,{"MV_PAR06",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalBranch:Text,Len(cFilAnt))})
						  		Endif
							Endif
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALBRANCH') != Nil
						  	aAdd(aAutoCab,{"MV_PAR06",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalBranch:Text,Len(cFilAnt))})
						Endif	
						
											
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'CT1', 'CT1_CONTA', Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountInternalId:Text,TamSX3("CT1_CONTA")[1]))
								aAdd(aAutoCab,{"MV_PAR07", cAuxDePara})
							Else
								If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNT') != Nil
									aAdd(aAutoCab,{"MV_PAR07",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccount:Text,TamSX3("CT2_DEBITO")[1])})
								Endif
							Endif
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNT') != Nil
						  	aAdd(aAutoCab,{"MV_PAR07",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccount:Text,TamSX3("CT2_DEBITO")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'CT1', 'CT1_CONTA', Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountInternalId:Text,TamSX3("CT1_CONTA")[1]))
								aAdd(aAutoCab,{"MV_PAR08", cAuxDePara})
							Else
								If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNT') != Nil
						  			aAdd(aAutoCab,{"MV_PAR08",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccount:Text,TamSX3("CT2_DEBITO")[1])})
						  		Endif
							Endif
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNT') != Nil
						  	aAdd(aAutoCab,{"MV_PAR08",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccount:Text,TamSX3("CT2_DEBITO")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALCOSTCENTERINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialCostCenterInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'CTT', 'CTT_CUSTO', Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialCostCenterInternalId:Text,TamSX3("CTT_CUSTO")[1]))
								aAdd(aAutoCab,{"MV_PAR09", cAuxDePara})
							Else
								If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALCOSTCENTER') != Nil
						  			aAdd(aAutoCab,{"MV_PAR09",PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialCostCenter:Text,TamSX3("CT2_CCC")[1])})
						  		Endif
							Endif
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALCOSTCENTER') != Nil
						  	aAdd(aAutoCab,{"MV_PAR09",PAdr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialCostCenter:Text,TamSX3("CT2_CCC")[1])})
						Endif	
											
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALCOSTCENTERINTERNALID') != Nil
							If !Empty(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalCostCenterInternalId:Text)
								cAuxDePara := CFGA070Int(cMarca, 'CTT', 'CTT_CUSTO', Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalCostCenterInternalId:Text,TamSX3("CTT_CUSTO")[1]))
								aAdd(aAutoCab,{"MV_PAR10", cAuxDePara})
							Else
								If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALCOSTCENTER') != Nil
						  			aAdd(aAutoCab,{"MV_PAR10",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalCostCenter:Text,TamSX3("CT2_CCC")[1])})
						  		Endif
							Endif						
						ElseIf XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALCOSTCENTER') != Nil
						  	aAdd(aAutoCab,{"MV_PAR10",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalCostCenter:Text,TamSX3("CT2_CCC")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTITEM') != Nil
						  	aAdd(aAutoCab,{"MV_PAR11",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountItem:Text,TamSX3("CT2_ITEMC")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTITEM') != Nil
					  		aAdd(aAutoCab,{"MV_PAR12",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountItem:Text,TamSX3("CT2_ITEMC")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALCLASSVALUE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR13",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialClassValue:Text,TamSX3("CT2_CLVLDB")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALCLASSVALUE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR14",Padr(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalClassValue:Text,TamSX3("CT2_CLVLDB")[1])})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FILENAME') != Nil
						  	cFile:=FileInteg(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FileName:Text)//retiro o diretorio do arquivo
						  	aAdd(aAutoCab,{"MV_PAR15",cFile})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_SETOFBOOKS') != Nil
						  	aAdd(aAutoCab,{"MV_PAR16",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_SetOfBooks:Text})
						Endif	
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_CLEAREDBALANCE') != Nil
						  	aAdd(aAutoCab,{"MV_PAR17",Val(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_ClearedBalance:Text)})
						Endif
										
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTENT5') != Nil
						  	aAdd(aAutoCab,{"ENTCONT05DE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountEnt5:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTENT5') != Nil
						  	aAdd(aAutoCab,{"ENTCONT05ATE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountEnt5:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTENT6') != Nil
						  	aAdd(aAutoCab,{"ENTCONT06DE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountEnt6:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTENT6') != Nil
						  	aAdd(aAutoCab,{"ENTCONT06ATE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountEnt6:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTENT7') != Nil
						  	aAdd(aAutoCab,{"ENTCONT07DE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountEnt7:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTENT7') != Nil
						  	aAdd(aAutoCab,{"ENTCONT07ATE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountEnt7:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTENT8') != Nil
						  	aAdd(aAutoCab,{"ENTCONT08DE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountEnt8:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTENT8') != Nil
						  	aAdd(aAutoCab,{"ENTCONT08ATE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountEnt8:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_INITIALACCOUNTENT9') != Nil
						  	aAdd(aAutoCab,{"ENTCONT09DE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_InitialAccountEnt9:Text})
						Endif
						
						If XmlChildEx(oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent,'_FINALACCOUNTENT9') != Nil
						  	aAdd(aAutoCab,{"ENTCONT09ATE",oXmlCtba420:_TotvsMessage:_BusinessMessage:_BusinessContent:_FinalAccountEnt9:Text})
						Endif	
											
						MsExecAuto( { |x| CTBA420(x)} , aAutocab)
						If lMsErroAuto
							lRet:=.F.
							aErroAuto := GetAutoGRLog()
							For nCount := 1 To Len(aErroAuto)
								cXmlRet+='<Message type="ERROR" code="c2">'+StrTran(StrTran(StrTran(aErroAuto[nCount],"<"," "),"-"," "),"/"," ")+" "+'</Message>'
							Next nCount
						Else
							if FTPCONNECT(cAdress ,nPorta ,cUser , cPassw )
								cArqu:=GetSrvProfString("STARTPATH","")  
								cArqu+= "\" + cFile //arquivo sem o diretorio. Para o upload, é necessario estar dentro do \System.
								
								FTPSETPASV(.F.)		
								IF !FTPUPLOAD( cArqu,cFile)
									IF !FTPUPLOAD( cArqu,cFile)//forço a entrada, tentando duas vezes
										lREt:=.F.
										cXmlRet+='<Message type="ERROR" code="c2">'+STR0004+'</Message>'//Não foi possível a carga do arquivo no FTP. Verifique as permissões e tente novamente.
									Endif
								Endif
								
								If lRet
									cXmlRet+= "<File>"+_noTags(cAdress + ":"+cValtoChar(nPorta) + "/" + cFile)+"</File>"									
								EndIf
								
								FTPDisconnect()
							Else
								lRet:=.F.
								cXmlRet+='<Message type="ERROR" code="c2">'+STR0005+'</Message>'//Não foi possível a conexão com o servidor FTP informado. Verifique.
							Endif			
						Endif
					Endif
				Else
					cXmlRet+='<Message type="ERROR" code="c2">'+STR0006+'</Message>'//Foram encontrados erros na mensagem XML recebida que impossibilitam o seu processamento.
					lRet:=.F.
				Endif
			Else
				cXmlRet+='<Message type="ERROR" code="c2">'+STR0007+'</Message>'//Para o funcionamento do EAI é necessário a última atualização da lib Protheus. Acione o Suporte Totvs.
				lRet:=.F.
			Endif
		Endif
EndCase

cXmlRet:=EncodeUTF8(cXmlRet)

Return { lRet, cXmlRet } 

//-------------------------------------------------------------------
/*/{Protheus.doc} FileInteg
Pega o nome do arquivo atraves do parametro informado e o devolve sem o diretorio

@param cFile nome do arquivo

@return cFile arquivo sem o diretorio

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------

Static Function FileInteg(cFile)

Local nX:=0


If Right(cFile,1)== "\"
	cFile := left(cFile ,len(cFile)-1)
EndIf
nX:=AT("\",cFile) 
If nX > 0
	 While nX > 0
		cFile:=SubStr(cFile,nX+1)
		nX:=AT("\",cFile) 
	Enddo
Endif
Return cFile
