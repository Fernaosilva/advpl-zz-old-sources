#Include "Protheus.ch"
#include "UPDNGCH.ch"

#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDMDT16  ³ Autor ³ Hugo Rizzo Pereira    ³ Data ³17/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria as tabelas relacionadas aos Responsaveis    ³±±
±±³          ³da Comissao Eleitoral                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT16()

Local cModulo := "MDT" 
Local bPrepar := {|| fMDT16() }
Local nVersao := UPDVERSAO
Local bFinish := {|| MDT16CARG() }
Local bVerEmp := {|| }
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ UPDMDT16  ³Autor ³ Hugo Rizzo Pereira    ³ Data ³17/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT16()

Local nTamCli   := 6
Local nTamLoj   := 2
Local nTamFil 	 := 2
                
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("B1_FILIAL")
	nTamFil := SX3->X3_TAMANHO
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("A1_COD")
	nTamCli := SX3->X3_TAMANHO
Endif
If dbSeek("A1_LOJA")
	nTamLoj := SX3->X3_TAMANHO
Endif

aSX2 		 := {}
aSIX 		 := {}
aSX7 		 := {}
aSX3 		 := {}
aSx9 		 := {}
aSXB      := {}
aHelp 	 := {}
aSx3Alter := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{'TK8',Nil,'RESPONSAVEL COMISSAO ELEITORAL','RESPONSAVEIS DA COMISSAO ELEITORAL','RESPONSAVEIS DA COMISSAO ELEITORAL','C','TK8_FILIAL+TK8_MANDAT+TK8_FILRE+TK8_MATRE'})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {'TK8','01','TK8_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			"Filial","Sucursal","Branch",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			"Filial do Sistema","Sucursal del Sistema","System Branch",;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_NAOUSADO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TK8','02','TK8_MANDAT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			"Cod. Mandato","Cod. Mandato","Cod. Mandato",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			"Código do Mandato","Código do Mandato","Código do Mandato",;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_NAOUSADO_USADO,;//Usado
			'',;//Relacao
			'',1,X3_NAOUSADO_RESERVV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TK8','03','TK8_FILRE','C',nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			"Filial Resp.","Filial Resp.","Filial Resp.",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			"Filial do Responsavel","Filial do Responsavel","Filial do Responsavel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'',;//Relacao
			'XM0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
			'MDTA635VLF()',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TK8','04','TK8_MATRE','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			"Matricula","Matricula","Matricula",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			"Matricula Responsavel","Matricula Responsavel","Matricula Responsavel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'',;//Relacao
			'TK8SRA',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
			'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
			'ExistCpo("SRA")',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','MDT635WHFL()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3, {'TK8','05','TK8_NOMRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			"Nome","Nome","Nome",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			"Nome Responsavel","Nome Responsavel","Nome Responsavel",;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'Posicione("SRA",1,TK8->TK8_FILRE+TK8->TK8_MATRE,"RA_NOME")',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSx3Alter,{"TNN","TNN_FILRE1","X3_USADO",X3_NAOUSADO_USADO})
aAdd(aSx3Alter,{"TNN","TNN_FILRE1","X3_RESERV",X3_NAOUSADO_RESERV})
aAdd(aSx3Alter,{"TNN","TNN_MATRE1","X3_USADO",X3_NAOUSADO_USADO})
aAdd(aSx3Alter,{"TNN","TNN_MATRE1","X3_RESERV",X3_NAOUSADO_RESERV})
aAdd(aSx3Alter,{"TNN","TNN_FILRE2","X3_USADO",X3_NAOUSADO_USADO})
aAdd(aSx3Alter,{"TNN","TNN_FILRE2","X3_RESERV",X3_NAOUSADO_RESERV})
aAdd(aSx3Alter,{"TNN","TNN_MATRE2","X3_USADO",X3_NAOUSADO_USADO})
aAdd(aSx3Alter,{"TNN","TNN_MATRE2","X3_RESERV",X3_NAOUSADO_RESERV})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SIX º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼

aAdd(aSix,{"TK8","1","TK8_FILIAL+TK8_MANDAT+TK8_FILRE+TK8_MATRE","Mandato + Filial Resp. + Matricula Resp.","Mandato + Filial Resp. + Matricula Resp.","Mandato + Filial Resp. + Matricula Resp.","S","N"})
aAdd(aSix,{"TK8","2","TK8_FILRE+TK8_MATRE","Filial Resp. + Matricula Resp.","Filial Resp. + Matricula Resp.","Filial Resp. + Matricula Resp.","S","N"})


//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SXB º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aADD(aSXB,{"TK8SRA","1","01","DB","Funcionarios"     ,"Funcionarios"     ,"Funcionarios"     ,"SRA"           })
aADD(aSXB,{"TK8SRA","2","01","01","Matricula"        ,"Matricula"        ,"Matricula"        ,"  "            })
aADD(aSXB,{"TK8SRA","2","02","02","Nome"             ,"Nome"             ,"Nome"             ,"  "            })
aADD(aSXB,{"TK8SRA","4","01","01","Matricula"        ,"Matricula"        ,"Matricula"        ,"SRA->RA_MAT"   })
aADD(aSXB,{"TK8SRA","4","01","02","Nome"             ,"Nome"             ,"Nome"             ,"SRA->RA_NOME"  })
aADD(aSXB,{"TK8SRA","4","02","03","Nome"             ,"Nome"             ,"Nome"             ,"SRA->RA_NOME"  })
aADD(aSXB,{"TK8SRA","4","02","04","Matricula"        ,"Matricula"        ,"Matricula"        ,"SRA->RA_MAT"   })
aADD(aSXB,{"TK8SRA","5","01","  ","  "               ,"  "               ,"  "               ,"SRA->RA_MAT"   })
aADD(aSXB,{"TK8SRA","6","01","  ","  "               ,"  "               ,"  "               ,;
			 "(Type('cCliMdtPs')=='U' .or. cCliMdtPs='" + Space(nTamCli+nTamLoj) + "' .or. Substr(SRA->RA_CC,1," + Str(nTamCli+nTamLoj,2) + ") == cCliMdtPs) .AND. SRA->RA_FILIAL == aCols[n,nFILRE] "})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX7 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSx7,{"TK8_MATRE","001","SRA->RA_NOME","TK8_NOMRE","P","S","SRA",1,'xFILIAL("SRA",M->TK8_FILRE)+M->TK8_MATRE',"","S"}) 

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX9 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSx9,{"TNN",Nil,"TK8","TNN_MANDAT","TK8_MANDAT+TK8_FILRE+TK8_MATRE","S","1","N"," ","S","S"})

aAdd(aHelp,{'TK8_FILIAL' ,STR0725,Nil,Nil}) //"Filial do sistema"
aAdd(aHelp,{'TK8_MANDAT' ,STR0726,Nil,Nil}) //"Código do Mandato"
aAdd(aHelp,{'TK8_FILRE'  ,STR0727,Nil,Nil}) //Fiial do Responsável. Pressione as teclas [Enter]+[F3] para selecionar uma Filial."
aAdd(aHelp,{'TK8_MATRE'  ,STR0728,Nil,Nil}) //"Matricula do Responsável. Pressione as teclas [Enter]+[F3] para selecionar um Responsável."
aAdd(aHelp,{'TK8_NOMRE'  ,STR0729,Nil,Nil}) //"Nome do Responsável."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |MDT16CARG ºAutor  ³Microsiga           º Data ³  09/29/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preencher tabela TK8 - Responsável Comissao Eleitoral,      º±±
±±º          ³com dados da TNN - Cadastro de Mandato.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT16CARG
Local aReg := {}
Local i           

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

If lSigaMdtPS

	DbSelectArea("TNN")
	DbSetOrder(3)
	
	While !Eof()
		If !Empty(TNN->TNN_MATRE1)
			AADD(aReg,{TNN->TNN_CLIENT,TNN->TNN_LOJA,TNN->TNN_MANDAT,If(!Empty(TNN->TNN_FILRE1),TNN->TNN_FILRE1,TNN->TNN_FILIAL),TNN->TNN_MATRE1})
		Endif
		If !Empty(TNN->TNN_MATRE2)
			AADD(aReg,{TNN->TNN_CLIENT,TNN->TNN_LOJA,TNN->TNN_MANDAT,If(!Empty(TNN->TNN_FILRE2),TNN->TNN_FILRE2,TNN->TNN_FILIAL),TNN->TNN_MATRE2})
		Endif
		DbSkip()
	End
	
	If !Empty(aReg)
		DbSelectArea("TK8")
		DbSetOrder(3)
		For i := 1 to Len(aReg)
			If !DbSeek(XFILIAL("TK8")+aReg[i][1]+aReg[i][2]+aReg[i][3]+aReg[i][4]+aReg[i][5])
				Reclock("TK8",.T.)
				TK8->TK8_FILIAL := XFILIAL("TK8")
				TK8->TK8_CLIENT := aReg[i][1]
				TK8->TK8_LOJA   := aReg[i][2]
				TK8->TK8_MANDAT := aReg[i][3]
				TK8->TK8_FILRE  := aReg[i][4]
				TK8->TK8_MATRE  := aReg[i][5]
				Msunlock("TK8")
			Endif
		Next i
	Endif
	
Else

	DbSelectArea("TNN")
	DbSetOrder(1)
	
	While !Eof()
		If !Empty(TNN->TNN_MATRE1)
			AADD(aReg,{TNN->TNN_MANDAT,If(!Empty(TNN->TNN_FILRE1),TNN->TNN_FILRE1,TNN->TNN_FILIAL),TNN->TNN_MATRE1})
		Endif
		If !Empty(TNN->TNN_MATRE2)
			AADD(aReg,{TNN->TNN_MANDAT,If(!Empty(TNN->TNN_FILRE2),TNN->TNN_FILRE2,TNN->TNN_FILIAL),TNN->TNN_MATRE2})
		Endif
		DbSkip()
	End
	
	If !Empty(aReg)
		DbSelectArea("TK8")
		DbSetOrder(1)
		For i := 1 to Len(aReg)
			If !DbSeek(XFILIAL("TK8")+aReg[i][1]+aReg[i][2]+aReg[i][3])
				Reclock("TK8",.T.)
				TK8->TK8_FILIAL := XFILIAL("TK8")
				TK8->TK8_MANDAT := aReg[i][1]
				TK8->TK8_FILRE  := aReg[i][2]
				TK8->TK8_MATRE  := aReg[i][3]
				Msunlock("TK8")
			Endif
		Next i
	Endif
	
Endif

Return
