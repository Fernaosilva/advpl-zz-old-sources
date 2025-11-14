#Include	"PROTHEUS.Ch"
#Define 	cEol CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmCfgCnab บAutor  ณRafael Almeida    บ Data ณ  08/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณFun็๕es para configura็ao do CNAB.				          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = String com a informa็ใo desejada.                บฑฑ
ฑฑณ                    "TPCGCFIL" - Tipo da incric็ใo da empresa CNPJ/CPF ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmCfgCnab(cCmpLayout,cCompl1,cCompl2)

Local aAreaOld	:= {}
Local aCadFil	:= {}
Local cCgc	  	:= ""   

Local xRetorno

Default cCmpLayout	:= ""
Default cCompl1	:= ""
Default cCompl2	:= ""

Do Case
Case Upper(cCmpLayout) == "TPCGCFIL"         
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o tipo de inscri็ใo da filial.				ณ
	//ณ 1 = CPF	/ 2 = CNPJ					          		ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )     
	cCgc 	:= DelChar(AllTrim(aCadFil[3][1][4]),{".","/","-"})         
	If Len(cCgc) == 11  
		Return "1" // CPF
	Else 
		Return "2" // CNPJ
	EndIf                      

Case Upper(cCmpLayout) == "CGCFIL"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o CNPJ ou CPF da filial.					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )    
	cCgc := DelChar(AllTrim(aCadFil[3][1][4]),{".","/","-"})            
	Do Case
	Case Upper(cCompl1) == "CORPO" 
		If SmCfgCnab("TPCGCFIL") == "2"
			Return SubStr(cCgc,1,8)
		Else                       
			Return SubStr(cCgc,1,9)
		EndIf
	Case Upper(cCompl1) == "FILIAL" 
		If SmCfgCnab("TPCGCFIL") == "2"
			Return SubStr(cCgc,9,4)
		Else                       
			Return "0000"
		EndIf
	Case Upper(cCompl1) == "CONTROLE" 
		Return Right(cCgc,2)

	OtherWise 
		Return cCgc
	EndCase
	
	
Case Upper(cCmpLayout) == "NOMEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o nome da empresa.  					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )     
	Return aCadFil[3][1][1] 

Case Upper(cCmpLayout) == "RUAEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna a rua da empresa.  					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )                   

	Return FisGetEnd(aCadFil[3][1][3])[1]

Case Upper(cCmpLayout) == "NUMEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o numero na rua da empresa.  			    ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )     
	
	Return FisGetEnd(aCadFil[3][1][3])[3]  
	
Case Upper(cCmpLayout) == "COMPEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna complemento do endereco da empresa.  	    ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )        
	
	Return FisGetEnd(aCadFil[3][1][3])[4]
	
Case Upper(cCmpLayout) == "CIDADEEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna a cidade da empresa.    					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )        
	
	Return aCadFil[3][1][7]           
	
Case Upper(cCmpLayout) == "UFEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna  a UF da empresa.  					        ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt ) 
	    
	Return aCadFil[3][1][8]
                                          
Case Upper(cCmpLayout) == "CEPEMP"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna  a UF da empresa.  					        ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aCadFil := FWFilManut( cFilAnt )  
	   
	Return aCadFil[3][1][10] 
	
	
Case Upper(cCmpLayout) == "NOMBANCO"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o nome do banco.  					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aAreaOld := GetArea()
	dbSelectArea("SA6")     
	dbSetOrder(1)//A6_FILIAL+A6_BANCO+A6_AGENCIA+A6_CONTA
	dbSeek(xFilial("SA6")+SEN->EN_BANCO+SEN->EN_AGENCIA+SEN->EN_CONTA)
	xRetorno := SA6->A6_NOME
	
	RestArea(aAreaOld)
	Return xRetorno	
	
Case Upper(cCmpLayout) == "SEQUEN"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o sequencial do arquivo.    				ณ
	//ณ Necessแrio informar o complemento com o codigo da   ณ	
	//ณ subconta.                                           ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aAreaOld := GetArea()
	dbSelectArea("SEG")     
	dbSetOrder(1)//EG_FILIAL+EG_CODIGO+EG_AGENCIA+EG_CONTA+EG_SUBCTA
	dbSeek(xFilial("SEG")+SEN->EN_BANCO+SEN->EN_AGENCIA+SEN->EN_CONTA+AllTrim(cCompl1))
	xRetorno := SEG->EG_ULTDSK
	
	RestArea(aAreaOld)
	Return xRetorno	        
	
Case Upper(cCmpLayout) == "TPCGCPES"         
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o tipo de inscri็ใo da pessoa.				ณ
	//ณ 1 = CPF	/ 2 = CNPJ					          		ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
	aAreaOld := GetArea()
	dbSelectArea("SA1")   
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCompl1)


	If Len(SA1->A1_CGC) == 11  
		RestArea(aAreaOld)
		Return "1" // CPF
	Else                  
		RestArea(aAreaOld)
		Return "2" // CNPJ
	EndIf 
	
Case Upper(cCmpLayout) == "CGCPES"                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna o CNPJ ou CPF da pessoa.					ณ
	//ณ                                                     ณ	
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู     
	aAreaOld := GetArea()
	dbSelectArea("SA1")   
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCompl2)
	cCgc := AllTrim(DelChar(SA1->A1_CGC,{".","/","-"}))
	Do Case
	Case Upper(cCompl1) == "CORPO" 
		RestArea(aAreaOld)
		Return SubStr(cCgc,1,9)

	Case Upper(cCompl1) == "FILIAL" 
		If SmCfgCnab("TPCGCPES",cCompl2) == "2"
			RestArea(aAreaOld)
			Return SubStr(cCgc,9,4)
		Else                       
			Return "0000"
		EndIf
	Case Upper(cCompl1) == "CONTROLE" 
		RestArea(aAreaOld)
		Return Right(cCgc,2)

	OtherWise             
		RestArea(aAreaOld)
		Return cCgc
	EndCase   


EndCase                                      


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmGerCnab บAutor  ณRafael Almeida    บ Data ณ  13/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณLeitura do arquivo de configura็ao do CNAB.				  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Indica se a linha ้ Header,Detail ou Trailler.   บฑฑ
ฑฑณ                      H - Header                                       ณฑฑ
ฑฑณ                      D - Detalhe                                      ณฑฑ
ฑฑณ                      T - Trailler                                     ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmGerCnab(cParametro)

Local aAreaOld	:= GetArea()    

Local cBuffer	:= ""
Local cIdLinAtu := ""
Local lTemConf	:= .F.
Local nLidos 	:= 0 
Local nPosFin	:= 0
Local nPosIni	:= 0 
Local nTamArq	:= 0    
Local nCtLinha	:= 0
Local cParamAux	:= ""
Local aLotes    := {}

Default cParametro := ""
//Default nQtdRegArq := 0

If Empty(cParametro)
	Return Nil
EndIf                



FSeek(nHdlBco,0,0)  
nTamArq := FSeek(nHdlBco,0,2)
FSeek(nHdlBco,0,0)      
FRead(nHdlBco,@cBuffer,nTamArq)

While nLidos <= nTamArq   
	nPosFim := At(CHR(13)+CHR(10),SubStr(cBuffer,nPosIni,nTamArq))
	xBuffer := AllTrim(SubStr(cBuffer,nPosIni,nPosFim-1))
	nPosIni += nPosFim+1  //Desconsidera caracter de quebra de linha. Rafael Almeida 14/04/08 +1


	cParamAux := SubStr(xBuffer,2,2)

	nTam := 1+(Val(SubStr(xBuffer,23,3))-Val(SubStr(xBuffer,20,3)))
	nDec := Val(SubStr(xBuffer,26,1))
	cConteudo := SubStr(xBuffer,27,Len(xBuffer))     
	
	If aScan(aLinDet,cParamAux) < 1 .And. SubStr(xBuffer,3,1) == "D" .And. Type("&cConteudo") == "L" .And. &cConteudo
		Aadd(aLinDet,cParamAux)         
		aSort(aLinDet)
	Endif
	
	If aScan(aLotes,SubStr(xBuffer,2,3)) < 1 .And. SubStr(xBuffer,2,2)=="11"
		Aadd(aLotes,SubStr(xBuffer,2,3))
	EndIf
	
	If cParamAux == cParametro   
	
		If Type("&cConteudo") == "U"
			Help(2,"ERRCNAB","Posi็๕es: "+SubStr(xBuffer,20,3)+" "+SubStr(xBuffer,23,3)+"Erro na expressใo: "+cConteudo,"Corrija o Layout!")
			lCnabOk := .F.
			Return Nil
		EndIf	
		
		//Carrega array com o segmentos headers e traillers bloqueados do Arquivo de cfg.
		If ValType(&cConteudo) == "L" .And. !(&cConteudo) .And. aScan(aLinhasBlq,SubStr(xBuffer,2,3)) < 1 	
			Aadd(aLinhasBlq,SubStr(xBuffer,2,3))
		EndIf                    
		
		If aScan(aLinhasBlq,SubStr(xBuffer,2,3)) < 1 //Ignora os Registros .F.
			
			lTemConf := .T.
				
			If Left(xBuffer,3) <> cIdLinAtu .And. !Empty(cIdLinAtu) .And. !(ValType(&cConteudo) == "L") .And. nHdlSaida:nCount > 0
				nQtdRegArq++
				nHdlSaida:Write(CHR(13)+CHR(10)) 
				nLinhaArq++
			EndIf 
			
		
		
			lGrava := SmGrvCnab(nTam,nDec,cConteudo)
			If !lGrava
				Exit
			Endif
		EndIf			
	Endif
	cIdLinAtu := Left(xBuffer,3)
	      
	If nPosFim > 0
		nLidos += nPosFim
	Else      
		nLidos	:= nTamArq + 1
	EndIf
    

EndDo

          
RestArea(aAreaOld)        

Return Nil      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmGrvCnab บAutor  ณRafael Almeida    บ Data ณ  13/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณGera็ใo do arquivo de CNAB.		         		          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpN1 = Tamanho do campo.                                บฑฑ
ฑฑณ              ExpN2 = Quantidade de decimais                           บฑฑ
ฑฑณ              ExpC1 = Conteudo                                         บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmGrvCnab(nTam,nDec,cConteudo)

Local lConteudo := .T.
Local cCampo	:= ""        

Default nTam 		:= 0
Default nDec 		:= 0
Default cConteudo 	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Analisa conteฃdo                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(cConteudo)
	cCampo := Space(nTam)
Else
	lConteudo := fa150Orig(cConteudo)
	If lConteudo .And. !ValType(xConteudo) == "L"
		If ValType(xConteudo)="D"
			cCampo := GravaData(xConteudo,.F.)
		ElseIf ValType(xConteudo)="N"
			cCampo := Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
		Else
			xConteudo := StrTran(xConteudo,CHR(13)+CHR(10)," ")
			//nTam := Iif(At(CHR(13)+CHR(10),xConteudo)>0,At(CHR(13)+CHR(10),xConteudo),nTam)
			cCampo := Substr(xConteudo,1,nTam)
		EndIf
	EndIf
EndIf

If Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
	cCampo := cCampo+Space(nTam-Len(cCampo))
EndIf                      
If !ValType(xConteudo) == "L"
	nHdlSaida:Write(Left(cCampo,nTam))
EndIf

Return lConteudo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmParBancoบAutor  ณRafael Almeida    บ Data ณ  13/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณMonta tela para consulta da subconta retornando o numero    บฑฑ
ฑฑบ          ณDo ultimo CNAB.                                             บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmParBanco(cBanco,cAgencia,cConta)

Local aAreaOld	:= GetArea()               
Local aHeader	:= {}
Local aCols		:= {}
Local nXi		:= 0
Local nQtdCol	:= 0  
Local nOpc		:= 0
               
Private aSize    	:= MsAdvSize()
Private aInfo    	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Private aObjects 	:= {}
Private aPosObj  	:= {}  
Private oGetDados
Private oDlg
Private aBanco 		:= {"","","","",.F.}

Default cBanco	 := ""
Default cAgencia := ""
Default cConta	 := ""

If Empty(cBanco) .And. Empty(cAgencia) .And. Empty(cConta)
	Return ""
EndIf           


AADD(aObjects,{100,050,.T.,.F.,.F.})
AADD(aObjects,{100,100,.T.,.T.,.F.})

aPosObj:=MsObjSize(aInfo,aObjects)   

aHeader := CriaAhead2("SEG","EG_CODIGO/EG_AGENCIA/EG_CONTA/EG_SUBCTA",)  
aCols	:= {}//MontaAcLot()

nQtdCol := Len(aHeader)

dbSelectArea("SEG")
dbSetOrder(1)
dbSeek(xFilial("SEG")+cBanco+cAgencia+cConta)
While SEG->(!Eof()) .And. SEG->EG_CODIGO ==  cBanco .And. SEG->EG_AGENCIA == cAgencia .And. SEG->EG_CONTA == cConta 
	AAdd(aCols,Array(nQtdCol+1))       
	aCols[Len(aCols)][nQtdCol+1] := .F.
	For nXi := 1 To nQtdCol  
		aCols[Len(aCols)][nXi] := &("SEG->"+aHeader[nXi][2])
	Next

	SEG->(dbSkip())
EndDo      

If Empty(aCols)
	aadd(aCols,aBanco)
EndIf                      

If Empty(aCols[1][1])
	Return ""
EndIf                    

If Len(aCols) > 1
	
	Define MsDialog oDlg Title "Consulta Sub-Conta" From 9,0 To 28,80 Of oMainWnd
	
		oGetDados  := MsGetDados():New(32,1,133,315,aHeader,2,,,'AllWaysTrue()','AllWaysTrue()',,,,,Len(aCols),,,,)                                            
		
		oGetDados:aCols := aCols
		oGetDados:Refresh()
	                                       
	Activate MsDialog oDlg On Init ( EnchoiceBar(oDlg,{||nOpc := 1,oDlg:End()},{||nOpc := 2,oDlg:End()}),;
									AlignObject(oDlg,{oGetDados:oBrowse},1))
Else
	RestArea(aAreaOld)                                                 
	Return aCols[1][4]
EndIf	                                                                                   
                                                                   
RestArea(aAreaOld)                                                 

If nOpc == 1  
	Return oGetDados:aCols[oGetDados:nAt][4] /*Retorna a sub-conta*/

EndIf

Return ""


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmNossoNumบAutor  ณRafael Almeida    บ Data ณ  20/04/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณMonta o nosso n๚mero.                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmNossoNum(cBanco, cAgencia, cConta)

                           
Default cBanco := ""

Do Case                                 
/*Retorna vazio para tํtulos que nใo ultilizam CNAB.*/
Case Empty(cBanco) .Or. M->E1_CNAB == "2"   
	M->E1_NUMBCO :=  ""
/*Banco Real e Banco Santander*/		
Case AllTrim(cBanco) $ "033/356"
	M->E1_NUMBCO :=  M010NumBco(cBanco + cAgencia + cConta)
OtherWise
	M->E1_NUMBCO :=  M010NumBco(cBanco + cAgencia + cConta)
EndCase

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFCodBarBcoบAutor  ณRafael Almeida    บ Data ณ  14/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณConverte a linha digitavel em codigo de barra ou o codigo deบฑฑ
ฑฑบ          ณbarras em linha digitavel. Padrใo FEBRABAN.                 บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = String com a linha digitavel ou codigo de barras.บฑฑ
ฑฑณ              ExpC2 = Identificador LD = Linha digitavel               ณฑฑ
ฑฑณ                                    CB = Codigo de barras              ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FCodBarBco(cStr,cTipo,aTamBlc,aSepara, cBanco)

Local cRetorno	:= ""          
Local cRetAux	:= ""
Local nPos		:= 1
Local cSepara	:= ""


Local nXi 	:= 1              

Default cStr	:= ""
Default cTipo	:= ""
Default aTamBlc	:= {}                         
Default aSepara := {}
Default cBanco	:= "001"

cStr := AllTrim(cStr)
cTipo:= Upper(AllTrim(cTipo)) 

If Empty(cStr) .Or. Empty(cTipo)	
	Return cRetorno
EndIf

cRetorno := FGerCodBar(cStr, cTipo, cBanco)

If !Empty(aTamBlc)  
	cRetAux := ""                                                                     
	For nXi := 1 To Len(aTamBlc)           
		cSepara := Iif(nXi <= Len(aSepara),aSepara[nXi],"")
		cRetAux += SubStr(cRetorno,nPos,aTamBlc[nXi])+cSepara
		If nXi == 1
			nPos:=0
		EndIf
		nPos 	+= aTamBlc[nXi]+Iif(nxI==1,1,0)
	Next
		cRetorno := cRetAux
EndIf  

Return cRetorno

/*/{Protheus.doc} FGerCodBar
Organizando a fun็ใo para c๓digo de barras e linha digitแvel
@return caracter, codigo de barras ou linha digitแvel
@author Helena Ayumi Amano
@since 25/07/2013
/*/
Function FGerCodBar(cStr, cTipo, cBanco)
Local cRetorno	:= "" 
Local aCampos	 	:= Array(5)

Do Case
	case cBanco $ "001"
		 	If cTipo == "LD"
				If SubStr(cStr, 1, 1) == "8" .And. Len(AllTrim(cStr)) == 48					
					cRetorno := SubStr(cStr, 1, 11) + ;
								 SubStr(cStr, 13, 11) + ;
								 SubStr(cStr, 25, 11) + ;
								 SubStr(cStr, 37, 11)
				Else
					//Completo com zeros a esquerda at้ 47 caracteres.
					cStr := Iif(Len(cStr) < 47,Replicate("0",47-Len(cStr))+cStr,cStr)
		
					cRetorno := SubStr(cStr,01,04) + ;
								SubStr(cStr,33,15) + ;
								SubStr(cStr,05,05) + ;
								SubStr(cStr,11,10) + ;
								SubStr(cStr,22,10)	
				EndIf				
			 Else 
				If SubStr(cStr, 1, 1) == "8"
					Do Case 
						case SubStr(cStr, 3, 1) $ "67"
							cRetorno := SubStr(cStr, 1, 11) + Modulo10(SubStr(cStr, 1, 11)) + ;
										 SubStr(cStr, 12, 11) + Modulo10(SubStr(cStr, 12, 11)) + ;
										 SubStr(cStr, 23, 11) + Modulo10(SubStr(cStr, 23, 11)) + ;
										 SubStr(cStr, 34, 11) + Modulo10(SubStr(cStr, 34, 11))
						case SubStr(cStr, 3, 1) $ "89"
							cRetorno := SubStr(cStr, 1, 11) + Modulo11(SubStr(cStr, 1, 11)) + ;
										 SubStr(cStr, 12, 11) + Modulo11(SubStr(cStr, 12, 11)) + ;
										 SubStr(cStr, 23, 11) + Modulo11(SubStr(cStr, 23, 11)) + ;
										 SubStr(cStr, 34, 11) + Modulo11(SubStr(cStr, 34, 11))
					EndCase
				Else
					aCampos[1] := SubStr(cStr,01,04) + SubStr(cStr,20,01) + SubStr(cStr,21,04)
					aCampos[2] := SubStr(cStr,25,05) + SubStr(cStr,30,05)
					aCampos[3] := SubStr(cStr,35,05) + SubStr(cStr,40,05)
					aCampos[4] := SubStr(cStr,05,01)
					aCampos[5] := SubStr(cStr,06,14)
	
					cRetorno := aCampos[1] + Modulo10(aCampos[1])+;
								aCampos[2] + Modulo10(aCampos[2])+;
								aCampos[3] + Modulo10(aCampos[3])+;
								aCampos[4] + ;
								aCampos[5]
				EndIf			                        									
			EndIf	                     
	case cBanco $ "356"
			cRetorno := AllTrim(cStr)
				
EndCase
Return cRetorno

/*/{Protheus.doc} FVldCodBar
Valida o tamanho da informa็ใo no codigo de barras do contas a pagar
@return boolean, .T. esta correto
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Function FVldCodBar(cStr, cTipo, cBanco)
Local lRet       := .T.
Local cRetorno   := ""
Local cTipoAux   := ""

Default cStr	:= ""
Default cTipo	:= ""
Default cBanco	:= "001"       

If (cTipo == "LD")
	cTipoAux := "CB"
Else
	cTipoAux := "LD"
EndIf

cRetorno := FGerCodBar(FGerCodBar(cStr, cTipo, cBanco), cTipoAux, cBanco)

If cTipo == "LD"
	If AllTrim(cRetorno) <> AllTrim(cStr)						
		lRet := .F.
		Help(2,"ERRCNAB","Linha digitแvel invแlida","Verifique se foi digitado corretamente")										
	EndIf
EndIf	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณModulo10บ Autor  ณ Rafael Almeida    บ Data ณ  14/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณCแlcula o dํgito verificador de cada campo do c๓digo de     บฑฑ
ฑฑบ          ณbarras.                                                     บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = Campo.                                           บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Modulo10(cCampo)

Local nContador	:= 0
Local nSoma		:= 0 
Local nMulti	:= 0
Local nPeso		:= 2          
Local nDigito	:= 0

Default  cCampo := ""

cCampo := AllTrim(cCampo)

nContador	:= Len(cCampo)

While nContador > 0
	nMulti	:= Val(SubStr(cCampo,nContador,1)) * nPeso
	nMulti	:= Iif(nMulti >= 10,1+(nMulti-10),nMulti)
	nSoma	:= nSoma+nMulti
	nPeso	:= Iif(nPeso == 2,1,2)
	

	nContador -= 1
EndDo         

nDigito := 10 - (nSoma%10)
nDigito := Iif(nDigito==10,0,nDigito)

Return AllTrim(Str(nDigito))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldCmpCnabบ Autor  ณ Rafael Almeida    บ Data ณ  04/08/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณValida se os campos usados usados para o CNAB estใo         บฑฑ
ฑฑบ          ณestใo cadastrados no SX5.                                   บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = Tabela do SX5.                                   บฑฑ
ฑฑณ              ExpC2 = C๓digo do banco.                                 ณฑฑ
ฑฑณ              ExpC3 = Conte๚do do campo a ser consultado no SX5.       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCmpCnab(cTabSx5,cBanco,cCntCmp,nTipo)
/******************************************
*
*
***/

Local aAreaOld	:= GetArea()  
Local cChave	:= ""
Local cChaveAux	:= ""

Default cTabSx5 := ""
Default cBanco	:= ""
Default cCntCmp := ""
Default nTipo	:= 1

If ValType(cCntCmp) == "N"
	cCntCmp:=AllTrim(Str(cCntCmp))
EndIf

If nTipo == 1
	cBanco		:= Padr(cBanco,Len(CriaVar("SX5","X5_CHAVE")))      
	cCntCmp		:= Padr(cCntCmp,3)
	cChave		:= xFilial("SX5")+cTabSx5+cBanco+cCntCmp
	cChaveAux	:= xFilial("SX5")+cTabSx5+Space(Len(cBanco))+cCntCmp
Else
	cCntCmp		:= Padr(cCntCmp,5)
	cChave		:= xFilial("SX5")+cTabSx5+cCntCmp+cBanco
	cChaveAux	:= xFilial("SX5")+cTabSx5+cCntCmp
EndIf

dbSelectArea("SX5")
dbSetOrder(1)
dbSeek(cChave)
If SX5->(Eof())
	dbSeek(cChaveAux)
	If SX5->(Eof())
		Help(2,"REGNOIS",;
			"Nใo existe registro relacionado a este c๓digo.",;
			"Informe um c๓digo que exista no cadastro, ou efetue a implanta็ใo no programa de manuten็ใo do cadastro.") 
			RestArea(aAreaOld)
			Return(.F.)
	EndIf
EndIf

RestArea(aAreaOld)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ FDigCob    ณAutor ณ Rafael O. de Almeida ณ Data ณ 25/05/09 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna o cแlculo do C๓digo de barras                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function FDigCob(cBanco,cTipo)

Local aBloco	:= {}
Local cCodBar	:= ""      
//Local cDigTit 	:= ""    
Local cDigitao	:= ""    
Local cFator	:= ""    
Local cDigVerCB	:= ""
//Local nTam		:= 0
//Local nXi		:= 0   
//Local nSoma		:= 0    
//Local nDigAux	:= 2  
Local cMoeda	:= "9"
Local cAgencia	:= ""//"0501"
Local cConta	:= ""//"6703255"
Local cNossoNum	:= ""//"0003020"
Local cValor	:= ""
Local cConvenio := AllTrim(SEN->EN_CONTRA)
Local cCarteira	:= "17"

Default cBanco := ""//"356"  
Default cTipo  := "LD"

Do Case
	Case cBanco $ "356"//Banco Real
		cAgencia	:= Iif(Len(AllTrim(SE1->E1_AGENCIA))<4,StrZero(Val(SE1->E1_AGENCIA),4),AllTrim(SE1->E1_AGENCIA))
		cConta		:= Iif(Len(AllTrim(SE1->E1_CONTA))  <7,StrZero(Val(SE1->E1_CONTA),7)  ,AllTrim(SE1->E1_CONTA))
		/*cNossoNum	:= Iif(Len(AllTrim(SE1->E1_NUMBCO))<13,StrZero(Val(SE1->E1_NUMBCO),13),AllTrim(SE1->E1_NUMBCO))
		cNossoNum	:= SubStr(cNossoNum,Len(cNossoNum)-13,Len(cNossoNum)) */                             
		cNossoNum	:= AllTrim(SE1->E1_NUMBCO)
		cNossoNum	:= StrZero(Val(cNossoNum),13)
		cValor		:= StrZero(SE1->E1_SALDO*100,10)
		//cValor		:= StrZero(0,10)
		//cDigTit 	:= cNossoNum+cAgencia+cConta
				
		cMoeda		:= "9"
		cDigitao	:= Digitao(cNossoNum,cAgencia,cConta) //FDigVer(cDigTit) 		//
		//cFator	    := "1456"//AllTrim(Str(SE1->E1_VENCREA-StoD("20000703")+1000))
		cFator	    := AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))
		cDigVerCB	:= cBanco+cMoeda+cFator+cValor+cAgencia+cConta+cDigitao+cNossoNum  
		
		/*
		nTam:= Len(cDigVerCB)
		nDigAux := 2
		For nXi := 1 To nTam 
			nSoma += Val(SubStr(cDigVerCB,nTam-(nXi-1),1)) * nDigAux 			
		Next                                                         
		cDigVerCB := AllTrim(Str(11-Mod(nSoma,11)))
		If cDigVerCB == "10"
			cDigVerCB := "0"
		EndIf
		*/
		cDigVerCB:=AllTrim(Str(SmModulo11(cDigVerCB,2,9)))
			
		Aadd(aBloco,cBanco+cMoeda+cAgencia+SubStr(cConta,1,1))
		aBloco[1] 	:= aBloco[1]+FDigVer(aBloco[1])        
		aBloco[1] 	:= SubStr(aBloco[1],1,5)+SubStr(aBloco[1],6,Len(aBloco[1]))	
		
		Aadd(aBloco,SubStr(cConta,2,Len(cConta))+cDigitao+SubStr(cNossoNum,1,3))
		aBloco[2] 	:= aBloco[2]+FDigVer(aBloco[2])
		aBloco[2] 	:= SubStr(aBloco[2],1,5)+SubStr(aBloco[2],6,Len(aBloco[2]))			                                     
			
		Aadd(aBloco,SubStr(cNossoNum,4,Len(cNossoNum)))
		aBloco[3] 	:= aBloco[3]+FDigVer(aBloco[3])
		aBloco[3] 	:= SubStr(aBloco[3],1,5)+SubStr(aBloco[3],6,Len(aBloco[3]))			                                     
		
		If cTipo == "LD"
			cCodBar := aBloco[1]+aBloco[2]+aBloco[3]+cDigVerCB+cFator+cValor
		Else
			cCodBar := cBanco+cMoeda+cDigVerCB+cFator+cValor+cAgencia+cConta+cDigitao+cNossoNum
		EndIf
		
	Case cBanco $ "001" .And. Len(cConvenio) == 7  //Banco do Brasil - Convenio de 7 posicoes
		cMoeda		:= "9"
		cCarteira	:= "17"
		//cFator		:= AllTrim(Str(SE1->E1_VENCREA-StoD("20000703")+1000))
		cFator		:= AllTrim(Str(SE1->E1_VENCREA-StoD("19971007")))
		cNossoNum	:= Right(SE1->E1_NUMBCO,10)//SubStr(cNossoNum,Len(cNossoNum)-17,Len(cNossoNum)) 
		cValor 		:= StrZero(SE1->E1_SALDO*100,10)
        //cCodBar 	:= cBanco+cMoeda+cFator+cValor+StrZero(0,6)+cConvenio+StrZero(Val(cNossoNum),10)+cCarteira
        cCodBar		:= cBanco+cMoeda+cFator+cValor+StrZero(0,6)+cConvenio+cNossoNum+cCarteira
		cDigVerCB 	:= AllTrim(Str(SmModulo11(cCodBar,2,9)))
		cCodBar 	:= SubStr(cCodBar,1,4)+cDigVerCB+SubStr(cCodBar,5,Len(cCodBar))
EndCase                                               

Return cCodBar                             


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ FDigVer     ณAutor ณ Rafael O. de Almeida ณ Data ณ 25/05/09ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Cแlculo do Dig Verficador                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function FDigVer(cDigito)

Local cDigVer	:= 0 
Local nValor	:= 0
Local nDigAux	:= 0      
Local nXi		:= 0
Local nTotal	:= 0

Default cDigito := "" //"000302005016703255"

nTam 	:= Len(cDigito)
nDigAux := 2
                     
For nXi := 1 To nTam
	nValor	:= Val(SubStr(cDigito,nTam-(nXi-1),1)) * nDigAux
	nDigAux := Iif(nDigAux == 2,1,2)    
	nTotal	+= Mod(nValor,10)+Int(nValor/10)
Next   

cDigVer :=  AllTrim(Str(10-Mod(nTotal,10)))

If cDigVer == "10"
	cDigVer:="0"
EndIf

Return cDigVer

User Function Ftestedig
//Local cDigito:="000000204774036119"
//Local cDigito:="0361192000"
//Local cDigito:="356904774" 
Local cDigito:="0361190000"

alert(FDigVer(cDigito))
alert(Modulo10(cDigito))
Alert(Digitao("0000002","0477","4036119"))
Return 

Function Digitao(cNossoNum,cAgencia,cConta,cTipoCob)

Default cNossoNum	:= AllTrim(SE1->E1_NUMBCO)
Default cAgencia	:= AllTrim(SE1->E1_AGENCIA)
Default cConta		:= AllTrim(SE1->E1_CONTA)
Default cTipoCob	:= AllTrim(SE1->E1_CART)

If cTipoCob == "1"                                 
	cNossoNum := StrZero(Val(cNossoNum),13)
Else                    
	cNossoNum := Right(cNossoNum,7)
EndIf                             

Return FDigVer(AllTrim(cNossoNum)+AllTrim(cAgencia)+AllTrim(cConta))

Function SmModulo11(cCampo,nPesIni,nPesFim)

Local nContador  := 0
Local nPeso		 := 2
Local nMulti	 := 0       
Local nSoma		 := 0
Local nDigito	 := 0
//Local cQuintaPos := ""

Default cCampo	 := ""//00195443700000392870000001657165000000000517"
Default nPesIni	 := 2
Default nPesFim	 := 9  

nPeso 		:= nPesIni
//cQuintaPos 	:= SubStr(cCampo,5,1)
nContador 	:= Len(cCampo)//Contador com o quinto dํgito
//cCampo 		:= SubStr(cCampo,1,4)+SubStr(cCampo,6,nContador)
nContador 	:= Len(cCampo)//Contador sem o quinto dํgito

While nContador > 0
	nMulti	:= Val(SubStr(cCampo,nContador,1)) * nPeso
    nSoma	:= nSoma+nMulti       
    nPeso++    
	nPeso 	:= Iif(nPeso>nPesFim,nPesIni,nPeso)	
		
	nContador -= 1
EndDo          

nDigito := 11 - (nSoma%11)           
nDigito := Iif(nDigito==0,1,nDigito)
nDigito := Iif(nDigito==10,1,nDigito)
nDigito := Iif(nDigito==11,0,nDigito)

Return nDigito            