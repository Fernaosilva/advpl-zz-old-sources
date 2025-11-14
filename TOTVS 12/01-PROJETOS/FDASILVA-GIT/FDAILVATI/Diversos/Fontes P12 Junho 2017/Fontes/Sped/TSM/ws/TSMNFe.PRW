#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMNFE.CH"

WSSTRUCT NFES
	WSDATA ID        AS STRING
	WSDATA NFEXML    AS BASE64BINARY 
ENDWSSTRUCT

WSSTRUCT NFE
	WSDATA NOTAS     AS ARRAY OF NFES
ENDWSSTRUCT

WSSTRUCT NFESID
	WSDATA ID        AS STRING OPTIONAL
	WSDATA MSG       AS STRING OPTIONAL
ENDWSSTRUCT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WSSERVICE TSMNFE ;
	DESCRIPTION "<b>Serviço de administração da transmissão da NF-e.</b><br><br>Representa os métodos de serviços de administração da transmissão das notas fiscais eletrônicas de saída do Brasil, facilitando a integração das SEFAZ com os softwares legados." ;
	NAMESPACE "http://localhost:8111/tsmnfe.apw"
	
WSDATA USERTOKEN            	AS STRING
WSDATA ID_ENT               	AS STRING
WSDATA MSG                  	AS STRING
WSDATA URL                  	AS STRING 	OPTIONAL
WSDATA NFE                  	AS NFE
WSDATA NFEOK                  	AS ARRAY OF NFESID OPTIONAL
WSDATA CNPJ                 	AS STRING	OPTIONAL
WSDATA CPF                  	AS STRING	OPTIONAL
WSDATA IE                   	AS STRING	OPTIONAL
WSDATA UF                   	AS STRING

WSMETHOD TransmiteNFe			DESCRIPTION "<b>Método para remessa das NF-e(s).</b><br><br>Método destinado à remessa de notas fiscais eletrônicas. Este método recebe o XML da NFe e assegura a transmissão para a SEFAZ.<br><br>Para a correta transmissão da NF-e ou um bloco delas, este método necessita que seja enviado em sua estrutura:<br>- O ID da entidade responsável pela emissão das NF-e(s);<br>- Um ID de identificação de cada NF-e, e;<br>- o próprio XML formatado no layout da SEFAZ."

ENDWSSERVICE

WSMETHOD TransmiteNFe WSRECEIVE USERTOKEN,URL,CNPJ,CPF,IE,UF,NFE WSSEND NFEOK WSSERVICE TSMNFE
Local	lRetorno	:=	.T.
Local	cIdEnt		:=	""
Local	cMensagem	:=	""
Local 	cDirJob		:=	GetSrvProfString("TSMDIRJOB"  ,Space(250))
Local 	cBarra 		:= 	If(issrvunix(), "/", "\")
Local 	cBarraInv	:= 	If(issrvunix(), "\", "/")
Local	nI 			:= 	0
Local	cNomeArq	:=	""
Local	lOk			:=	.T.
Local	cRetSchema	:=	""
Local	lCancel		:=	.T.
Local	lInutil		:=	.T.
Local	lConsult	:=	.T.

Default	self:URL	:=	GetSrvProfString("TSMADRESS"  ,"")
Default	self:CNPJ	:=	""
Default	self:CPF	:=	""
Default	self:IE		:=	""
Default	self:UF		:=	""

If self:USERTOKEN<>"TOTVS"
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - User Token inválido.")	//"TSM Services SOA"
	lRetorno 		:= .F.
EndIf

If Empty(cDirJob)
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0010)	//"TSM Services"###"O diretório de processamento dos arquivos xml não está configurado corretamente. (Chave TSMDIRJOB no appserver.ini)"
	lRetorno 		:= .F.
Else
	cDirJob := 	StrTran(cDirJob,cBarraInv,cBarra)
	cDirJob +=	Iif(Right(cDirJob,1)==cBarra,"",cBarra)
	
	If !ExistDir(cDirJob)
		Makedir(cDirJob)
	EndIf
EndIf

If lRetorno .And. Len(Self:Nfe:NOTAS)==0
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0011)	//"TSM Services SOA"###"Não há movimento de NF-e(s) a serem processados."
	lRetorno 		:= .F.
EndIf

If lRetorno .And. Empty(self:URL)
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0012)	//"TSM Services SOA"###Uma URL deve ser informada para a correta execução do serviço."
	lRetorno 		:= 	.F.
EndIf

If lRetorno .And. (Empty(self:CNPJ+self:CPF) .Or. Empty(self:IE) .Or. Empty(self:UF))
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0013)	//"TSM Services SOA"###Informações obrigatórias para a correta execução do serviço não foram informadas. Informar o CNPJ ou CPF, mais a IE e a UF."
	lRetorno   		:= 	.F.
EndIf

If lRetorno .And. !GENGetIDEnt(self:URL,self:CNPJ,self:CPF,self:IE,self:UF,@cIdEnt,@cMensagem)
	SetSoapFault(STR0009,"[TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+cMensagem)	//"TSM Services SOA"
	lRetorno   		:= 	.F.
EndIf

If lRetorno
	For nI := 1 To Len(Self:Nfe:NOTAS)
		lOk   	:= 	.T.
		If !Empty(Self:Nfe:NOTAS[nI]:ID) .And. !Empty(Self:Nfe:NOTAS[nI]:NFEXML) 
			cRetSchema	:=	""
			cNomeArq	:=	"tsmws_"+AllTrim(self:CNPJ)+"_"+AllTrim(Self:Nfe:NOTAS[nI]:ID)+".xml"
			cFQNNomeArq	:=	cDirJob+cNomeArq
			cXml		:=	AllTrim(Self:Nfe:NOTAS[nI]:NFEXML)
			lCancel		:=	Upper(SubStr(cXml,1,8) )==Upper("<cancNFe")
			lInutil		:=	Upper(SubStr(cXml,1,8) )==Upper("<inutNFe")
			lConsult	:=	Upper(SubStr(cXml,1,11))==Upper("<consSitNFe")

			aadd(Self:NfeOk,WsClassNew("NFESID"))		
			
			If !lCancel .And. !lInutil .And. !lConsult
				ProcSchema(self:URL,cIdEnt,AllTrim(Self:Nfe:NOTAS[nI]:ID),2,cXml,@cRetSchema)
			Else
				cRetSchema	:=	"Schema valido"
			EndIf
			If ("Schema valido"$cRetSchema .Or. "Cancelamento"$cRetSchema .Or. "Inutilização"$cRetSchema .Or. "Consulta NF"$cRetSchema)
			
				nHandle		:=	FCreate(cFQNNomeArq,0)
				If FError()<>0
					ConOut(STR0009+" [TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0014+cFQNNomeArq+"]:FError = "+AllTrim(Str(FError(),4))+STR0016)	//"TSM Services SOA###"Não foi possível criar o arquivo ["###". Mais uma tentativa será executada em 10 segundos..."
					Sleep(10000)
					nHandle		:=	FCreate(cFQNNomeArq,0)
					If FError()<>0
						ConOut(STR0009+" [TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0016+cFQNNomeArq+"]:FError = "+AllTrim(Str(FError(),4))+".")	//"TSM Services SOA###Na segunda tentativa também não foi possível criar o arquivo ["
						lOk   		:= 	.F.			
					EndIf
				EndIf
				
				If lOk
					FWrite(nHandle,cXml)
					
					If !FClose(nHandle)
						ConOut(STR0009+" [TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0017+cFQNNomeArq+"]:FError = "+AllTrim(Str(FError(),4))+STR0015)	//"TSM Services SOA###Não foi possível fechar o arquivo ["###". Mais uma tentativa será executada em 10 segundos..."
						Sleep(10000)
						If !FClose(nHandle)
							ConOut(STR0009+" [TSMNFe "+DToS(Date())+"-"+Time()+"](TransmiteNFe) - "+STR0018+cFQNNomeArq+"]:FError = "+AllTrim(Str(FError(),4))+".")	//"TSM Services SOA###Na segunda tentativa também não foi possível fechar o arquivo ["
						EndIf
					EndIf

					aTail(Self:NfeOk):ID	:=	AllTrim(Self:Nfe:NOTAS[nI]:ID)
					aTail(Self:NfeOk):MSG	:=	STR0019	//"Arquivo validado com sucesso."
				EndIf
			Else
				aTail(Self:NfeOk):ID	:=	AllTrim(Self:Nfe:NOTAS[nI]:ID)
				aTail(Self:NfeOk):MSG	:=	AllTrim(cRetSchema)
			EndIf
		EndIf
	Next nI
	
EndIf
If Empty(Self:NfeOk)
	Self:NfeOk	:=	{}
EndIf
Return(lRetorno)

   
