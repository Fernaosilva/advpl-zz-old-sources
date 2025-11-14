#INCLUDE "Protheus.CH"
#INCLUDE "UPDMDTCH.CH"

#DEFINE UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT50
Criação da Restrição SBIS

@return Nil

@sample
U_UPDMDT50()

@author Jackson Machado
@since 21/08/2012
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT50()

	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fFinal() }
	Local bVerEmp := {|| fVerEmp() } 
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT50

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 21/08/2012
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	Local nX
	Local nTamFil	:= If(FindFunction("FwSizeFilial"),FwSizeFilial(),2)
		
	aSX2      := {}
	aSX3      := {}
	aSX3Alter := {}
	aSX6      := {}
	aSX7      := {}
	aSIX      := {}
	aHelp     := {}
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Utilizacao
	aAdd(aSX2, {"TK7"})
	aAdd(aSX2, {"TKF"})
	aAdd(aSX2, {"TKG"})
	aAdd(aSX2, {"TKH"})
	aAdd(aSX2, {"TKI"})
	aAdd(aSX2, {"TL5"})
	aAdd(aSX2, {"TL6"})
	aAdd(aSX2, {"TL7"})
	aAdd(aSX2, {"TL9"})
	aAdd(aSX2, {"TLE"})
	aAdd(aSX2, {"TLG"})
	aAdd(aSX2, {"TM1"})
	aAdd(aSX2, {"TM2"})
	aAdd(aSX2, {"TM3"})
	aAdd(aSX2, {"TM4"})
	aAdd(aSX2, {"TM5"})
	aAdd(aSX2, {"TMB"})
	aAdd(aSX2, {"TMD"})
	aAdd(aSX2, {"TME"})
	aAdd(aSX2, {"TMF"})
	aAdd(aSX2, {"TMI"})
	aAdd(aSX2, {"TMJ"})
	aAdd(aSX2, {"TMK"})
	aAdd(aSX2, {"TML"})
	aAdd(aSX2, {"TMN"})
	aAdd(aSX2, {"TMO"})
	aAdd(aSX2, {"TMR"})
	aAdd(aSX2, {"TMT"})
	aAdd(aSX2, {"TMV"})
	aAdd(aSX2, {"TMW"})
	aAdd(aSX2, {"TMY"})
	aAdd(aSX2, {"TN1"})
	aAdd(aSX2, {"TN2"})
	aAdd(aSX2, {"TN9"})
	aAdd(aSX2, {"TNA"})
	aAdd(aSX2, {"TNP"})
	aAdd(aSX2, {"TNY"})
	aAdd(aSX2, {"TOF"})
	aAdd(aSX2, {"TOG"})
	aAdd(aSX2, {"TON"})

	//Criacao
	aAdd(aSX2, {"TKP",Nil,STR0704,STR0704,STR0704,"C","TKP_FILIAL+TKP_ROTINA+TKP_GRUPOS","C","C"}) //"Retrições MDT"
							
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Criacao
	aAdd(aSix,{"TKP","1","TKP_FILIAL+TKP_ROTINA+TKP_GRUPOS",;
				STR0705,; //"Rotina + Grupos"
				STR0705,; //"Rotina + Grupos"
				STR0705,"S","		"," ","S"}) //"Rotina + Grupos"
	aAdd(aSix,{"TMK","4","TMK_USUARI",;
				STR0706,; //"Usuário"
				STR0706,; //"Usuário"
				STR0706,"S","		"," ","S"}) //"Usuário"
	aAdd(aSix,{"TNP","3","TNP_USUARI",;
				STR0706,; //"Usuário"
				STR0706,; //"Usuário"
				STR0706,"S","		"," ","S"}) //"Usuário"
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	//Criacao
	aAdd(aSX3,{"TKP","01","TKP_FILIAL","C",nTamFil,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0111,STR0111,STR0111,;  		//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"
			STR0111,STR0111,STR0111,;//DESC//DESC//DESC //"Filial"
			"@!","",X3_NAOUSADO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","033"," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TKP","02","TKP_ROTINA","C",12,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0707,STR0707,STR0707,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Rotina"
			STR0707,STR0707,STR0707,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Rotina"
			"@!"," ",X3_NAOALTERA_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TKP","03","TKP_DESCRI","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0041,STR0041,STR0041,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição"
			STR0708,STR0708,STR0708,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição Rotina"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TKP","04","TKP_DESSPA","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0709,STR0709,STR0709,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Esp"
			STR0710,STR0710,STR0710,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição Espanhol Rotina"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TKP","05","TKP_DESENG","C",60,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0711,STR0711,STR0711,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. Ing"
			STR0712,STR0712,STR0712,;        	//Decimal//Titulo//Titulo SPA//Titulo *****  //"Descrição InglêsRotina"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TKP","06","TKP_GRUPOS","C",74,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0713,STR0713,STR0713,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Grupos"
			STR0714,STR0714,STR0714,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Grupos Habilitados"
			"@!"," ",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			" ",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R",X3_X3OBRIG,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	aAdd(aSX3,{"TMK",Nil,"TMK_USUARI","C",25,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0715,STR0715,STR0715,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login"
			STR0716,STR0716,STR0716,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login do Usuário"
			"  ","MDT070VUS()",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"QUS",9,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	aAdd(aSX3,{"TNP",Nil,"TNP_USUARI","C",25,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0715,STR0715,STR0715,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login"
			STR0716,STR0716,STR0716,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Login do Usuário"
			"  ","MDT070VUS(.T.)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
			"QUS",9,X3_USADO_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	For nX := 1 To Len(aSX2)
    	If aSX2[nX][1] <> "TKP" .AND. aSX2[nX][1] <> "TMK"  .AND. aSX2[nX][1] <> "TNP"
		    aAdd(aSX3,{aSX2[nX][1],Nil,aSX2[nX][1]+"_USERGI","C",17,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
					0,STR0717,STR0717,STR0717,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclu"
					STR0718,STR0718,STR0718,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclusao"
					"  "," ",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
					" ",1,X3_NAOUSADO_RESERV,"","","L",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
					"",""," ","","","S"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
		Endif
	Next nX
	aAdd(aSX3,{"TM5",Nil,"TM5_USERGA","C",17,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
					0,STR0729,STR0729,STR0729,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclu"
					STR0730,STR0730,STR0730,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclusao"
					"  "," ",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
					" ",1,X3_NAOUSADO_RESERV,"","","L",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
					"",""," ","","","S"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	aAdd(aSX3,{"TL9",Nil,"TL9_USERGA","C",17,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
					0,STR0729,STR0729,STR0729,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclu"
					STR0730,STR0730,STR0730,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclusao"
					"  "," ",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
					" ",1,X3_NAOUSADO_RESERV,"","","L",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
					"",""," ","","","S"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra					
	//Alteracao
	dbSelectArea("SX3")
	dbSetOrder(2)
	aAdd(aSx3Alter,{"TMY","TMY_CODUSU","X3_RELACAO","MDTUSRLOG()"})
	dbSeek("TMY_CODUSU")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMY","TMY_CODUSU","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
	aAdd(aSx3Alter,{"TMT","TMT_CODUSU","X3_RELACAO","MDTUSRLOG()"})
	dbSeek("TMT_CODUSU")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMT","TMT_CODUSU","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()'",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
	aAdd(aSx3Alter,{"TMT","TMT_NOMUSU","X3_RELACAO",;
		"MDT155REL('TMT_NOMUSU')"})
	
	dbSeek("TMW_CODUSU")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMW","TMW_CODUSU","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
	
	dbSeek("TNY_EMITEN")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TNY","TNY_EMITEN","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
    
	dbSeek("TLE_CODRES")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TLE","TLE_CODRES","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
	
	dbSeek("TMV_EXAME")
	If !("lMultInc" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMV","TMV_EXAME","X3_WHEN",If(Empty(SX3->X3_WHEN),"(Type('lMultInc') <> 'L' .or. !lMultInc)",;
							AllTrim(SX3->X3_WHEN)+" .AND. (Type('lMultInc') <> 'L' .or. !lMultInc)")})
	Endif
	
	dbSeek("TL5_CODUSU")
	If !("MDTWHNSBI()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TL5","TL5_CODUSU","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDTWHNSBI()",;
							AllTrim(SX3->X3_WHEN)+" .AND. MDTWHNSBI()")})
	Endif
	
	dbSeek("TL5_CODMED")
	If !("MDT161WMED()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TL5","TL5_CODMED","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT161WMED()",AllTrim(SX3->X3_WHEN)+" .AND. MDT161WMED()")})
	Endif
	
	dbSeek("TL5_QTDADE")
	If !("MDT161WMED()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TL5","TL5_QTDADE","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT161WMED()",AllTrim(SX3->X3_WHEN)+" .AND. MDT161WMED()")})
	Endif
	
	dbSeek("TON_CODEXA")
	If !("MDT450VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TON","TON_CODEXA","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT450VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT450VLIN()")})
	Endif
	
	dbSeek("TON_FAIXA")
	If !("MDT450VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TON","TON_FAIXA","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT450VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT450VLIN()")})
	Endif
	
	dbSeek("TON_TIPOEX")
	If !("MDT450VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TON","TON_TIPOEX","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT450VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT450VLIN()")})
	Endif
    
	dbSeek("TMD_EXAME")
	If !("MDT045VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMD","TMD_EXAME","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT045VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT045VLIN()")})
	Endif
	
	dbSeek("TMD_DTINIC")
	If !("MDT045VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMD","TMD_DTINIC","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT045VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT045VLIN()")})
	Endif
	
	dbSeek("TMD_VALEXA")
	If !("MDT045VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMD","TMD_VALEXA","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT045VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT045VLIN()")})
	Endif
	
	dbSeek("TMD_DTFIM")
	If !("MDT045VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMD","TMD_DTFIM","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT045VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT045VLIN()")})
	Endif
	
	dbSeek("TMB_EXAME")
	If !("MDT035VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMB","TMB_EXAME","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT035VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT035VLIN()")})
	Endif 
	
	dbSeek("TMB_VALREF")
	If !("MDT035VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMB","TMB_VALREF","X3_WHEN","M->TMA_GRISCO == '2' .and. MDT035HABL() .AND. MDT035VLIN()"})
	Endif
	
	dbSeek("TMB_QTIBMP")
	If !("MDT035VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMB","TMB_QTIBMP","X3_WHEN","M->TMA_GRISCO == '2' .and. MDT035HABL() .AND. MDT035VLIN()"})
	Endif
	
	dbSeek("TMB_UNIDAD")
	If !("MDT035VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMB","TMB_UNIDAD","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT035VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT035VLIN()")})
	Endif 
	
	dbSeek("TMB_MATBIO")
	If !("MDT035VLIN()" $ SX3->X3_WHEN)
		aAdd(aSx3Alter,{"TMB","TMB_MATBIO","X3_WHEN",If(Empty(SX3->X3_WHEN),"MDT035VLIN()",AllTrim(SX3->X3_WHEN)+" .AND. MDT035VLIN()")})
	Endif
	
	aAdd(aSx3Alter,{ "TM5" , "TM5_HRPROG" , "X3_USADO" , X3_NAOALTERA_USADO })
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Alteracao
	aSXBAlt := {{ "TLG"    , "01" , "MDTA080" , "TLG" },;
				{ "TM0"    , "01" , "MDTA005" , "TM0" },;
				{ "TM1"    , "01" , "MDTA010" , "TM1" },;
				{ "TMD"    , "01" , "MDTA045" , "TMD" },;
				{ "TME"    , "01" , "MDTA050" , "TME" },;
				{ "TMK"    , "01" , "MDTA070" , "TMK" },;
				{ "TMKMED" , "01" , "MDTA070" , "TMK" },;
				{ "TMO"    , "01" , "MDTA115" , "TMO" },;
				{ "TMR"    , "01" , "MDTA080" , "TMR" },;
				{ "TMR2"   , "01" , "MDTA080" , "TMR" },;
				{ "TMR3"   , "01" , "MDTA080" , "TMR" },;
				{ "TMR4"   , "01" , "MDTA080" , "TMR" },;
				{ "TMR5"   , "01" , "MDTA080" , "TMR" },;
				{ "TMR6"   , "01" , "MDTA080" , "TMR" },;
				{ "TMR7"   , "01" , "MDTA080" , "TMR" },;
				{ "TMY"    , "01" , "MDTA200" , "TMY" },;
				{ "TOG"    , "01" , "MDTA930" , "TOG" },;
				{ "NGE"    , "01" , "MDTA045" , "TMD" }}

	dbSelectArea("SXB")
	dbSetOrder(1)
	For nX := 1 TO Len(aSXBAlt)
		If dbSeek(Padr(aSXBAlt[nX,1],Len(SXB->XB_ALIAS))+"3") .AND. !("MDTSXBSBI" $ SXB->XB_CONTEM)
			RecLock("SXB",.F.)
			SXB->XB_CONTEM :=  "#MDTSXBSBI('"+aSXBAlt[nX,4]+"','"+aSXBAlt[nX,3]+"','"+aSXBAlt[nX,2]+"')"
			SXB->(MsUnLock())
		Endif
	Next nX
	
	If FindFunction("MDTA020SXB")
		If !dbSeek("TM4   "+"3"+"01"+"01")
			RecLock("SXB",.T.)
			SXB->XB_ALIAS   := "TM4"
			SXB->XB_TIPO    := "3"
			SXB->XB_SEQ     := "01"
			SXB->XB_COLUNA  := "01"
			SXB->XB_DESCRI  := STR0142 //"Cadastra Novo"
			SXB->XB_DESCSPA := STR0142 //"Registra Nuevo"
			SXB->XB_DESCENG := STR0142 //"Add New"
			SXB->XB_CONTEM  := "01#MDTA020SXB()"
			MsUnlock("SXB")
		ElseIf dbSeek("TM4   "+"3"+"01"+"01") .and. AllTrim(SXB->XB_CONTEM) != "01#MDTA020SXB()"
			RecLock("SXB",.F.)
			SXB->XB_CONTEM := "01#MDTA020SXB()"
			MsUnLock("SXB")
		EndIf
	EndIf
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Inclusao
	aAdd(aHelp,{"TKP_FILIAL",STR0719})//"Informe a Filial da Restrição."
    aAdd(aHelp,{"TKP_ROTINA",STR0720})//"Informe a Rotina que receberá a Restrição."
    aAdd(aHelp,{"TKP_DESCRI",STR0721})//"Informe a Rotina que receberá a Restrição."
    aAdd(aHelp,{"TKP_DESSPA",STR0721})//"Informe a Rotina que receberá a Restrição."
    aAdd(aHelp,{"TKP_DESENG",STR0721})//"Informe a Rotina que receberá a Restrição."
    aAdd(aHelp,{"TKP_GRUPOS",STR0722})//"Informe os grupos habilitados a acessar a Rotina."
    aAdd(aHelp,{"TMK_USUARI",STR0723})//"Informe o usuário ao que está vinculado o usuário SESMT."
    aAdd(aHelp,{"TNP_USUARI",STR0723})//"Informe o usuário ao que está vinculado o usuário SESMT."
    
    For nX := 1 To Len(aSX2)
    	If aSX2[nX][1] <> "TKP" .AND. aSX2[nX][1] <> "TMK" .AND. aSX2[nX][1] <> "TNP"
		    aAdd(aHelp, { aSX2[nX][1]+"_USERGI" , STR0724 } )//"Indica código criptografado do usuário de inclusão do registro."
		Endif
	Next nX
    aAdd(aHelp, { "TM5_USERGA" , STR0731 } )//"Indica código criptografado do usuário de alteração do registro."
    aAdd(aHelp, { "TL9_USERGA" , STR0731 } )//"Indica código criptografado do usuário de alteração do registro."
    
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX6 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	//Inclusao 
	aAdd(aSX6, {"MV_NG2SEG","C",STR0725,; //"Indica se ha restrição das rotinas do módulo de   "
					 			STR0725,; //"Indica se ha restrição das rotinas do módulo de   "
								STR0725,; //"Indica se ha restrição das rotinas do módulo de   "
							 	STR0726,; //"Medicina conforme função do usuário."
							 	STR0726,; //"Medicina conforme função do usuário."
							 	STR0726,; //"Medicina conforme função do usuário."
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	"2","2","2","S"})
							 	
	aAdd(aSX6, {"MV_NG2AUDI","C",STR0732,; //"Indica se havera controle de Auditoria no modulo de "
					 			STR0732,; //"Indica se havera controle de Auditoria no modulo de "
								STR0732,; //"Indica se havera controle de Auditoria no modulo de "
							 	STR0733,; //"Medicina e Segurancao do Trabalho."
							 	STR0733,; //"Medicina e Segurancao do Trabalho."
							 	STR0733,; //"Medicina e Segurancao do Trabalho."
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
					 			STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	STR0654,; //"Informar 1=Sim ou 2=Nao"
							 	"2","2","2","S"})
							 	
	aAdd(aSX6, {"MV_NG2PRIP","C",STR0734,; //"Indica o IP/Porta onde esta localizada o servidor "
					 			STR0734,; //"Indica o IP/Porta onde esta localizada o servidor "
								STR0734,; //"Indica o IP/Porta onde esta localizada o servidor "
							 	STR0735,; //"de auditoria. Informe da seguinte maneira:"
							 	STR0735,; //"de auditoria. Informe da seguinte maneira:"
							 	STR0735,; //"de auditoria. Informe da seguinte maneira:"
					 			STR0736,; //"IP/PORTA (127.0.0.1/7890)"
					 			STR0736,; //"IP/PORTA (127.0.0.1/7890)"
							 	STR0736,; //"IP/PORTA (127.0.0.1/7890)"
							 	" "," "," ","S","MDT990VSX6()"})
							 	
	aAdd(aSX6, {"MV_NG2DBAU","C",STR0737,; //"Indica o banco de dados onde esta localizada "
					 			STR0737,; //"Indica o banco de dados onde esta localizada "
								STR0737,; //"Indica o banco de dados onde esta localizada "
							 	STR0738,; //"a auditoria. Informe da seguinte maneira:"
							 	STR0738,; //"a auditoria. Informe da seguinte maneira:"
							 	STR0738,; //"a auditoria. Informe da seguinte maneira:"
					 			STR0739,; //"DBMS/Base de Dados (MSSQL7/Auditoria)"
					 			STR0739,; //"DBMS/Base de Dados (MSSQL7/Auditoria)"
							 	STR0739,; //"DBMS/Base de Dados (MSSQL7/Auditoria)"
							 	" "," "," ","S","MDT990VSX6(,.T.)"})  
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas apos o termino do update.
Uso UPDMDT50

@return Nil

@sample
fFinal()

@author Jackson Machado
@since 21/08/2012
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	MDTSBIS()//Funcao existem no MDTUTIL - Realiza populacao de tabelas
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica se o sistema esta atualizado
Uso UPDMDT50

@return Nil

@sample
fVerEmp()

@author Jackson Machado
@since 21/08/2012
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()

If !AliasInDic("TK7")
	NGUpdObserv(STR0727+" UPDMDT10"+CRLF+; // "Para utilizar este processo é necessário executar a função "
					STR0728+" SCXHG1.",.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
Endif

If !AliasInDic("TKF")
	NGUpdObserv(STR0727+" UPDMDT27"+CRLF+; // "Para utilizar este processo é necessário executar a função "
					STR0728+" SDHLC3.",.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
Endif
If !AliasInDic("TKI")
	NGUpdObserv(STR0727+" UPDMDT37"+CRLF+; // "Para utilizar este processo é necessário executar a função "
					STR0728+" TDGTMG.",.F.)// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	Return .F.
Endif

Return .T.