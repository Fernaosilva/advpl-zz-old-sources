#Include "Protheus.ch"
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT94
UpDate para inclusão de indice na tabela TK1

@author Guilherme Freudenburg	
@since 03/12/2013
@return
/*/
//---------------------------------------------------------------------
User Function UPDMDT94()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fMDT94INI() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao,)
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT94
Função que carrega variaveis para alteração de dicionario.

@author Guilherme Freudenburg	
@since 03/12/2013
@return
/*/
//---------------------------------------------------------------------
Static Function fMDT94INI()	

	aSIX 		 := {}
	 
	//-----------------
	//PREPARANDO SIX 
	//-----------------
	nITK1 := NGRETORDEM("TK1","TK1_FILIAL+TK1_AREA",.T.)
	cPxITK1 := ""
	If Empty(nITK1)
		cPxITK1 := NGSIXPROXORD("TK1") //Proximo codigo do indice
	Else
		cPxITK1 := NGCONVINDICE(nITK1,"N") //Converte numerico p/ caracter
	Endif 
	
	aAdd(aSIX,{"TK1","2","TK1_FILIAL+TK1_AREA","Area",; //"Area"
			"Area","Area","S","S"}) //"Area"###"Area"


	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//PAE
	aAdd(aSx7,{"TK1_AREA","002","MSMM(TLS->TLS_CODMEM,80)","TK1_MEMO1","P","S","TLS",1,"xFILIAL('TLS')+M->TK1_AREA","","S"})
      

Return  


