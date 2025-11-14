#Include "Protheus.ch"
#include "UPDNGCH.ch"

#define UPDVERSAO 1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |UPDMDT23  ³ Autor ³ Hugo Rizzo Pereira    ³ Data ³22/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Update que cria a tabela de Tarefas por Candidato            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDMDT23()

Local cModulo := "MDT" 
Local bPrepar := {|| fMDT23() }
Local nVersao := UPDVERSAO 
Local bFinish := {|| }
Local bVerEmp := {|| }
NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³  fMDT23   ³Autor ³ Hugo Rizzo Pereira    ³ Data ³22/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMDT23()

aSX2 		 := {}
aSIX 		 := {}
aSX3 		 := {}
aSx9 		 := {}
aSXB      := {}
aHelp 	 := {}

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX2 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSX2,{'TKD',Nil,STR0777,STR0777,STR0777,'C','TKD_FILIAL+TKD_NUMFIC+TKD_CODTAR+DTOS(TKD_DTINIC)'})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX3 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSX3, {'TKD','01','TKD_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0182,STR0182,STR0182,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0143,STR0143,STR0143,;//Desc. Port.,Desc.Esp.,Desc.Ing.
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

aAdd(aSX3, {'TKD','02','TKD_NUMFIC','C',9,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0759,STR0759,STR0759,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0760,STR0760,STR0760,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'999999999',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'TM0->TM0_NUMFIC',;//Relacao
			'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TKD','03','TKD_NOMFIC','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0761,STR0761,STR0761,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0762,STR0762,STR0762,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'TM0->TM0_NOMFIC',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TKD','04','TKD_CODTAR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0110,STR0110,STR0110,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0756,STR0756,STR0756,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'IF(VAZIO(),.T.,EXISTCPO("TN5",M->TKD_CODTAR))',;//Valid
			X3_EMUSO_USADO,;//Usado
			'',;//Relacao
			'TN5',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TKD','05','TKD_NOMTAR','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0757,STR0757,STR0757,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0758,STR0758,STR0758,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'@!',;//Picture
			'',;//Valid
			X3_EMUSO_USADO,;//Usado
			'TN5->(VDISP(TKD->TKD_CODTAR,"TN5_NOMTAR"))',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

aAdd(aSX3, {'TKD','06','TKD_DTINIC','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0763,STR0763,STR0763,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0764,STR0764,STR0764,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'99/99/9999',;//Picture
			'D090CHKDT(.T.)',;//Valid
			X3_EMUSO_USADO,;//Usado
			'STOD("")',;//Relacao
			'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			
aAdd(aSX3, {'TKD','07','TKD_DTTERM','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
			STR0765,STR0765,STR0765,; //Tit. Port.,Tit.Esp.,Tit.Ing. 
			STR0766,STR0766,STR0766,;//Desc. Port.,Desc.Esp.,Desc.Ing.
			'99/99/9999',;//Picture
			'D090FIMDT(nil,.T.)',;//Valid
			X3_EMUSO_USADO,;//Usado
			'STOD("")',;//Relacao
			'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
			'S','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
			'',;	//VldUser
			'','','',;//Box Port.,Box Esp.,Box Ing.
			'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
			

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SIX º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSix,{"TKD","1","TKD_FILIAL+TKD_NUMFIC+TKD_CODTAR+DTOS(TKD_DTINIC)",STR0778,STR0778,STR0778,"S","N"})
aAdd(aSix,{"TKD","2","TKD_FILIAL+TKD_CODTAR+TKD_NUMFIC",STR0779,STR0779,STR0779,"S","N"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX7 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
aAdd(aSx7,{"TKD_CODTAR","001","SUBSTR(TN5->TN5_NOMTAR,1,20)","TKD_NOMTAR","P","S","TN5",1,'xFILIAL("TN5")+M->TKD_CODTAR',"","S"})

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//ºPREPARANDO SX9 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
aAdd(aSx9,{"TM0",Nil,"TKD","TM0_NUMFIC","TKD_NUMFIC","S","1","N"," ","S","S"})
aAdd(aSx9,{"TN5",Nil,"TKD","TN5_CODTAR","TKD_CODTAR","S","1","N"," ","S","S"})

aAdd(aHelp,{'TKD_FILIAL' ,STR0143,Nil,Nil}) //"Filial do sistema"
aAdd(aHelp,{'TKD_CODTAR' ,STR0756,Nil,Nil}) //"Codigo da Tarefa"
aAdd(aHelp,{'TKD_NOMTAR' ,STR0758,Nil,Nil}) //"Nome da Tarefa"
aAdd(aHelp,{'TKD_NUMFIC' ,STR0760,Nil,Nil}) //"Codigo do Exame"
aAdd(aHelp,{'TKD_NOMFIC' ,STR0762,Nil,Nil}) //"Nome do Candidato"
aAdd(aHelp,{'TKD_DTINIC' ,STR0764,Nil,Nil}) //"Data Inicial da Tarefa"
aAdd(aHelp,{'TKD_DTTERM' ,STR0766,Nil,Nil}) //"Data Termino da Tarefa"

Return
