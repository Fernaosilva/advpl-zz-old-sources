#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFR101.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFR101 - Relatorio de conferencia de importacao de arqs. texto
@author Danilo L Zanaga
@since 27/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFR101()
Local cArq		  := ""	
Local cArq2		  := ""	
local aStru    	:= 	{}
Local aRegra   	:= 	{}
Local oReport		:=	Nil                                                                                        		
Local bPrepReg 	:= 	{ |lEnd| aRegra := MontaRegra( @aTabelas ) }
Local bPrepStru	:= 	{ |lEnd| aStru  := MontaStru( @aTabelas,@aRegra,@aCamposF3 ) }
Local bImprime  :=  { |lEnd| oReport :=	ReportDef( @aRegra , @aStru,@aCamposF3 ) }
Local aTabelas 	:= 	{ "C6O","C1Z","C1E","C1F","C1G","C0Q","C0R","C0W","C2J",;	
					  "C1H","C1I","C1J","C1K","C1L","C1M","C1N","C1O","C1P","C20","C21","C22","C23","C24","C25","C26","C27","C28","C29","C2A",;
					  "C2B","C2C","C2D","C2E","C2F","C2G","C2H","C2I","C2K","C2L","C2N","C2O","C2P","C2R","C2S","C2T","C2U","C2V","C2X","C2Z","C30","C31","C32",;
					  "C33","C34","C35","C36","C37","C38","C39","C3A","C3B","C3C","C3D","C3F","C3G","C3H","C3I","C3J","C3K","C3L","C3M","C3N","C40","C41",;
					  "C42","C43","C44","C45","C46","C47","C48","C49","C4A","C4B","C4C","C4D","C4E","C4F","C4G","C4H","C4I","C4J","C4K","C4L","C4M","C4N","C4O","C4P","C4Q","C4R","C4S","C4T",;
					  "C4U","C4V","C4X","C4Z","C50","C51","C52","C53","C54","C55","C56","C57","C58","C59","C5A","C5B","C5C","C5E","C5F","C5G","C5H","C5I",;
					  "C5J","C5K","C5L","C5M","C5N","C5O","C5P","C5Q","C5R","C5S","C5T","C5U","C5Z","C6A","C6B","C6C","C6D","C6E","C6F","C6G","C6H","C6I",;
					  "C6J","C6K","C6L","C6M","C6N","C6P","C6Q","C6Y","C70","C71","C72","C73","C74","C75","C76","C77","C78","C79","C7B","C7C","C7D","C7E",;
  	                  "C7F","C7G","C7H","C7I","C7J","C7K","C7L","C7M","C7N","C7O","C7P","C7Q","C7R","C7S","C7T","C7U","C7V","C7X","C7Z"}                    				

//Campos que possuem consultaF3
Local aCamposF3  := {"C07_UF","C0G_FAMILI","C0G_GRUPO","C0G_SUBGRP","C0G_SUBSUB","C0J_UF","C0K_GRUPO","C0Q_UF","C0Q_CODMUN","C0R_UF",;
					"C0R_CODREC","C0R_DETREC","C0R_CODPRD","C0R_TIPDOC","C0R_CDPART","C0T_CODISP","C1A_UF","C1F_UFST","C1G_ACAJUD",;
					"C1H_TPLOGR","C1H_CODPAI","C1H_UF","C1H_CODMUN","C1I_NRCAMP","C1K_CODIGO","C1L_UM","C1L_TIPITE","C1L_CODNCM",;
					"C1L_CODSER","C1L_CODANP","C1L_CODIND","C1L_NATREC","C1L_ORIMER","C1M_NRCAMP","C1O_CODNAT","C1O_CTAREF","C1U_CODTAB",;
					"C20_CODMOD","C20_TPDOC","C20_CODPAR","C20_CODSIT","C20_CODCTA","C20_INDFRT","C20_NATFRT","C20_AIDF","C21_CODINF",;
					"C24_PAREMI","C24_PARTOM","C24_CODMOD","C25_IDENTI","C26_CODMOD","C26_CODPAR","C27_CODECF","C27_CODMOD","C28_INDCAR","C28_PARCOL",;
					"C28_PARENT","C2B_CODPAR","C2B_UF","C2B_CODVEI","C2C_CODOBS","C2D_CODAJ","C2D_CODITE","C2E_CODCON","C2E_GRPTEN","C2F_CODTRI",;
					"C2H_UF","C2J_TPLOGR","C2J_UF","C2J_CODMUN","C2L_CODPRN","C2L_CODCTA","C2L_CODCUS","C2O_CODAJU","C2P_CFOP",;
				    "C35_CODTRI","C35_CST","C37_CODMOD","C37_CODPAR","C38_CCLASS","C38_CODPAR","C39_UFORIG","C39_CMUNOR","C39_UFDEST","C39_CMUNDE","C39_UFVEIC",;
					"C2T_CODAJU","C2V_CODPAR","C2V_CODMOD","C2V_CODITE","C2Z_CODOR","C2Z_NRPROC","C30_CODITE","C30_UM","C30_ORIGEM",;
					"C30_NATOPE","C30_SELO","C30_CLENQ","C30_NATBCC","C30_CTACTB","C30_CCUSTO","C32_CCLASS","C32_CODPAR","C34_UF",;
					"C39_CODVEI","C3A_CPARRE","C3A_CPARDE","C3A_CPARCO","C3A_CPAREN","C3B_INDOPE","C3B_CODPAR","C3B_CODITE","C3B_CSTPIS",;
					"C3B_NATBC","C3B_CODCTA","C3B_CODCUS","C3C_NUMPRO","C3F_UFORIG","C3F_CMUNOR","C3F_UFDEST","C3F_CMUNDE","C3F_UFVEIC",;
					"C3F_CPARCO","C3F_CPARRE","C3G_UFORIG","C3G_CMUNOR","C3G_UFDEST","C3G_CMUNDE","C3G_UFVEIC","C3G_CODVEI","C3G_CPARCO",;
					"C3H_UFORIG","C3H_CMUNOR","C3H_UFDEST","C3H_CMUNDE","C3H_CODVEI","C3I_CODMOD","C3J_UF","C3K_CODAJU","C3M_CODPAR",;
					"C3M_CODITE","C3N_CODOBR","C3X_CODTAB","C40_IO","C40_UI","C40_CSTP","C40_CSTC","C43_NUMPRO","C44_CSTPIS",;
					"C45_CSTPIS","C45_CSTCOF","C46_CODCON","C47_CAJAPC","C48_INDTSC","C49_CODCRD","C49_NATBCR","C49_CSTPC","C4A_CAJAPC",;
					"C4C_CODCRE","C4E_CODCON","C4E_NATCRD","C4F_TPCHC","C4F_PAIS","C4G_CODMOD","C4G_CODITE","C4H_CODPAR","C4H_CODMOD",;
					"C4I_NATBCR","C4I_IDBMOB","C4I_CSTPIS","C4I_CSTCOF","C4I_CODCTA","C4I_CODCUS","C4J_NUMPRO","C4L_NATBCR","C4L_IDBMOB",;
					"C4L_CSTCOF","C4L_CODCTA","C4L_CODCUS","C4M_NUMPRO","C4N_CODITE","C4Q_IDORDE","C4S_INDBEM","C4S_TPMOV","C4U_CODPAR",;
					"C4U_CODMOD","C4V_CODITE","C4X_CODITE","C4X_UF","C4X_CODMUN","C50_CODAJU","C51_TPUTIL","C54_NUMPRO","C57_CODIGO","C58_CSTPC","C58_NATREC",;
					"C58_CODCTA","C59_CODPAR","C5A_MOTINV","C5B_CODITE","C5B_UNID","C5B_CODPAR","C5B_CODCTA","C5C_CSTICM","C5C_ORIGEM",;
					"C5G_CDPAR","C5G_CODMOD","C5G_CODCTA","C5G_CCUSTO","C5I_NATRET","C5J_CNATC","C5K_CSTPC","C5K_CDPAR","C5K_CODCTA",;
					"C5M_CODATI","C5M_CODCTA","C5N_NUMCMP","C5N_CODDET","C5O_NUMPRO","C5Q_MODSAT","C5R_CODSIT","C5S_CODIGO","C5S_UNIDAD",;
					"C5S_ORIGEM","C5S_CODOBS","C5S_CODCTA","C5T_CODTRI","C5U_NUMERO","C5Z_INDNAT","C6A_CODDIS","C6A_CODMOD","C6E_CODAJU",;
					"C6H_CDTOT","C6I_CMOD","C6I_CODSIT","C6J_IT","C6J_UNDITE","C6J_CFOP","C6J_CCONT","C6J_ORIGEM","C6K_TRIB",;
					"C6K_MODBC","C6K_CENIPI","C6L_IDPROC","C6M_NATOPE","C6M_CSTPIS","C6M_CSTCOF","C6M_CODCTA","C6P_CODITE","C6P_CFOP",;
					"C6P_CSTPC","C6V_CODMOD","C6X_UNCONV","C5T_MODBC","C5T_CST","C6Y_CODIGO","C70_IDPRO","C71_CODMOD","C71_CSTCOF",;
                    "C71_CSTPIS","C72_NUMPRO","C73_CODMOD","C73_CODMUN","C73_UF","C74_CCLASS","C74_CSTPIS","C74_CTA","C75_CCLASS","C75_CSTCOF",;
                    "C75_CTA","C76_NUMPRO","C77_CODMOD","C78_CFOP","C78_CODOBS","C78_CSTICM","C79_UF ","C7B_CODMUN","C7B_UF","C7C_CST",;
	                "C7C_CTA","C7C_IT","C7D_CST","C7D_CTA","C7D_IT","C7E_CFOP","C7E_CODOB","C7E_CST","C7F_CODMUN","C7F_UF","C7G_CFOP",;
                    "C7G_CODOBS","C7G_CSTICM","C7H_ITEM","C7H_UNID","C7I_CODCON","C7I_CODMOD","C7I_CODMUN","C7I_UF","C7J_CODCTA","C7J_CST",;
                    "C7K_CODCTA","C7K_CST","C7L_NUMPRO","C7M_CODMOD","C7N_CFOP","C7N_CODOBS","C7N_CSTICM","C7O_UF","C7P_CODMOD","C7Q_CFOP",;
                    "C7Q_CSTCOF","C7Q_CSTPIS","C7Q_CTA","C7Q_IT","C7R_CFOP","C7R_CSTCOF","C7R_CSTPIS","C7R_CTA","C7R_IT","C7S_NUMPRO","C7T_CFOP",;
                    "C7T_CODOBS","C7T_CSTICM","C7U_CFOP","C7U_CODMOD","C7U_CODOBS","C7U_CST","C7U_CTA","C7X_CODMUN","C7X_UF","C7Z_CFOP",;
                    "C7Z_CSTCFS","C7Z_CSTPIS","C7Z_CTA","C7Z_IDMOD"}															
//
AjustaSX1()

Processa( bPrepReg  ,'', 'Preparando dependencias...' )
Processa( bPrepStru ,'', 'Preparando tabelas...' )

If FindFunction("TRepInUse") .And. TRepInUse()
	Processa( bPrepReg  ,'', 'Preparando dependencias...' )
	Processa( bPrepStru ,'', 'Preparando tabelas...' )
	Processa( bImprime , '' , 'Preparando ambiente...' )
	oReport:PrintDialog()
EndIf

Return    
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Monta regras das tabelas (Niveis)                          ∫±±
±±∫          ≥ aTabelas: Array com lista das tabelas                      ∫±±
±±∫Retorno   ≥ aRegra  : Array com regras das tabelas                     ∫±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MontaRegra(aTabelas)
Local aRegra := {}   
Local nCount,nTabelas
Local n1, n2, n3, n4

nTabelas := Len(aTabelas)
ProcRegua(nTabelas)	
For nCount:=1 To nTabelas 
	If aTabelas[nCount] == "C6O"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C1Z"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C1E"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
		aAdd( aRegra[ Len(aRegra) ],{"C1F"} )			//N2
	Endif
	If aTabelas[nCount] == "C1G"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
	Endif
	If aTabelas[nCount] == "C0Q"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
	Endif
	If aTabelas[nCount] == "C0R"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
		aAdd( aRegra[Len(aRegra)],{"C6Q"})			//N2
	Endif
	If aTabelas[nCount] == "C0W"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
	Endif
	If aTabelas[nCount] == "C2J"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
	Endif
	If aTabelas[nCount] == "C1H"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		aAdd( aRegra[Len(aRegra)],{"C1I"})			//N2
	EndIf	                          
	If aTabelas[nCount] == "C2K"
		aAdd( aRegra,{aTabelas[nCount]})		//N1
	Endif 
	If aTabelas[nCount] == "C1J"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		aAdd( aRegra[Len(aRegra)],{"C1K"})			//N2
	Endif 	
	If aTabelas[nCount] == "C1L"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		aAdd( aRegra[Len(aRegra)],{"C1M"})			//N2
	Endif                                        
	If aTabelas[nCount] == "C2L"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif	
	If aTabelas[nCount] == "C1N"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C1O"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C1P"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C20"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
   		aAdd( aRegra[n1],{"C7B"})      //N2
   		aAdd( aRegra[n1],{"C3A"})	    //N2
		aAdd( aRegra[n1],{"C3F"})	    //N2
		aAdd( aRegra[n1],{"C3G"})	    //N2
		aAdd( aRegra[n1],{"C3H"})	    //N2
		aAdd( aRegra[n1],{"C21"})	    //N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C22"})   //N3		
		aAdd( aRegra[n1][n2],{"C25"})   //N3
		aAdd( aRegra[n1][n2],{"C26"})   //N3
		aAdd( aRegra[n1][n2],{"C27"})   //N3
		aAdd( aRegra[n1][n2],{"C28"})   //N3
		aAdd( aRegra[n1],{"C29"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C2A"})   //N3
		aAdd( aRegra[n1],{"C2C"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C2D"})   //N3				
		aAdd( aRegra[n1],{"C23"})		//N2
		aAdd( aRegra[n1],{"C24"})		//N2
		aAdd( aRegra[n1],{"C2B"})		//N2
		aAdd( aRegra[n1],{"C2E"})		//N2
		aAdd( aRegra[n1],{"C2F"})		//N2
		aAdd( aRegra[n1],{"C2G"})		//N2
		aAdd( aRegra[n1],{"C2H"})		//N2
		aAdd( aRegra[n1],{"C2I"})		//N2
		aAdd( aRegra[n1],{"C30"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C31"})   //N3
		aAdd( aRegra[n1][n2],{"C32"})   //N3
		aAdd( aRegra[n1][n2],{"C33"})   //N3
		aAdd( aRegra[n1][n2],{"C34"})   //N3
		aAdd( aRegra[n1][n2],{"C35"})   //N3
		aAdd( aRegra[n1][n2],{"C36"})   //N3
		aAdd( aRegra[n1][n2],{"C37"})   //N3
		aAdd( aRegra[n1][n2],{"C38"})   //N3		
		aAdd( aRegra[n1][n2],{"C39"})   //N3				
	EndIf			
	If aTabelas[nCount] == "C3B"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C3C"})		//N2
	Endif
	If aTabelas[nCount] == "C2S"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C2X"})		//N2
		aAdd( aRegra[n1],{"C2Z"})		//N2
		aAdd( aRegra[n1],{"C2T"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C2U"})   //N3
		aAdd( aRegra[n1][n2],{"C2V"})   //N3
	Endif
	If aTabelas[nCount] == "C3J"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C3N"})		//N2
		aAdd( aRegra[n1],{"C3K"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C3L"})   //N3
		aAdd( aRegra[n1][n2],{"C3M"})   //N3
	EndIf		
	If aTabelas[nCount] == "C3S"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif	
	If aTabelas[nCount] == "C40"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C43"})		//N2
		aAdd( aRegra[n1],{"C44"})		//N2
		aAdd( aRegra[n1],{"C45"})		//N2
	EndIf	
	If aTabelas[nCount] == "C46"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C47"})		//N2
		aAdd( aRegra[n1],{"C48"})		//N2
		aAdd( aRegra[n1],{"C4C"})		//N2
	EndIf	
	If aTabelas[nCount] == "C49"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4A"})		//N2
	EndIf		               
	If aTabelas[nCount] == "C4B"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif	
	If aTabelas[nCount] == "C4E"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C4K"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif	
	If aTabelas[nCount] == "C2N"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C2O"})	    //N2
		aAdd( aRegra[n1],{"C2P"})	    //N2
	EndIf         
	If aTabelas[nCount] == "C4F"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4G"})	    //N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C4H"}) 	//N3		
	EndIf         
	If aTabelas[nCount] == "C4I"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4J"})	    	//N2
	EndIf
	If aTabelas[nCount] == "C4L"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4M"})		//N2
	EndIf	
	If aTabelas[nCount] == "C4N"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4O"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C4P"})   //N3
	EndIf	
	If aTabelas[nCount] == "C4Q"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C4R"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C4S"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C4T"})		//N3
		aAdd( aRegra[n1][n2],{"C4U"})     //N3
		n3 := Len(aRegra[n1][n2])
		aAdd( aRegra[n1][n2][n3],{"C4V"})	   //N4
	EndIf
	If aTabelas[nCount] == "C4X"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif   
	If aTabelas[nCount] == "C50"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C51"})		//N2
	EndIf	
	If aTabelas[nCount] == "C53"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C54"})		//N2
	EndIf
	If aTabelas[nCount] == "C55"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C56"})		//N2
		aAdd( aRegra[n1],{"C57"})		//N2
	EndIf
	If aTabelas[nCount] == "C58"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C59"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C5A"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C5B"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C5C"})		//N3
	EndIf
	If aTabelas[nCount] == "C5E"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C5F"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C5G"})		    //N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C6P"})		//N3
	EndIf
	If aTabelas[nCount] == "C5H"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C5I"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C5J"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C5K"})		//N2
		aAdd( aRegra[n1],{"C5L"})		//N2
	EndIf
	If aTabelas[nCount] == "C5M"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C5N"})		//N2
		aAdd( aRegra[n1],{"C5O"})		//N2
	EndIf
	If aTabelas[nCount] == "C5Q"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C5R"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C5U"})		//N3
		aAdd( aRegra[n1][n2],{"C5S"})		//N3
		n3 := Len(aRegra[n1][n2])
		aAdd( aRegra[n1][n2][n3],{"C5T"})	   //N4
	EndIf       
	If aTabelas[nCount] == "C5Z"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C6A"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C6B"})		//N2
	EndIf
	If aTabelas[nCount] == "C6E"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    
	If aTabelas[nCount] == "C6F"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C6L"})		//N2
		aAdd( aRegra[n1],{"C6G"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C7C"})		//N3   
		aAdd( aRegra[n1][n2],{"C7D"})		//N3   
		aAdd( aRegra[n1][n2],{"C7E"})		//N3   
		aAdd( aRegra[n1][n2],{"C7G"})		//N3   
		
		aAdd( aRegra[n1][n2],{"C6H"})		//N3 
		n3 := Len(aRegra[n1][n2])
		aAdd( aRegra[n1][n2][n3],{"C7F"})	   //N4  
		
		aAdd( aRegra[n1][n2],{"C6I"})		//N3
		n3 := Len(aRegra[n1][n2])
		aAdd( aRegra[n1][n2][n3],{"C6J"})	   //N4
		n4 := Len(aRegra[n1][n2][n3])
		aAdd( aRegra[n1][n2][n3][n4],{"C6K"})	   //N5
	EndIf        
	If aTabelas[nCount] == "C6M"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif    	               	
	If aTabelas[nCount] == "C6N"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif
	If aTabelas[nCount] == "C6Y"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif   

 	If aTabelas[nCount] == "C7H"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
	Endif            	
 	If aTabelas[nCount] == "C7I"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
  	  	aAdd( aRegra[n1],{"C7J"})		//N2
	  	aAdd( aRegra[n1],{"C7K"})		//N2
		aAdd( aRegra[n1],{"C7L"})		//N2      
	Endif                                         	
	If aTabelas[nCount] == "C7M"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C7N"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C7O"})		//N2
	Endif                                           
	If aTabelas[nCount] == "C7P"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
	 	aAdd( aRegra[n1],{"C7Q"})		//N2
	  	aAdd( aRegra[n1],{"C7R"})		//N2
	 	aAdd( aRegra[n1],{"C7S"})		//N2
	 	aAdd( aRegra[n1],{"C7T"})		//N2
	Endif                                 	
	If aTabelas[nCount] == "C7U"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C7V"})		//N2
		aAdd( aRegra[n1],{"C7X"})		//N2
	Endif
	If aTabelas[nCount] == "C7Z"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C70"})		//N2
	Endif
	If aTabelas[nCount] == "C71"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C72"})		//N2
	Endif
	If aTabelas[nCount] == "C73"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C74"})		//N2
		aAdd( aRegra[n1],{"C75"})		//N2
		aAdd( aRegra[n1],{"C76"})		//N2
	Endif
    If aTabelas[nCount] == "C77"
		aAdd( aRegra,{aTabelas[nCount]})	//N1
		n1 := Len(aRegra)
		aAdd( aRegra[n1],{"C78"})		//N2
		n2 := Len(aRegra[n1])
		aAdd( aRegra[n1][n2],{"C79"})		//N2
	Endif                                             
	                                                       
	IncProc()
Next nCount	
Return aRegra

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12       ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Recupera estrutura das tabelas                                 ∫±±
±±∫          ≥ aTabelas: Array com lista das tabelas                          ∫±±
±±∫          ≥ aRegra  : Array com regra das tabelas                          ∫±±
±±∫          ≥ 															      ∫±±
±±∫          ≥ aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][1]  = Campo   ∫±±
±±∫          ≥ aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][3]  = Tamanho ∫±±
±±∫          ≥ aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][Len]= Label   ∫±±
±±∫          ≥ 															      ∫±±
±±∫Retorno   ≥ aStru   : Array com estrutura das tabelas                      ∫±±
±±∫Uso       ≥ AP                                                             ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MontaStru(aTabelas,aRegra,aCamposF3) 
Local aStru    	 := {}
Local cAlias   	 := ""
Local nTabelas 	 := 0     
Local nCount   	 := 0
Local nStru		 := ""
Local aAcerto    := {} 
Local nTamStru	 := 0                         
Local nTemF3	 := 0
Local nPosReg	 := 0                                  
Local cCampoF3	 := ""

nTabelas := Len(aTabelas)
ProcRegua(nTabelas)	                                                    
dbSelectArea("SX3")
dbSetOrder(2)
For nCount := 1 To nTabelas
	cAlias	:=	aTabelas[nCount]
	If AliasIndic(cAlias)	
		dbSelectArea(cAlias)
		aAdd(aStru,{cAlias})
		aAdd(aStru[Len(aStru)],DBStruct())
		//Adiciona label e tamanho correto do campo para campos de Join   
		nTamStru := Len(aStru[Len(aStru)][Len(aStru[Len(aStru)])])
		For nStru := 1 To nTamStru //Insere Label do campo
		   //Retira  (Memo) da estrutura - Somente Nivel 0
		   nPosReg	:=	aScan(aRegra,{|aX| aX[1]==cAlias})		   
		   If (nStru <= nTamStru) .And. aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][2] == 'M' .And. nPosReg > 0
				aDel(aStru[Len(aStru)][Len(aStru[Len(aStru)])],nStru)
				aSize(aStru[Len(aStru)][Len(aStru[Len(aStru)])],Len(aStru[Len(aStru)][Len(aStru[Len(aStru)])])-1)			
				nTamStru := Len(aStru[Len(aStru)][Len(aStru[Len(aStru)])]) 		   
		   EndIf
		   If (nStru <= nTamStru) 
		   		aAdd(aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru],LabelCampo(aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][1]))
			  	// So altera tamanho e label de tabelas Nivel 1  
			  	// Nao pode ser campo de filial                                                             
			  	nTemF3 := aScan(aCamposF3,{|aX| aX==aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][1]})
			  	If  (nTemF3 > 0) .And. ;
			  		(At("_FILIAL",aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][1]) == 0) .And. ; 
			  		(At("_CODFIL",aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][1]) == 0) 
				  		cCampoF3:=aCamposF3[nTemF3]
				  		aAcerto := AcertaCampo(cCampoF3,;
				  			aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][3],;
				  				aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][Len(aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru])])
				   		aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][3] := aAcerto[1][1]                                               
				   		aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru][Len(aStru[Len(aStru)][Len(aStru[Len(aStru)])][nStru])] := aAcerto[1][2]
			   	EndIf	
		   EndIf
		Next nStru
		(cAlias)->(dbCloseArea())
	EndIf	
	IncProc()
Next nCount  
Return aStru

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Microsiga           ∫ Data ≥  11/06/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Acerta campos que possuem consulta F3	          		  ∫±±
±±∫          ≥ Nivel 1                                                    ∫±±
±±∫Params    ≥ cCampo  : Campo da tabela                                  ∫±±
±±∫          ≥ nTamF3  : Tamanho original                                 ∫±±
±±∫          ≥ cLabelF3: Titulo original                                  ∫±±
±±∫Eetorno   ≥ aAcerto : Array com tamanho/label do codigo correspondente ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function AcertaCampo(cCampo,nTamF3,cLabelF3,cOrigem)
Local nTam   	:= nTamF3
Local cLabel	:= cLabelF3
Local aAcerto 	:= {}
Local cCampoF3	:= "" // Campo F3 para posicionamento em SX3
Local cCampoCd	:= "" // Campo de codigo, a retornar quando usada a funcao BuscaCodigo
Local cCampoCod := "" // Campo de Codigo
Default cOrigem := "" // Campo de origem

//Procura F3 do campo
dbSelectArea("SX3")
dbSetOrder(2)                              
If MsSeek(cCampo) 
	cCampoF3 := Alltrim(SX3->X3_F3) + "_ID"
	cCampoCod:= Alltrim(SX3->X3_F3) + "_CODIGO"
	If Substr(cCampoF3,1,3) == "C0J"
  	  nTam   	:= 10
	  cLabel	:= "Cod. Ajuste"
	  cCampoCd  := "C0J_CODIGO"
	ElseIf Substr(cCampoF3,1,3) == "C1A"
  	  nTam   	:= 8
	  cLabel	:= "Cod. Ajuste ICM"
	  cCampoCd  := "C1A_CODIGO"
	Else
		//Posiciona no campo de codigo no X3
		dbSelectArea("SX3")
		dbSetOrder(2)        
		If MsSeek(cCampoCod)  
			nTam   	:= SX3->X3_TAMANHO
			cCampoCd:= Alltrim(SX3->X3_CAMPO)
		ElseIf MsSeek(cCampoF3)  
			//Muda o indice e pega o proximo, quando nao for codigo
			dbSetOrder(1)
			SX3->( dbSkip() )
			nTam   	:= SX3->X3_TAMANHO
			cCampoCd:= Alltrim(SX3->X3_CAMPO)			
	    EndIf
	EndIf    
EndIf    
aAdd(aAcerto,{nTam,cLabel,cCampoCd,Substr(cOrigem,1,3)+"->"+cOrigem})
Return aAcerto
                
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Rotina de definicao do relatorio                           ∫±±
±±∫          ≥ aRegra  : Array com as regras de cada tabela (Niveis)      ∫±±
±±∫          ≥ aStru   : Estrutura das tabelas                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function ReportDef( aRegra , aStru, aCamposF3 )
Local nCampos := 0
Local nI      := 0  
Local nX      := 0
Local nY      := 0
Local nZ      := 0
Local nW      := 0
Local nWi     := 0
Local nRegras := 0
Local nPos    := 0     
Local nPos1   := 0     
Local nPosReg := 0	
Local nPosReg2:= 0	
Local nPosReg3:= 0	
Local nPosReg4:= 0	
Local nPosReg5:= 0	
Local nRelac  := 0
Local nProcs  := 0
Local oReport         
Local cAlias  := ""     
Local cAlias2 := ""     
Local cAlias3 := ""     
Local cAlias4 := ""     
Local cAlias5 := ""     
Local cTabela := ""     
Local cCampo  := ""
Local cTipo	  := ""

Local aReg    := {}
Local aProcs  := {} //Indica quais tabelas ja estao com regras processadas
Local aRelac  := {}
Local aCampo  := {}                      
Local aCampo2 := {}                      

Local cAliasF3:= ""
Local nTemF3  := 0
Local cCampoF3:= ""            
Local cBuscaCd:= ""

Pergunte( "TAFR101" , .F. )

oReport	:=	TReport():New( "TAFR101" , "Relatorio conferencia de movimento" , "TAFR101" , { |oReport| PrintReport( oReport , aRegra , aStru ) } , "Relatorio conferencia de movimento" )
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

ProcRegua( Len( aStru ) )	

dbSelectArea("SX3")
dbSelectArea("SX2")
dbSetOrder(1)                         
dbSelectArea("SX9") 
SX9->(DbSetOrder (2))
//⁄ƒƒƒƒƒƒƒƒø
//| Monta  ≥
//¿ƒƒƒƒƒƒƒƒŸ
For nX := 1 To Len(aStru)
	If aScan(aProcs,{|aX| aX == aStru[nX][1]}) == 0 //Verifica se a regra nao foi processada
		cAlias		:=	aStru[nX][1]	
		cTabela 	:= 	NomeTabela(cAlias)		
		dbSelectArea(cAlias)
		If (nPosReg	:=	aScan(aRegra,{|aX| aX[1]==cAlias}))>0
			//Como o registro pai sempre sera um SELECT, e necessario inserir o X antes do alias
			//para que os relacionamentos sejam impressos corretamente
			aAdd( aReg, TRSection():New(oReport,OemToAnsi(cTabela),{"X" + cAlias},{"Periodo"},/*Campos do SX3*/,/*Campos do SIX*/))	//"Por Registro"
			aReg[Len(aReg)]:SetNoFilter({cAlias})				
		    aReg[Len(aReg)]:LHeaderVisible := .T.
			nPosPai	:=	Len(aReg)  	
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥PRIMEIRO NIVEL≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			aAdd( aProcs,cAlias)
			
			For nI := 1 To Len(aStru[nX][2])
		    	If  At("_ID",FieldName(nI)) == 0 
		    		nTam   :=	aStru[nX][2][nI][3]				    	
					cCampo := 	aStru[nX][2][nI][Len(aStru[nX][2][nI])]
					dbSelectArea(cAlias)
		    		nTemF3   := aScan(aCamposF3,{|aX| aX==FieldName(nI)})					    		
		    		If nTemF3 > 0
						cCampoF3 := aCamposF3[nTemF3]
						cBuscaCd := "BuscaCodigo(" + "'" +cCampoF3 + "'" + ",'X')"
												
						TRCell():New(aReg[Len(aReg)],FieldName(nI),"X" + cAlias,cCampo,PesqPict(cAlias,aStru[nX][2][nI][1]),nTam+5,/*lPixel*/,&("{|| " + cBuscaCd + "}"))						
//						aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.
		    		Else		    			

		    			TRCell():New(aReg[Len(aReg)],aStru[nX][2][nI][1],"X" + cAlias,cCampo,PesqPict (cAlias,aStru[nX][2][nI][1]),nTam+5,/*lPixel*/,&("{|| "+"X" + SubStr( aStru[nX][2][nI][1],1,3 )+"->"+aStru[nX][2][nI][1]+"}"))
//						aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.	    						    						    									    		
		    		EndIf
		    	EndIf	
			Next nI			
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥SEGUNDO NIVEL≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			If Len(aRegra[nPosReg])>1                        		
				For nY := 2 To Len(aRegra[nPosReg])
					cAlias2	:=	aRegra[nPosReg][nY][1]		
					cTabela :=  NomeTabela(cAlias2)	
					aAdd( aProcs,cAlias2)					
                    aRelac := MontaRX9(cAlias,cAlias2)
					dbSelectArea(cAlias2)
					nPosReg2 := aScan(aStru,{|aX| aX[1]==cAlias2})	
					aAdd( aReg, TRSection():New(aReg[nPosPai],OemToAnsi(cTabela),{cAlias2},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/))
					aReg[Len(aReg)]:NLEFTMARGIN := 2
					aReg[Len(aReg)]:LHeaderVisible := .T.
					nPosPai2:=	Len(aReg)	
					If nPosReg2 > 0
						For nI := 1 To Len(aStru[nPosReg2][2])
						   	nRelac	:= At(FieldName(nI),aRelac[1][2])
							cTipo	:= aStru[nPosReg2][2][nI][2]								
						   	//Campos relacionados com tabela pai,filial,campos memo nao sao mostrados
						   	If  nRelac == 0 .And. At("_FILIAL",FieldName(nI)) == 0 .And. At("_ID",FieldName(nI)) == 0 .And. cTipo<>"M"
						   		nTam	:=	aStru[nPosReg2][2][nI][3]		
					    		cCampo  :=  aStru[nPosReg2][2][nI][Len(aStru[nPosReg2][2][nI])]
								dbSelectArea(cAlias2)		                        
					    		nTemF3   := aScan(aCamposF3,{|aX| aX==FieldName(nI)})					    		
					    		If nTemF3 > 0
									cCampoF3 := aCamposF3[nTemF3]
									cBuscaCd := "BuscaCodigo(" + "'" +cCampoF3 + "'" + ")"
									TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias2,cCampo,PesqPict(cAlias2,aStru[nPosReg2][2][nI][1]),nTam+5,/*lPixel*/,&("{|| " + cBuscaCd + "}"))					    		
//    								aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.
					    		Else
					    			TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias2,cCampo,PesqPict(cAlias2,aStru[nPosReg2][2][nI][1]),nTam+5,/*lPixel*/,&("{|| "+SubStr( FieldName(nI),1,3 )+"->"+FieldName( nI )+"}"))
//									aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.					    			
					    		Endif
					    	EndIf	
						Next nI
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥TERCEIRO NIVEL≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						If Len(aRegra[nPosReg][nY])>1 
							For nZ := 2 To Len(aRegra[nPosReg][nY])
								cAlias3	:=	aRegra[nPosReg][nY][nZ][1]
								cTabela :=  NomeTabela(cAlias3)
								nPosReg3 := aScan(aStru,{|aX| aX[1]==cAlias3})	
								aAdd( aProcs,cAlias3)
                    			aRelac := MontaRX9(cAlias2,cAlias3)
								dbSelectArea(cAlias3)									
								aAdd( aReg, TRSection():New(aReg[nPosPai2],OemToAnsi(cTabela),{cAlias3},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/))
								aReg[Len(aReg)]:NLEFTMARGIN := 4
								aReg[Len(aReg)]:LHeaderVisible := .T.
								nPosPai3:=	Len(aReg)					
								If nPosReg3 > 0
									For nI := 1 To Len(aStru[nPosReg3][2])
									   	nRelac := At(FieldName(nI),aRelac[1][2])
										cTipo  := aStru[nPosReg3][2][nI][2]								
						   				//Campos relacionados com tabela pai,filial,campos memo nao sao mostrados
									   	If  nRelac == 0 .And. At("_FILIAL",FieldName(nI)) == 0.And. At("_ID",FieldName(nI)) == 0 .And. cTipo<>"M"
									    	nTam	:=	aStru[nPosReg3][2][nI][3]									    	
									    	cCampo  :=  aStru[nPosReg3][2][nI][Len(aStru[nPosReg3][2][nI])]
											dbSelectArea(cAlias3)
								    		nTemF3   := aScan(aCamposF3,{|aX| aX==FieldName(nI)})					    		
								    		If nTemF3 > 0
												cCampoF3 := aCamposF3[nTemF3]
												cBuscaCd := "BuscaCodigo(" + "'" +cCampoF3 + "'" + ")"
												TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias3,cCampo,PesqPict(cAlias3,aStru[nPosReg3][2][nI][1]),nTam+5,/*lPixel*/,&("{|| " + cBuscaCd + "}"))
//												aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.												
								    		Else
									    		TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias3,cCampo,PesqPict(cAlias3,aStru[nPosReg3][2][nI][1]),nTam+5,/*lPixel*/,&("{|| "+SubStr( FieldName(nI),1,3 )+"->"+FieldName( nI )+"}"))
//												aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.									    		
								    		Endif
									    EndIf	
									Next nI
									//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
									//≥QUARTO NIVEL  ≥
									//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
									If Len(aRegra[nPosReg][nY][nZ])>1 
										For nW := 2 To Len(aRegra[nPosReg][nY][nZ])
											cAlias4	 :=	aRegra[nPosReg][nY][nZ][nW][1]
											cTabela :=  NomeTabela(cAlias4)
											nPosReg4 := aScan(aStru,{|aX| aX[1]==cAlias4})	
											aAdd( aProcs,cAlias4)
                    						aRelac := MontaRX9(cAlias3,cAlias4)
											dbSelectArea(cAlias4)											
											aAdd( aReg, TRSection():New(aReg[nPosPai3],OemToAnsi(cTabela),{cAlias4},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/))
											aReg[Len(aReg)]:NLEFTMARGIN := 6							
											aReg[Len(aReg)]:LHeaderVisible := .T.
											nPosPai4:=	Len(aReg)					
											If nPosReg4 > 0
												For nI := 1 To Len(aStru[nPosReg4][2])
												   	nRelac := At(FieldName(nI),aRelac[1][2])
													cTipo  := aStru[nPosReg4][2][nI][2]								
						   							//Campos relacionados com tabela pai,filial,campos memo nao sao mostrados
												   	If  nRelac == 0 .And. At("_FILIAL",FieldName(nI)) == 0.And. At("_ID",FieldName(nI)) == 0 .And. cTipo<>"M"
												    	nTam	:=	aStru[nPosReg4][2][nI][3]												    	
												    	cCampo  :=  aStru[nPosReg4][2][nI][Len(aStru[nPosReg4][2][nI])]
														dbSelectArea(cAlias4)
											    		nTemF3   := aScan(aCamposF3,{|aX| aX==FieldName(nI)})					    		
											    		If nTemF3 > 0
															cCampoF3 := aCamposF3[nTemF3]
															cBuscaCd := "BuscaCodigo(" + "'" +cCampoF3 + "'" + ")"
															TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias4,cCampo,PesqPict(cAlias4,aStru[nPosReg4][2][nI][1]),nTam+5,/*lPixel*/,&("{|| " + cBuscaCd + "}"))											    		
//															aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.															
												    	Else
												    		TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias4,cCampo,PesqPict(cAlias4,aStru[nPosReg4][2][nI][1]),nTam+5,/*lPixel*/,&("{|| "+SubStr( FieldName(nI),1,3 )+"->"+FieldName( nI )+"}"))
//															aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.
														EndIf
													EndIf
												Next nI
												//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
												//≥QUINTO NIVEL  ≥
												//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
												If Len(aRegra[nPosReg][nY][nZ][nW])>1 
													For nWi := 2 To Len(aRegra[nPosReg][nY][nZ][nW])
														cAlias5	 :=	aRegra[nPosReg][nY][nZ][nW][nWi][1]
														cTabela :=  NomeTabela(cAlias5)
														nPosReg5 := aScan(aStru,{|aX| aX[1]==cAlias5})	
														aAdd( aProcs,cAlias5)
	                    								aRelac := MontaRX9(cAlias3,cAlias4)
														dbSelectArea(cAlias5)											
														aAdd( aReg, TRSection():New(aReg[nPosPai4],OemToAnsi(cTabela),{cAlias5},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/))
														aReg[Len(aReg)]:NLEFTMARGIN := 8							
														aReg[Len(aReg)]:LHeaderVisible := .T.
														If nPosReg5 > 0
															For nI := 1 To Len(aStru[nPosReg5][2])
													   			nRelac := At(FieldName(nI),aRelac[1][2])
																cTipo  := aStru[nPosReg5][2][nI][2]								
						   										//Campos relacionados com tabela pai,filial,campos memo nao sao mostrados
													   			If  nRelac == 0 .And. At("_FILIAL",FieldName(nI)) == 0 .And. At("_ID",FieldName(nI)) == 0 .And. cTipo<>"M"
														    		nTam	:=	aStru[nPosReg5][2][nI][3]												    	
														    		cCampo  :=  aStru[nPosReg5][2][nI][Len(aStru[nPosReg5][2][nI])]
																	dbSelectArea(cAlias5)
														    		nTemF3   := aScan(aCamposF3,{|aX| aX==FieldName(nI)})					    		
														    		If nTemF3 > 0
																		cCampoF3 := aCamposF3[nTemF3]
																		cBuscaCd := "BuscaCodigo(" + "'" +cCampoF3 + "'" + ")"
																		TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias5,cCampo,PesqPict(cAlias5,aStru[nPosReg5][2][nI][1]),nTam+5,/*lPixel*/,&("{|| " + cBuscaCd + "}"))											    		
//																		aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.
														    		Else
														    			TRCell():New(aReg[Len(aReg)],FieldName(nI),cAlias5,cCampo,PesqPict(cAlias5,aStru[nPosReg5][2][nI][1]),nTam+5,/*lPixel*/,&("{|| "+SubStr( FieldName(nI),1,3 )+"->"+FieldName( nI )+"}"))
//																		aReg[Len(aReg)]:ACELL[Len(aReg[Len(aReg)]:ACELL)]:LAUTOSIZE	:= .T.
                                                                	EndIf
																EndIf
															Next nI
														Else 
															Alert(STR0005 + cAlias5)
														EndIf	
					                                Next nWi
					                            EndIf    
					                        Else 
					                        	Alert(STR0004 + cAlias4)
					                        EndIf    
										Next nW											
									EndIf
								Else 
									Alert(STR0003 + cAlias3)
								EndIf	
							Next nZ	
						EndIf
					Else 
						Alert(STR0002 + cAlias2)
					EndIf	
				Next nY
			EndIf
		EndIf
	EndIf
	IncProc()
Next nX	
Return(oReport)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Rotina de impressao do relatorio                           ∫±±
±±∫          ≥ oReport : Objeto do relatorio                              ∫±±
±±∫          ≥ Regra   : Array com as regras de cada tabela (Niveis)      ∫±±
±±∫          ≥ aStru   : Estrutura das tabelas                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function PrintReport(oReport,aRegra,aStru)
Local	lQuery		:= .F.
Local	lPeriodo	:= .F.
Local	nX			:=	0
Local	nY			:=	0
Local	nZ			:=	0
Local	nW			:=	0		
Local	nWi			:=	0		
Local   n2			:=  0
Local   n3			:=  0
Local   n4			:=  0
Local   n5			:=  0
Local	nPosReg		:=	0
Local	nPosReg2	:=	0
Local	nPosReg3	:=	0       
Local	nPosReg4	:=	0       
Local	nPosReg5	:=	0     
Local   nCel		:=  0  
Local	cAlias		:=	""
Local	cAlias2		:=	""
Local	cAlias3		:=	""
Local	cAlias4		:=	""
Local	cAlias5		:=	""
Local	cRelation	:=  ""
Local	lFirst		:=	.T.
Local   aRelac      := {}  
Local	b2Relation	:=	{||}
Local	b2ParFilter	:=	{||}
Local	b3Relation	:=	{||}
Local	b3ParFilter	:=	{||}
Local	b4Relation	:=	{||}
Local	b4ParFilter	:=	{||}
Local	b5Relation	:=	{||}
Local	b5ParFilter	:=	{||}

oReport:SetMeter(Len(aStru))         
dbSelectArea("SX2") 
SX2->(DbSetOrder (1))
For nX := 1 To Len(aStru)	
	If oReport:Cancel()
		Exit
	EndIf
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥PRIMEIRO NIVEL≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ                                 
	cAlias	:=	aStru[nX][1] 
	cAlias2 := ""
	cAlias3 := ""
	cAlias4 := ""
	cAlias5  := ""
	dbSelectArea(cAlias)	
	If (nPosReg	:=	aScan(aRegra,{|aX| aX[1]==cAlias}))>0
		//Chama a query por TRB, senao, por query
		If cAlias $ 'C1GC0QC1JC1HC1LC1OC1P'
			GetQueryN1( cAlias,aStru )
			oReport:Section(nPosReg):SetLineStyle()
			oReport:Section(nPosReg):SetCols(9)			
		Else
			oReport:Section(nPosReg):BeginQuery()  
			oReport:Section(nPosReg):SetLineStyle()
			oReport:Section(nPosReg):SetCols(9)
			
			GetQueryN1( cAlias )
			oReport:Section(nPosReg):EndQuery()
		EndIf
		If Len(aRegra[nPosReg])>1
			For nY := 2 To Len(aRegra[nPosReg])
				//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒø
				//≥SEGUNDO NIVEL≥
				//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
				cAlias2	:=	aRegra[nPosReg][nY][1]	  
				aRelac	:=  MontaRelac(cAlias,cAlias2)
				dbSelectArea(cAlias2)
				//Monta relacionamento com 1o Nivel
				If Len(aRelac) <> 0					 
					aRelac[1][1]	:=  "X" + cAlias + "->(" + aRelac[1][1] + ")"                	
                	cRelation		:=	"{|| xFilial('"+cAlias2+"')+" + aRelac[1][1] + "}"				
					aRelac[1][2]	:=	cAlias2 + "->(" + cAlias2+"_FILIAL+"+aRelac[1][2] + ")"
					cFilter			:=	"{|| xFilial('"+cAlias2+"') + " + aRelac[1][1] + "=="+aRelac[1][2]+"}"
					b2Relation		:=	&(cRelation)					
					b2ParFilter		:=	&(cFilter)					
					oReport:Section(nPosReg):Section(nY-1):SetRelation(b2Relation,cAlias2,1,.T.)
					oReport:Section(nPosReg):Section(nY-1):SetParentFilter(b2ParFilter)   
					oReport:Section(nPosReg):Section(nY-1):SetLineStyle()
					oReport:Section(nPosReg):Section(nY-1):SetCols(9)
					
				Else 
					Alert(STR0001 + cAlias + "/" + cAlias2) 
				EndIf
				If Len(aRegra[nPosReg][nY])>1
					For nZ := 2 To Len(aRegra[nPosReg][nY])
						//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
						//≥TERCEIRO NIVEL≥
						//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
						cAlias3		:=	aRegra[nPosReg][nY][nZ][1]   
						aRelac      := 	MontaRelac(cAlias2,cAlias3)
						dbSelectArea(cAlias3)
						//Monta relacionamento com 2o Nivel
						If Len(aRelac) <> 0
		                	aRelac[1][1]	:=  cAlias2 + "->(" + aRelac[1][1] + ")"
		                	cRelation		:=	"{|| xFilial('"+cAlias3+"')+" + aRelac[1][1] + "}"				
							aRelac[1][2]	:=	cAlias3 + "->(" + cAlias3+"_FILIAL+"+aRelac[1][2] + ")"
							cFilter			:=	"{|| xFilial('"+cAlias3+"') + " + aRelac[1][1] + "=="+aRelac[1][2]+"}"
							b3Relation		:=	&(cRelation)					
							b3ParFilter		:=	&(cFilter)					
							oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):SetRelation(b3Relation,cAlias3,1,.T.)
							oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):SetParentFilter(b3ParFilter)  
							oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):SetLineStyle()
							oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):SetCols(9)
						Else 
							Alert(STR0001 + cAlias2 + "/" + cAlias3) 
						EndIf			
						If Len(aRegra[nPosReg][nY][nZ])>1
							For nW := 2 To Len(aRegra[nPosReg][nY][nZ])
								//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
								//|QUARTO NIVEL  ≥
								//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ									
								cAlias4		:= aRegra[nPosReg][nY][nZ][nW][1]
								aRelac      := MontaRelac(cAlias3,cAlias4)
								dbSelectArea(cAlias4)
								//Monta relacionamento com 3o Nivel
								If Len(aRelac) <> 0
				                	aRelac[1][1]	:=  cAlias3 + "->(" + aRelac[1][1] + ")"
				                	cRelation		:=	"{|| xFilial('"+cAlias4+"')+" + aRelac[1][1] + "}"				
									aRelac[1][2]	:=	cAlias4 + "->(" + cAlias4+"_FILIAL+"+aRelac[1][2] + ")"
									cFilter			:=	"{|| xFilial('"+cAlias4+"') + " + aRelac[1][1] + "=="+aRelac[1][2]+"}"
									b4Relation		:=	&(cRelation)					
									b4ParFilter		:=	&(cFilter)					
									oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):SetRelation(b4Relation,cAlias4,1,.T.)
									oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):SetParentFilter(b4ParFilter)         									
									oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):SetLineStyle()
									oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):SetCols(9)
								Else 
									Alert(STR0001 + cAlias3 + "/" + cAlias4) 
								EndIf																											
								If Len(aRegra[nPosReg][nY][nZ][Nw])>1
									For nWi := 2 To Len(aRegra[nPosReg][nY][nZ][nW])
										//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
										//|QUINTO NIVEL  ≥
										//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
										cAlias5		:= aRegra[nPosReg][nY][nZ][nW][nWi][1]
										aRelac      := MontaRelac(cAlias4,cAlias5)
										dbSelectArea(cAlias5)
										//Monta relacionamento com 4o Nivel
										If Len(aRelac) <> 0
						                	aRelac[1][1]	:=  cAlias4 + "->(" + aRelac[1][1] + ")"
						                	cRelation		:=	"{|| xFilial('"+cAlias5+"')+" + aRelac[1][1] + "}"				
											aRelac[1][2]	:=	cAlias5 + "->(" + cAlias5+"_FILIAL+"+aRelac[1][2] + ")"
											cFilter			:=	"{|| xFilial('"+cAlias5+"') + " + aRelac[1][1] + "=="+aRelac[1][2]+"}"
											b5Relation		:=	&(cRelation)					
											b5ParFilter		:=	&(cFilter)					
											oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):Section(nWi-1):SetRelation(b5Relation,cAlias5,1,.T.)
											oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):Section(nWi-1):SetParentFilter(b5ParFilter)
											oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):Section(nWi-1):SetLineStyle()
											oReport:Section(nPosReg):Section(nY-1):Section(nZ-1):Section(nW-1):Section(nWi-1):SetCols(9)
										Else 
											Alert(STR0001 + cAlias4 + "/" + cAlias5) 
										EndIf																		
								    Next nWi
								EndIf    
							Next nW
						EndIf											
					Next nZ
				EndIf
			Next nY
		EndIf
		oReport:Section(nPosReg):Print()
		oReport:IncMeter()
	EndIf
Next nX
If Select('XC1G') > 0
	XC1G->(DBCLOSEAREA())
EndIf
If Select('XC0Q') > 0
	XC0Q->(DBCLOSEAREA())
EndIf
If Select('XC1J') > 0
	XC1J->(DBCLOSEAREA())
EndIf
If Select('XC1H') > 0
	XC1H->(DBCLOSEAREA())
EndIf
If Select('XC1L') > 0
	XC1L->(DBCLOSEAREA())
EndIf
If Select('XC1O') > 0
	XC1O->(DBCLOSEAREA())
EndIf
If Select('XC1P') > 0
	XC1P->(DBCLOSEAREA())
EndIf
Return
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Recupera descricao da tabela                               ∫±±
±±∫          ≥ cAlias : Alias da tabela                                   ∫±±
±±∫Retorno   ≥ cTabela: Descricao da tabela                               ∫±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function NomeTabela(cAlias)
Local cTabela
If SX2->(MsSeek(cAlias))
	cTabela := X2Nome()
EndIf
Return cTabela

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Microsiga           ∫ Data ≥  11/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Busca codigo do ID correspondente                          ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥ cCampoRel	Campo de relacionamento F3                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function BuscaCodigo(cCampoRel,cAliasX)
Local cValor := "" 
Local cAlias	:= "" // Alias da tabela de busca do codigo
Local cCampo	:= "" // Campo da tabela de busca do codigo
Local cChave	:= "" // Chave da tabela de busca do codigo
Local cCampoF3	:= "" // Campo F3 para posicionamento em SX3
Local cExcecao  := ""
Local cCampoCod := "" // Campo de codigo em SX3
Default cAliasX	:= ""

//Procura F3 do campo
If (cCampoRel == "C5T_MODBC") .Or. (cCampoRel == "C35_MODBC")
    cExcecao := Substr(cCampoRel,1,3) + "->" + Substr(cCampoRel,1,3) + "_CODTRI"
	If &cExcecao $ '000002/000003/000017'
 		cAlias := "C04"
    ElseIf &cExcecao $ '000004'
      	cAlias := "C05"
    EndIf
EndIf     
If (cCampoRel == "C5T_CST") .Or. (cCampoRel == "C35_CST")
    cExcecao := Substr(cCampoRel,1,3) + "->" + Substr(cCampoRel,1,3) + "_CODTRI"
	If &cExcecao $ '000001/000016'
 		cAlias := "C0H"
    ElseIf &cExcecao $ '000002/000003/000004/000017'
      	cAlias := "C14"
	ElseIf &cExcecao $ '000005'
      	cAlias := "C15"
	ElseIf &cExcecao $ '000006/000007/000008/000009/000010/000011/000014/000015'
      	cAlias := "C17"
	EndIf		
EndIf
dbSelectArea("SX3")
dbSetOrder(2)
If (MsSeek(cCampoRel)) .Or. (cCampoRel == "C5T_CST") .Or. (cCampoRel = "C5T_MODBC")
	If cAlias == ""
		cAlias	 := Alltrim(SX3->X3_F3)
	EndIf
	cCampoF3 := cAlias + "_ID"
	cCampoCod:= cAlias + "_CODIGO"
	cChave	 := cAliasX + Substr(cCampoRel,1,3)+"->"+cCampoRel
	//Por padrao, o campo resultado deve ser _CODIGO
	cCampo  := Substr(cCampoF3,1,3) + "_CODIGO"
    //Se nao for, sera o campo posterior ao ID
	dbSelectArea(cAlias)
	If FieldPos(cCampo) == 0 
		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek(cCampoCod)  
			cCampo:= Alltrim(SX3->X3_CAMPO)
		ElseIf MsSeek(cCampoF3)  
			//Muda o indice e pega o proximo, que eh o codigo de fato
			dbSetOrder(1)
			SX3->( dbSkip() )
			cCampo:= Alltrim(SX3->X3_CAMPO)
	    EndIf
    	dbSelectArea(cAlias)
	ElseIf cAlias == 'C09'
		cCampo := cAlias + '_UF'
	EndIf
	If (cAlias $ 'C0WCOKC1AC0Q')
		dbSetOrder(4)
	ElseIf (cAlias $ 'C1H')
		dbSetOrder(5)
	ElseIf (cAlias $ 'C1U')
		dbSetOrder(5)
	Else             
		dbSetOrder(3)
	EndIf    
	If MsSeek(xFilial(cAlias)+&(cChave))
		cValor := &cCampo
	EndIf
EndIf
Return cValor

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Recupera descricao do campo da tabela                      ∫±±
±±∫          ≥ cCampo : Nome do campo                                     ∫±±
±±∫Retorno   ≥ cDCampo: Descricao do campo                                ∫±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function LabelCampo(cCampo)
Local cDCampo
	If SX3->(MsSeek(cCampo))
		cDCampo := X3Titulo()
	EndIf
Return cDCampo
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Recupera relacao entre tabelas da SX2                      ∫±±
±±∫          ≥ cTabPai   : Alias tabela pai                               ∫±±
±±∫          ≥ cTabFilho : Alias tabela filho                             ∫±±
±±∫Retorno   ≥ aRelac    : Array com relacionamento entre tabelas         ∫±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function MontaRelac(cTabPai,cTabFilho)
Local aRelac    	:= {}
Local cPai			:= ""
Local cFilho		:= ""     
Local aPai			:= {}
Local aFilho		:= {}
Local nPai			:= 0
Local nFilho		:= 0
                       
If SX2->(MsSeek (cTabPai, .T.))
    aPai	:= StrToArray( Alltrim(SX2->X2_UNICO) , "+" )	
    For nPai := 2 To Len(aPai)
    	cPai := cPai + aPai[nPai] 
    	If nPai < Len(aPai)
    		cPai := cPai + "+"
    	EndIf
    Next nPai
  	If SX2->(MsSeek (cTabFilho, .T.))
        aFilho := StrToArray( Alltrim(SX2->X2_UNICO) , "+" )
	    For nFilho := 2 To Len(aPai)
	    	If nFilho <= Len(aFilho)//  aFilho[nFilho]<>Nil
	    		cFilho := cFilho + aFilho[nFilho] 
	    		If nFilho < Len(aPai)
	    			cFilho := cFilho + Iif(nFilho<>Len(aFilho),"+","")
	    		EndIf
	    	EndIf	
	    Next nFilho
 	 	If cFilho <> ""
 	 		aAdd(aRelac,{cPai,cFilho})
 	 	EndIf	
  	EndIf	
EndIf
Return aRelac

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  05/09/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Recupera relacao entre tabelas da SX9                      ∫±±
±±∫          ≥ cTabPai   : Alias tabela pai                               ∫±±
±±∫          ≥ cTabFilho : Alias tabela filho                             ∫±±
±±∫Retorno   ≥ aRelac    : Array com relacionamento entre tabelas         ∫±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function MontaRX9(cTabPai,cTabFilho)
Local   aRelac	:= {}
Local   cPai 	:= ""
Local   cFilho	:= ""     

If SX9->(MsSeek(cTabFilho+cTabPai, .T.))  
  cPai := Alltrim(SX9->X9_EXPDOM)
  cFilho := Alltrim(SX9->X9_EXPCDOM)
  aAdd(aRelac,{cPai,cFilho})
EndIf
Return aRelac
                       
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  |Danilo L Zanaga     ∫ Data ≥  09/19/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Monta a query pai a ser executada para o relatorio         ∫±±
±±∫          ≥ de Acordo com o Alias da tabela a ser processada			  ∫±±
±±∫          ≥ cAlias	: Alias da tabela                                 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function GetQueryN1( cAlias,aStru )
Local	cQuery 		:= "X"+cAlias
Local   cQueryTMP	:= "Y"+cAlias
Local	dDataIni	:= ""
Local	dDataFin	:= ""                        
// Utilizado para a tabela C0R
Local cWhere 	 := " " 
Local cMes1		 := SubStr(DToC(MV_PAR01),4,2)
Local cAno1		 := SubStr(DToC(MV_PAR01),7,4)
Local cMes2		 := SubStr(DToC(MV_PAR02),4,2)
Local cAno2		 := SubStr(DToC(MV_PAR02),7,4)
Local nAnoPos	 := Val(cAno1)+1
Local cAnoPos	 := StrZero(nAnoPos,4)
Local nAnoAnt	 := Val(cAno2)-1
Local cAnoAnt	 := StrZero(nAnoAnt,4)
Local cPerSQL	 := ""
Local aStruTRB	 :=	{}
Default	aStru	 :=	{}

dDataIni	:= 	MV_PAR01
dDataFin	:= 	MV_PAR02 
dIniEmis	:= 	MV_PAR03
dFinEmis	:= 	MV_PAR04 

If cAlias == 'C1G'
	aStruTRB :=	CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C20% C20,%table:C22% C22,%table:C1G% C1G
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C22.C22_FILIAL = %xFilial:C22% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C1G.C1G_ID=C22.C22_NUMERO AND C20.C20_CHVNF=C22.C22_CHVNF AND C1G.%NotDel% AND C22.%NotDel%				
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP	
		SELECT C1G.*
		FROM %table:C3B% C3B,%table:C3C% C3C,%table:C1G% C1G 
		WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER<=%Exp:dDataFin% AND C1G.C1G_ID=C3C.C3C_NUMPRO 
			AND C3B.C3B_FILIAL = %xFilial:C3B% AND C3C.C3C_FILIAL = %xFilial:C3C% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C3C.%NotDel% AND C3B.%NotDel% AND C1G.%NotDel%   			
    EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP	
		SELECT C1G.*
		FROM %table:C40% C40,%table:C43% C43,%table:C1G% C1G 
		WHERE C40.C40_DTO>=%Exp:dDataIni% AND C40.C40_DTO<=%Exp:dDataFin% 
			AND C40.C40_FILIAL = %xFilial:C40% AND C43.C43_FILIAL = %xFilial:C43% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C1G.C1G_ID=C43.C43_NUMPRO AND C43.C43_ID=C40.C40_ID AND C40.%NotDel% AND C43.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C2S% C2S,%table:C2Z% C2Z,%table:C1G% C1G 
		WHERE C2S.C2S_DTINI>=%Exp:dDataIni% AND C2S.C2S_DTFIN<=%Exp:dDataFin% AND C1G.C1G_ID=C2Z.C2Z_NRPROC 
			AND C2S.C2S_FILIAL = %xFilial:C2S% AND C2Z.C2Z_FILIAL = %xFilial:C2Z% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C2S_ID=C2Z_ID AND C2Z.%NotDel% AND C2S.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C4J% C4J,%table:C4I% C4I,%table:C1G% C1G 
		WHERE C4I.C4I_PERIOD>=%Exp:dDataIni% AND C4I.C4I_PERIOD<=%Exp:dDataFin% AND C1G.C1G_ID=C4J.C4J_NUMPRO AND C4J.C4J_ID=C4I.C4I_ID 
			AND C4J.C4J_FILIAL = %xFilial:C4J% AND C4I.C4I_FILIAL = %xFilial:C4I% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C4J.%NotDel% AND C4I.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C4M% C4M,%table:C4L% C4L,%table:C1G% C1G 
		WHERE C4L.C4L_PERIOD>=%Exp:dDataIni% AND C4L.C4L_PERIOD<=%Exp:dDataFin% AND C1G.C1G_ID=C4M.C4M_NUMPRO AND C4M.C4M_ID=C4L.C4L_ID 
			AND C4M.C4M_FILIAL = %xFilial:C4M% AND C4L.C4L_FILIAL = %xFilial:C4L% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C4M.%NotDel% AND C4L.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C54% C54,%table:C53% C53,%table:C1G% C1G 
		WHERE C53.C53_PERIOD>=%Exp:dDataIni% AND C53.C53_PERIOD<=%Exp:dDataFin% AND C1G.C1G_ID=C54.C54_NUMPRO AND C54.C54_ID=C53.C53_ID 
			AND C54.C54_FILIAL = %xFilial:C54% AND C53.C53_FILIAL = %xFilial:C53% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C54.%NotDel% AND C53.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C5M% C5M,%table:C5O% C5O,%table:C1G% C1G 
		WHERE C5M.C5M_DTINI>=%Exp:dDataIni% AND C5M.C5M_DTFIM<=%Exp:dDataFin% 
			AND C5M.C5M_FILIAL = %xFilial:C5M% AND C5O.C5O_FILIAL = %xFilial:C5O% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C1G.C1G_ID=C5O.C5O_NUMPRO AND C5M.C5M_ID=C5O.C5O_ID AND C5M.%NotDel% AND C5O.%NotDel% AND C1G.%NotDel%   			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1G.*
		FROM %table:C5U% C5U,%table:C5R% C5R,%table:C1G% C1G 
		WHERE C5R.C5R_DTDOC>=%Exp:dDataIni% AND C5R.C5R_DTDOC<=%Exp:dDataFin% 
			AND C5U.C5U_FILIAL = %xFilial:C5U% AND C5R.C5R_FILIAL = %xFilial:C5R% AND C1G.C1G_FILIAL = %xFilial:C1G%
			AND C1G.C1G_ID=C5U.C5U_NUMERO AND C5R.C5R_ID=C5U.C5U_ID AND C5U.%NotDel% AND C5R.%NotDel% AND C1G.%NotDel%   								
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)	
EndIf
If cAlias == 'C0Q'         
	aStruTRB :=	CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C0Q.*
		FROM %table:C20% C20,%table:C2B% C2B,%table:C0Q% C0Q,%table:C09% C09,%table:C07% C07 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C2B.C2B_CHVNF AND C2B.C2B_CODVEI=C0Q.C0Q_CODIGO AND C0Q.%NotDel% AND C2B.%NotDel%
			AND C20.C20_FILIAL = %xFilial:C20% AND	C2B.C2B_FILIAL = %xFilial:C2B%	AND C09.C09_FILIAL = %xFilial:C09% AND C07.C07_FILIAL = %xFilial:C07%
			AND C0Q.C0Q_FILIAL = %xFilial:C0Q%
			AND C0Q.C0Q_UF = C09.C09_ID AND C0Q.C0Q_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C0Q.*
 		FROM %table:C20% C20,%table:C39% C39,%table:C0Q% C0Q,%table:C09% C09,%table:C07% C07 
 		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C39.C39_CHVNF AND C39.C39_CODVEI=C0Q.C0Q_CODIGO AND C0Q.%NotDel% AND C39.%NotDel%
			AND C20.C20_FILIAL = %xFilial:C20% AND	C39.C39_FILIAL = %xFilial:C39%	AND C09.C09_FILIAL = %xFilial:C09% AND C07.C07_FILIAL = %xFilial:C07%
			AND C0Q.C0Q_FILIAL = %xFilial:C0Q%
			AND C0Q.C0Q_UF = C09.C09_ID AND C0Q.C0Q_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C0Q.*
 		FROM %table:C20% C20,%table:C3F% C3F,%table:C0Q% C0Q,%table:C09% C09,%table:C07% C07 
 		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C3F.C3F_CHVNF AND C3F.C3F_CODVEI=C0Q.C0Q_CODIGO AND C0Q.%NotDel% AND C3F.%NotDel%
			AND C20.C20_FILIAL = %xFilial:C20% AND	C3F.C3F_FILIAL = %xFilial:C3F%	AND C09.C09_FILIAL = %xFilial:C09% AND C07.C07_FILIAL = %xFilial:C07%
			AND C0Q.C0Q_FILIAL = %xFilial:C0Q%
			AND C0Q.C0Q_UF = C09.C09_ID AND C0Q.C0Q_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C0Q.*
		FROM %table:C20% C20,%table:C3G% C3G,%table:C0Q% C0Q,%table:C09% C09,%table:C07% C07 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C3G.C3G_CHVNF 
			AND C20.C20_FILIAL = %xFilial:C20% AND	C3G.C3G_FILIAL = %xFilial:C3G%	AND C09.C09_FILIAL = %xFilial:C09% AND C07.C07_FILIAL = %xFilial:C07%
			AND C0Q.C0Q_FILIAL = %xFilial:C0Q%
 			AND C3G.C3G_CODVEI=C0Q.C0Q_CODIGO AND C0Q.%NotDel% AND C3G.%NotDel%
			AND C0Q.C0Q_UF = C09.C09_ID AND C0Q.C0Q_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C0Q.*
		FROM %table:C20% C20,%table:C3H% C3H,%table:C0Q% C0Q,%table:C09% C09,%table:C07% C07 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C3H.C3H_CHVNF AND C3H.C3H_CODVEI=C0Q.C0Q_CODIGO AND C0Q.%NotDel% AND C3H.%NotDel%
			AND C20.C20_FILIAL = %xFilial:C20% AND	C3H.C3H_FILIAL = %xFilial:C3H%	AND C09.C09_FILIAL = %xFilial:C09% AND C07.C07_FILIAL = %xFilial:C07%
			AND C0Q.C0Q_FILIAL = %xFilial:C0Q%
			AND C0Q.C0Q_UF = C09.C09_ID AND C0Q.C0Q_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf
If cAlias == 'C0R' 
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥MONTAGEM DO PERIODO ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cAno2 > cAno1
		// Se o ano final e menor que o inicial, deve quebrar o primeiro periodo 
		If cMes1 < '12'
			cPerSQL :=	" AND ((Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +; 
	    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
	    	cPerSQL += "  AND (Substring(C0R.C0R_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C0R.C0R_PERIOD,3,4)<='" + cAnoAnt + "'" +;
	    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
		Else
			cPerSQL :=	"  AND ((Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +; 
	    				"  AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)='12')"
	    	cPerSQL += "  AND (Substring(C0R.C0R_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C0R.C0R_PERIOD,3,4)<='" + cAnoAnt + "'" +;
	    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
		EndIf	
		cPerSQL +=	" OR (Substring(C0R.C0R_PERIOD,3,4)='" + cAno2 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='01'" +; 
					" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno2  + "' AND Substring(C0R.C0R_PERIOD,1,2)<='" + cMes2 + "'))"		
	ElseIf cAno2 == cAno1
		cPerSQL +=	" AND (Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +;
					" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)<='"  + cMes2 + "')"		
	EndIf
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Filtro pela Filial ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cWhere := "%C0R.C0R_FILIAL = '" + xFilial("C0R") + "' "
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Filtro pelo periodo ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	cWhere += cPerSQL
	cWhere += " AND C0R.D_E_L_E_T_ = ''%" 
	BeginSql Alias cQuery		
		SELECT C0R.*
		FROM %table:C0R% C0R
		WHERE %Exp:cWhere%
	EndSQL
EndIf           
If cAlias == 'C0T' 
	BeginSql Alias cQuery		
		SELECT C0T.*
		FROM %table:C0T% C0T, %table:C20% C20
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C0T.C0T_FILIAL = %xFilial:C0T%   
			AND C20.%NotDel% C20.C20_AIDF=C0T.C0T_ID AND C0T.%NotDel% 
	EndSQL
EndIf
If cAlias == 'C0W' 
	BeginSql Alias cQuery		
		SELECT C0W.* 
		FROM %table:C20% C20,%table:C27% C27,%table:C0W% C0W 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C27.C27_FILIAL = %xFilial:C27% AND C0W.C0W_FILIAL = %xFilial:C0W%   	
			AND C20.%NotDel% AND C20.C20_CHVNF=C27.C27_CHVNF AND C27.C27_CODECF=C0W.C0W_ID AND C0W.%NotDel% AND C27.%NotDel%
		UNION
		SELECT C0W.* 
		FROM %table:C5Q% C5Q,%table:C5S% C5S,%table:C0W% C0W 
		WHERE C5S.C5S_DTDOC>=%Exp:dDataIni% AND C5S.C5S_DTDOC<=%Exp:dDataFin% AND C5Q.%NotDel% 
			AND C5Q.C5Q_FILIAL = %xFilial:C5Q% AND C5S.C5S_FILIAL = %xFilial:C5S% AND C0W.C0W_FILIAL = %xFilial:C0W%   	
			AND C5S.%NotDel%  AND C5Q.C5Q_MODSAT=C0W.C0W_ID AND C5Q.C5Q_ID=C5S.C5S_ID AND C0W.%NotDel% 
		UNION
		SELECT C0W.* 
		FROM %table:C6F% C6F,%table:C6G% C6G,%table:C0W% C0W 
		WHERE C6G.C6G_DTMOV>=%Exp:dDataIni% AND C6G.C6G_DTMOV<=%Exp:dDataFin% AND C6F.C6F_ID=C6G.C6G_ID 
			AND C6F.C6F_FILIAL = %xFilial:C6F% AND C6G.C6G_FILIAL = %xFilial:C6G% AND C0W.C0W_FILIAL = %xFilial:C0W%   	
			AND C6G.%NotDel% AND C6F.%NotDel% AND C6F.C6F_CODECF=C0W.C0W_ID AND C0W.%NotDel% 
	EndSQL
 EndIf           
If cAlias == 'C1J'     
	aStruTRB := CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1J.*
		FROM %table:C20% C20,%table:C30% C30,%table:C1J% C1J 
		WHERE C20.C20_DTES>=%Exp:dDataIni% 
			AND C20.C20_DTES<=%Exp:dDataFin% AND C20.%NotDel% AND C20.C20_CHVNF=C30.C30_CHVNF AND C30.C30_UM=C1J.C1J_ID AND C1J.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C30.C30_FILIAL = %xFilial:C30% AND C1J.C1J_FILIAL = %xFilial:C1J%
			AND C30.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1J.*
		FROM %table:C4F% C4F,%table:C4H% C4H,%table:C1J% C1J 
		WHERE C4F.C4F_DTDE>=%Exp:dDataIni% 
			AND C4F.C4F_FILIAL = %xFilial:C4F% AND C4H.C4H_FILIAL = %xFilial:C4H% AND C1J.C1J_FILIAL = %xFilial:C1J%
			AND C4F.C4F_DTDE>=%Exp:dDataFin% AND C4F.C4F_DTDE<=%Exp:dDataFin% AND C4F.%NotDel% AND C4H.C4H_ID=C4F.C4F_ID AND C4H.C4H_UNID=C1J.C1J_ID AND C1J.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1J.*
		FROM %table:C5A% C5A,%table:C5B% C5B,%table:C1J% C1J 
		WHERE C5A.C5A_DTINV>=%Exp:dDataIni% AND C5A.C5A_DTINV<=%Exp:dDataFin% AND C5A.%NotDel% AND C5A.C5A_ID=C5B.C5B_ID 
			AND C5A.C5A_FILIAL = %xFilial:C5A% AND C5B.C5B_FILIAL = %xFilial:C5B% AND C1J.C1J_FILIAL = %xFilial:C1J%
			AND C5B.C5B_UNID=C1J.C1J_ID AND C1J.%NotDel% AND C5B.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1J.*
		FROM %table:C5Q% C5Q,%table:C5S% C5S,%table:C1L% C1L, %table:C1J% C1J 
		WHERE C5S.C5S_DTDOC>=%Exp:dDataIni% AND C5S.C5S_DTDOC<=%Exp:dDataFin% AND C5Q.%NotDel% AND C5Q.C5Q_ID=C5S.C5S_ID AND C5S.C5S_CODIGO=C1L.C1L_ID
			AND  C5Q.C5Q_FILIAL = %xFilial:C5Q% AND C5S.C5S_FILIAL = %xFilial:C5S% AND C1J.C1J_FILIAL = %xFilial:C1J%
			AND  C1J.C1J_ID=C1L.C1L_UM AND C1J.%NotDel% AND C5S.%NotDel% AND C1L.%NotDel%			
	EndSQL		
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf
If cAlias == 'C1H'
	aStruTRB := CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H%
			AND C20.C20_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%AND C08.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C24% C24,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C24.C24_FILIAL = %xFilial:C24% 
			AND C20.C20_CHVNF=C24.C24_CHVNF AND C24.C24_PAREMI=C1H.C1H_ID AND C24.C24_PARTOM=C1H.C1H_ID 
			AND C1H.%NotDel% AND C24.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C26% C26,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
			WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C26.C26_FILIAL = %xFilial:C26% 
			AND C20.C20_CHVNF=C26.C26_CHVNF AND C26.C26_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C26.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C28% C28,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C28.C28_FILIAL = %xFilial:C28% 
			AND C20.C20_CHVNF=C28.C28_CHVNF AND C28.C28_PARCOL=C1H.C1H_ID AND C28.C28_PARENT=C1H.C1H_ID 
			AND C1H.%NotDel% AND C28.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C2V% C2V,%table:C2S% C2S,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C2S.C2S_DTINI>=%Exp:dDataIni% AND C2S.C2S_DTFIN<=%Exp:dDataFin% AND C2V.C2V_ID=C2S.C2S_ID 
			AND C2V.C2V_FILIAL = %xFilial:C2V% AND C2S.C2S_FILIAL = %xFilial:C2S% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C2S.C2S_FILIAL = %xFilial:C2S% 
			AND C2V.C2V_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C2S.%NotDel% AND C2V.%NotDel% 
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C32% C32,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C32.C32_CHVNF 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C32.C32_FILIAL = %xFilial:C32% 
			AND C32.C32_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C32.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C37% C37,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C37.C37_CHVNF 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C37.C37_FILIAL = %xFilial:C37% 
			AND C37.C37_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C37.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C38% C38,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C38.C38_FILIAL = %xFilial:C38% 
			AND C20.%NotDel% AND C20.C20_CHVNF=C38.C38_CHVNF AND C38.C38_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C38.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C3A% C3A,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C3A.C3A_FILIAL = %xFilial:C3A% 
			AND C20.C20_CHVNF=C3A.C3A_CHVNF AND C3A.C3A_CPARCO=C1H.C1H_ID AND C3A.C3A_CPARDE=C1H.C1H_ID 
			AND C3A.C3A_CPAREN=C1H.C1H_ID AND C3A.C3A_CPARRE=C1H.C1H_ID AND C1H.%NotDel% AND C3A.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C3B% C3B,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER<=%Exp:dDataFin% AND C3B.%NotDel% 
			AND C3B.C3B_FILIAL = %xFilial:C3B% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C3B.C3B_FILIAL = %xFilial:C3B% 
			AND C3B.C3B_CODPAR=C1H.C1H_ID AND C1H.%NotDel% 
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C3F% C3F,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C20.C20_CHVNF=C3F.C3F_CHVNF 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C3F.C3F_FILIAL = %xFilial:C3F% 
			AND C3F.C3F_CPARCO=C1H.C1H_ID AND C3F.C3F_CPARRE=C1H.C1H_ID AND C1H.%NotDel% AND C3F.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel%  AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C20% C20,%table:C3G% C3G,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08  
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C3G.C3G_FILIAL = %xFilial:C3G% 
			AND C20.%NotDel% AND C20.C20_CHVNF=C3G.C3G_CHVNF AND C3G.C3G_CPARCO=C1H.C1H_ID AND C3G.C3G_CPARCO=C1H.C1H_ID 
			AND C1H.%NotDel% AND C3G.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C3J% C3J,%table:C3M% C3M,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08
		WHERE C3J.C3J_DTINI>=%Exp:dDataIni% AND C3J.C3J_DTFIN<=%Exp:dDataFin% AND C3J.%NotDel% 
			AND C3J.C3J_FILIAL = %xFilial:C3J% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C3M.C3M_FILIAL = %xFilial:C3M% 
			AND C3J.C3J_ID=C3M.C3M_ID AND C3M.C3M_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C3M.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C4F% C4F,%table:C4H% C4H,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08
		WHERE C4F.C4F_DTDE>=%Exp:dDataIni% AND C4F.C4F_DTDE<=%Exp:dDataFin% AND C4F.%NotDel% AND C4H.C4H_ID=C4F.C4F_ID 
			AND C4F.C4F_FILIAL = %xFilial:C4F% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C4H.C4H_FILIAL = %xFilial:C4H% 
			AND C4H.C4H_CODPAR=C1H.C1H_ID AND C1H.%NotDel% AND C4H.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C4U% C4U,%table:C4S% C4S,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08   
		WHERE C4S.C4S_DTMOV>=%Exp:dDataIni% AND C4S.C4S_DTMOV<=%Exp:dDataFin% AND C4U.C4U_CODPAR=C1H.C1H_ID AND C4U.C4U_ID=C4S.C4S_ID 
			AND C4U.C4U_FILIAL = %xFilial:C4U% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% AND C4S.C4S_FILIAL = %xFilial:C4S% 
			AND C1H.%NotDel% AND C4S.%NotDel% AND C4U.%NotDel%
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1H.*
		FROM %table:C59% C59,%table:C1H% C1H,%table:C09% C09,%table:C07% C07,%table:C06% C06,%table:C08% C08   
		WHERE C59.C59_PERIOD>=%Exp:dDataIni%  AND C59.C59_PERIOD<=%Exp:dDataFin% AND C59.%NotDel% 
			AND C59.C59_FILIAL = %xFilial:C59% AND C06.C06_FILIAL = %xFilial:C06% AND C07.C07_FILIAL = %xFilial:C07%
			AND C08.C08_FILIAL = %xFilial:C08% AND C09.C09_FILIAL = %xFilial:C09% AND C1H.C1H_FILIAL = %xFilial:C1H% 
			AND C59.C59_CODPAR=C1H.C1H_ID AND C1H.%NotDel% 
			AND C1H.C1H_UF = C09.C09_ID AND C1H.C1H_CODMUN = C07.C07_ID AND C09.%NotDel% AND C07.%NotDel%
			AND C1H.C1H_TPLOGR=C06.C06_ID AND C06.%NotDel% AND C1H.C1H_CODPAI=C08.C08_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf	
If cAlias == 'C1L'  
	aStruTRB := CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C20% C20,%table:C2D% C2D,%table:C1L% C1L
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C2D.C2D_FILIAL = %xFilial:C2D% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C20.%NotDel% AND C20.C20_CHVNF=C2D.C2D_CHVNF AND C2D.C2D_CODITE=C1L.C1L_ID AND C1L.%NotDel% AND C2D.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C2S% C2S,%table:C2V% C2V,%table:C1L% C1L
		WHERE C2S.C2S_DTINI>=%Exp:dDataIni% AND C2S.C2S_DTFIN<=%Exp:dDataFin% 
			AND C2S.C2S_FILIAL = %xFilial:C2S% AND C2V.C2V_FILIAL = %xFilial:C2V% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C2S.%NotDel% AND C2S.C2S_ID=C2V.C2V_ID AND C2V.C2V_CODITE=C1L.C1L_ID AND C1L.%NotDel% AND C2V.%NotDel% 				
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C20% C20,%table:C30% C30,%table:C1L% C1L
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C30.C30_FILIAL = %xFilial:C30% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C20.%NotDel% AND C20.C20_CHVNF=C30.C30_CHVNF AND C30.C30_CODITE=C1L.C1L_ID AND C1L.%NotDel% AND C30.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C3B% C3B,%table:C1L% C1L 
		WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER<=%Exp:dDataFin% 
			AND C3B.C3B_FILIAL = %xFilial:C3B% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C3B.%NotDel% AND C3B.C3B_CODITE=C1L.C1L_ID AND C1L.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C4F% C4F,%table:C4G% C4G,%table:C1L% C1L
		WHERE C4F.C4F_DTDE>=%Exp:dDataIni% AND C4F.C4F_DTDE<=%Exp:dDataFin% 
			AND C4F.C4F_FILIAL = %xFilial:C4F% AND C4G.C4G_FILIAL = %xFilial:C4G% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C4F.%NotDel% AND C4G.C4G_ID=C4F.C4F_ID AND C4G.C4G_CODITE=C1L.C1L_ID AND C1L.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C4N% C4N,%table:C1L% C1L
		WHERE C4N.C4N_DTFECH>=%Exp:dDataIni% AND C4N.C4N_DTFECH<=%Exp:dDataFin% 
			AND C4N.C4N_FILIAL = %xFilial:C4N% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C4N.%NotDel% AND C4N.C4N_CODITE=C1L.C1L_ID AND C1L.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C4R% C4R,%table:C4V% C4V,%table:C1L% C1L 
		WHERE C4V.C4V_DTMOV>=%Exp:dDataIni% AND C4V.C4V_DTMOV<=%Exp:dDataFin% 
			AND C4R.C4R_FILIAL = %xFilial:C4R% AND C4V.C4V_FILIAL = %xFilial:C4V% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C4R.%NotDel% AND  C4R.C4R_ID=C4V.C4V_ID AND C4V.C4V_CODITE=C1L.C1L_ID AND C1L.%NotDel% AND C4V.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C5A% C5A,%table:C5B% C5B,%table:C1L% C1L
		WHERE C5A.C5A_DTINV>=%Exp:dDataIni% AND C5A.C5A_DTINV<=%Exp:dDataFin%  
			AND C5A.C5A_FILIAL = %xFilial:C5A% AND C5B.C5B_FILIAL = %xFilial:C5B% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C5A.%NotDel% AND  C5A.C5A_ID=C5B.C5B_ID AND C5B.C5B_CODITE=C1L.C1L_ID AND C1L.%NotDel% AND C5B.%NotDel% 				
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1L.*
		FROM %table:C5Q% C5Q,%table:C5S% C5S,%table:C1L% C1L 
		WHERE C5S.C5S_DTDOC>=%Exp:dDataIni% AND C5S.C5S_DTDOC<=%Exp:dDataFin%  
			AND C5S.C5S_FILIAL = %xFilial:C5S% AND C5Q.C5Q_FILIAL = %xFilial:C5Q% AND C1L.C1L_FILIAL = %xFilial:C1L%
			AND C5Q.%NotDel% AND  C5S.C5S_ID=C5Q.C5Q_ID AND C5S.C5S_CODIGO=C1L.C1L_ID AND C1L.%NotDel% AND C5S.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf	
If cAlias == 'C1N' 
	BeginSql Alias cQuery	
		SELECT C1N.* 
		FROM %table:C20% C20,%table:C30% C30,%table:C1N% C1N 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL=%xFilial:C20% AND C30.C30_FILIAL=%xFilial:C30% AND C1N.C1N_FILIAL=%xFilial:C1N% 
			AND C20.C20_CHVNF=C30.C30_CHVNF AND C30.C30_NATOPE=C1N.C1N_CODNAT AND C1N.%NotDel% AND C30.%NotDel%
		UNION
		SELECT C1N.* 
		FROM %table:C6M% C6M,%table:C1N% C1N 
		WHERE C6M.C6M_PERIOD>=%Exp:dDataIni% AND C6M.C6M_PERIOD<=%Exp:dDataFin% 
			AND C6M.C6M_FILIAL=%xFilial:C6M% AND C1N.C1N_FILIAL=%xFilial:C1N% 
			AND C6M.%NotDel% AND C6M.C6M_NATOPE=C1N.C1N_CODNAT AND C1N.%NotDel% 					
	EndSQL
EndIf
If cAlias == 'C1O' 
	aStruTRB := CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C20% C20,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL = %xFilial:C20% AND C2R.C2R_FILIAL = %xFilial:C2R% AND C1O.C1O_FILIAL = %xFilial:C1O% 		
			AND C20.C20_CODCTA=C1O.C1O_ID AND C1O.%NotDel% AND C2R.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C20% C20,%table:C30% C30,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
			AND C20.C20_FILIAL = %xFilial:C20% AND C30.C30_FILIAL = %xFilial:C30% AND C2R.C2R_FILIAL = %xFilial:C2R% AND C1O.C1O_FILIAL = %xFilial:C1O% 		
			AND C20.C20_CHVNF=C30.C30_CHVNF AND C30.C30_CTACTB=C1O.C1O_ID AND C1O.%NotDel% AND C30.%NotDel% AND C2R.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C3B% C3B,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER<=%Exp:dDataFin% AND C3B.%NotDel% 
			AND C3B.C3B_FILIAL=%xFilial:C3B% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C3B.C3B_CODCTA=C1O.C1O_ID AND C2R.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C5A% C5A,%table:C5B% C5B,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C5A.C5A_DTINV>=%Exp:dDataIni% AND C5A.C5A_DTINV<=%Exp:dDataFin% AND C5A.%NotDel% 
			AND C5A.C5A_FILIAL=%xFilial:C5A% AND C5B.C5B_FILIAL=%xFilial:C5B% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C5B.C5B_CODCTA=C1O.C1O_ID AND C5B.%NotDel% AND C2R.%NotDel%AND C1O.C1O_CODNAT = C2R.C2R_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C5F% C5F,%table:C5G% C5G,%table:C2R% C2R,%table:C1O% C1O 
		WHERE C5F.C5F_PERAPR>=%Exp:dDataIni% AND C5F.C5F_PERAPR<=%Exp:dDataFin% 
			AND C5F.C5F_FILIAL=%xFilial:C5F% AND C5G.C5G_FILIAL=%xFilial:C5G% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C5F.%NotDel% AND C5F.C5F_ID=C5G.C5G_ID AND C1O.C1O_CODNAT = C2R.C2R_ID
			AND C5G.C5G_CODCTA=C1O.C1O_ID AND C5G.%NotDel% AND C1O.%NotDel% AND C2R.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C5J% C5J,%table:C5K% C5K,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C5J.C5J_PERMOV>=%Exp:dDataIni% AND C5J.C5J_PERMOV<=%Exp:dDataFin% 
			AND C5J.C5J_FILIAL=%xFilial:C5J% AND C5K.C5K_FILIAL=%xFilial:C5K% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C5J.%NotDel% AND C5J.C5J_ID=C5K.C5K_ID AND C1O.C1O_CODNAT = C2R.C2R_ID
			AND C5K.C5K_CODCTA=C1O.C1O_ID AND C5K.%NotDel% AND C1O.%NotDel% AND C2R.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C5M% C5M,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C5M.C5M_DTINI>=%Exp:dDataIni% AND C5M.C5M_DTFIM<=%Exp:dDataFin% AND C5M.%NotDel% AND C2R.%NotDel% 
			AND C5M.C5M_FILIAL=%xFilial:C5M% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C5M.C5M_CODCTA=C1O.C1O_ID AND C1O.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID 			
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C5Q% C5Q,%table:C5S% C5S,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C5S.C5S_DTDOC>=%Exp:dDataIni% AND C5S.C5S_DTDOC<=%Exp:dDataFin% AND C5Q.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
			AND C5Q.C5Q_FILIAL=%xFilial:C5Q% AND C5S.C5S_FILIAL=%xFilial:C5S% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C5Q.C5Q_ID=C5S.C5S_ID AND C5S.C5S_CODCTA=C1O.C1O_ID AND C5S.%NotDel% AND C1O.%NotDel% AND C2R.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C6F% C6F,%table:C6J% C6J,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C6J.C6J_DTMOV>=%Exp:dDataIni% AND C6J.C6J_DTMOV<=%Exp:dDataFin% AND C6F.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
			AND C6F.C6F_FILIAL=%xFilial:C6F% AND C6J.C6J_FILIAL=%xFilial:C6J% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C6F.C6F_ID=C6J.C6J_ID AND C6J.C6J_CCONT=C1O.C1O_ID AND C6J.%NotDel% AND C1O.%NotDel% AND C2R.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1O.*
		FROM %table:C6M% C6M,%table:C1O% C1O,%table:C2R% C2R 
		WHERE C6M.C6M_PERIOD>=%Exp:dDataIni% AND C6M.C6M_PERIOD<=%Exp:dDataFin% 
			AND C6M.C6M_FILIAL=%xFilial:C6M% AND C2R.C2R_FILIAL=%xFilial:C2R% AND C1O.C1O_FILIAL=%xFilial:C1O% 		
			AND C6M.%NotDel% AND C6M.C6M_CODCTA=C1O.C1O_ID AND C2R.%NotDel% 
			AND C1O.%NotDel% AND C1O.C1O_CODNAT = C2R.C2R_ID
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf 
If cAlias == 'C4K' 
	BeginSql Alias cQuery	
		SELECT C4K.* 
		FROM %table:C4K% C4K,%table:C4I% C4I
		WHERE C4I.C4I_PERIOD>=%Exp:dDataIni% AND C4I.C4I_PERIOD<=%Exp:dDataFin% 
			AND C4I.C4I_FILIAL=%xFilial:C4I% AND C4K.C4K_FILIAL=%xFilial:C4K%	
			AND C4I.%NotDel% AND C4I.%NotDel% AND C4K.C4K_ID=C4I.C4I_IDBMOB 
	EndSQL
EndIf	
If cAlias == 'C1P' 
	aStruTRB := CriaTRB(cQuery,cAlias,aStru)
	BeginSql Alias cQueryTMP
		SELECT C1P.* 
		FROM %table:C20% C20,%table:C30% C30,%table:C1P% C1P 
		WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% AND C20.%NotDel% 
			AND C20.C20_FILIAL=%xFilial:C20% AND C30.C30_FILIAL=%xFilial:C30%	AND C1P.C1P_FILIAL=%xFilial:C1P%	
			AND C20.C20_CHVNF=C30.C30_CHVNF AND C30.C30_CCUSTO=C1P.C1P_ID AND C1P.%NotDel% AND C30.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1P.* 
		FROM %table:C3B% C3B,%table:C1P% C1P 
		WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER>=%Exp:dDataIni% 
			AND C3B.C3B_FILIAL=%xFilial:C3B% AND C1P.C1P_FILIAL=%xFilial:C1P%	
			AND C3B.C3B_DTOPER<=%Exp:dDataFin% AND C3B.%NotDel% AND C3B.C3B_CODCUS=C1P.C1P_ID AND C1P.%NotDel% 
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
	BeginSql Alias cQueryTMP
		SELECT C1P.* 
		FROM %table:C5F% C5F,%table:C5G% C5G,%table:C1P% C1P 
		WHERE C5F.C5F_PERAPR>=%Exp:dDataIni% AND C5F.C5F_PERAPR<=%Exp:dDataFin%
			 AND C5F.C5F_FILIAL=%xFilial:C5F% AND C5G.C5G_FILIAL=%xFilial:C5G%	AND C1P.C1P_FILIAL=%xFilial:C1P%	
			 AND C5F.%NotDel% AND C5F.C5F_ID=C5G.C5G_ID AND C5G.C5G_CCUSTO=C1P.C1P_ID AND C5G.%NotDel% AND C5G.%NotDel%
	EndSQL
	AddTrb(cQueryTMP,cQuery,aStruTRB)
EndIf	
If cAlias $ 'C1EC1ZC20C2KC2NC3BC2SC2JC3JC2LC40C46C49C4BC4EC4FC4IC4LC4NC4RC4QC4XC50C53C55C58C59C5AC5EC5FC5HC5IC5JC5MC5QC5ZC6FC6MC6NC6AC6OC6YC7HC7IC7MC7PC7UC7ZC71C73C77'
	If cAlias == 'C1E'
		BeginSql Alias cQuery	
			SELECT C1E.* 
			FROM %table:C1E% C1E 
			WHERE C1E.C1E_FILIAL=%xFilial:C1E% AND C1E.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5E'
		BeginSql Alias cQuery	
			SELECT C5E.*
 				FROM %table:C5E% C5E
			WHERE C5E.C5E_PERIOD>=%Exp:dDataIni% AND C5E.C5E_PERIOD<=%Exp:dDataFin% 
				AND C5E.C5E_FILIAL=%xFilial:C5E% AND C5E.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5H'
		BeginSql Alias cQuery	
			SELECT C5H.*
 				FROM %table:C5H% C5H
			WHERE C5H.C5H_PERIOD>=%Exp:dDataIni% AND C5H.C5H_PERIOD<=%Exp:dDataFin% 
				AND C5H.C5H_FILIAL=%xFilial:C5H% AND C5H.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6O'
		BeginSql Alias cQuery	
			SELECT C6O.*
			FROM %table:C6O% C6O
			WHERE C6O.C6O_PERIOD>=%Exp:dDataIni% AND C6O.C6O_PERIOD<=%Exp:dDataFin% 
				AND C6O.C6O_FILIAL = %xFilial:C6O% AND C6O.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C1Z'
		BeginSql Alias cQuery	
			SELECT C1Z.*
			FROM %table:C1Z% C1Z
			WHERE C1Z.C1Z_PERIOD>=%Exp:dDataIni% AND C1Z.C1Z_PERIOD<=%Exp:dDataFin% 
				AND C1Z.C1Z_FILIAL = %xFilial:C1Z% AND C1Z.%NotDel%  
		EndSQL		
	EndIf
	If cAlias == 'C20'
		BeginSql Alias cQuery	
			SELECT C20.*
			FROM %table:C20% C20
			WHERE C20.C20_DTES>=%Exp:dIniEmis% AND C20.C20_DTES<=%Exp:dFinEmis% 
				AND C20.C20_FILIAL = %xFilial:C20% AND C20.%NotDel%  
		EndSQL		
	EndIf
	If cAlias == 'C2K' 
		BeginSql Alias cQuery	
			SELECT C2K.* 
			FROM %table:C2K% C2K
			WHERE C2K.C2K_PERIOD>=%Exp:dDataIni% AND C2K.C2K_PERIOD<=%Exp:dDataFin% 
				AND C2K.C2K_FILIAL=%xFilial:C2K% AND C2K.%NotDel% 
		EndSQL
	EndIf
	If cAlias == 'C2N' 
		BeginSql Alias cQuery	
			SELECT C2N.* 
			FROM %table:C2N% C2N
			WHERE C2N.C2N_DTINI>=%Exp:dDataIni% AND C2N.C2N_DTFIM<=%Exp:dDataFin% 
				AND C2N.C2N_FILIAL=%xFilial:C2N% AND C2N.%NotDel% 
		EndSQL
	EndIf
	If cAlias == 'C3B'
		BeginSql Alias cQuery	
			SELECT C3B.*
			FROM %table:C3B% C3B  
			WHERE C3B.C3B_DTOPER>=%Exp:dDataIni% AND C3B.C3B_DTOPER<=%Exp:dDataFin% 
				AND C3B.C3B_FILIAL=%xFilial:C3B% AND C3B.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C2S'
		BeginSql Alias cQuery	
			SELECT C2S.*
			FROM %table:C2S% C2S 
			WHERE C2S.C2S_DTINI>=%Exp:dDataIni% AND C2S.C2S_DTFIN<=%Exp:dDataFin% 
				AND C2S.C2S_FILIAL=%xFilial:C2S% AND C2S.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C2J'
		BeginSql Alias cQuery	
			SELECT C2J.*
			FROM %table:C2J% C2J
			WHERE C2J.C2J_FILIAL=%xFilial:C2J% AND C2J.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C3J'
		BeginSql Alias cQuery	
			SELECT C3J.*
			FROM %table:C3J% C3J
			WHERE C3J.C3J_DTINI>=%Exp:dDataIni% AND C3J.C3J_DTFIN<=%Exp:dDataFin% 
				AND C3J.C3J_FILIAL=%xFilial:C3J% AND C3J.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C2L'
		BeginSql Alias cQuery	
			SELECT C2L.*
			FROM %table:C4S% C4S,%table:C4R% C4R,%table:C2L% C2L      
			WHERE C4R.C4R_DTINI>=%Exp:dDataIni% AND C4R.C4R_DTFIN<=%Exp:dDataFin% 
				AND C4S.C4S_FILIAL=%xFilial:C4S% AND C4R.C4R_FILIAL=%xFilial:C4R% AND C2L.C2L_FILIAL=%xFilial:C2L% 
				AND C4R.C4R_ID=C4S.C4S_ID AND C2L.C2L_CODBEM=C4S.C4S_INDBEM 
				AND C2L.%NotDel% AND C4S.%NotDel% 
				AND C4R.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C40'
		BeginSql Alias cQuery	
			SELECT C40.*
			FROM %table:C40% C40
			WHERE C40.C40_DTO>=%Exp:dDataIni% AND C40.C40_DTO<=%Exp:dDataFin% 
				AND C40.C40_FILIAL=%xFilial:C40% AND C40.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C46'
		BeginSql Alias cQuery	
			SELECT C46.*
			FROM %table:C46% C46 
			WHERE C46.%NotDel% AND  C46.C46_PERIOD>=%Exp:dDataIni% 
				AND C46.C46_FILIAL=%xFilial:C46% AND C46.C46_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C49'
		BeginSql Alias cQuery	
			SELECT C49.*
			FROM %table:C49% C49 
			WHERE C49.%NotDel% 
				AND C49.C49_FILIAL=%xFilial:C49% 
				AND C49.C49_PERIOD>=%Exp:dDataIni% AND C49.C49_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C4B'
		BeginSql Alias cQuery	
			SELECT C4B.*
			FROM %table:C4B% C4B
			WHERE  C4B.C4B_DTEVEN>=%Exp:dDataIni% AND C4B.C4B_DTEVEN<=%Exp:dDataFin% 
				AND C4B.C4B_FILIAL=%xFilial:C4B% AND C4B.%NotDel% 
		EndSQL		                    
	EndIf
	If cAlias == 'C4E'
		BeginSql Alias cQuery	
			SELECT C4E.*
			FROM %table:C4E% C4E 
			WHERE  C4E.C4E_DTMOV>=%Exp:dDataIni% AND C4E.C4E_DTMOV<=%Exp:dDataFin% 
				AND C4E.C4E_FILIAL=%xFilial:C4E% AND C4E.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4F'
		BeginSql Alias cQuery	
			SELECT C4F.*
			FROM %table:C4F% C4F 
			WHERE  C4F.C4F_DTDE>=%Exp:dDataIni% AND C4F.C4F_DTDE<=%Exp:dDataFin% 
				AND C4F.C4F_FILIAL=%xFilial:C4F% AND C4F.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4I'
		BeginSql Alias cQuery	
			SELECT C4I.*
			FROM %table:C4I% C4I 
			WHERE C4I.%NotDel% AND C4I.C4I_PERIOD>=%Exp:dDataIni% 
				AND C4I.C4I_FILIAL=%xFilial:C4I% AND C4I.C4I_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C4L'
		BeginSql Alias cQuery	
			SELECT C4L.*
			FROM %table:C4L% C4L 
			WHERE C4L.C4L_PERIOD>=%Exp:dDataIni% AND C4L.C4L_PERIOD<=%Exp:dDataFin%  
				AND C4L.C4L_FILIAL=%xFilial:C4L% AND C4L.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4N'
		BeginSql Alias cQuery	
			SELECT C4N.*
			FROM %table:C4N% C4N 
			WHERE C4N.C4N_DTFECH>=%Exp:dDataIni% AND C4N.C4N_DTFECH<=%Exp:dDataFin% 
				AND C4N.C4N_FILIAL=%xFilial:C4N% AND C4N.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4Q'
		BeginSql Alias cQuery	
			SELECT C4Q.*
 				FROM %table:C4Q% C4Q  
			WHERE C4Q.C4Q_PERIOD>=%Exp:dDataIni% AND C4Q.C4Q_PERIOD<=%Exp:dDataFin% 
				AND C4Q.C4Q_FILIAL=%xFilial:C4Q% AND C4Q.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4R'
		BeginSql Alias cQuery	
			SELECT C4R.* 
			FROM %table:C4R% C4R 
			WHERE C4R.C4R_DTINI>=%Exp:dDataIni% AND C4R.C4R_DTFIN<=%Exp:dDataFin% 
				AND C4R.C4R_FILIAL=%xFilial:C4R% AND C4R.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C4X'
		BeginSql Alias cQuery	
			SELECT C4X.*
			FROM %table:C4X% C4X
			WHERE C4X.%NotDel% AND C4X.C4X_PERIOD>=%Exp:dDataIni% 
				AND C4X.C4X_FILIAL=%xFilial:C4X% AND C4X.C4X_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C50'  
		BeginSql Alias cQuery	
			SELECT C50.*
			FROM %table:C50% C50
			WHERE C50.C50_PERIOD>=%Exp:dDataIni% AND C50.C50_PERIOD<=%Exp:dDataFin% 
				AND C50.C50_FILIAL=%xFilial:C50% AND C50.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C53'
		BeginSql Alias cQuery	
			SELECT C53.* 
			FROM %table:C53% C53 
			WHERE C53.%NotDel% AND C53.C53_PERIOD>=%Exp:dDataIni% 
				AND C53.C53_FILIAL=%xFilial:C53% AND C53.C53_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C55'
		BeginSql Alias cQuery	
			SELECT C55.* 
			FROM %table:C55% C55 
			WHERE C55.C55_FILIAL=%xFilial:C55% AND C55.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C58'
		BeginSql Alias cQuery	
			SELECT C58.*
			FROM %table:C58% C58             
			WHERE C58.%NotDel% AND C58.C58_PERIOD>=%Exp:dDataIni% 
				AND C58.C58_FILIAL=%xFilial:C58% AND C58.C58_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C59'
		BeginSql Alias cQuery	
			SELECT C59.*
			FROM %table:C59% C59
			WHERE C59.%NotDel% AND C59.C59_PERIOD>=%Exp:dDataIni% 
				AND C59.C59_FILIAL=%xFilial:C59% AND C59.C59_PERIOD<=%Exp:dDataFin% 
		EndSQL		
	EndIf
	If cAlias == 'C5A'
		BeginSql Alias cQuery	
			SELECT C5A.*
			FROM %table:C5A% C5A
			WHERE C5A.C5A_DTINV>=%Exp:dDataIni% AND C5A.C5A_DTINV<=%Exp:dDataFin% 
				AND C5A.C5A_FILIAL=%xFilial:C5A% AND C5A.%NotDel%	
		EndSQL		
	EndIf
	If cAlias == 'C5F'
		BeginSql Alias cQuery	
			SELECT C5F.*
			FROM %table:C5F% C5F
			WHERE C5F.C5F_PERIOD>=%Exp:dDataIni% AND C5F.C5F_PERIOD<=%Exp:dDataFin%  
				AND C5F.C5F_FILIAL=%xFilial:C5F% AND C5F.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5Q'
		BeginSql Alias cQuery	
			SELECT C5Q.*
			FROM %table:C5Q% C5Q,%table:C5S% C5S
			WHERE C5S.C5S_DTDOC>=%Exp:dDataIni% AND C5S.C5S_DTDOC<=%Exp:dDataFin% AND C5Q.%NotDel% 
				AND C5Q.C5Q_FILIAL=%xFilial:C5Q% AND C5S.C5S_FILIAL=%xFilial:C5S% 
				AND C5S.%NotDel%  AND C5Q.C5Q_ID=C5S.C5S_ID 
		EndSQL		
	EndIf
	If cAlias == 'C5I'
		BeginSql Alias cQuery	
			SELECT C5I.*
			FROM %table:C5I% C5I  
			WHERE C5I.C5I_DTRETE>=%Exp:dDataIni% AND C5I.C5I_DTRETE<=%Exp:dDataFin% 
				AND C5I.C5I_FILIAL=%xFilial:C5I% AND C5I.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5J'
		BeginSql Alias cQuery	
			SELECT C5J.*
			FROM %table:C5J% C5J
			WHERE C5J.C5J_PERMOV>=%Exp:dDataIni% AND C5J_PERMOV<=%Exp:dDataFin%  
				AND C5J.C5J_FILIAL=%xFilial:C5J%  AND C5J.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5M'
		BeginSql Alias cQuery	
			SELECT C5M.*
			FROM %table:C5M% C5M 
			WHERE C5M.C5M_DTINI>=%Exp:dDataIni% AND C5M.C5M_DTFIM<=%Exp:dDataFin% 
				AND C5M.C5M_FILIAL=%xFilial:C5M% AND C5M.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C5Z'
		BeginSql Alias cQuery	
			SELECT C5Z.*
			FROM %table:C5Z% C5Z
			WHERE C5Z.C5Z_PERIOD>=%Exp:dDataIni% AND C5Z.C5Z_PERIOD<=%Exp:dDataFin%  
				AND C5Z.C5Z_FILIAL=%xFilial:C5Z% AND C5Z.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6A'                                      
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥MONTAGEM DO PERIODO ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	If cAno2 > cAno1
		// Se o ano final e menor que o inicial, deve quebrar o primeiro periodo 
		If cMes1 < '12'
			cPerSQL :=	" AND ((Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)>='" + cMes1 + "'" +; 
	    				" AND Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)<='12')"
	    	cPerSQL += "  AND (Substring(C6A.C6A_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C6A.C6A_PERIOD,3,4)<='" + cAnoAnt + "'" +;
	    				" AND Substring(C6A.C6A_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C6A.C6A_PERIOD,1,2)<='12')"
		Else
			cPerSQL :=	"  AND ((Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)>='" + cMes1 + "'" +; 
	    				"  AND Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)='12')"
	    	cPerSQL += "  AND (Substring(C6A.C6A_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C6A.C6A_PERIOD,3,4)<='" + cAnoAnt + "'" +;
	    				" AND Substring(C6A.C6A_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C6A.C6A_PERIOD,1,2)<='12')"
		EndIf	
		cPerSQL +=	" OR (Substring(C6A.C6A_PERIOD,3,4)='" + cAno2 + "' AND Substring(C6A.C6A_PERIOD,1,2)>='01'" +; 
					" AND Substring(C6A.C6A_PERIOD,3,4)='" + cAno2  + "' AND Substring(C6A.C6A_PERIOD,1,2)<='" + cMes2 + "'))"		
		ElseIf cAno2 == cAno1
			cPerSQL +=	" AND (Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)>='" + cMes1 + "'" +;
						" AND Substring(C6A.C6A_PERIOD,3,4)='" + cAno1 + "' AND Substring(C6A.C6A_PERIOD,1,2)<='"  + cMes2 + "')"		
		EndIf
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Filtro pela Filial ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		cWhere := "%C6A.C6A_FILIAL = '" + xFilial("C6A") + "' "
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Filtro pelo periodo ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		cWhere += cPerSQL
		cWhere += " AND C6A.D_E_L_E_T_ = ''%" 	
		BeginSql Alias cQuery	
			SELECT C6A.*
			FROM %table:C6A% C6A
			WHERE %Exp:cWhere%
		EndSQL		
	EndIf
	If cAlias == 'C6E'
		BeginSql Alias cQuery	
			SELECT C6E.*
			FROM %table:C6E% C6E
			WHERE C6E.C6E_PERIOD>=%Exp:dDataIni% AND C6E.C6E_PERIOD<=%Exp:dDataFin% 
				AND C6E.C6E_FILIAL=%xFilial:C6E% AND C6E.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6F'
		BeginSql Alias cQuery	
			SELECT C6F.*
			FROM %table:C6F% C6F, %table:C6G% C6G          			
			WHERE C6F.C6F_ID=C6G.C6G_ID AND C6G.C6G_DTMOV>=%Exp:dDataIni% AND C6G.C6G_DTMOV<=%Exp:dDataFin% 
				AND C6G.C6G_FILIAL=%xFilial:C6G% AND C6F.C6F_FILIAL=%xFilial:C6F%
				AND C6F.%NotDel% AND C6G.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6M'
		BeginSql Alias cQuery	
			SELECT C6M.*
			FROM %table:C6M% C6M 
			WHERE C6M.C6M_PERIOD>=%Exp:dDataIni% AND C6M.C6M_PERIOD<=%Exp:dDataFin% 
				AND C6M.C6M_FILIAL=%xFilial:C6M% AND C6M.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6N'
		BeginSql Alias cQuery	
			SELECT C6N.*
			FROM %table:C6N% C6N
			WHERE C6N.C6N_PERIOD>=%Exp:dDataIni% AND C6N.C6N_PERIOD<=%Exp:dDataFin% 
				AND C6N.C6N_FILIAL=%xFilial:C6N% AND C6N.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C6Y'
		BeginSql Alias cQuery	
			SELECT C6y.* 
			FROM %table:C6Y% C6Y 
			WHERE C6Y.C6Y_FILIAL=%xFilial:C6Y% AND C6Y.%NotDel% 
		EndSQL		
	EndIf            

	If cAlias == 'C7H'
		BeginSql Alias cQuery	
			SELECT C7H.*
			FROM %table:C7H% C7H
			WHERE C7H.C7H_DTMOVI>=%Exp:dDataIni% AND C7H.C7H_DTMOVI<=%Exp:dDataFin%  
				AND C7H.C7H_FILIAL=%xFilial:C7H%  AND C7H.%NotDel% 
		EndSQL		
	EndIf

	If cAlias == 'C7I'
		BeginSql Alias cQuery	
			SELECT C7I.*
			FROM %table:C7I% C7I
			WHERE C7I.C7I_DTMOV>=%Exp:dDataIni% AND C7I.C7I_DTMOV<=%Exp:dDataFin%  
				AND C7I.C7I_FILIAL=%xFilial:C7I%  AND C7I.%NotDel% 
		EndSQL		
	EndIf

	If cAlias == 'C7M'
		BeginSql Alias cQuery	
			SELECT C7M.*
			FROM %table:C7M% C7M, %table:C7N% C7N          			
			WHERE C7M.C7M_ID=C7N.C7N_ID AND C7M.C7M_DTMOV>=%Exp:dDataIni% AND C7M.C7M_DTMOV<=%Exp:dDataFin% 
				AND C7M.C7M_FILIAL=%xFilial:C7M% AND C7N.C7N_FILIAL=%xFilial:C7N%
				AND C7M.%NotDel% AND C7N.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C7P'
		BeginSql Alias cQuery	
			SELECT C7P.*
			FROM %table:C7P% C7P
			WHERE C7P.C7P_DTMOV>=%Exp:dDataIni% AND C7P.C7P_DTMOV<=%Exp:dDataFin%  
				AND C7P.C7P_FILIAL=%xFilial:C7P%  AND C7P.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C7U'
		BeginSql Alias cQuery	
			SELECT C7U.*
			FROM %table:C7U% C7U
			WHERE C7U.C7U_DTMOV>=%Exp:dDataIni% AND C7U.C7U_DTMOV<=%Exp:dDataFin%  
				AND C7U.C7U_FILIAL=%xFilial:C7U%  AND C7U.%NotDel% 
		EndSQL		
	EndIf
	If cAlias == 'C7Z'
		BeginSql Alias cQuery	
			SELECT C7Z.*
			FROM %table:C7Z% C7Z
			WHERE C7Z.C7Z_DTMOV>=%Exp:dDataIni% AND C7Z.C7Z_DTMOV<=%Exp:dDataFin%  
				AND C7Z.C7Z_FILIAL=%xFilial:C7Z% AND C7Z.%NotDel% 
		EndSQL		
	EndIf		
	If cAlias == 'C71'
		BeginSql Alias cQuery	
			SELECT C71.*
			FROM %table:C71% C71
			WHERE C71.C71_DTMOV>=%Exp:dDataIni% AND C71.C71_DTMOV<=%Exp:dDataFin%  
				AND C71.C71_FILIAL=%xFilial:C71% AND C71.%NotDel% 
		EndSQL		
	EndIf		
	If cAlias == 'C73'
		BeginSql Alias cQuery	
			SELECT C73.*
			FROM %table:C73% C73
			WHERE C73.C73_DTMOV>=%Exp:dDataIni% AND C73.C73_DTMOV<=%Exp:dDataFin%  
				AND C73.C73_FILIAL=%xFilial:C73% AND C73.%NotDel% 
		EndSQL		
	EndIf		
	If cAlias == 'C77'
		BeginSql Alias cQuery	
			SELECT C77.*
			FROM %table:C77% C77
			WHERE C77.C77_DTMOV>=%Exp:dDataIni% AND C77.C77_DTMOV<=%Exp:dDataFin%  
				AND C77.C77_FILIAL=%xFilial:C77% AND C77.%NotDel% 
		EndSQL		
	EndIf		
EndIf
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  26/11/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Cria a tabela temporaria para posterior inclusao de dados  ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function CriaTRB(cAliasTRB,cAliasTab,aStru)
Local aStruTRB	:=	{}		
Local nX		:=	0                 
Local nPosTab	:= 	0 
Local cCampo	:= ""
Local cTipo		:= ""
Local nTam  	:= 0
Local nTamDec   := 0

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥Criacao da tabela temporaria≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
cAlias := cAliasTRB  
nPosTab := aScan(aStru,{|aX| aX[1]==cAliasTab})	
If nPosTab > 0
	For nX := 1 To Len(aStru[nPosTab][2])    
		cCampo	:=	SubStr(aStru[nPosTab][2][nX][1],4,Len(aStru[nPosTab][2][nX][1]))
	    cTipo	:=	aStru[nPosTab][2][nX][2]
	    nTam	:=	aStru[nPosTab][2][nX][3]
	    nTamDec	:=	aStru[nPosTab][2][nX][4]	    
		If 		cTipo == 'D'
			aAdd( aStruTRB,{ cAliasTab+cCampo,"C",8,0 } )
		ElseIf	cTipo <> 'M' //Previne adicao de campo MEMO
			aAdd( aStruTRB,{ cAliasTab+cCampo,cTipo,nTam,nTamDec } )
		EndIf					
	Next nX            
	//No caso de ficar algum TRB aberto, fecha
	If Select(cAliasTRB) > 0
		cAliasTRB->(DBCLOSEAREA())
	EndIf
	cArq	:=	cAliasTRB
	cArq2	:=	CriaTrab(aStruTRB)  
	cIndice :=	cAliasTAB + "_FILIAL+" + cAliasTAB + "_ID"
	dbUseArea(.T.,__LocalDriver,cArq2,cArq)	
	IndRegua(cArq,cArq2,cIndice)
EndIf                                  
Return aStruTRB

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TAFR101   ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥  23/11/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Parametros≥ cAliasQry	Alias da query								  ∫±±
±±∫			 ≥ cArq			Alias do arquivo temporario					  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Adiciona registros na tabela temporaria                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AddTRB(cAliasQry,cArq,aStru)
Local	nI	:=	0
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥ Alimenta arquivo temporario  ≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )	
	While !(cAliasQry)->(eof())
	    If !(cArq)->( MsSeek( ( cAliasQry )->( FieldGet( FieldPos( aStru[ 1 , 1 ] ) ) + FieldGet( FieldPos( aStru[ 2 , 1 ] ) ) ) ) )
	 		RecLock(cArq,.T.)
  		    For nI := 1 To Len( aStru )
		  	    ( cArq )->( FieldPut( nI , (cAliasQry)->( FieldGet( FieldPos( aStru[ nI , 1 ] ) ) ) ) )
		  	Next nI
			(cArq)->(MsUnLock())	
		EndIf  		  	  
		(cAliasQry)->(DbSkip()) 					 			      
	EndDo 
	(cAliasQry)->(DBCLOSEAREA())
Return


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥AjustaSX1 ∫Autor  ≥Danilo L Zanaga     ∫ Data ≥ 05/12/2012  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Ajusta grupo de perguntas                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function AjustaSX1()    
Local aHelpP1  := {}
Local aHelpE1  := {}
Local aHelpS1  := {}  
Local aHelpP2  := {}
Local aHelpE2  := {}
Local aHelpS2  := {}  

Aadd( aHelpP1, STR0008) 
Aadd( aHelpP1, STR0009) 
Aadd( aHelpP2, STR0010) 
Aadd( aHelpP2, STR0009) 

aHelpE1 := aHelpS1 := aHelpP1
aHelpE2 := aHelpS2 := aHelpP2


If !SX1->(MsSeek("TAFR101   "+"03"))
	PutSx1("TAFR101","03",STR0006,STR0006,STR0006,"MV_CH3","D",8,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpP1,aHelpE1,aHelpS1)	
Endif

If !SX1->(MsSeek("TAFR101   "+"04"))
	PutSx1("TAFR101","04",STR0007,STR0007,STR0007,"MV_CH4","D",8,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","",aHelpP2,aHelpE2,aHelpS2)	
Endif

Return
