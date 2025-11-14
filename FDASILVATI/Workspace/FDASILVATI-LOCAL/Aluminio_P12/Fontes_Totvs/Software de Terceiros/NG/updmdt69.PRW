#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH.ch"

#DEFINE _nVERSAO 1 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT69
Criação do campo 'Genérico ?' na tabela de EPI x Fornecedor, e criação da 
tabela de relação de EPI's filhos x EPI genérico (TL0).

@return Nil

@sample
U_UPDMDT69()

@author Cezar Augusto Padilha
@since 03/04/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT69
	Local cModulo := "MDT"
	Local bPrepar := {|| fUPDMDT69()}
	Local bFinish := {|| fTermin() }
	Local nVersao := _nVERSAO

	NGCRIAUPD(cModulo,bPrepar,nVersao,bFinish)

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fUPDMDT69
Inicio do UPDMDTC3

@return Nil

@sample
fUPDMDT69()

@author Cezar Augusto Padilha
@since 03/04/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fUPDMDT69()
	Local cBox1 := STR1244 //"1=Não;2=Sim" 
	aSIX := {}
	aSX2 := {}
	aSX3 := {}
	aSX7 := {}
	aSX9 := {}
	
	//---------------------
	// PREPARANDO SX2
	//---------------------
	aAdd(aSX2,{"TN3"})
	aAdd(aSX2,{"TL0",NIL,STR1245,STR1245,STR1245,NGSX2MODO("TN3"),; //"Grupo de EPIs"
	  			"TL0_FILIAL+TL0_EPIGEN+TL0_EPIFIL+TL0_FORNEC+TL0_LOJA+TL0_NUMCAP+TL0_DTINIC+TL0_DTFIM"})

	//---------------------
	// PREPARANDO SX3 
	//---------------------
	aAdd(aSX3,{	"TN3",Nil,"TN3_GENERI","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR1246,STR1246,STR1246,; //"Produto"
				STR1246,STR1246,STR1246,;//"Produto"
				"@!",;//Picture
				"Pertence('12') .and. NG620TN3G()",;//Valid
				X3_EMUSO_USADO,;//Usado
				"IF(INCLUI,'1',TN3->TN3_GENERI)",;//Relacao
				"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
				"","S","A","R","",;//Propri,Browse,Visual,Context,Obrigat
				"",;	//VldUser
				cBox1,cBox1,cBox1,;//Box Port.,Box Esp.,Box Ing.
				"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder		
				"N","","","",""," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	// TL0_FILIAL
	aAdd(aSX3,{"TL0",NIL,"TL0_FILIAL","C",FwSizeFilial(),;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Len(xFilial("SA1"))
				0,STR0111,STR0111,STR0111,;  	//Decimal//Titulo//Titulo SPA//Titulo  //"Filial"
				STR0111,STR0111,STR0111,;		//DESC//DESC//DESC
				"@!","",X3_NAOUSADO_RESERV,"",;  	//Picture//VALID//USADO//RELACAO
				"",1,X3_NAOUSADO_USADO,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"N","A","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				""," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"",""," "," "," ","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_EPIGEN
	aAdd(aSX3,{"TL0",NIL,"TL0_EPIGEN","C",TAMSX3("B1_COD")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1247,STR1247,STR1247,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cód. EPI Pai"
				STR1248,STR1248,STR1248,;        	//DESC//DESC//DESC //"Código EPI Pai"
				"@!","",X3_EMUSO_USADO,"",;  	//Picture//VALID//USADO//RELACAO
				"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"N","A","R",,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","030","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//TL0_FORNEC
	aAdd(aSX3,{"TL0",NIL,"TL0_FORNEC","C",TAMSX3("A2_COD")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR0243,STR0243,STR0243,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cód. EPI Pai"
				STR1249,STR1249,STR1249,;        	//DESC//DESC//DESC //"Código EPI Pai"
				"@!","",X3_EMUSO_USADO,"SA2->A2_COD",;  	//Picture//VALID//USADO//RELACAO
				"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"N","A","R",,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","001","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//TL0_LOJA
	aAdd(aSX3,{"TL0",NIL,"TL0_LOJA","C",TAMSX3("A2_LOJA")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1250,STR1250,STR1250,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cód. EPI Pai"
				STR1251, STR1251,STR1251,;        	//DESC//DESC//DESC //"Código EPI Pai"
				"@!","",X3_EMUSO_USADO,"SA2->A2_LOJA",;  	//Picture//VALID//USADO//RELACAO
				"",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"N","A","R",,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","002","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_EPIFIL
	aAdd(aSX3,{"TL0",NIL,"TL0_EPIFIL","C",TAMSX3("B1_COD")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1252,STR1252,STR1252,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Cód. EPI Filho"
				STR1253,STR1253,STR1253,;        	//DESC//DESC//DESC //"Código EPI Pai"
				"@!","NG620VEPIF(M->TL0_EPIFIL)",X3_EMUSO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
				"MDTSB1",1,X3_OBRIGAT_RESERV,"","","S",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","A","R",,"",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","NG620EPIWN()","","030","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","S","N","N"}) 						//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_DESCRI
	aAdd(aSX3,{"TL0",NIL,"TL0_DESCRI","C",TAMSX3("B1_DESC")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1254,STR1254,STR1254,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Desc. EPI"
				STR1255,STR1255,STR1255,;        	//DESC//DESC//DESC //"Descrição EPI"
				"@!"," ",X3_EMUSO_USADO,"If(!Inclui,Posicione('SB1',1,xFilial('SB1')+TL0->TL0_EPIFIL,'B1_DESC'),'')",;  	//Picture//VALID//USADO//RELACAO
				"",1,X3_EMUSO_USADO,"","S","",; //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","V","V",,"",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_NUMCAP
	aAdd(aSX3,{"TL0",NIL,"TL0_NUMCAP","C",TAMSX3("TN3_NUMCAP")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1256,STR1256,STR1256,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Num. C.A."
				STR1257,STR1257,STR1257,;      	//DESC//DESC//DESC // "Num. Cert. Aprovação"
				"@!","D620CHK(3)",X3_EMUSO_USADO," ",; //Picture//VALID//USADO//RELACAO
				"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","A","R","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","NG620EPIWN()","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_DTVENC
	aAdd(aSX3,{"TL0",NIL,"TL0_DTVENC","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1258,STR1258,STR1258,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Venc. C.A."
				STR1259,STR1259,STR1259,;        	//DESC//DESC//DESC // "Dt. Vencimento C.A."
				"99/99/9999","",X3_EMUSO_USADO,"CTOD('')",; //Picture//VALID//USADO//RELACAO
				"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","A","R","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_DTINIC
	aAdd(aSX3,{"TL0",NIL,"TL0_DTINIC","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1260,STR1260,STR1260,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Dt. Inic."
				STR1261,STR1261,STR1261,;        	//DESC//DESC//DESC //"Data Inicio"
				"99/99/9999","NG620DTTL0(1)",X3_EMUSO_USADO,"If(Inclui,dDataBase,TL0->TL0_DTINIC)",; //Picture//VALID//USADO//RELACAO
				"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","A","R","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	// TL0_DTFIM
	aAdd(aSX3,{"TL0",NIL,"TL0_DTFIM","D",8,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
				0,STR1262,STR1262,STR1262,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Data Fim"
				STR1262,STR1262,STR1262,;        	//DESC//DESC//DESC //"Data Fim"
				"99/99/9999","NG620DTTL0(2)",X3_EMUSO_USADO,"CTOD('')",; //Picture//VALID//USADO//RELACAO
				"",1,X3_EMUSO_USADO,"","","",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
				"S","A","R","","",;	        //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
				" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
				"","","","","","N"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
				"","N","N","N"}) 					//ChkSQL,IdxSrv,Idx,Ortogra

	//---------------------
	// PREPARANDO SIX
	//---------------------
	aAdd(aSIX,{"TL0","1","TL0_FILIAL+TL0_EPIGEN+TL0_FORNEC+TL0_LOJA+TL0_EPIFIL",;
				STR1263,;
				STR1263,;
				STR1263,"S","   "," "})//"Filial + EPI Pai + Fornec. + Loja + EPI Filho"

	aAdd(aSIX,{"TL0","2","TL0_FILIAL+TL0_EPIGEN+TL0_FORNEC+TL0_LOJA+TL0_EPIFIL+TL0_NUMCAP+TL0_DTINIC+TL0_DTFIM",;
				STR1264,;
				STR1264,;
				STR1264,"S","   "," "})//"Fil+EPI Pai+Fornec.+Loja+EPI Filho+Num C.A+Dt. Ini+Dt. Fim"

	aAdd(aSIX,{"TL0","3","TL0_FILIAL+TL0_EPIFIL",;
				STR1265,;
				STR1265,;
				STR1265,"S","   "," "})//"Fil+EPI Pai+Fornec.+Loja+EPI Filho+Num C.A+Dt. Ini+Dt. Fim"

	//---------------------
	// PREPARANDO SX9
	//---------------------
	aADD(aSX9, {"SB1","","TL0","B1_COD"	,"TL0_EPIFIL" ,"S","1","N"," ","S","S"})
	//---------------------
	// PREPARANDO Help 
	//---------------------	
	aAdd(aHelp,{"TN3_GENERI" ,STR1266})//"Indica se o EPI é um EPI genérico ou não"
	aAdd(aHelp,{"TL0_FILIAL" ,STR1267})//"Indica a filial do Grupo de EPIs"
	aAdd(aHelp,{"TL0_EPIPAI" ,STR1268})//"Indica o código do EPI genérico"
	aAdd(aHelp,{"TL0_FORNEC" ,STR1269})//"Indica o código do fornecedor do EPI"
	aAdd(aHelp,{"TL0_LOJA"   ,STR1270})//"Indica a loja do fornecedor do EPI genérico"
	aAdd(aHelp,{"TL0_EPIFIL" ,STR1271})//"Informe o código do EPi filho relacionados com o EPI genérico"
	aAdd(aHelp,{"TL0_NUMCAP" ,STR1272})//"Informe o número do certificado de aprovação do EPI"
	aAdd(aHelp,{"TL0_DTVENC" ,STR1273})//"Informe a data de vencimento do certificado de aprovação"
	aAdd(aHelp,{"TL0_DTINIC" ,STR1274})//"Informe a partir de que data o EPI filho estará disponível para entrega"
    aAdd(aHelp,{"TL0_DTFIM"  ,STR1275})//"Indica até que data o EPI filho estará disponível para entrega"

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fTermin
Término do UPDMDTC3, preenche campos TN3_GENERI com '1=Não'

@return Nil

@sample
fTermin()

@author Cezar Augusto Padilha
@since 05/04/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fTermin()
//--------------------------------------
// Preenchimento do campo TN3_GENERI
//-------------------------------------

dbSelectArea("TN3")
dbGoTop()
While TN3->(!Eof())
	If Empty(TN3->TN3_GENERI)
		RecLock("TN3",.F.)
		TN3->TN3_GENERI := '1'
		MsUnLock()
	Else
		Exit
	EndIf
	dbSelectArea("TN3")
	dbSkip()
End
//--------------------------------------
//Reordenação do campo TN3_GENERI
//--------------------------------------
NGSX3ORDER("TN3_GENERI","TN3","TN3_DESC")

Return .T.