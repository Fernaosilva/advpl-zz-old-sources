#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDMNT22  ³ Autor ³ Marcos Wagner Junior  ³ Data ³24/03/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Update que cria:  TL_NOTFIS/TT_NOTFIS e TL_SERIE/TT_SERIE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMNT22()

	Local cModulo := "MNT"
	Local bPrepar := {|| fMNT22INI() }
	Local nVersao := 04
	Local bFinish := {|| fMNT22FIM()}
	Local bVerEmp := {|| NGUPDGFR()}
	
	Private lAplic := .F. // Define se o update já foi aplicado (Tratamento para não execção do bFinish)

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT22INI ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 24/03/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria os novos campos do dicionario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT22                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT22INI()

aSX2 := {}
aSX3 := {}
aSXB := {}
aSIX := {}
aSX7 := {}
aSX9 := {}
aHelp:= {}
aSx3Alter := {}

aAdd(aSX2,{'TRZ',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TRX',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TS0',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TS1',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TS2',Nil,   ,   ,   ,   ,"TS2_FILIAL+TS2_CODBEM+TS2_DOCTO+DTOS(TS2_DTVENC)+TS2_PARCEL"})
aAdd(aSX2,{"TU5",Nil,STR0997,STR0997,STR0997,; //"Serviços x Documentos"
					"E","TU5_FILIAL+TU5_CODSDP+TU5_DOCTO"})
aAdd(aSX2,{'TS4',Nil,Nil,Nil,Nil,Nil,Nil})
aAdd(aSX2,{'TS8',Nil,Nil,Nil,Nil,Nil,"TS8_FILIAL+TS8_CODBEM+TS8_DOCTO+DTOS(TS8_DTVENC)+TS8_SERVIC"})

// Caso o update ja tenha sido aplicado, define variavel de controle para nao o bloco bFinish
If NGCADICBASE('TS2_NUMSEQ','D','TS2',.F.)
	lAplic := .T.
Endif

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek('E2_PARCELA')
aAdd(aSx3Alter,{'TS2',"TS2_PARCEL","X3_TIPO","C"})
aAdd(aSx3Alter,{'TS2',"TS2_PARCEL","X3_PICTURE","@!"})
aAdd(aSx3Alter,{'TS2',"TS2_PARCEL","X3_GRPSXG","011"})
aAdd(aSx3Alter,{'TS2',"TS2_PARCEL","X3_TAMANHO",SX3->X3_TAMANHO})

aAdd(aSx3Alter,{'TS8',"TS8_PARCEL","X3_TIPO","C"})
aAdd(aSx3Alter,{'TS8',"TS8_PARCEL","X3_PICTURE","@!"})
aAdd(aSx3Alter,{'TS8',"TS8_PARCEL","X3_GRPSXG","011"})
aAdd(aSx3Alter,{'TS8',"TS8_PARCEL","X3_TAMANHO",SX3->X3_TAMANHO})

aAdd(aSix,{'TS2',"1","TS2_FILIAL+TS2_CODBEM+TS2_DOCTO+DTOS(TS2_DTVENC)+TS2_PARCEL",;
                     "Bem+Documento+Data Venc.+Parcela",;
                     "Bien+Documento+Fecha Venc.+Cuota",;
                     "Asset+Document+Due Date+Installment",;
                     "S","   "," "})

aAdd(aSix,{'TS8',"3","TS8_FILIAL+TS8_CODBEM+TS8_DOCTO+DTOS(TS8_DTVENC)+TS8_SERVIC",;
                     "Cod. Bem + Documento + Dt. Vencimento + Servico",;
                     "Cod. Bem + Documento + Dt. Vencimento + Servico",;
                     "Cod. Bem + Documento + Dt. Vencimento + Servico",;
                     "S","   "," "})

aAdd(aSix,{'TU5',"1","TU5_FILIAL+TU5_CODSDP+TU5_DOCTO",;
                     "Codigo+Documento",;
                     "Codigo+Documento",;
                     "Code+Document",;
                     "S","   "," "})

aAdd(aSix,{'TU5',"2","TU5_FILIAL+TU5_DOCTO+TU5_CODSDP",;
                     "Documento+Codigo",;
                     "Documento+Codigo",;
                     "Document+Codigo",;
                     "S","   "," "})

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek('A2_COD')
aAdd(aSX3,{ 'TRZ',Nil,'TRZ_FORNEC','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Fornecedor","Proveedor","Supplier",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Codigo do Fornecedor","Codigo del Proveedor","Supplier's Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TRZ_FORNEC)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'FOR',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','If(lIntFin,MNT775WHEN(),.t.)','','001','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSeek('A2_LOJA')
aAdd(aSX3,{ 'TRZ',Nil,'TRZ_LOJA','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Loja","Tienda","Unit",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Loja do Fornecedor","Tienda del Proveedor","Supplier Unit",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TRZ_FORNEC+M->TRZ_LOJA)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','If(lIntFin,MNT775WHEN(),.t.)','','002','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRZ',Nil,'TRZ_NOMFOR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Fornece","Nom. Provee.","Suppl. Name",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Nome do Fornecedor","Nombre del Proveedor","Supplier's Name",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				"SA2->(VDISP(TRZ->TRZ_FORNEC+TRZ->TRZ_LOJA,'A2_NOME'))",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','IF(SA2->(DBSEEK(xFilial("SA2")+TRZ->TRZ_FORNEC+TRZ->TRZ_LOJA)),SA2->A2_NOME,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRZ',Nil,'TRZ_CONPAG','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cond. Pagto","Cond. Pago","Paym.Term",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da Condicao","Codigo de la Condicion","Payment Term Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SE4",M->TRZ_CONPAG)',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'SE4',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{ 'TRX',Nil,'TRX_PREFIX','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Prefixo","Prefijo","Prefix",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Prefixo do Titulo","Prefijo del Titulo","Bill Prefix",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRX',Nil,'TRX_TIPO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo","Tipo","Type",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Tipo do Titulo","Classe del Titulo","Type of Bill",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SX5","05"+M->TRX_TIPO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'05',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRX',Nil,'TRX_NUMSE2','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"No. Titulo","Num. Titulo","Bill Number",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Numero do Titulo","Numero del Titulo","Bill Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"If(lIntFin,(If(Inclui,NGSEQSE2(),TRX->TRX_NUMSE2)),'')",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','018','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRX',Nil,'TRX_NATURE','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Natureza","Modalidad","Class",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da natureza","Codigo de la Modalidad","Class Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SED",M->TRX_NATURE)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				'SED',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin .And. Inclui','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TRX',Nil,'TRX_CONPAG','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cond. Pagto","Cond. Pago","Paym.Term",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da Condicao","Codigo de la Condicion","Payment Term Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SE4",M->TRX_CONPAG) .AND. MNT765VENC(2)',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'SE4',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','Inclui','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS0',Nil,'TS0_TIPO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo","Tipo","Type",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Tipo do Titulo","Classe del Titulo","Type of Bill",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SX5","05"+M->TS0_TIPO)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				'05',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS0',Nil,'TS0_NATURE','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Natureza","Modalidad","Class",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da natureza","Codigo de la Modalidad","Class Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SED",M->TS0_NATURE)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				'SED',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS0',Nil,'TS0_PREFIX','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Prefixo","Prefijo","Prefix",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Prefixo do Titulo","Prefijo del Titulo","Bill Prefix",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek('A2_COD')
aAdd(aSX3,{ 'TS0',Nil,'TS0_FORNEC','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Fornecedor","Proveedor","Supplier",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Codigo do Fornecedor","Codigo del Proveedor","Supplier's Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TS0_FORNEC)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'FOR',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','001','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSeek('A2_LOJA')
aAdd(aSX3,{ 'TS0',Nil,'TS0_LOJA','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Loja","Tienda","Unit",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Loja do Fornecedor","Tienda del Proveedor","Supplier Unit",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TS0_FORNEC+M->TS0_LOJA)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','002','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS0',Nil,'TS0_NOMFOR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Fornece","Nom. Provee.","Suppl. Name",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Nome do Fornecedor","Nombre del Proveedor","Supplier's Name",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				"SA2->(VDISP(TS0->TS0_FORNEC+TS0->TS0_LOJA,'A2_NOME'))",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','IF(SA2->(DBSEEK(xFilial("SA2")+TS0->TS0_FORNEC+TS0->TS0_LOJA)),SA2->A2_NOME,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS0',Nil,'TS0_CONPAG','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cond. Pagto","Cond. Pago","Paym.Term",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da Condicao","Codigo de la Condicion","Payment Term Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SE4",M->TS0_CONPAG)',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'SE4',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{ 'TS1',Nil,'TS1_TIPO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Tipo","Tipo","Type",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Tipo do Titulo","Classe del Titulo","Type of Bill",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SX5","05"+M->TS1_TIPO)',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'05',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_NATURE','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Natureza","Modalidad","Class",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da natureza","Codigo de la Modalidad","Class Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SED",M->TS1_NATURE)',;//Valid
				X3_EMUSO_USADO,;//Usado
				"",;//Relacao
				'SED',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_PREFIX','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Prefixo","Prefijo","Prefix",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Prefixo do Titulo","Prefijo del Titulo","Bill Prefix",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_NUMSE2','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"No. Titulo","Num. Titulo","Bill Number",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Numero do Titulo","Numero del Titulo","Bill Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"IIF(Inclui .AND. lIntFin,NGSEQSE2(),M->TS1_NUMSE2)",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','lIntFin','','018','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek('A2_COD')
aAdd(aSX3,{ 'TS1',Nil,'TS1_FORNEC','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Fornecedor","Proveedor","Supplier",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Codigo do Fornecedor","Codigo del Proveedor","Supplier's Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TS1_FORNEC)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'FOR',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','001','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

dbSeek('A2_LOJA')
aAdd(aSX3,{ 'TS1',Nil,'TS1_LOJA','C',SX3->X3_TAMANHO,SX3->X3_DECIMAL,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Loja","Tienda","Unit",; //Tit. Port.,Tit.Esp.,Tit.Ing.
				"Loja do Fornecedor","Tienda del Proveedor","Supplier Unit",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SA2",M->TS1_FORNEC+M->TS1_LOJA)',;//Valid
				X3_EMUSO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','002','',; //PictVar,When,Ini BRW,GRP SXG,Folder
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_NOMFOR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Nome Fornece","Nom. Provee.","Suppl. Name",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Nome do Fornecedor","Nombre del Proveedor","Supplier's Name",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				"SA2->(VDISP(TS1->TS1_FORNEC+TS1->TS1_LOJA,'A2_NOME'))",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','IF(SA2->(DBSEEK(xFilial("SA2")+TS1->TS1_FORNEC+TS1->TS1_LOJA)),SA2->A2_NOME,"")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_CONPAG','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Cond. Pagto","Cond. Pago","Paym.Term",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo da Condicao","Codigo de la Condicion","Payment Term Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'ExistCpo("SE4",M->TS1_CONPAG) .AND. MNT805VENC(1)',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'SE4',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS1',Nil,'TS1_VALPAG','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Valor Pago","Valor Pag.","Paid Value",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Valor Pago","Valor Pagado","Paid Value",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@E 999,999.99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS2',Nil,'TS2_NUMSEQ','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0995,STR0995,STR0995,;//"Numero Seq."  //Tit. Port.,Tit.Esp.,Tit.Ing.  
				STR0996,STR0996,STR0996,; //"Numero Seq. Honorarios"  //Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',; //Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS2',Nil,'TS2_VALPAG','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Valor Pago","Valor Pag.","Paid Value",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Valor Pago","Valor Pagado","Paid Value",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@E 999,999.99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{ 'TS4',Nil,'TS4_PAGHON','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0992,STR0992,STR0992,;//"Pag. Honor."  //Tit. Port.,Tit.Esp.,Tit.Ing.  
				STR0993,STR0993,STR0993,; //"Ind. Pagamento Honorario"  //Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'PERTENCE("12")',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				STR0994,STR0994,STR0994,;//"1=Primeira Parcela;2=Ultima Parcela" //Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3,{ 'TS8',Nil,'TS8_NUMSEQ','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				STR0995,STR0995,STR0995,;//"Numero Seq."  //Tit. Port.,Tit.Esp.,Tit.Ing.  
				STR0996,STR0996,STR0996,; //"Numero Seq. Honorarios"  //Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_EMUSO_USADO,;//Usado
				" ",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',; //Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS8',Nil,'TS8_NUMSE2','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"No. Titulo","Num. Titulo","Bill Number",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Numero do Titulo","Numero del Titulo","Bill Number",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','018','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TS8',Nil,'TS8_VALPAG','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Valor Pago","Valor Pag.","Paid Value",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Valor Pago","Valor Pagado","Paid Value",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@E 999,999.99',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


aAdd(aSX3, {'TU5',Nil,'TU5_FILIAL','C',Nil,Nil,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				'Filial','Sucursal','Branch',; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				'Filial do Sistema','Sucursal','Branch of the System',;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'',;//Picture
				'',;//Valid
				X3_NAOUSADO_USADO,;//Usado
				'',;//Relacao
				'',0,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				' ','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TU5',Nil,'TU5_CODSDP','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Codigo","Codigo","Code",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Cod. Servico Despachante","Cod. Servicio Despachante","Broker Serv.Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				'',;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TU5',Nil,'TU5_DOCTO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Documento","Documento","Document",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Codigo do Documento","Codigo del Documento","Document Code",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				"ExistCpo('TS0',M->TU5_DOCTO)",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"",;//Relacao
				'TS0',0,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','A','R','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSX3,{ 'TU5',Nil,'TU5_DESDOC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
				"Descricao","Descripcion","Description",; //Tit. Port.,Tit.Esp.,Tit.Ing. 
				"Descricao do Documento","Descripcion de Documento","Document Description",;//Desc. Port.,Desc.Esp.,Desc.Ing.
				'@!',;//Picture
				"",;//Valid
				X3_NAOALTERA_USADO,;//Usado
				"TS0->(VDISP(TU5->TU5_DOCTO,'TS0_NOMDOC'))",;//Relacao
				'',0,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
				'S',' ','V','V','€',;//Propri,Browse,Visual,Context,Obrigat
				'',;	//VldUser
				'','','',;//Box Port.,Box Esp.,Box Ing.
				'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
				'','','','',' ',' '} ) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

aAdd(aSx7,{"TRX_CODOR","002","TRZ->TRZ_CONPAG","TRX_CONPAG","P","S","TRZ",1,'xFILIAL("TRZ")+M->TRX_CODOR',"cTPMT $ '1/2'","S"})

aAdd(aSx7,{"TRZ_FORNEC","001","SA2->A2_LOJA","TRZ_LOJA"  ,"P","S","SA2",1,'xFILIAL("SA2")+M->TRZ_FORNEC',"","S"})
aAdd(aSx7,{"TRZ_FORNEC","002","SA2->A2_NOME","TRZ_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TRZ_FORNEC',"","S"})
aAdd(aSx7,{"TRZ_LOJA"  ,"001","SA2->A2_NOME","TRZ_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TRZ_FORNEC+M->TRZ_LOJA',"","S"})

aAdd(aSx7,{"TS0_FORNEC","001","SA2->A2_LOJA","TS0_LOJA"  ,"P","S","SA2",1,'xFILIAL("SA2")+M->TS0_FORNEC',"","S"})
aAdd(aSx7,{"TS0_FORNEC","002","SA2->A2_NOME","TS0_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TS0_FORNEC',"","S"})
aAdd(aSx7,{"TS0_LOJA"  ,"001","SA2->A2_NOME","TS0_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TS0_FORNEC+M->TS0_LOJA',"","S"})

aAdd(aSx7,{"TS1_DOCTO","002","TS0->TS0_PREFIX",'TS1_PREFIX',"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","003","TS0->TS0_TIPO"  ,'TS1_TIPO'  ,"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","004","TS0->TS0_NATURE",'TS1_NATURE',"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","005","TS0->TS0_FORNEC",'TS1_FORNEC',"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","006","TS0->TS0_LOJA"  ,'TS1_LOJA'  ,"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","007","SA2->A2_NOME"   ,'TS1_NOMFOR',"P","S","SA2",1,'xFILIAL("SA2")+M->TS1_FORNEC+M->TS1_LOJA',"lIntFin","S"})
aAdd(aSx7,{"TS1_DOCTO","008","TS0->TS0_CONPAG",'TS1_CONPAG',"P","S","TS0",1,'xFILIAL("TS0")+M->TS1_DOCTO',"lIntFin","S"})

aAdd(aSx7,{"TS1_FORNEC","001","SA2->A2_LOJA","TS1_LOJA"  ,"P","S","SA2",1,'xFILIAL("SA2")+M->TS1_FORNEC',"","S"})
aAdd(aSx7,{"TS1_FORNEC","002","SA2->A2_NOME","TS1_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TS1_FORNEC',"","S"})
aAdd(aSx7,{"TS1_LOJA"  ,"001","SA2->A2_NOME","TS1_NOMFOR","P","S","SA2",1,'xFILIAL("SA2")+M->TS1_FORNEC+M->TS1_LOJA',"","S"})

aAdd(aSx7,{"TU5_DOCTO" ,"001","TS0->TS0_NOMDOC","TU5_DESDOC","P","S","TS0",1,'xFILIAL("TS0")+M->TU5_DOCTO',"","S"})


aAdd(aHelp,{'TRZ_FORNEC',STR0927,Nil,Nil}) //"Código do emissor da multa para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TRZ_LOJA',STR0928,Nil,Nil}) //"Loja referente ao emissor da multa para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TRZ_NOMFOR',STR0929,Nil,Nil}) //"Nome do emissor da multa para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TRZ_CONPAG',STR0956,Nil,Nil}) //"Código da condição de pagamento."

aAdd(aHelp,{'TRX_PREFIX',STR0930,Nil,Nil}) //"Campo que permite ao usuário identificar um conjunto de títulos que pertençam a um mesmo grupo ou filial."
aAdd(aHelp,{'TRX_TIPO',STR0931,Nil,Nil}) //"Tipo do título. Relacionado a tabela de parametrização."
aAdd(aHelp,{'TRX_NUMSE2',STR0932,Nil,Nil}) //"Campo que identifica o número do título."
aAdd(aHelp,{'TRX_NATURE',STR0933,Nil,Nil}) //"Código da natureza. Utilizado para identificar a procedência dos títulos, permitindo a consolidação por este ítem e o controle orçamentário."
aAdd(aHelp,{'TRX_CONPAG',STR0956,Nil,Nil}) //"Código da condição de pagamento."

aAdd(aHelp,{'TS0_PREFIX',STR0930,Nil,Nil}) //"Campo que permite ao usuário identificar um conjunto de títulos que pertençam a um mesmo grupo ou filial."
aAdd(aHelp,{'TS0_TIPO',STR0931,Nil,Nil}) //"Tipo do título. Relacionado a tabela de parametrização."
aAdd(aHelp,{'TS0_NATURE',STR0933,Nil,Nil}) //"Código da natureza. Utilizado para identificar a procedência dos títulos, permitindo a consolidação por este ítem e o controle orçamentário."
aAdd(aHelp,{'TS0_FORNEC',STR0934,Nil,Nil}) //"Código do emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS0_LOJA',STR0935,Nil,Nil}) //"Loja referente ao emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS0_NOMFOR',STR0936,Nil,Nil}) //"Nome do emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS0_CONPAG',STR0956,Nil,Nil}) //"Código da condição de pagamento."

aAdd(aHelp,{'TS1_TIPO',STR0931,Nil,Nil}) //"Tipo do título. Relacionado a tabela de parametrização."
aAdd(aHelp,{'TS1_NATURE',STR0933,Nil,Nil}) //"Código da natureza. Utilizado para identificar a procedência dos títulos, permitindo a consolidação por este ítem e o controle orçamentário."
aAdd(aHelp,{'TS1_PREFIX',STR0930,Nil,Nil}) //"Campo que permite ao usuário identificar um conjunto de títulos que pertençam a um mesmo grupo ou filial."
aAdd(aHelp,{'TS1_NUMSE2',STR0932,Nil,Nil}) //"Campo que identifica o número do título."
aAdd(aHelp,{'TS1_FORNEC',STR0934,Nil,Nil}) //"Código do emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS1_LOJA',STR0935,Nil,Nil}) //"Loja referente ao emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS1_NOMFOR',STR0936,Nil,Nil}) //"Nome do emissor do documento para o qual será gerado o registro no Contas a Pagar"
aAdd(aHelp,{'TS1_CONPAG',STR0956,Nil,Nil}) //"Código da condição de pagamento."
aAdd(aHelp,{'TS1_VALPAG',STR0998,Nil,Nil}) //"Indica qual foi o Valor Pago."

aAdd(aHelp,{'TS2_NUMSEQ',STR0957,Nil,Nil}) //"Número sequencial de geração dos honorários"
aAdd(aHelp,{'TS2_VALPAG',STR0998,Nil,Nil}) //"Indica qual foi o Valor Pago."

aAdd(aHelp,{'TS4_PAGHON',STR0958,Nil,Nil}) //"Indica se os honorários serão gerados a partir do pagamento da primeira, ou da última parcela do documento."

aAdd(aHelp,{'TS8_NUMSEQ',STR0957,Nil,Nil}) //"Número sequencial de geração dos honorários"
aAdd(aHelp,{'TS8_NUMSE2',STR0932,Nil,Nil}) //"Campo que identifica o número do título."
aAdd(aHelp,{'TS8_VALPAG',STR0998,Nil,Nil}) //"Indica qual foi o Valor Pago."

aAdd(aHelp,{'TU5_FILIAL',STR0107,Nil,Nil}) //"Filial do Sistema"
aAdd(aHelp,{'TU5_CODSDP',STR0959,Nil,Nil}) //"Código do serviço de despachante."
aAdd(aHelp,{'TU5_DOCTO' ,STR0960,Nil,Nil}) //"Código do documento relacionado ao serviço de despachante."
aAdd(aHelp,{'TU5_DESDOC',STR0961,Nil,Nil}) //"Descrição do documento relacionado ao serviço de despachante."

NgHelp("dVencim"   ,STR0937) //"Data do vencimento da primeira parcela."
NgHelp("cFornecSE2",STR0934) //"Código do emissor do documento para o qual será gerado o registro no Contas a Pagar"
NgHelp("cLojaSE2"  ,STR0935) //"Loja referente ao emissor do documento para o qual será gerado o registro no Contas a Pagar"
NgHelp("cNumSE2"   ,STR0932) //"Campo que identifica o número do título."
NgHelp("cTipoSE2"  ,STR0931) //"Tipo do título. Relacionado a tabela de parametrização."
NgHelp("cNaturSE2" ,STR0933) //"Código da natureza. Utilizado para identificar a procedência dos títulos, permitindo a consolidação por este ítem e o controle orçamentário."
NgHelp("cPrefixSE2",STR0930) //"Campo que permite ao usuário identificar um conjunto de títulos que pertençam a um mesmo grupo ou filial."

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMNT22FIM ³ Autor ³ Marcos Wagner Junior  ³ Data ³ 04/05/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a tabela de documentos com um conteudo padrao       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDMNT22                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMNT22FIM()

// Caso o update ja tenha sido aplicado, não executa a atualização da tabela
If Type("lAplic") == "L" .And. lAplic
	Return Nil
Endif

NGSETIFARQUI("TS2")
While !Eof()
   RecLock("TS2",.f.)
	If Empty(TS2->TS2_NUMSEQ)
		TS2->TS2_NUMSEQ := "000000"
	Endif
   TS2->(MsUnlock())
   NGDBSELSKIP("TS2")
End

NGSETIFARQUI("TS4")
While !Eof()
   RecLock("TS4",.f.)
	If Empty(TS4->TS4_PAGHON)
		TS4->TS4_PAGHON := "2"
	Endif
   TS4->(MsUnlock())
   NGDBSELSKIP("TS4")
End

Return Nil