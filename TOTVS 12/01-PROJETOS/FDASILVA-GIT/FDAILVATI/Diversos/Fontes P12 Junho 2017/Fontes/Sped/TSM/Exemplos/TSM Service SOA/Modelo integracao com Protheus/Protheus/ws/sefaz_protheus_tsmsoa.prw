#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "FILEIO.CH"

WSSTRUCT NFEX
	WSDATA NFE			AS ARRAY OF NFEX1
ENDWSSTRUCT

WSSTRUCT NFEX1
	WSDATA IDNFE		AS STRING OPTIONAL
	WSDATA XML			AS STRING OPTIONAL
ENDWSSTRUCT

WSSTRUCT IDNFES
	WSDATA ID			AS STRING OPTIONAL
ENDWSSTRUCT



WSSERVICE SEFAZ_PROTHEUS_TSMSOA ;
	DESCRIPTION "<b>Serviço de recepção das NF-e(s).</b><br><br>Representa os métodos de serviços de recepção das notas fiscais eletrônicas de saída do Brasil transmitidas através da integração Protheus X TSM Services - SOA, que facilita a comunicação das SEFAZ com os softwares legados." ;
	NAMESPACE "http://localhost:8112/sefaz_protheus_tsmsoa.apw"
	
WSDATA IDNFE	            	AS ARRAY OF IDNFES
WSDATA NFE                  	AS NFEX
WSDATA Header           		As Array Of BrwHeader

WSMETHOD RecepcaoTSM_SOA		DESCRIPTION "<b>Método para recepcao das informaçoes das NF-e(s) transmitidas.</b><br><br>Método destinado a gravação dos status das NF-e(s) transmitidas à SEFAZ através da integração TSM Services - SOA."

ENDWSSERVICE

WSMETHOD RecepcaoTSM_SOA WSRECEIVE NFE WSSEND IDNFE WSSERVICE SEFAZ_PROTHEUS_TSMSOA
Local	lRetorno	:=	.T.
Local	nI			:=	0
Local	cStatus		:=	""
        
If Len(self:NFE:NFE)==0
	lRetorno	:=	.F.
	SetSoapFault("Protheus X TSM Services - SOA","Nao existem NF-e(s) a serem processadas.")
	self:IDNFE	:=	{}
EndIf

If lRetorno
	dbSelectArea("Z00")
	dbSetOrder(1)
             
	For nI := 1 To Len(self:NFE:NFE)
		cID		:=	AllTrim(self:NFE:NFE[nI]:IDNFE)
		cXML	:=	AllTrim(self:NFE:NFE[nI]:XML)
		
		If "<CSTAT>TSS007"$Upper(cXML)	//Autorizada emissao em contigencia
			cStatus	:=	"6"
		ElseIf "<CSTAT>TSS"$Upper(cXML)	//Nf-e pendente no TSS, sem retorno da sefaz
			cStatus	:=	"5"
		ElseIf "<CSTAT>100"$Upper(cXML)	//NF-e autorizada
			cStatus	:=	"1"
		ElseIf "<CSTAT>101"$Upper(cXML)	//Candelamento autorizado
			cStatus	:=	"2"
		ElseIf "<CSTAT>102"$Upper(cXML)	//Inutilizacao autorizado
			cStatus	:=	"3"
		ElseIf "<CSTAT>2"$Upper(cXML) .Or. "<CSTAT>3"$Upper(cXML) .Or. "<CSTAT>4"$Upper(cXML) .Or. "<CSTAT>5"$Upper(cXML) .Or. "<CSTAT>6"$Upper(cXML) .Or.;
			"<CSTAT>7"$Upper(cXML) .Or. "<CSTAT>8"$Upper(cXML) .Or. "<CSTAT>9"$Upper(cXML)		//NF-e rejeitada
			cStatus	:=	"4"		
		EndIf		
		  
		If !RecLock("Z00",.T.)		
			aAdd(self:IDNFE,cID)
		Else
			Z00->Z00_IDNFE		:=	cID
			Z00->Z00_XMLRET		:=	cXML
			Z00->Z00_DTRET		:=	Date()
			Z00->Z00_HRRET		:=	Time()      
			Z00->Z00_STATUS		:=	cStatus
			MsUnLock()
		EndIf			
	Next nI
	MsUnLockAll()
	dbCommitAll()
EndIf

If Empty(self:IDNFE)
	self:IDNFE	:=	{}
EndIf

Return(lRetorno)

