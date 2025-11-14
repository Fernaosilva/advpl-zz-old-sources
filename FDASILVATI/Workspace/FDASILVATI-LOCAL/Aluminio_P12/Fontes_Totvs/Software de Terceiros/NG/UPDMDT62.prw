#include "Protheus.ch"
#include "UPDMDTCH.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT62
Unificacao das rotinas de Plano Emergencial MDT x SGA

@author Roger Rodrigues
@since 11/02/201 3
@version MP11
/*/
//---------------------------------------------------------------------

User Function UPDMDT62()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDT62INI() }
	Local nVersao := 03
	Local bFinish := {|| fMDT62FIM() }
	Local bVerEmp := {|| fSGA62PRE() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp) 

Return


//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT62INI
Define as mudancas a serem feitas nos dicionarios

@author Roger Rodrigues
@since 11/02/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function fMDT62INI()

	***************************************************
	// -- Preparando SX2
	***************************************************
	aSX2 := {}
						 
	aAdd(aSX2,{"TBB"})
	aAdd(aSX2,{"TBP"})
	aAdd(aSX2,{"TBQ"})
	aAdd(aSX2,{"TBR"})
	aAdd(aSX2,{"TBS"})
	aAdd(aSX2,{"TBV"})
	aAdd(aSX2,{"TBX"})
	aAdd(aSX2,{"TC5"})
	aAdd(aSX2,{"TJG"})
						 
	***************************************************
	// -- Alteracao do SX3
	***************************************************
	aSX3Alter := {}
	
	aAdd(aSX3Alter, {"TC5","TC5_TIPENV","X3_CBOX",STR1080})//"1=Usuário;2=Terceiro;3=Funcionário"
	aAdd(aSX3Alter, {"TC5","TC5_TIPENV","X3_CBOXSPA",STR1080})//"1=Usuário;2=Terceiro;3=Funcionário"
	aAdd(aSX3Alter, {"TC5","TC5_TIPENV","X3_CBOXENG",STR1080})//"1=Usuário;2=Terceiro;3=Funcionário"
	aAdd(aSX3Alter, {"TC5","TC5_CODMAT","X3_VALID","SGAVALQAASRA(M->TC5_CODMAT,'TC5_TIPENV') .And. Sg340Nome()"})
	aAdd(aSX3Alter, {"TC5","TC5_CODMAT","X3_WHEN","SGAF3QAASRA('TC5_CODMAT','TC5_TIPENV')"})
	
	
	aAdd(aSX3Alter, {"TBB","TBB_ELABOR","X3_WHEN","SGAF3QAASRA('TBB_ELABOR','TBB_TIPELA')"})
	aAdd(aSX3Alter, {"TBB","TBB_ELABOR","X3_VALID","SGAVALQAASRA(M->TBB_ELABOR,'TBB_TIPELA')"})
	aAdd(aSX3Alter, {"TBB","TBB_NOMELA","X3_RELACAO","IF(INCLUI,'',SGARETQAASRA(TBB->TBB_ELABOR,TBB->TBB_TIPELA))"})
	aAdd(aSX3Alter, {"TBB","TBB_NOMELA","X3_INIBRW","SGARETQAASRA(TBB->TBB_ELABOR,TBB->TBB_TIPELA)"})
	
	aAdd(aSX3Alter, {"TBB","TBB_RESPON","X3_WHEN","SGAF3QAASRA('TBB_RESPON','TBB_TIPRES')"})
	aAdd(aSX3Alter, {"TBB","TBB_RESPON","X3_VALID","SGAVALQAASRA(M->TBB_RESPON,'TBB_TIPRES')"})
	aAdd(aSX3Alter, {"TBB","TBB_NOMRES","X3_RELACAO","IF(INCLUI,'',SGARETQAASRA(TBB->TBB_RESPON,TBB->TBB_TIPRES))"})
	aAdd(aSX3Alter, {"TBB","TBB_NOMRES","X3_INIBRW","SGARETQAASRA(TBB->TBB_RESPON,TBB->TBB_TIPRES)"})
	
	aAdd(aSX3Alter, {"TBP","TBP_CODPAR","X3_WHEN","SGAF3QAASRA('TBP_CODPAR','TBP_TIPPAR')"})
	aAdd(aSX3Alter, {"TBP","TBP_CODPAR","X3_VALID","SGAVALQAASRA(M->TBP_CODPAR,'TBP_TIPPAR')"})
	aAdd(aSX3Alter, {"TBP","TBP_NOMPAR","X3_RELACAO","SGARETQAASRA(TBP->TBP_CODPAR,TBP->TBP_TIPPAR)"})
	aAdd(aSX3Alter, {"TBP","TBP_NOMPAR","X3_INIBRW","SGARETQAASRA(TBP->TBP_CODPAR,TBP->TBP_TIPPAR)"})
	
	
	aAdd(aSX3Alter, {"TBQ","TBQ_USUARI","X3_WHEN","SGAF3QAASRA('TBQ_USUARI','TBQ_TIPUSU')"})
	aAdd(aSX3Alter, {"TBQ","TBQ_USUARI","X3_VALID","SGAVALQAASRA(M->TBQ_USUARI,'TBQ_TIPUSU')"})
	aAdd(aSX3Alter, {"TBQ","TBQ_USUARI","X3_VLDUSER","                                      "})
	
	aAdd(aSX3Alter, {"TBR","TBR_USUARI","X3_WHEN","SGAF3QAASRA('TBR_USUARI','TBR_TIPUSU')"})
	aAdd(aSX3Alter, {"TBR","TBR_USUARI","X3_VALID","SGAVALQAASRA(M->TBR_USUARI,'TBR_TIPUSU')"})
	aAdd(aSX3Alter, {"TBR","TBR_USUARI","X3_VLDUSER","                                      "})
	aAdd(aSX3Alter, {"TBR","TBR_NOMUSU","X3_RELACAO","SGARETQAASRA(TBR->TBR_USUARI,TBR->TBR_TIPUSU)"})
	aAdd(aSX3Alter, {"TBR","TBR_NOMUSU","X3_INIBRW","SGARETQAASRA(TBR->TBR_USUARI,TBR->TBR_TIPUSU)"})
	
	
	aAdd(aSX3Alter, {"TBS","TBS_CODRES","X3_WHEN","SGAF3QAASRA('TBS_CODRES','TBS_TIPRES')"})
	aAdd(aSX3Alter, {"TBS","TBS_CODRES","X3_VALID","SGAVALQAASRA(M->TBS_CODRES,'TBS_TIPRES')"})
	
	aAdd(aSX3Alter, {"TBV","TBV_RESPON","X3_WHEN","SGAF3QAASRA('TBV_RESPON','TBV_TIPRES')"})
	aAdd(aSX3Alter, {"TBV","TBV_RESPON","X3_VALID","SGAVALQAASRA(M->TBV_RESPON,'TBV_TIPRES')"})
	aAdd(aSX3Alter, {"TBV","TBV_NOME","X3_RELACAO","SGARETQAASRA(TBV->TBV_RESPON,TBV->TBV_TIPRES)"})
	aAdd(aSX3Alter, {"TBV","TBV_NOME","X3_INIBRW","SGARETQAASRA(TBV->TBV_RESPON,TBV->TBV_TIPRES)"})
	
	
	aAdd(aSX3Alter, {"TBX","TBX_MAT","X3_WHEN","SGAF3QAASRA('TBX_MAT','TBX_TIPRES')"})
	aAdd(aSX3Alter, {"TBX","TBX_MAT","X3_VALID","SGAVALQAASRA(M->TBX_MAT,'TBX_TIPRES')"})
	
	aAdd(aSX3Alter, {"TJG","TJG_CODPLA","X3_VALID","EXISTCPO('TBB',M->TJG_CODPLA)"})
	aAdd(aSX3Alter, {"TJG","TJG_CODPLA","X3_F3","TBB"})
	aAdd(aSX3Alter, {"TJG","TJG_DESPLA","X3_RELACAO","NGSEEK('TBB',TJG->TJG_CODPLA,1,'TBB_DESPLA')"})
	
		
	aSX3 := {}
	
	aAdd(aSX3,{	"TBB",Nil,"TBB_MODULO","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1081,STR1081,STR1081,; //Tit. Port.,Tit.Esp.,Tit.Ing.  
					STR1081,STR1081,STR1081,;//Desc. Port.,Desc.Esp.,Desc.Ing. //#"Módulo"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA805"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"1=SGA;2=MDT","1=SGA;2=MDT","1=SGA;2=MDT",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBB",Nil,"TBB_TIPELA","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1082,STR1082,STR1082,; //Tit. Port.,Tit.Esp.,Tit.Ing.    //"Tp. Elabora."
					STR1085,STR1085,STR1085,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo de Elaborador"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA805"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing. //"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBB",Nil,"TBB_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.	//"Tp. Respon."
					STR1086,STR1086,STR1086,;//Desc. Port.,Desc.Esp.,Desc.Ing. //Tipo de Responsável
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA805"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBP",Nil,"TBP_TIPPAR","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1087,STR1087,STR1087,; //Tit. Port.,Tit.Esp.,Tit.Ing. 	//"Tp. Partici."
					STR1088,STR1088,STR1088,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Tipo de Participante"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA805"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing. //"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBQ",Nil,"TBQ_TIPUSU","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1089,STR1089,STR1089,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Tp. Usuário"
					STR1090,STR1090,STR1090,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo de Usuário"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA815"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBR",Nil,"TBR_TIPUSU","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1089,STR1089,STR1089,; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Tp. Usuário"
					STR1090,STR1090,STR1090,;//Desc. Port.,Desc.Esp.,Desc.Ing.//"Tipo de Usuário"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA815"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBS",Nil,"TBS_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Tp. Respon."
					STR1086,STR1086,STR1086,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Tipo de Responsável"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA815"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBV",Nil,"TBV_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Tp. Respon."
					STR1086,STR1086,STR1086,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Tipo de Responsável"
					"@!",;//Picture
					'Pertence("12") ',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA835"),"2","1") ',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	"TBX",Nil,"TBX_TIPRES","C",1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR1084,STR1084,STR1084,; //Tit. Port.,Tit.Esp.,Tit.Ing.   //"Tp. Respon."
					STR1086,STR1086,STR1086,;//Desc. Port.,Desc.Esp.,Desc.Ing.  //"Tipo de Responsável"
					"@!",;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(IsInCallStack("MDTA835"),"2","1")',;//Relacao
					"",1,X3_USADO_RESERV,"","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					STR1083,STR1083,STR1083,;//Box Port.,Box Esp.,Box Ing.//"1=Usuário;2=Funcionário"
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"N","","",""," "," "}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
																																									
	***************************************************
	// -- Alteracao do SX7
	***************************************************
	aSX7 := {}
	
	aAdd(aSX7,{"TMK_CALEND","001","SH7->H7_DESCRI","TMK_DESCAL","P","S","SH7", 1,'xFilial("SH7")+M->TMK_CALEND',"","S"})
	
	aAdd(aSX7,{"TBB_TIPELA","001","Space(TAMSX3('TBB_ELABOR')[1])","TBB_ELABOR","P","N","TBB", 1,'',"","S"})
	aAdd(aSX7,{"TBB_TIPELA","002","Space(TAMSX3('TBB_NOMELA')[1])","TBB_NOMELA","P","N","TBB", 1,'',"","S"})
	aAdd(aSX7,{"TBB_ELABOR","002","SRA->RA_NOME","TBB_NOMELA","P","S","SRA", 1,'xFilial("QAA")+M->TBB_ELABOR',"M->TBB_TIPELA == '2'","S"})
	
	aAdd(aSX7,{"TBB_TIPRES","001","Space(TAMSX3('TBB_RESPON')[1])","TBB_RESPON","P","N","TBB", 1,'',"","S"})
	aAdd(aSX7,{"TBB_TIPRES","002","Space(TAMSX3('TBB_NOMRES')[1])","TBB_NOMRES","P","N","TBB", 1,'',"","S"})
	aAdd(aSX7,{"TBB_RESPON","002","SRA->RA_NOME","TBB_NOMRES","P","S","SRA", 1,'xFilial("SRA")+M->TBB_RESPON',"M->TBB_TIPRES == '2'","S"})
	
	
	
	aAdd(aSX7,{"TBP_TIPPAR","001","Space(TAMSX3('TBP_CODPAR')[1])","TBP_CODPAR","P","N","TBP", 1,'',"","S"})
	aAdd(aSX7,{"TBP_TIPPAR","002","Space(TAMSX3('TBP_NOMPAR')[1])","TBP_NOMPAR","P","N","TBP", 1,'',"","S"})
	aAdd(aSX7,{"TBP_TIPPAR","003","Space(TAMSX3('TBP_CODFUN')[1])","TBP_CODFUN","P","N","TBP", 1,'',"","S"})
	aAdd(aSX7,{"TBP_TIPPAR","004","Space(TAMSX3('TBP_DESFUN')[1])","TBP_DESFUN","P","N","TBP", 1,'',"","S"})
	
	aAdd(aSX7,{"TBP_CODPAR","004","SRA->RA_NOME","TBP_NOMPAR","P","S","SRA", 1,'xFILIAL("SRA")+M->TBP_CODPAR',"GDFieldGet( 'TBP_TIPPAR') == '2'","S"})
	aAdd(aSX7,{"TBP_CODPAR","005","SRA->RA_CODFUNC","TBP_CODFUN","P","S","SRA", 1,'xFILIAL("SRA")+M->TBP_CODPAR',"GDFieldGet( 'TBP_TIPPAR')== '2'","S"})
	aAdd(aSX7,{"TBP_CODPAR","006","SRJ->RJ_DESC","TBP_DESFUN","P","S","SRJ", 1,'xFILIAL("SRJ")+M->TBP_CODFUN',"GDFieldGet( 'TBP_TIPPAR') == '2'","S"})
	
	aAdd(aSX7,{"TBQ_TIPUSU","001","Space(TAMSX3('TBQ_USUARI')[1])","TBQ_USUARI","P","N","TBQ", 1,'',"","S"})
	
	aAdd(aSX7,{"TBR_TIPUSU","001","Space(TAMSX3('TBR_USUARI')[1])","TBR_USUARI","P","N","TBR", 1,'',"","S"})
	aAdd(aSX7,{"TBR_TIPUSU","002","Space(TAMSX3('TBR_NOMUSU')[1])","TBR_NOMUSU","P","N","TBR", 1,'',"","S"})
	
	aAdd(aSX7,{"TBS_TIPRES","001","Space(TAMSX3('TBS_CODRES')[1])","TBS_CODRES","P","N","TBS", 1,'',"","S"})
	
	aAdd(aSX7,{"TBV_TIPRES","001","Space(TAMSX3('TBV_RESPON')[1])","TBV_RESPON","P","N","TBV", 1,'',"","S"})
	aAdd(aSX7,{"TBV_TIPRES","002","Space(TAMSX3('TBV_NOME')[1])","TBV_NOME","P","N","TBV", 1,'',"","S"})
	aAdd(aSX7,{"TBV_RESPON","002","SRA->RA_NOME","TBV_NOME","P","S","SRA", 1,'xFilial("SRA")+M->TBV_RESPON',"M->TBV_TIPRES == '2'","S"})
	
	aAdd(aSX7,{"TBX_TIPRES","001","Space(TAMSX3('TBX_MAT')[1])","TBX_MAT","P","N","TBX", 1,'',"","S"})                                  
	
	

	
	aSX7Alter := {}
	
	aAdd(aSX7Alter, {"TBB_ELABOR","001","X7_CONDIC","M->TBB_TIPELA == '1'"})
	aAdd(aSX7Alter, {"TBB_RESPON","001","X7_CONDIC","M->TBB_TIPRES == '1'"})
	aAdd(aSX7Alter, {"TBV_RESPON","001","X7_CONDIC","M->TBv_TIPRES == '1'"})
	
	aAdd(aSX7Alter, {"TBP_CODPAR","001","X7_CONDIC","GDFieldGet( 'TBP_TIPPAR') == '1'"})
	aAdd(aSX7Alter, {"TBP_CODPAR","002","X7_CONDIC","GDFieldGet( 'TBP_TIPPAR') == '1'"})
	aAdd(aSX7Alter, {"TBP_CODPAR","003","X7_CONDIC","GDFieldGet( 'TBP_TIPPAR') == '1'"})   	
	
	
	aAdd(aSX7Alter, {"TJG_CODPLA","001","X7_REGRA","TBB->TBB_DESPLA"})	
	aAdd(aSX7Alter, {"TJG_CODPLA","001","X7_ALIAS","TBB"})	
	aAdd(aSX7Alter, {"TJG_CODPLA","001","X7_CHAVE","xFilial('TBB')+M->TJG_CODPLA"})	
	
	
	***************************************************
	// -- Alteracao do SXB
	***************************************************
	aAreaXXX := GetArea()
	dbSelectArea( "SXB" )
	dbSetOrder( 1 )
	If dbSeek( Padr( "TBB" , Len( SXB->XB_ALIAS ) ) + "6" ) .And. !( "cTipPE" $ SXB->XB_CONTEM )
		RecLock( "SXB" , .F. )
		SXB->XB_CONTEM := "Type( 'cTipPE' ) <> 'C' .Or. cTipPE == TBB->TBB_MODULO"
		SXB->( MsUnLock() )
	Else
		aADD( aSXB , { "TBB" , "6" , "01" ,"  " , " " , " " , " " , "Type( 'cTipPE' ) <> 'C' .Or. cTipPE == TBB->TBB_MODULO" } )
	EndIf
	RestArea( aAreaXXX )
	
//GDFieldGet( "TBP_TIPPAR")


	***************************************************
	// -- Inclusao de Helps
	***************************************************
	aHelp := {}
	aAdd(aHelp,{"TBB_MODULO", STR1095})//"Indica o módulo do Plano Emergencial. 1=SGA;2=MDT"
	aAdd(aHelp,{"TBB_TIPELA", STR1091})//"Indica se o Elaborador pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBB_TIPRES", STR1092})//"Indica se o Responsável pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBP_TIPPAR", STR1093})//"Indica se o Participante pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBQ_TIPUSU", STR1094})//"Indica se o Usuário pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBR_TIPUSU", STR1094})//"Indica se o Usuário pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBS_TIPRES", STR1092})//"Indica se o Responsável pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBV_TIPRES", STR1092})//"Indica se o Responsável pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TBX_TIPRES", STR1092})//"Indica se o Responsável pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"
	aAdd(aHelp,{"TC5_TIPENV", STR1277})//"Indica se o Responsável pertence ao cadastro de Usuários ou Funcionários. 1=Usuário;2=Funcionário"

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDT62FIM
Define as mudancas a serem feitas na base de dados

@author Roger Rodrigues
@since 11/02/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function fMDT62FIM()
	Local i, j, k, nPos, nPosCpo, nPosFil, nPosCod, nReg, nTable
	Local nAlias, cCodSXE
	Local aTabela := {}, aCpoResp := {}, aCpoPAE := {}, aCpoOco := {}, aCpoSim := {}, aCpoChk := {}
	Local aReg := {}, aCodPAE := {}, aCodOco := {}, aCodSim := {}, aCodChk := {}
	Local aTree := {}
	Local aAC9 := {}
	Local aACB := {}  
                                                                                                   
	Private Inclui := .T.
	
	
	ModifyOrderField()
	
	//---------------------------------------------------------------
	// Preenche novo combobox das tabelas (1=Usuário;2=Funcionário)
	//---------------------------------------------------------------
	
	//Plano Emergencial
	dbSelectArea("TBB")
	If TBB->(FieldPos("TBB_TIPELA")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBB->TBB_TIPELA) .or. Empty(TBB->TBB_TIPRES) .or. Empty(TBB->TBB_MODULO)
				Reclock("TBB",.F.)
				If Empty(TBB->TBB_TIPELA) .and. !Empty(TBB->TBB_ELABOR)
					TBB->TBB_TIPELA := "1"
				Endif
				If Empty(TBB->TBB_TIPRES) .and. !Empty(TBB->TBB_RESPON)
					TBB->TBB_TIPRES := "1"
				Endif
				If Empty(TBB->TBB_MODULO)
					TBB->TBB_MODULO := "1"
				Endif
				MsUnlock("TBB")
			EndIf
			dbSelectArea("TBB")
			dbSkip()
		End
	Endif
	
	//Participantes do Plano Emerg
	dbSelectArea("TBP")
	If TBP->(FieldPos("TBP_TIPPAR")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBP->TBP_TIPPAR)
				Reclock("TBP",.F.)
				If Empty(TBP->TBP_TIPPAR) .and. !Empty(TBP->TBP_CODPAR)
					TBP->TBP_TIPPAR := "1"
				Endif
				MsUnlock("TBP")
			EndIf
			dbSelectArea("TBP")
			dbSkip()
		End
	Endif
	
	//Checklist Executados
	dbSelectArea("TBQ")
	If TBQ->(FieldPos("TBQ_TIPUSU")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBQ->TBQ_TIPUSU)
				Reclock("TBQ",.F.)
				If Empty(TBQ->TBQ_TIPUSU) .and. !Empty(TBQ->TBQ_USUARI)
					TBQ->TBQ_TIPUSU := "1"
				Endif
				MsUnlock("TBQ")
			EndIf
			dbSelectArea("TBQ")
			dbSkip()
		End
	Endif
	
	//Opþ§es dos Checklist Execut
	dbSelectArea("TBR")
	If TBR->(FieldPos("TBR_TIPUSU")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBR->TBR_TIPUSU)
				Reclock("TBR",.F.)
				If Empty(TBR->TBR_TIPUSU) .and. !Empty(TBR->TBR_USUARI)
					TBR->TBR_TIPUSU := "1"
				Endif
				MsUnlock("TBR")
			EndIf
			dbSelectArea("TBR")
			dbSkip()
		End
	Endif
	
	//Hist¾rico dos Checklist Exec
	dbSelectArea("TBS")
	If TBS->(FieldPos("TBS_TIPRES")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBS->TBS_TIPRES)
				Reclock("TBS",.F.)
				If Empty(TBS->TBS_TIPRES) .and. !Empty(TBS->TBS_CODRES)
					TBS->TBS_TIPRES := "1"
				Endif
				MsUnlock("TBS")
			EndIf
			dbSelectArea("TBS")
			dbSkip()
		End
	Endif
	
	//OcorrÛncia do Plano Emerg
	dbSelectArea("TBV")
	If TBV->(FieldPos("TBV_TIPRES")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBV->TBV_TIPRES)
				Reclock("TBV",.F.)
				If Empty(TBV->TBV_TIPRES) .and. !Empty(TBV->TBV_RESPON)
					TBV->TBV_TIPRES := "1"
				Endif
				MsUnlock("TBV")
			EndIf
			dbSelectArea("TBV")
			dbSkip()
		End
	Endif
	
	//Aviso de OcorrÛncia
	dbSelectArea("TBX")
	If TBX->(FieldPos("TBX_TIPRES")) > 0
		dbSetOrder(1)
		dbGoTop()
		While !Eof()
			If Empty(TBX->TBX_TIPRES)
				Reclock("TBX",.F.)
				If Empty(TBX->TBX_TIPRES) .and. !Empty(TBX->TBX_MAT)
					TBX->TBX_TIPRES := "1"
				Endif
				MsUnlock("TBX")
			EndIf
			dbSelectArea("TBX")
			dbSkip()
		End
	Endif
	
	If AliasInDic("TJK")
		
		//As tabelas TBB, TBV, TBF e TBD devem estar nesta ordem pois tem os codigos sequenciais
		aTabela := {{"TBB","TJK"},{"TBV","TJX"},{"TBF","TJO"},{"TBD","TJM"},{"TBC","TJL"},{"TBE","TJN"},{"TBG","TJP"},{"TBM","TJQ"},{"TBN","TJR"},;
							{"TBO","TJS"},{"TBP","TJT"},{"TBQ","TJU"},{"TBR","TJV"},{"TBS","TJI"},{"TBT","TJH"},{"TBU","TJW"},{"TBX","TJY"},{"TC1","TJJ"},;
							{"TC2","TKW"},{"TC3","TKX"},{"TC5","TKY"},{"TC7","TKC"},{"TCI","TJZ"}}					
	    
		For i:= 1 to len(aTabela)
			DbSelectArea(aTabela[i][1])
			DbSelectArea(aTabela[i][2])
		Next i                 
		DbSelectArea("AC9")
		aCpoResp := {{"TBB_ELABOR","TJK_ELABOR","TBB_TIPELA"},{"TBB_RESPON","TJK_RESPON","TBB_TIPRES"},{"TBP_CODPAR","TJT_CODPAR","TBP_TIPPAR"},;
							{"TBQ_USUARI","TJU_USUARI","TBQ_TIPUSU"},{"TBR_USUARI","TJV_USUARI","TBR_TIPUSU"},{"TBS_CODRES","TJI_CODRES","TBS_TIPRES"},;
							{"TBV_RESPON","TJX_RESPON","TBV_TIPRES"},{"TBX_MAT","TJY_MAT","TBX_TIPRES"}}
	
		//A ordem dos campos dos arrays abaixo deve ser mantida, pois os primeiros sao os chaves
		aCpoPAE := {{"TBB_CODPLA","TJK_CODPLA"},{"TBC_CODPLA","TJL_CODPLA"},{"TBM_PLAINI","TJQ_PLAINI"},{"TBM_PLAFIM","TJQ_PLAFIM"},;
						{"TBO_CODPLA","TJS_CODPLA"},{"TBP_CODPLA","TJT_CODPLA"},{"TBU_CODPLA","TJW_CODPLA"},{"TBV_CODPLA","TJX_CODPLA"},;
						{"TC1_CODPLA","TJJ_CODPLA"},{"TC2_CODPLA","TKW_CODPLA"},{"TC3_CODPLA","TKX_CODPLA"},;
						{"TBF_CODPLA","TJO_CODPLA"},{"TBG_CODPLA","TJP_CODPLA"},{"TJG_CODPLA","TJG_CODPLA"}}
	
		aCpoOco := {{"TBV_CODOCO","TJX_CODOCO"},{"TBX_CODOCO","TJY_CODOCO"},{"TC1_CODOCO","TJJ_CODOCO"},{"TC2_CODOCO","TKW_CODOCO"},;
						{"TC3_CODOCO","TKX_CODOCO"},{"TC5_CODOCO","TKY_CODOCO"},{"TC7_CODOCO","TKC_CODOCO"},{"TCI_CODOCO","TJZ_CODOCO"}}
	
		aCpoSim := {{"TBM_CODPLA","TJQ_CODPLA"},{"TBN_CODPLA","TJR_CODPLA"},;
						{"TBQ_CODPLA","TJU_CODPLA"},{"TBR_PLANO","TJV_PLANO"},{"TBS_PLANO","TJI_PLANO"}}
	
		aCpoChk := {{"TBD_CODCHK","TJM_CODCHK"},{"TBE_CODCHK","TJN_CODCHK"},{"TBG_CODCHK","TJP_CODCHK"},{"TBQ_CHKLIS","TJU_CHKLIS"},;
						{"TBR_CHKLIS","TJV_CHKLIS"},{"TBS_CODCHK","TJI_CODCHK"},{"TBT_CODCHK","TJH_CODCHK"}}
	
											
		aReg := {}
		Begin Transaction
			//Copia informacoes
			For j:=1 to Len(aTabela)

				//Força a verificação da existencia das tabelas
				If AliasInDic(aTabela[j][1]) .And. AliasInDic(aTabela[j][2])
			
					aAdd(aReg, {aTabela[j][2], {}})
					nTable := Len(aReg)
					dbSelectArea(aTabela[j][2])
					dbSetOrder(1)
					dbGoTop()
					While !Eof()
						
						dbSelectArea(aTabela[j][2])
						aAdd(aReg[Len(aReg)][2],Array(FCount(),2))
						
						For i:=1 to FCount()
							aTail(aReg[nTable][2])[i][1] := FieldName(i)
							aTail(aReg[nTable][2])[i][2] := &(aTabela[j][2]+"->"+FieldName(i))
						Next i
						
						dbSelectArea(aTabela[j][2])
						dbSkip()
					EndDo
					
				EndIf
			Next j
			
			//------------------------------------------------------------
			//Processo de inclusão de registros nas tabelas de MDT
			//------------------------------------------------------------

			// Percorre todas as tabelas
			For nTable := 1 to Len(aReg)
				
				// Percorre todos os registros salvos
				For nReg := 1 to Len(aReg[nTable][2])
					
					//Localiza posição na array para a FILIAL
					nPosFil := aScan(aReg[nTable][2][nReg], {|x| "_FILIAL" $ x[1]})
					
					//Localiza a tabela que receberá as informações
					nAlias := aScan(aTabela,{|x| x[2] == SubStr(aReg[nTable][2][nReg][nPosFil][1],1,3)})
					
					If !Empty(aReg[nTable][2][nReg][nPosFil][2])
						cFilAnt := aReg[nTable][2][nReg][nPosFil][2]
					Endif
					
					If aTabela[nAlias][1] == "TBB"
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == aCpoPAE[1][2]}) //TJK_CODPLA   
						cCodSXE := GetSXENum("TBB","TBB_CODPLA")
						dbSelectArea("TBB")
						dbSetOrder(1)
						While dbSeek(xFilial("TBB")+cCodSXE)
							ConfirmSX8()
							cCodSXE := GetSXENum("TBB","TBB_CODPLA")
						End
						
						ConfirmSX8()
						
						// 				FILIAL ANTIGA							 ,	CODIGO ANTIGO						, FILIAL NOVA	, CODIGO NOVO
						aAdd(aCodPAE, {aReg[nTable][2][nReg][nPosFil][2], aReg[nTable][2][nReg][nPosCpo][2], xFilial("TBB"), cCodSXE})
						
					ElseIf aTabela[nAlias][1] == "TBV"
					
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == aCpoOco[1][2]}) //"TJX_CODOCO"
						cCodSXE := Sg340TBVNum() //Função do SGAA340 para incremento

						// 				FILIAL ANTIGA							 ,	CODIGO ANTIGO						, FILIAL NOVA	, CODIGO NOVO
						aAdd(aCodOco, {aReg[nTable][2][nReg][nPosFil][2], aReg[nTable][2][nReg][nPosCpo][2], xFilial("TBV"), cCodSXE})	

					ElseIf aTabela[nAlias][1] == "TBM"
					
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == aCpoSim[1][2]}) //TJQ_CODPLA
						cCodSXE := Sg240Seq()
					
						// 				FILIAL ANTIGA							 ,	CODIGO ANTIGO						, FILIAL NOVA	, CODIGO NOVO
						aAdd(aCodSim, {aReg[nTable][2][nReg][nPosFil][2], aReg[nTable][2][nReg][nPosCpo][2], xFilial("TBM"), cCodSXE})
													
					ElseIf aTabela[nAlias][1] == "TBD"
					
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == aCpoChk[1][2]}) //TJM_CODCHK
						cCodSXE := aReg[nTable][2][nReg][nPosCpo][2]
						
						dbSelectArea("TBD")
						dbSetOrder(1)
						While dbSeek(xFilial("TBD")+cCodSXE)
							cCodSXE := Soma1(cCodSXE)
						EndDo
						
						//Caso o código seja modificado, adiciona na array para troca						
						If cCodSXE <> aReg[nTable][2][nReg][nPosCpo][2]
							// 				FILIAL ANTIGA							 ,	CODIGO ANTIGO						, FILIAL NOVA	, CODIGO NOVO
							aAdd(aCodChk, {aReg[nTable][2][nReg][nPosFil][2], aReg[nTable][2][nReg][nPosCpo][2], xFilial("TBD"), cCodSXE})
						EndIf
						
					ElseIf aTabela[nAlias][1] == "TBC"
						
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == "TJL_CODNIV"}) 
						
						If aScan(aTree,{|x| x[1] == aReg[nTable][2][nReg][nPosCpo][2]}) == 0
							aAdd(aTree,{aReg[nTable][2][nReg][nPosCpo][2],cFilAnt})
						EndIf 
						
					ElseIf aTabela[nAlias][1] == "TC1"
						
						nPosCpo := aScan(aReg[nTable][2][nReg], {|x| x[1] == "TJJ_CODNIV"})
						
						If aScan(aTree,{|x| x[1] == aReg[nTable][2][nReg][nPosCpo][2]}) == 0
							aAdd(aTree,{aReg[nTable][2][nReg][nPosCpo][2],cFilAnt})
						EndIf 
						
					Endif
					
					dbSelectArea(aTabela[nAlias][1])
					Reclock(aTabela[nAlias][1], .T.)
					
					For i := 1 to FCount()
						If "_FILIAL" $ FieldName(i)
							FieldPut(i, xFilial(aTabela[nAlias][1]))
						ElseIf "TBB_MODULO" $ FieldName(i)
							FieldPut(i, "2")//INFORMAÇÃO VEIO DO MDT 
						ElseIf (nPos := aScan(aReg[nTable][2][nReg], {|x| Substr(x[1],4) == Substr(FieldName(i),4)})) > 0 // VERIFICA SE CAMPO ESTÁ NA ARRAY
							If "TC5_TIPENV" $ FieldName(i) .and. aReg[nTable][2][nReg][nPos][2] == "1"
								FieldPut(i, "3")//Funcionario SRA
							Else
								aCodigo := {}
								If (nPosCpo := aScan(aCpoPAE, {|x| x[1] == FieldName(i)})) > 0 //Plano Emergencial
									aCodigo := aCodPAE 
								ElseIf (nPosCpo := aScan(aCpoOco, {|x| x[1] == FieldName(i)})) > 0
									aCodigo := aCodOco
								ElseIf (nPosCpo := aScan(aCpoSim, {|x| x[1] == FieldName(i)})) > 0
									aCodigo := aCodSim
								ElseIf (nPosCpo := aScan(aCpoChk, {|x| x[1] == FieldName(i)})) > 0
									aCodigo := aCodChk
								Else
									FieldPut(i, aReg[nTable][2][nReg][nPos][2])
								Endif
								
								//Verifica se o Código da tabela em questão não foi alterado
								If nPosCpo > 0
									//Verifica se Filial Antiga + Código Antigo não está na chave
									If (nPosCod := aScan(aCodigo, {|x| x[1]+x[2] == aReg[nTable][2][nReg][nPosFil][2] + aReg[nTable][2][nReg][nPos][2]})) > 0
										//Coloca novo codigo, ao invés do antigo
										FieldPut(i, aCodigo[nPosCod][4])
									Else
										//Insere valor da tabela antiga
										FieldPut(i, aReg[nTable][2][nReg][nPos][2])
									Endif
								EndIf
								
							Endif
							If (nPosCpo := aScan(aCpoResp, {|x| x[1] == FieldName(i)})) > 0 .and. !Empty(aReg[nTable][2][nReg][nPos][2])
								FieldPut(FieldPos(aCpoResp[nPosCpo][3]), "2")//Funcionario
							Endif
						Endif
					Next i
					(aTabela[nAlias][1])->(MsUnlock())
					
					
					
				Next nReg
			Next nTable
			
			
			
			//-------------------------------------------------
			// Copia Registros do banco de conhecimento
			//-------------------------------------------------
			
			DbSelectArea("AC9")
			AC9->(DbGoTop())		                                                  
				
			While AC9->(!Eof())
			
				If AC9->AC9_ENTIDA $ "TJK,TJM,TJR"
				
					AADD(aAC9,{AC9->AC9_FILIAL ,AC9->AC9_FILENT,AC9->AC9_ENTIDA, AC9->AC9_CODENT, AC9->AC9_CODOBJ,AC9->(Recno()),"",0})			
					
				Endif
			     
				AC9->(DbSkip())
			Enddo    
			
			
			//gravando novos registros
			For i :=1 to len(aAC9)

				If aAC9[i][3]=="TJK" .AND. aScan(aCodPAE,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])}) > 0
				
					DbSelectArea("AC9")
					RecLock("AC9",.T.)			
					AC9->AC9_FILIAL := aAC9[i][1]
					AC9->AC9_FILENT := aCodPAE[aScan(aCodPAE,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][3]
					AC9->AC9_ENTIDA := "TBB"
					AC9->AC9_CODENT := Alltrim(AC9->AC9_FILENT)+aCodPAE[aScan(aCodPAE,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][4]
					AC9->AC9_CODOBJ := aAC9[i][5]
					AC9->(MsUnlock())			
					
				ElseIf aAC9[i][3]=="TJM" .AND. aScan(aCodChk,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])}) > 0
				
					DbSelectArea("AC9")
					RecLock("AC9",.T.)			
					AC9->AC9_FILIAL := aAC9[i][1]
					AC9->AC9_FILENT := aCodChk[aScan(aCodChk,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][3]
					AC9->AC9_ENTIDA := "TBD"
					AC9->AC9_CODENT := Alltrim(AC9->AC9_FILENT)+aCodChk[aScan(aCodChk,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][4]
					AC9->AC9_CODOBJ := aAC9[i][5]
					AC9->(MsUnlock())
					
				ElseIf aScan(aCodSim,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])}) > 0
				
					DbSelectArea("AC9")
					RecLock("AC9",.T.)			
					AC9->AC9_FILIAL := aAC9[i][1]
					AC9->AC9_FILENT := aCodChk[aScan(aCodSim,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][3]
					AC9->AC9_ENTIDA := "TBN"
					AC9->AC9_CODENT := Alltrim(AC9->AC9_FILENT)+aCodChk[aScan(aCodSim,{|x| alltrim(x[1]+ x[2]) == Alltrim(aAC9[i][4])})][4]
					AC9->AC9_CODOBJ := aAC9[i][5]
					AC9->(MsUnlock())
				
				
				Endif
			Next i         
			
			//apagando registros antigos para não duplicar com reaplicação do update
			For i :=1 to len(aAC9)   
			    
				DbSelectArea("AC9")
				AC9->(DbGoTo(aAC9[i][6]))
				RecLock("AC9",.F.)
				AC9->(DbDelete())
				AC9->(MsUnlock())				 
			
			Next i
			
			//-------------------------
			// Exclui registros do MDT
			//-------------------------
			DeleteReg(aTabela)
			
			//-------------------------------------------------
			// Modifica a TAF de MDT para ser listado no SGA
			//-------------------------------------------------
			InsertTreeSGA(aTree)
			
		End Transaction
	Endif

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} InsertTreeSGA
Modifica a TAF de MDT para ser listado no SGA

@author Vitor Emanuel Batista
@since 07/03/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function InsertTreeSGA(aTree)
	Local nTree := 1
	
	While Len(aTree) >= nTree
		
		If aTree[nTree][1] <> "001"
			If !Empty(aTree[nTree][2])
				cFilAnt := aTree[nTree][2]
			EndIf
			
			dbSelectArea("TAF")
			dbSetOrder(8)
			If dbSeek(xFilial("TAF")+aTree[nTree][1])
				If Empty(TAF->TAF_MODSGA)
					RecLock("TAF",.F.)
					TAF->TAF_MODSGA := "X"
					MsUnLock()
				EndIf
				
				If aScan(aTree,{|x| x[1] == TAF->TAF_NIVSUP}) == 0
					aAdd(aTree,{TAF->TAF_NIVSUP,cFilAnt})
				EndIf
				
				dbSelectArea("TAF")
				dbSetOrder(1)
				dbSeek(xFilial("TAF")+"001"+aTree[nTree][1])
				While !Eof() .And. TAF->TAF_FILIAL+TAF->TAF_CODEST+TAF->TAF_NIVSUP == xFilial("TAF")+"001"+aTree[nTree][1]

					If aScan(aTree,{|x| x[1] == TAF->TAF_CODNIV}) == 0
						aAdd(aTree,{TAF->TAF_CODNIV,cFilAnt})
					EndIf
									
					dbSelectArea("TAF")
					dbSkip()
				EndDo
				
			EndIf
		EndIf
		
		nTree++
	EndDo
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} DeleteReg
Exclui todos registros do MDT para não duplicar SGA se rodar update novamente.

@author Vitor Emanuel Batista
@since 28/02/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function DeleteReg(aTabela)
	Local nTable
	
		For nTable := 1 to Len(aTabela)

			//Força a verificação da existencia das tabelas
			If AliasInDic(aTabela[nTable][2])
			
				dbSelectArea(aTabela[nTable][2])
				dbSetOrder(1)
				dbGoTop()
				While !Eof()
					
					RecLock(aTabela[nTable][2],.F.)
					dbDelete()
					MsUnLock()
					
					dbSelectArea(aTabela[nTable][2])
					dbSkip()
				EndDo
				
			EndIf
		Next nTable	

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} ModifyOrderField
Modifica o X3_ORDEM dos novos campos, para serem melhor apresentados
em tela 

@author Vitor Emanuel Batista
@since 28/02/2013
@version MP11
/*/
//---------------------------------------------------------------------
Static Function ModifyOrderField()

	NGSX3ORDER("TBB_TIPELA","TBB","TBB_ELABOR",,.F.)
	NGSX3ORDER("TBB_TIPRES","TBB","TBB_RESPON",,.F.)
	NGSX3ORDER("TBP_TIPPAR","TBP","TBP_CODPAR",,.F.)
	NGSX3ORDER("TBQ_TIPUSU","TBQ","TBQ_USUARI",,.F.)
	NGSX3ORDER("TBR_TIPUSU","TBR","TBR_USUARI",,.F.)
	NGSX3ORDER("TBS_TIPRES","TBS","TBS_CODRES",,.F.)
	NGSX3ORDER("TBV_TIPRES","TBV","TBV_RESPON",,.F.)
	NGSX3ORDER("TBX_TIPRES","TBX","TBX_CODRES",,.F.)
		
Return                          


//---------------------------------------------------------------------
/*/{Protheus.doc} fSGA62PRE
Verifica se update de laudo x plano emergencial foi aplicado

@author Thiago Santos
@since 06/03/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSGA62PRE()    
Local lRet := NGCADICBASE("TJG_CODPLA","A","TJG",.F.)

If IsInCallStack("NGCRIAUPD")
	If !lRet
		NGUpdObserv(STR1105+" UPDMDT53",.F.)//#"É necessário executar primeiramente o update" 
	EndIf
EndIf

Return lRet