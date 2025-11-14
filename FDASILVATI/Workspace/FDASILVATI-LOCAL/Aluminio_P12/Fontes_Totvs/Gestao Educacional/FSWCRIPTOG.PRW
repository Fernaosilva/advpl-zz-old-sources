#Include "Protheus.ch"
#Include "fileio.ch"
#DEFINE CRLF CHR(13) + CHR(10)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFSWCRIPTOGบAutor  ณPaulo Henrique      บ Data ณ  25/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Arquivo com Cnpjs Criptografados                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFabrica                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FSWCRIPTOG(aCnpjsEntr)

Local aCnpjs			:= {}							//Recebe os CNPJs 
Local cPath				:= CurDir()						//Informa o Path do arquivo	                         
Local cNameFile			:= cPath+"\SigaGE.key"			//Caminho do arquivo
Local nArq              := 0							//Numero de handle do Arquivo
Local nCount 			:= 0							//Contador 

                                                                         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida a entrada e transforma para arrayณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(aCnpjsEntr) == "A"
	aCnpjs := Aclone(aCnpjsEntr)
ElseIf ValType(aCnpjsEntr) == "C"
	aCnpjs := {aCnpjsEntr}
Endif

 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o Arquivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !File(cNameFile,0,.F.)
	
	nArq:=FCREATE(cNameFile,0,,.F.)
	
	FClose(nArq)
	
EndIf
 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre o arquivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nArq := Fopen(cNameFile, FO_READWRITE+FO_SHARED)  	

If ( nArq <> 0)
	
	FSeek(nArq, 0, FS_END)
 
	For nCount := 1 To Len(aCnpjs)
	
		cLine := CRIPTOCNPJ(aCnpjs[nCount]) + CRLF	
		
		FWrite(nArq,cLine,Len(cLine))  
		
	Next nCount	  
	            
EndIf 


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha arquivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
FClose(nArq)

Return
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCRIPTOCNPJบAutor  ณPaulo Henrique      บ Data ณ  25/07/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria Chave de Criptografia                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFabrica                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CRIPTOCNPJ(cCnpj)

Local cCripto 			:= ""	//Recebe o Valor Criptografado do CNPJ	     
Local cCnpjModf 		:= ""	//Recebe o CNPJ Modificado
	
cCnpjModf := SUBSTR(cCnpj, 8) + SUBSTR(cCnpj, 1,7)
	
cCripto := MD5( "TOTVS-FSW" + cCnpjModf + "ACAA999", 1 )

Return cCripto 