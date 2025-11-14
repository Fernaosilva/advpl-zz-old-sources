#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH.ch"

#DEFINE _nVERSAO 1 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT60
Criação do relacionamento Produtos Quimicos x EPIs

@return Nil

@sample
U_UPDMDT60()

@author Guilherme Benkendorf
@since 26/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT60
	Local cModulo := "MDT"
	Local bPrepar := {|| fUPDMDT60() }
	Local nVersao := _nVERSAO
	Local bVerEmp := {|| fVerEmp() } 
	
	NGCRIAUPD(cModulo,bPrepar,nVersao,,bVerEmp)
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT60
Inicio do UPDMDT60

@return Nil

@sample
fUPDMDT60()

@author Guilherme Benkendorf
@since 26/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fUPDMDT60()
	Local cModoTJ9 	  := "E"
	Local cModoUnTJ9  := "E"
	Local cModoEmpTJ9 := "E"
	Local nTamFld	  := 0
	
	aSIX := {}
	aSX2 := {}
	aSX3 := {}
	aSX7 := {}
	aSX9 := {}

	//---------------
	//PREPARANDO SX2
	//---------------
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("TJB")
		cModoTJ9 := SX2->X2_MODO
		If FieldPos('X2_MODOUN') > 0
			cModoUnTJ9 := SX2->X2_MODOUN
		Endif
		If FieldPos('X2_MODOEMP') > 0
			cModoEmpTJ9 := SX2->X2_MODOEMP
		Endif
	EndIf

	//Criacao
	aAdd(aSX2, {"TJ9",NIL,STR0894,STR0894,STR0894,cModoTJ9,"TJ9_FILIAL+TJ9_CODPRO+TJ9_CODEPI",cModoUnTJ9,cModoEmpTJ9})//"Produtos Quimicos x EPIs"
		
	//---------------
	//PREPARANDO SX3
	//---------------
	//Criacao 
	aAdd(aSX3,{"TJ9",NIL,"TJ9_FILIAL","C",FwSizeFilial(),;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0111,STR0111,STR0111,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"
		STR0111,STR0111,STR0111,;		//DESC//DESC//DESC
		"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	     
	nTamFld := TAMSX3("B1_COD")[1] 
	
	aAdd(aSX3,{"TJ9",NIL,"TJ9_CODPRO","C",nTamFld,;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0859,STR0859,STR0859,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Prod. Quimico"
		STR0859,STR0859,STR0859,;		//DESC//DESC//DESC
		"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_X3OBRIG,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," ","030"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	
	aAdd(aSX3,{"TJ9",NIL,"TJ9_CODEPI","C",nTamFld,;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0895,STR0895,STR0895,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Céd. (EPI)"
		STR0896,STR0896,STR0896,;		//DESC//DESC//DESC //"Codigo do Produto (EPI)"
		"@!","EXISTCPO('SB1',M->TJ9_CODEPI)",X3_OBRIGAT_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
		"MDTSB1",1,X3_EMUSO_USADO,"","S","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," ","030"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		
	nTamFld := TAMSX3("B1_DESC")[1]
	
	aAdd(aSX3,{"TJ9",NIL,"TJ9_DESC","C",nTamFld,;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
		0,STR0897,STR0897,STR0897,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Descrição"
		STR0897,STR0897,STR0897,;		//DESC//DESC//DESC 						//"Descrição"
		"@!","",X3_EMUSO_USADO,"NGSEEK('SB1',TJ9->TJ9_CODEPI,1,'B1_DESC')",;  	//Picture//VALID//USADO//RELACAO
		"",1,X3_NAOUSADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"S","V","V","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
		"",""," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	//-----
	// SIX |
	//-----
	//Criacao
	aAdd(aSIX,{"TJ9","1","TJ9_FILIAL+TJ9_CODPRO+TJ9_CODEPI",;
		STR0899,; //"Filial + Produto Quimico + Produto EPI"
		STR0899,; //"Filial + Produto Quimico + Produto EPI"
		STR0899,"S","   "," "}) //"Filial + Produto Quimico + Produto EPI"
		
	aAdd(aSIX,{"TJ9","2","TJ9_FILIAL+TJ9_CODEPI+TJ9_CODPRO",;
		STR0900,; //"Filial + Produto EPI + Produto Quimico"
		STR0900,; //"Filial + Produto EPI + Produto Quimico"
		STR0900,"S","   "," "}) //"Filial + Produto EPI + Produto Quimico"
	
	//---------------
	//PREPARANDO HELP|
	//---------------
	aAdd(aHelp,{"TJ9_FILIAL"	,STR0801 + "." }) // "Filial do Sistema"
    aAdd(aHelp,{"TJ9_CODPRO"	,STR0825 + "." }) // "Código do produto químico"
    aAdd(aHelp,{"TJ9_CODEPI"	,STR0898 + "."}) // "Código do produto EPI"

    //--------------
	//PREPARANDO SX7|
	//--------------
	aAdd(aSX7,{"TJ9_CODEPI"	,"001","SB1->B1_DESC"	,"TJ9_DESC"	,"P","S","SB1"	,1,'xFILIAL("SB1")+M->TJ9_CODEPI'," ","S"})

	//--------------
	//PREPARANDO SX9| 
	//--------------
	aAdd(aSX9,{"SB1",,"TJ9","B1_COD","TJ9_CODEPI","S","1","N"," ","S","S"})
	
	aAdd(aSX9,{"TJB",,"TJ9","TJB_CODPRO","TJ9_CODPRO","S","1","1"," ","S","S"})
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT60
Verificacao do UPDATE

@return Nil

@sample
U_UPDMDT60()

@author Guilherme Benkendorf
@since 26/02/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()

If !AliasInDic("TJC")
	NGUpdObserv(STR0727+" UPDMDT58"+CRLF+; // "Para utilizar este processo é necessário executar a função "
					STR0728+"TGOSM1.",.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
EndIf
    
Return .T.