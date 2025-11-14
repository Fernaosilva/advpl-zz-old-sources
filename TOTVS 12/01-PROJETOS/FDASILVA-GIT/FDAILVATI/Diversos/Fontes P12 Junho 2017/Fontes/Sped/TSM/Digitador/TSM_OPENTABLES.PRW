#include "protheus.ch"      
Static aTables := {{"CLI","CLIENTES.DBF" 	, CLI_F_STRUCT()	, CLI_F_INDEX()	,CLI_F_Look_Ret()},;
					{"PROD","PRODUTOS.DBF"  , PROD_STRUCT() 	, PROD_INDEX()	,PROD_Look_Ret()},;
					{"TRANS","TRANSPOR.DBF"	, TRANS_STRUCT()	,TRANS_INDEX()	,TRANS_Look_Ret()}}

Function TSM_GetAllTable()
RETURN aTables

Function TSM_GetTable(cKEy)
Local nPos                                                              	
Local aRet := {}
nPos := aScan(aTables,{|x|x[1] == cKey})
If nPos > 0
	aRet := aTables[nPos]
Endif
Return aRet

Function TSM_OPENTABLES()
NFE_CHKFILE(aTables)
RETURN

//------------------------------------------------------------
Static Function CLI_F_STRUCT()

Local aStruct := {}

Aadd(aStruct, {'CLI_CPF'     	, 'C', 11, 0,"Cpf"} )      
Aadd(aStruct, {'CLI_CNPJ'     	, 'C', 14, 0,"CNPJ"} )      
Aadd(aStruct, {'CLI_PESSOA'    	, 'C',  1, 0,"Tipo de Pessoa"} )      
Aadd(aStruct, {'CLI_NOME'    	, 'C', 60, 0,"Nome"} )
Aadd(aStruct, {'CLI_ENDERE'		, 'C', 60, 0,"Endereço"} )
Aadd(aStruct, {'CLI_NUMERO'  	, 'C', 10, 0,"Número"} )
Aadd(aStruct, {'CLI_COMPLE' 	, 'C', 60, 0,"Complemento"} )
Aadd(aStruct, {'CLI_BAIRRO'  	, 'C', 60, 0,"Bairro"} )
Aadd(aStruct, {'CLI_CODMUN'  	, 'C', 7, 0,"Cod. Municipio"} )
Aadd(aStruct, {'CLI_MUNICI'  	, 'C', 60, 0,"Municipio"} )
Aadd(aStruct, {'CLI_UF'  	 	, 'C', 2, 0,"Estado"} )
Aadd(aStruct, {'CLI_CEP'  	 	, 'C', 8, 0,"CEP"} )
Aadd(aStruct, {'CLI_CODPAI' 	, 'C', 4, 0,"Cod. Pais"} )
Aadd(aStruct, {'CLI_DESPAI' 	, 'C', 30, 0,"Pais"} )
Aadd(aStruct, {'CLI_TEL' 		, 'C', 10, 0,"Telefone"} )
Aadd(aStruct, {'CLI_IE' 		, 'C', 14, 0,"Inscrição Estadual"} )
Aadd(aStruct, {'CLI_SUFRAM'	, 'C', 9, 0,"Codigo Suframa"} )
Aadd(aStruct, {'CLI_EMAIL' 		, 'C', 50, 0,"Email"} )



RETURN aStruct

Static Function CLI_F_INDEX()
Local aStruct := {}
         
aStruct := {"CLI_CPF","CLI_CNPJ","CLI_NOME"}
Return aStruct                   
//------------------------------------------------------------
Static Function CLI_F_Look_Ret()
Local aRet := {}
//Id do Model, Id do Campo, nome do Campo
aAdd( aRet, {"A01","E02",'CLI_CNPJ'})
aAdd( aRet, {"A01","E03",'CLI_CPF'})
aAdd( aRet, {"A01","E04",'CLI_NOME'})
aAdd( aRet, {"A01","E06",'CLI_ENDERE'})
aAdd( aRet, {"A01","E07",'CLI_NUMERO'})
aAdd( aRet, {"A01","E08",'CLI_COMPLE'})
aAdd( aRet, {"A01","E09",'CLI_BAIRRO'})
aAdd( aRet, {"A01","E10",'CLI_CODMUN'})
aAdd( aRet, {"A01","E11",'CLI_MUNICI'})
aAdd( aRet, {"A01","E12",'CLI_UF'})
aAdd( aRet, {"A01","E13",'CLI_CEP'})
aAdd( aRet, {"A01","E14",'CLI_CODPAI'})
aAdd( aRet, {"A01","E15",'CLI_DESPAI'})
aAdd( aRet, {"A01","E16",'CLI_TEL'})
aAdd( aRet, {"A01","E17",'CLI_IE'})
aAdd( aRet, {"A01","E18",'CLI_SUFRAMA'})
aAdd( aRet, {"A01","XMAIL",'CLI_EMAIL'})



RETURN aRet












/*
//------------------------------------------------------------
Static Function FORNEC_STRUCT()

Local aStruct := {}
Aadd(aStruct, {'FOR_CNPJ'     	, 'C', 14, 0} )      
Aadd(aStruct, {'FOR_NOME'    	, 'C', 50, 0} )
Aadd(aStruct, {'FOR_ENDERE'		, 'C', 50, 0} )
Aadd(aStruct, {'FOR_NUMERO'  	, 'C', 10, 0} )
Aadd(aStruct, {'FOR_COMPLE' 	, 'C', 50, 0} )
Aadd(aStruct, {'FOR_BAIRRO'  	, 'C', 50, 0} )
Aadd(aStruct, {'FOR_CODMUN'  	, 'C', 20, 0} )
//Aadd(aStruct, {'FOR_MUNICI'  , 'C', 50, 0} )
Aadd(aStruct, {'FOR_UF'  	 	, 'C', 2, 0} )
Aadd(aStruct, {'FOR_CODPAI' 	, 'C', 4, 0} )
Aadd(aStruct, {'FOR_TEL' 		, 'C', 11, 0} )

RETURN aStruct


//------------------------------------------------------------
Static Function FORNEC_INDEX()
Local aStruct := {}
         
aStruct := {'CLI_CNPJ+CLI_NOME','CLI_NOME'}
Return aStruct                                 
*/

//------------------------------------------------------------
Static Function PROD_STRUCT()

Local aStruct := {}
Aadd(aStruct, {'PRO_COD'     	, 'C', 60, 0,"Codigo"} )      
Aadd(aStruct, {'PRO_EAN'     	, 'C', 14, 0,""} )      
Aadd(aStruct, {'PRO_DESCRI'     , 'C',120, 0,"Descricao"} )      
Aadd(aStruct, {'PRO_NCM'     	, 'C',  8, 0,"NCM"} )      
Aadd(aStruct, {'PRO_EXTIPI'     , 'C',  3, 0,"Codigo EX to IP"} )      
Aadd(aStruct, {'PRO_CFOP'     	, 'C',  4, 0, "CFOP"} )      
Aadd(aStruct, {'PRO_UNCOM'     	, 'C',  6, 0,"Unidade"} )      
Aadd(aStruct, {'PRO_EANTRI'   	, 'C', 14, 0,"EAN Tributavel"} )      
Aadd(aStruct, {'PRO_LSTSRV'   	, 'C', 4, 0,"Cod. Lista Serviço"} )                       
RETURN aStruct      
Static Function PROD_INDEX()
Local aStruct := {}
         
aStruct := {'PRO_COD','PRO_DESCRI+PRO_COD'}
Return aStruct                                 


Static Function PROD_Look_Ret()
Local aRet := {}
//Id do Model, Id do Campo, nome do Campo
aAdd( aRet, {"H01","I02",'PRO_COD'})
aAdd( aRet, {"H01","I03",'PRO_EAN'})
aAdd( aRet, {"H01","I04",'PRO_DESCRI'})
aAdd( aRet, {"H01","I05",'PRO_NCM'})
aAdd( aRet, {"H01","I06",'PRO_EXTIPI'})
aAdd( aRet, {"H01","I08",'PRO_CFOP'})
aAdd( aRet, {"H01","I09",'PRO_UNCOM'})
aAdd( aRet, {"H01","I12",'PRO_EANTRI'})
aAdd( aRet, {"H01","V01",'PRO_LSTSRV'})

RETURN aRet


//------------------------------------------------------------
Static Function TRANS_STRUCT()

Local aStruct := {}
Aadd(aStruct, {'TRS_CPF'     	, 'C', 11, 0,"Cpf"} )      
Aadd(aStruct, {'TRS_CNPJ'     	, 'C', 14, 0,"CNPJ"} )      
Aadd(aStruct, {'TRS_NOME'    	, 'C', 50, 0,"Nome"} )
Aadd(aStruct, {'TRS_ENDERE'		, 'C', 50, 0,"Endereço"} )
Aadd(aStruct, {'TRS_CODMUN'  	, 'C', 7, 0,"Cod. Municipio"} )
Aadd(aStruct, {'TRS_MUNICI'  	, 'C', 50, 0,"Municipio"} )
Aadd(aStruct, {'TRS_UF'  	 	, 'C', 2, 0,"Estado"} )
Aadd(aStruct, {'TRS_IE' 		, 'C', 14, 0,"Inscrição Estadual"} )

RETURN aStruct

Static Function TRANS_INDEX()
Local aStruct := {}
         
aStruct := {"TRS_CPF","TRS_CNPJ","TRS_NOME"}
Return aStruct                                 
//------------------------------------------------------------
Static Function TRANS_Look_Ret()
Local aRet := {}
//Id do Model, Id do Campo, nome do Campo
aAdd( aRet, {"T01","T04",'TRS_CNPJ'})
aAdd( aRet, {"T01","T05",'TRS_CPF'})
aAdd( aRet, {"T01","T06",'TRS_NOME'})
aAdd( aRet, {"T01","T08",'TRS_ENDERE'})
aAdd( aRet, {"T01","T17",'TRS_CODMUN'})
aAdd( aRet, {"T01","T09",'TRS_MUNICI'})
aAdd( aRet, {"T01","T10",'TRS_UF'})
aAdd( aRet, {"T01","T07",'TRS_IE'})





RETURN aRet
