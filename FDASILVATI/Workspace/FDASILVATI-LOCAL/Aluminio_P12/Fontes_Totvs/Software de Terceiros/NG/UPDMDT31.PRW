#INCLUDE "UPDNGCH.CH"
#Include "Protheus.ch"

#define UPDVERSAO 1


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDMDT31 ³ Autor ³ Denis Hyroshi de Souza³ Data ³03/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inclusao dos campos                                         ³±±
±±³          ³   TM9_ODLMIN                                               ³±±
±±³          ³   TM9_ODLMAX                                               ³±±
±±³          ³   TM9_OELMIN                                               ³±±
±±³          ³   TM9_OELMAX                                               ³±±
±±³          ³   TM9_ODMSRT                                               ³±±
±±³          ³   TM9_ODSDT                                                ³±±
±±³          ³   TM9_ODMIRF                                               ³±±
±±³          ³   TM9_OEMSRT                                               ³±±
±±³          ³   TM9_OESDT                                                ³±±
±±³          ³   TM9_OEMIRF                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDMDT31()

	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni31() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fUpdIni31 ³Autor ³ Roger Rodrigues       ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao que carrega variaveis para alteracao do dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³UPDMDT31                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fUpdIni31()
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSXB := {}
	aSx3Alter := {}
	aHelp := {}
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TM9",Nil,Nil,Nil,Nil,Nil,Nil})

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,	{	"TM9",nil,"TM9_ODLMIN","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0836,STR0836,STR0836,; 	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Min.O.D."
					STR0836,STR0836,STR0836,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Min.O.D."
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_ODLMAX","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0837,STR0837,STR0837,; 	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Max.O.D."
					STR0837,STR0837,STR0837,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Max.O.D."
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_OELMIN","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0838,STR0838,STR0838,; 	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Min.O.E."
					STR0838,STR0838,STR0838,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Min.O.E."
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_OELMAX","C",3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0839,STR0839,STR0839,; 	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Max.O.E."
					STR0839,STR0839,STR0839,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.Max.O.E."
					"",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_ODMSRT","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0840,STR0840,STR0840,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.SRT O.D."
					STR0840,STR0840,STR0840,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.SRT O.D."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_OEMSRT","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0841,STR0841,STR0841,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.SRT O.E."
					STR0841,STR0841,STR0841,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.SRT O.E."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_ODSDT","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0842,STR0842,STR0842,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"SDT O.D."
					STR0842,STR0842,STR0842,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"SDT O.D."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_OESDT","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0843,STR0843,STR0843,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"SDT O.E."
					STR0843,STR0843,STR0843,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"SDT O.E."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_ODMIRF","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0844,STR0844,STR0844,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.IRF O.D."
					STR0844,STR0844,STR0844,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.IRF O.D."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,	{	"TM9",nil,"TM9_OEMIRF","N",4,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0845,STR0845,STR0845,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.IRF O.E."
					STR0845,STR0845,STR0845,;	//Tit. Port.,Tit.Esp.,Tit.Ing. //"Mas.IRF O.E."
					"9999",;//Picture
					"",;//Valid
					X3_EMUSO_USADO,;//Usado
					"",;//Relacao
					"",0,X3_USADO_RESERV,"","",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					"",;	//VldUser
					"","","",;//Box Port.,Box Esp.,Box Ing.
					"","","","","",; //PictVar,When,Ini BRW,GRP SXG,Folder
					"","","","","",""}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//Adiciona Help
	aAdd(aHelp,{"TM9_ODLMIN" ,STR0846,,," "}) //"Indica o valor de mascaramento minimo para orelha direita."
	aAdd(aHelp,{"TM9_ODLMAX" ,STR0847,,," "}) //"Indica o valor de mascaramento maximo para orelha direita."
	aAdd(aHelp,{"TM9_OELMIN" ,STR0848,,," "}) //"Indica o valor de mascaramento minimo para orelha esquerda."
	aAdd(aHelp,{"TM9_OELMAX" ,STR0849,,," "}) //"Indica o valor de mascaramento maximo para orelha esquerda."
	aAdd(aHelp,{"TM9_ODMSRT" ,STR0850,,," "}) //"Informe o mascaramento aplicado no S.R.T. (Limiar de Recepção da Fala) da orelha direita."
	aAdd(aHelp,{"TM9_OEMSRT" ,STR0851,,," "}) //"Informe o mascaramento aplicado no S.R.T. (Limiar de Recepção da Fala) da orelha esquerda."
	aAdd(aHelp,{"TM9_ODSDT"  ,STR0852,,," "}) //"Informe a intensidade encontrada no S.D.T. (Limiar de Detecção da Fala) da orelha direita."
	aAdd(aHelp,{"TM9_OESDT"  ,STR0853,,," "}) //"Informe a intensidade encontrada no S.D.T. (Limiar de Detecção da Fala) da orelha esquerda."
	aAdd(aHelp,{"TM9_ODMIRF" ,STR0854,,," "}) //"Informe o mascaramento aplicado no I.R.F. (Índice de Reconhecimento da Fala) da orelha direita."
	aAdd(aHelp,{"TM9_OEMIRF" ,STR0855,,," "}) //"Informe o mascaramento aplicado no I.R.F. (Índice de Reconhecimento da Fala) da orelha esquerda."
	aAdd(aHelp,{"TM9_ODRECF" ,STR0856,,," "}) //"Informe a intensidade encontrada no S.R.T. (Limiar de Recepção da Fala) da orelha direita."
	aAdd(aHelp,{"TM9_OERECF" ,STR0857,,," "}) //"Informe a intensidade encontrada no S.R.T. (Limiar de Recepção da Fala) da orelha esquerda."
	aAdd(aHelp,{"M2_ODLMIN" ,STR0846,,," "}) //"Indica o valor de mascaramento minimo para orelha direita."
	aAdd(aHelp,{"M2_ODLMAX" ,STR0847,,," "}) //"Indica o valor de mascaramento maximo para orelha direita."
	aAdd(aHelp,{"M2_OELMIN" ,STR0848,,," "}) //"Indica o valor de mascaramento minimo para orelha esquerda."
	aAdd(aHelp,{"M2_OELMAX" ,STR0849,,," "}) //"Indica o valor de mascaramento maximo para orelha esquerda."

Return