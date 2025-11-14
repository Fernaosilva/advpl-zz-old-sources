#Include "Protheus.ch"
#INCLUDE "UPDNGCH.CH"
#define UPDVERSAO 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMNT23 ³ Autor ³Rafael Reinert         ³ Data ³13/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria a tabela TU4 e altera propriedades de       ³±±
±±³          ³campos da TRH.												³±±
±±³          ³UPDMNT86 (VER10)   			                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT23()//86 V10  //23 V11

	Local cModulo := "MNT" 
	Local bPrepar := {|| fMNT23INI() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMNT23FIM() }
	Local bVerEmp := {|| NGUPDGFR()}

	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT23INI ³Autor ³Rafael Reinert         ³ Data ³13/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT23                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMNT23INI()	

	aSX2		 := {}
	aSX3 		 := {}
	aSIX 		 := {}
	aHelp		 := {}
	aHelpSPA	 := {}
	aHelpENG  := {}
	aSx3Alter := {}	

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2, {"TU4",Nil,STR0939,STR0939,STR0939,"E","TU4_FILIAL+TU4_NUMSIN+TU4_SEQANI"}) 	//"Sinistro X Animais"
   
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	aAdd(aSix,{"TU4","1","TU4_FILIAL+TU4_NUMSIN+TU4_SEQANI",;
				STR0877,; 			//"Numero Sinistro + Sequencia Animal"
				STR0877,;
				STR0877,"S","   "," ","S"})
				
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ 
	Aadd(aSX3,{"TU4",,"TU4_FILIAL","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0123,STR0123,STR0123,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG  					//"Filial"
			STR0107,STR0107,STR0107,;//DESC//DESC//DESC  															//"Filial Do Sistema"
			"@!",,X3_NAOUSADO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_NAOUSADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_NUMSIN","C",6,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0878,STR0878,STR0878,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG  					//"Num Sinistro"
			STR0879,STR0879,STR0879,;//DESC//DESC//DESC  															//"Numero do Sinistro"
			"@!",,X3_NAOALTERA_USADO,"IF(INCLUI,GETSXENUM('TRH','TRH_NUMSIN'),TRH->TRH_NUMSIN)",;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_SEQANI","C",3,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0880,STR0880,STR0880,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG  				//"Num. Seq."
			STR0881,STR0881,STR0881,;//DESC//DESC//DESC  														//"Num. Seq. Animais/Sinistro"
			"@!",,X3_NAOALTERA_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra	
	
	Aadd(aSX3,{"TU4",,"TU4_NOMPRO","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0882,STR0882,STR0882,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG  				//"Prop. Animal"
			STR0883,STR0883,STR0883,;//DESC//DESC//DESC  														//"Proprietario dos Animais"
			"@!",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_ENDPRO","C",40,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0884,STR0884,STR0884,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"End. Propr."
			STR0885,STR0885,STR0885,;//DESC//DESC//DESC 															//"End. Proprietario Animal"
			"@!",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_CIDPRO","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0886,STR0886,STR0886,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Cidade Prop."
			STR0887,STR0887,STR0887,;//DESC//DESC//DESC 															//"Cidade do Proprietario"
			"@!",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_UFPRO","C",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0888,STR0888,STR0888,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Estado Prop."
			STR0889,STR0889,STR0889,;//DESC//DESC//DESC 															//"Estado Proprietar. Animal"
			"@!","ExistCpo('SX5','12'+M->TU4_UFPRO)",X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"12",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ","010"," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_TELPRO","C",15,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0890,STR0890,STR0890,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Tel. Prop."
			STR0891,STR0891,STR0891,;//DESC//DESC//DESC 															//"Tel Proprietario Animais"
			"@R (99) 9999-9999",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_TIPANI","C",20,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0892,STR0892,STR0892,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Tipo Animal"
			STR0893,STR0893,STR0893,;//DESC//DESC//DESC 															//"Tipo de Animal"
			"@!",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_OBRIGAT_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_QTDANI","N",2,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			0,STR0894,STR0894,STR0894,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Qtd. Animais"
			STR0895,STR0895,STR0895,;//DESC//DESC//DESC 															//"Quantidade de Animais"
			"99",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	Aadd(aSX3,{"TU4",,"TU4_VALANI","N",14,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
			2,STR0896,STR0896,STR0896,;  		//Decimal//Titulo//Titulo SPA//Titulo ENG 				//"Valor Animal"
			STR0897,STR0897,STR0897,;//DESC//DESC//DESC 															//"Valor Despesa Animais"
			"@E 99,999,999,999.99",,X3_EMUSO_USADO,,;  	//Picture//VALID//USADO//RELACAO
			"",1,X3_USADO_RESERV,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
			"S","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
			""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
			"",""," ",""," ","S","",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
			"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
			
	aAdd(aHelp,{'TU4_NOMPRO','Proprietário dos Animais.'})
	aAdd(aHelpSPA,{'TU4_NOMPRO','Propietario de los animales.'})
	aAdd(aHelpENG,{'TU4_NOMPRO','Animal Owner.'})
	
	aAdd(aHelp,{'TU4_ENDPRO','Endereço do Proprietário do Animal.'})
	aAdd(aHelpSPA,{'TU4_ENDPRO','Direccion del propietario del animal.'})
	aAdd(aHelpENG,{'TU4_ENDPRO','Animal Owner Address.'})
	
	aAdd(aHelp,{'TU4_CIDPRO','Cidade do Proprietário.'})
	aAdd(aHelpSPA,{'TU4_CIDPRO','Ciudad del Propretario.'})
	aAdd(aHelpENG,{'TU4_CIDPRO','Owner City.'})
	
	aAdd(aHelp,{'TU4_UFPRO' ,'Estado do Proprietário do Animal.'})
	aAdd(aHelpSPA,{'TU4_UFPRO','Estado del propietario del animal.'})
	aAdd(aHelpENG,{'TU4_UFPRO','Animal Owner State.'})
	
	aAdd(aHelp,{'TU4_TELPRO','Telefone do Proprietário dos Animais.'})
	aAdd(aHelpSPA,{'TU4_TELPRO','Telefono del propietario de los animales.'})
	aAdd(aHelpENG,{'TU4_TELPRO','Animal Owner Phone.'})
	
	aAdd(aHelp,{'TU4_TIPANI','Tipo de Animal.'})
	aAdd(aHelpSPA,{'TU4_TIPANI','Tipo de Animal.'})
	aAdd(aHelpENG,{'TU4_TIPANI','Type of Animal.'})
	
	aAdd(aHelp,{'TU4_QTDANI','Quantidade de Animais.'})
	aAdd(aHelpSPA,{'TU4_QTDANI','Cantidad de Animales.'})
	aAdd(aHelpENG,{'TU4_QTDANI','Quantity of Animals.'})
	
	aAdd(aHelp,{'TU4_VALANI','Valor da Despesa com Animais.'})
	aAdd(aHelpSPA,{'TU4_VALANI','Valor del gasto con animales.'})
	aAdd(aHelpENG,{'TU4_VALANI','Animal Expenses Value.'})
	
	
	//Altera os campos de animais da TRH para 'Nao Usado'
	aAdd(aSx3Alter,{"TRH","TRH_NOMPRO","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_ENDPRO","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_CIDPRO","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_UFPRO","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_TELPRO","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_TIPANI","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_QTDANI","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_VALANI","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TRH","TRH_VALANI","X3_PICTURE","@ 99,999,999,999.99"})
	If NGCADICBASE("TU4_VALANI","A","TU4",.F.)
		aAdd(aSx3Alter,{"TU4","TU4_VALANI","X3_PICTURE","@ 99,999,999,999.99"})
	Endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fMNT23FIM ³Autor ³ Rafael Reinert        ³ Data ³14/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Alimenta a TU4 e mostra mensagens.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMNT23                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function fMNT23FIM() 
Local nQtd := 0
cAliasQry := GetNextAlias()
cQuery := " SELECT TRH.TRH_NUMSIN, TRH.TRH_NOMPRO, TRH.TRH_ENDPRO, TRH.TRH_CIDPRO, TRH.TRH_UFPRO, TRH.TRH_TELPRO, TRH.TRH_TIPANI, TRH.TRH_QTDANI, TRH.TRH_VALANI"
cQuery += " FROM " + RetSqlName("TRH")+" TRH"
cQuery += " WHERE TRH.TRH_NOMPRO  <> '' AND TRH.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

(cAliasQry)->(dbGoTop())
If (cAliasQry)->(!Eof())
	While (cAliasQry)->(!Eof())
		dbSelectArea("TU4")
		dbSetOrder(1)
		If !dbSeek(xFilial("TU4")+(cAliasQry)->TRH_NUMSIN+"001")
	   	nQtd ++
	   	RecLock("TU4",.T.)
	   	TU4->TU4_FILIAL := xFilial("TRH")
	   	TU4->TU4_NUMSIN := (cAliasQry)->TRH_NUMSIN
	   	TU4->TU4_SEQANI := "001"
	   	TU4->TU4_NOMPRO := (cAliasQry)->TRH_NOMPRO
	   	TU4->TU4_ENDPRO := (cAliasQry)->TRH_ENDPRO
	   	TU4->TU4_CIDPRO := (cAliasQry)->TRH_CIDPRO
	   	TU4->TU4_UFPRO  := (cAliasQry)->TRH_UFPRO
	   	TU4->TU4_TELPRO := (cAliasQry)->TRH_TELPRO
	   	TU4->TU4_TIPANI := (cAliasQry)->TRH_TIPANI
	   	TU4->TU4_QTDANI := (cAliasQry)->TRH_QTDANI
	   	TU4->TU4_VALANI := (cAliasQry)->TRH_VALANI
	   	MsUnLock("TU4")
	  	Endif
		dbSelectArea((cAliasQry))
		dbSkip()	  	
	End
	NGUpdObserv("Foram incluídos " +cValtoChar(nQtd)+ " registros na tabela TU4.")
Else
	NGUpdObserv("Não foram incluídos registros na tabela TU4.")
EndIf
       


Return

