#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER102.CH"
#INCLUDE "Report.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER102   ºAutor  ³Tania Bronzeri      º Data ³ 08/08/2007   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para tratar a emissao do relatorio mensal.           º±±
±±º          ³ Formato Vertical                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Folha de pagamento  - Mexico                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador³ Data     ³ BOPS      | Motivo da Alteracao                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºValdeci /  ³28/05/2008³Proj.Mexico³Alteração para considerar C.Custo do º±±
±±ºTania      ³          ³           ³Movimento + Revisao Filtro Sintetico.º±±
±±ºErika      ³02/06/2008³-----------³Alteracao do nome do pergunte para inº±±
±±º           ³          ³           ³tegracao de dicionarios Mexico e R1.2º±±
±±ºFrancisco  ³28/12/2009³----0030370³Compatibilizar Fonte Versão Corpora- º±±
±±ºJunior     ³          ³       2009³tiva.                                º±±
±±ºRaquel     ³18/04/2012³00000008788³Alteracao da pergunta MV_PAR11 do    º±±
±±ºHager      ³          ³       2012³grupo de perguntas GPE102R.          º±±
±±ºRaquel     ³02/05/2012³00000008936³Alteracao de ordem de parametros e   º±±
±±ºHager      ³          ³       2012³correcao de leitura de filial.       º±±
±±ºRaquel     ³09/05/2012³00000008936³Correcao na funcao Gp102RAjustaSx1   º±±
±±ºHager      ³          ³       2012³para exibicao correta das perg.      º±±
±±ºRaquel     ³11/05/2012³00000008936³Correcao das alteracoes realizadas   º±±
±±ºHager      ³          ³       2012³previamente.                         º±±
±±ºRaquel     ³30/05/2012³00000008936³Correcao no Ajusta para Mexico - atuaº±±
±±ºHager      ³          ³       2012³lizacao do grupo de perguntas.       º±±
±±ºM. Silveira³16/08/2012³TFLOQT     ³Corrigida impressao Ord.13 sintetico º±±
±±º           ³          ³           ³e checar excluidos das Tabs. RCG/SQB.º±±
±±ºAdemar Jr. ³17/11/2012³Requisito: ³-Utilizacao do mv_par19 em cCodDepto,º±±
±±º           ³          ³RHU210     ³ independente do MV_ORGCFG.          º±±
±±ºGustavo M. ³12/07/2013³THMEA4     ³Ajuste na descricao do pergunte Deptoº±±
±±ºAlf Medrano³07/04/2015³TSBMTR     ³se elimina espacio del final del     º±±
±±º           ³          ³           ³contenido de la variable cTbNotDel   º±±
±±ºJonathanGlz³22/05/2015³TSLBF7     ³Modificacion solo para Chile. Cambio º±±
±±º           ³          ³           ³arreglo de aOrd para Chile, para no  º±±
±±º           ³          ³           ³tomar el campo RA_CODRPAT, cambio en º±±
±±º           ³          ³           ³cJoin cuando se usa los ordenes 7 o 8º±±
±±º           ³          ³           ³- Se se agregan los campo RA_OBRASOC,º±±
±±º           ³          ³           ³DESCOBRE, RA_AFP,DESCAFP Y RA_HRSEMANº±±
±±º           ³          ³           ³a las secciones 1 y 4.               º±±
±±º           ³          ³           ³Se agrega funcion ObtCaMut()         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPER102()

Local	oReport
Local	aArea 		:= GetArea()
Private cPerg		:= "GPE102R"
Private aOrd		:= {}

if cPaisLoc == "CHI"
	aOrd		:={	OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)														,;	//1 - "Matricula + Lançamentos"
					OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)														,;	//2 - "Nome + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//3 - "C.Custo + Matrícula + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)							,;	//4 - "C.Custo + Nome + Lançamentos"
					OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//5 - "Depto + Matricula + Lançamentos"
					OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040) 							,; 	//6 - "Depto + Nome + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)	,;	//7 - "C.Custo + Depto + Matricula + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)	,; 	//8 - "C.Custo + Depto + Nome + Lançamentos"
					OemToAnsi(STR0041)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//9 - "Loc.Pago + Matrícula + Lançamentos"
					OemToAnsi(STR0041)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)							,;	//10 - "Loc.Pago + Nome + Lançamentos"
					OemToAnsi(STR0013)+"+"+OemToAnsi(STR0040)	}														//11 - "Verba + Lançamentos"

else
	aOrd		:={	OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)													   	,;	//1 - "Matricula + Lançamentos"
					OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)													   	,;	//2 - "Nome + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//3 - "C.Custo + Matrícula + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)							,;	//4 - "C.Custo + Nome + Lançamentos"
					OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//5 - "Depto + Matricula + Lançamentos"
					OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040) 							,; 	//6 - "Depto + Nome + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)	,;	//7 - "C.Custo + Depto + Matricula + Lançamentos"
					OemToAnsi(STR0005)+"+"+OemToAnsi(STR0007)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)	,; 	//8 - "C.Custo + Depto + Nome + Lançamentos"
					OemToAnsi(STR0041)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//9 - "Loc.Pago + Matrícula + Lançamentos"
					OemToAnsi(STR0041)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040)							,;	//10 - "Loc.Pago + Nome + Lançamentos"
					OemToAnsi(STR0044)+"+"+OemToAnsi(STR0004)+"+"+OemToAnsi(STR0040)							,;	//11 - "Reg.Patronal + Matricula + Lançamentos"
					OemToAnsi(STR0044)+"+"+OemToAnsi(STR0006)+"+"+OemToAnsi(STR0040) 							,; 	//12 - "Reg.Patronal + Nome + Lançamentos"
					OemToAnsi(STR0013)+"+"+OemToAnsi(STR0040)	}													//13 - "Verba + Lançamentos"

endif

Private cProcesso   := ""
Private cPeriodo	:= ""
Private cPagamento	:= ""
Private cRoteiro    := ""
Private cRot        := ""
Private cHDV		:= ""	//Horas / Dias / Valores
Private cPDB		:= ""	//Proventos / Descontos / Bases
Private cAliasQry	:= ""
Private cTitulo		:= OemToAnsi(STR0012)	//"Valores por Verba no Período"
Private nOrdem		:= 1
Private nSinAna   	:= 0
Private lUsaArqui	:= Iif(GetMv("MV_ORGCFG",,"0")=="0",.F.,.T.)	// 0-Nao utiliza	1-Utiliza Postos e Deptos	2-Utiliza so Deptos.

If(cPaisLoc == "MEX")
	Gp102RAjustaSx1()
EndIf

Pergunte(cPerg,.F.)
oReport := ReportDef()
oReport:PrintDialog()

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ReportDef  ³ Autor ³ Tania Bronzeri        ³ Data ³31/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba Vertical                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER102                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()

Local oReport
Local oSecFun
Local oSecLan
Local oSecNom
Local oSecCtt
Local oSecSqb
Local oSecSrv
Local oSecRgc
Local oSecRco
Local oSectionh
Local cDesc1	:= OemToAnsi(STR0001) + OemToAnsi(STR0035) + OemToAnsi(STR0002) + OemToAnsi(STR0003)
					//"Relatorio por Codigo" ### "Imprime ralação das verbas por período." ### "Ser  impresso de acordo com os parametros solicitados pelo" ### "usu rio."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao dos componentes de impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE REPORT oReport NAME "GPER102" TITLE cTitulo PARAMETER cPerg ACTION {|oReport| R102Imp(oReport)} DESCRIPTION cDesc1
	oReport:SetTotalInLine(.F.)     // para totalizar em linhas
	oReport:nFontBody	:= 8
	oReport:SetDynamic()
	oReport:PageTotalBefore(.T.)

    //SECTION 1
	DEFINE SECTION oSecFun OF oReport TITLE OemToAnsi(STR0011) TABLES "SRA", "SQB", "RCO", "RGC" ORDERS aOrd	//"Filial / Funcionário"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"      OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"    OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RA_CIC"		OF oSecFun ALIAS "SRA"

		DEFINE CELL NAME "RA_DEPTO"   OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecFun ALIAS "SQB"
		DEFINE CELL NAME "RA_KEYLOC"  OF oSecFun ALIAS "SRA"
		DEFINE CELL NAME "RGC_DESLOC" OF oSecFun ALIAS "RGC"

		if cPaisLoc == "CHI"
			DEFINE CELL NAME "RA_OBRASOC"	OF oSecFun ALIAS "SRA"
			DEFINE CELL NAME "DESCOBR"  	OF oSecFun TITLE OemToAnsi(STR0059) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMut("2", SRA->RA_OBRASOC)}
			DEFINE CELL NAME "RA_AFP"		OF oSecFun ALIAS "SRA"
			DEFINE CELL NAME "DESCAFP"		OF oSecFun TITLE OemToAnsi(STR0059) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMut("1", SRA->RA_AFP)}
			DEFINE CELL NAME "RA_HRSEMAN"	OF oSecFun ALIAS "SRA"
		else
			DEFINE CELL NAME "RA_CODRPAT" OF oSecFun ALIAS "SRA"
			DEFINE CELL NAME "RCO_NREPAT" OF oSecFun ALIAS "RCO"
			DEFINE CELL NAME "RCO_NOME"   OF oSecFun ALIAS "RCO"
			DEFINE CELL NAME "RA_HRSMES"  OF oSecFun ALIAS "SRA"
		endif

		DEFINE CELL NAME "RA_SALARIO" OF oSecFun ALIAS "SRA"

		oSecFun:SetLineStyle()
		oSecFun:SetTotalInLine(.F.)
		oSecFun:Cell("RA_CIC"   ):SetCellBreak(.T.)
		oSecFun:Cell("RGC_DESLOC"):SetCellBreak(.T.)

		if cPaisLoc == "CHI"
			oSecFun:Cell("DESCAFP"):SetCellBreak(.T.)
		else
			oSecFun:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		endif

		oSecFun:Disable()
		oSecFun:SetDynamicKey(OemToAnsi(STR0004))	//"Matrícula"

    //SECTION 2
	DEFINE SECTION oSecLan OF oReport TITLE OemToAnsi(STR0027) TABLES "SRC", "SRD", "SRV", "SRA"	//Verbas do Funcionário

		DEFINE CELL NAME "RA_FILIAL" 	OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT" 		OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"		OF oSecLan ALIAS "SRA"
		DEFINE CELL NAME "RA_DEPTO"		OF oSecLan ALIAS "SRA"

		DEFINE CELL NAME "PXD"     OF oSecLan TITLE OemToAnsi(STR0021) SIZE 03	PICTURE "@!"	; 	//"Cod."
			BLOCK {||Upper((cAliasQry)->PXD)}
		DEFINE CELL NAME "DESC"   OF oSecLan TITLE OemToAnsi(STR0020) SIZE 20	PICTURE "@!" 	;	//"Descrição"
			BLOCK {||Upper((cAliasQry)->DESCPD)}
		DEFINE CELL NAME "HORAS"  OF oSecLan TITLE OemToAnsi(STR0022) SIZE 08 PICTURE "@E 999,999.99"	;	//"Horas"
			BLOCK {||Iif(cHDV=="H",(cAliasQry)->HORAS,0)}
		DEFINE CELL NAME "DIAS"   OF oSecLan TITLE OemToAnsi(STR0023) SIZE 08 PICTURE "@E 999,999.99"	;	//"Dias"
			BLOCK {||Iif(cHDV=="D",(cAliasQry)->HORAS,0)}
		DEFINE CELL NAME "REFER"  OF oSecLan TITLE OemToAnsi(STR0019) SIZE 08 PICTURE "@E 999,999.99"	;	//"Referência"
			BLOCK {||Iif(cHDV<>"H" .And. cHDV<>"D",(cAliasQry)->HORAS,0)}
		DEFINE CELL NAME "PROVEN" OF oSecLan TITLE OemToAnsi(STR0024) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"Provento"
			BLOCK {||Iif(cPDB=="1" .Or. cPDB=="3",(cAliasQry)->VALOR,0)}
		DEFINE CELL NAME "DESCON" OF oSecLan TITLE OemToAnsi(STR0025) SIZE 20 PICTURE "@E 99,999,999,999.99"	;	//"Desconto"
			BLOCK {||Iif(cPDB=="2" .Or. cPDB=="4",(cAliasQry)->VALOR,0)}
		DEFINE CELL NAME "LIQUI"  OF oSecLan TITLE OemToAnsi(STR0026) SIZE 20 PICTURE "@E 99,999,999,999.99"		//"Liquido"
		DEFINE CELL NAME "SINAL"  OF oSecLan TITLE "."   BLOCK {||cPDB} PICTURE "@!"
		DEFINE CELL NAME "STATUS" OF oSecLan TITLE "HDV" BLOCK {||cHDV}

		oSecLan:Cell("HORAS" ):SetHeaderAlign("RIGHT")
		oSecLan:Cell("DIAS"  ):SetHeaderAlign("RIGHT")
		oSecLan:Cell("PROVEN"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("DESCON"):SetHeaderAlign("RIGHT")
		oSecLan:Cell("LIQUI" ):SetHeaderAlign("RIGHT")
		oSecLan:Cell("SINAL" ):Disable()
		oSecLan:Cell("STATUS"):Disable()
		oSecLan:Cell("RA_FILIAL"):Disable()
		oSecLan:Cell("RA_MAT"   ):Disable()
		oSecLan:Cell("RA_NOME"  ):Disable()
		oSecLan:Cell("RA_DEPTO" ):Disable()
		oSecLan:SetTotalInLine(.F.)
		oSecLan:SetLineCondition({||	cPDB:=(cAliasQry)->TIPOCOD	,;
										cHDV:=(cAliasQry)->TIPOPD	})
		oSecLan:Disable()
		oSecLan:SetDynamicKey(OemToAnsi(STR0040))	//"Lançamentos"

    //SECTION 3
	DEFINE SECTION oSectionh OF oReport TITLE OemToAnsi(STR0031) TABLE "SRA" ORDERS aOrd	PAGE HEADER	//Processo / Periodo

		DEFINE CELL NAME "PROCESSO"   OF oSectionh TITLE OemToAnsi(STR0014) SIZE 5 BLOCK {||cProcesso} 		//Processo:
		DEFINE CELL NAME "PERIODO" 	  OF oSectionh TITLE OemToAnsi(STR0015) SIZE 6 BLOCK {||cPeriodo}		//Periodo:
		DEFINE CELL NAME "PAGAMENTO"  OF oSectionh TITLE OemToAnsi(STR0016) SIZE 2 BLOCK {||cPagamento} 	//Pagamento:
		DEFINE CELL NAME "ROTEIRO"    OF oSectionh TITLE OemToAnsi(STR0017) SIZE 3 BLOCK {||cRoteiro}		//Roteiro:

		oSectionh:SetLineStyle()
		oSectionh:Cell("ROTEIRO"):SetCellBreak(.T.)

    //SECTION 4
	DEFINE SECTION oSecNom OF oReport TITLE OemToAnsi(STR0011) TABLES "SRA", "SQB", "RCO" ORDERS aOrd	//"Filial / Funcionário"

		DEFINE CELL NAME "RA_FILIAL"  OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_CC"      OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_NOME"    OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_MAT"     OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RA_CIC"	  OF oSecNom ALIAS "SRA"

		DEFINE CELL NAME "RA_DEPTO"   OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "QB_DESCRIC" OF oSecNom ALIAS "SQB"
		DEFINE CELL NAME "RA_KEYLOC"  OF oSecNom ALIAS "SRA"
		DEFINE CELL NAME "RGC_DESLOC" OF oSecNom ALIAS "RGC"

		if cPaisLoc == "CHI"
			DEFINE CELL NAME "RA_AFP"		OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "DESCAFP"		OF oSecNom TITLE OemToAnsi(STR0059) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMut("1", SRA->RA_AFP)}
			DEFINE CELL NAME "RA_OBRASOC"	OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "DESCOBR"  	OF oSecNom TITLE OemToAnsi(STR0059) SIZE TamSx3('RCO_NOME')[1] BLOCK {||ObtCaMut("2", SRA->RA_OBRASOC)}
			DEFINE CELL NAME "RA_HRSEMAN"	OF oSecNom ALIAS "SRA"
		else
			DEFINE CELL NAME "RA_CODRPAT" OF oSecNom ALIAS "SRA"
			DEFINE CELL NAME "RCO_NREPAT" OF oSecNom ALIAS "RCO"
			DEFINE CELL NAME "RCO_NOME"   OF oSecNom ALIAS "RCO"
			DEFINE CELL NAME "RA_HRSMES"  OF oSecNom ALIAS "SRA"
		endif

		DEFINE CELL NAME "RA_SALARIO" OF oSecNom ALIAS "SRA"

		oSecNom:SetLineStyle()
		oSecNom:SetTotalInLine(.F.)
		oSecNom:Cell("RA_CIC"    ):SetCellBreak(.T.)
		oSecNom:Cell("RGC_DESLOC"):SetCellBreak(.T.)

		if cPaisLoc == "CHI"
			oSecFun:Cell("DESCAFP"):SetCellBreak(.T.)
		else
			oSecNom:Cell("QB_DESCRIC"):SetCellBreak(.T.)
		endif

		oSecNom:Disable()
		oSecNom:SetDynamicKey(OemToAnsi(STR0006))	//"Nome"

    //SECTION 5
	DEFINE SECTION oSecCtt OF oReport TABLES "CTT", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0038) TOTAL IN COLUMN // "Centro de Custo"

		DEFINE CELL NAME "CTT_FILIAL" 	OF oSecCtt ALIAS "CTT"
		DEFINE CELL NAME "RA_FILIAL" 	OF oSecCtt ALIAS "SRA"
		DEFINE CELL NAME "CTT_CUSTO"   	OF oSecCtt ALIAS "CTT"

		oSecCtt:Disable()
		oSecCtt:SetDynamicKey(OemToAnsi(STR0005))	//"C.Custo"

    //SECTION 6
	DEFINE SECTION oSecSqb OF oReport TABLES "SQB", "SRA" ORDERS aOrd TITLE OemToAnsi(STR0039) TOTAL IN COLUMN // "Departamento"

		DEFINE CELL NAME "RA_FILIAL"	OF oSecSqb ALIAS "SRA"
		DEFINE CELL NAME "QB_FILIAL" 	OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_CC"    	OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DEPTO"   	OF oSecSqb ALIAS "SQB"
		DEFINE CELL NAME "QB_DESCRIC"	OF oSecSqb ALIAS "SQB"

		oSecSqb:Cell("QB_FILIAL"):Disable()
		oSecSqb:Cell("QB_CC"    ):Disable()
		oSecSqb:Disable()
		oSecSqb:SetDynamicKey(OemToAnsi(STR0007))	//"Depto."

    //SECTION 7
	DEFINE SECTION oSecSrv OF oReport TABLES "SRV", "SRC", "SRD" TITLE OemToAnsi(STR0013)	// "Verba"
	oSecSrv:SetLineStyle()

		DEFINE CELL NAME "RV_COD" 		OF oSecSRV ALIAS "SRV" BLOCK {||Upper((cAliasQry)->PXD)} TITLE OemToAnsi(STR0013) 	// "Verba"
		DEFINE CELL NAME "RV_DESC"		OF oSecSRV ALIAS "SRV" BLOCK {||Upper((cAliasQry)->DESCPD)}

		oSecSrv:Disable()
		oSecSrv:SetDynamicKey(OemToAnsi(STR0013))	//"Verba"

    //SECTION 8
	DEFINE SECTION oSecRgc OF oReport TABLES "RGC" ORDERS aOrd TITLE OemToAnsi(STR0042) TOTAL IN COLUMN // "Localidade Pagamento"

		DEFINE CELL NAME "RGC_FILIAL" 	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_KEYLOC"  	OF oSecRgc ALIAS "RGC"
		DEFINE CELL NAME "RGC_DESLOC"	OF oSecRgc ALIAS "RGC"

		oSecRgc:SetLineStyle()
		oSecRgc:Cell("RGC_FILIAL"):Disable()
		oSecRgc:Disable()
		oSecRgc:SetDynamicKey(OemToAnsi(STR0041))	//"Loc.Pago"

    //SECTION 9
	DEFINE SECTION oSecRco OF oReport TABLES "RCO" ORDERS aOrd TITLE OemToAnsi(STR0045) TOTAL IN COLUMN // "Registro Patronal"

		DEFINE CELL NAME "RCO_FILIAL" 	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_CODIGO"  	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NREPAT"	OF oSecRco ALIAS "RCO"
		DEFINE CELL NAME "RCO_NOME" 	OF oSecRco ALIAS "RCO"

		oSecRco:SetLineStyle()
		oSecRco:Cell("RCO_FILIAL"):Disable()
		oSecRco:Disable()
		oSecRco:SetDynamicKey(OemToAnsi(STR0044))	//"Reg.Patronal"

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R102Imp    ³ Autor ³ Tania Bronzeri        ³ Data ³31/07/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Valores por Verba                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER102                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function R102Imp(oReport)
Local oSectionh		:= oReport:Section(3)
Local oSectLanc
Local oSectFunc
Local oSectCcus
Local oSectDept
Local oSectLocp
Local oSectVerb
Local oSectRPat
Local cFiltro 		:= ""
Local cFiltroC 		:= ""
Local cFiltroD 		:= ""
Local cSitQuery		:= ""
Local cCatQuery		:= ""
Local cVerQuery		:= ""
Local cIndCond		:= ""
Local cOrdem		:= ""
Local cDescrVerbas	:= ""
Local cTitFil		:= ""
Local cTitEFil	:= ""
Local cTitCC		:= ""
Local cTitDp		:= ""
Local cTitPd		:= ""
Local cTitFun		:= ""
Local cTitLp		:= ""
Local cTitRpt		:= ""
Local cSinal		:= ""
Local cStatus		:= ""
Local cBrFil		:= ""
Local cBrCc			:= ""
Local cBrDep		:= ""
Local cCpoQuebra	:= ""
Local cCpoQuebr2	:= ""
Local cCpoDelim		:= ""
Local cCpoDelD		:= ""
Local cCpoAdic		:= ""
Local cCpoAdicCHI    := ""
Local cJoin			:= ""
Local cJoinC		:= ""
Local cJoinD		:= ""
Local cJoinSQB		:= ""
Local cJoinRGC		:= ""
Local cOrgJoin		:= ""
Local cNotDel		:= ""
Local cFilPd		:= ""
Local cCountQ		:= ""
Local cChaveArq		:= ""
Local cTbNotDel		:= "%%"
Local nReg			:= 0
Local nCont			:= 0
Local nExist		:= 0
Local lQ			:= .T.
Local lShar			:= .T.
Local aChaveArq		:= array(2)
Local cVisaoDepto	:= ""
Local cModAcesso	:= ""

Private cCodVisao	:= ""
Private cCodDepto	:= ""
Private aVerbas		:= {}
Private aVerbasRet	:= {}
Private aVerbasSin	:= {}
Private aPerAberto	:= {}
Private aPerFechado	:= {}
Private nHrsMes		:= 0
Private nSalario	:= 0

nOrdem		:= oReport:GetOrder()

if cPaisLoc == "CHI"
	if nOrdem == 11
		nOrdem := 13
	endif
endif

cSituacao   := mv_par06
cCategoria 	:= mv_par07
nSinAna   	:= mv_par08						// 1=Analitico ou 2=Sintetico
cProcesso	:= mv_par09
cRoteiro	:= mv_par10
cPeriodo	:= mv_par11
cPagamento	:= mv_par12
cCodigos  	:= AllTrim(mv_par13)			// Codigos ( Verbas )
cCodigos  	+= AllTrim(mv_par14)
lAllVerbas 	:= If(mv_par15=1,.T.,.F.)		// Imprimir todas as verbas
lSalario  	:= If(mv_par16=1,.T.,.F.)		// Salario Cadastro
lImpEmpr  	:= If(mv_par17=1,.T.,.F.)		// Listar total empresa
cCodDepto	:= mv_par19

If lUsaArqui 	//Se uas Arquitetura Organizadional (SIGAORG)
	cCodVisao	:= mv_par18
//-	cCodDepto	:= mv_par19
Else
	cCodVisao	:= ""
//-	cCodDepto	:= ""
EndIf

If !Empty(cCodVisao + cCodDepto)
	aChaveArq	:= fQueryVisao()
	cChaveArq	:= aChaveArq[2]
	lShar		:= Iif(Empty(aChaveArq[1]),.T.,.F.)
	cOrgJoin	:= " INNER JOIN (SELECT RD4.RD4_FILIDE, RD4.RD4_CODIDE, RD4.RD4_CHAVE "
	cOrgJoin	+= " FROM " + RetSqlName("RD4") + " RD4 "
	cOrgJoin	+= " WHERE RD4_CHAVE LIKE '" + AllTrim(cChaveArq) + "%' AND RD4.D_E_L_E_T_ <> '*' ) TVRD4 "
	cOrgJoin	+= " ON SRA.RA_DEPTO = TVRD4.RD4_CODIDE "
	If !lShar
		cOrgJoin+= " AND SRA.RA_FILIAL = TVRD4.RD4_FILIDE "
	EndIf

	cVisaoDepto	:= OemToAnsi(STR0048) + AllTrim(cCodVisao) + " / " + OemToAnsi(STR0007) + AllTrim(cCodDepto)
					//"Visão: " ## "Depto.: "

	DEFINE CELL NAME "ARQORG"  OF oSectionh TITLE OemToAnsi(STR0047) SIZE 125  	;	//"Arquitetura Organizacional - "
				BLOCK {|| cVisaoDepto }

EndIf

If nOrdem == 1		//Matrícula
	oSectFunc 	:= oReport:Section(1)
	oSectLanc 	:= oReport:Section(2)

ElseIf nOrdem == 2	//Nome
	oSectFunc	:= oReport:Section(4)
	oSectLanc	:= oReport:Section(2)

ElseIf nOrdem == 3	//C.Custo + Matrícula
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(1)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectCcus:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 4	//C.Custo + Nome
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectFunc	:= oReport:Section(4)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL"):Disable()
	oSectCcus:Cell("RA_FILIAL"):Disable()
	oSectFunc:Cell("RA_CC"    ):Disable()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 5	//Depto + Matrícula
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(1)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL" ):Disable()
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectDept:SetLineStyle()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 6	//Depto + Nome
	oSectDept	:= oReport:Section(6)
	oSectFunc	:= oReport:Section(4)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL" ):Disable()
	oSectFunc:Cell("RA_DEPTO"  ):Disable()
	oSectFunc:Cell("QB_DESCRIC"):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectDept:SetLineStyle()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 7	//C.Custo + Depto + Matrícula
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectDept	:= oReport:Section(6)
	oSectLanc	:= oReport:Section(2)
	oSectDept:SetLineStyle()
	oSectFunc	:= oReport:Section(1)
	If nSinAna == 1	//Analítico
		oSectFunc:Cell("RA_FILIAL" ):Disable()
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()
		oSectCcus:Cell("CTT_FILIAL"):Disable()
		oSectDept:Cell("QB_FILIAL" ):Disable()
		oSectDept:Cell("RA_FILIAL" ):Disable()
		oSectFunc:SetLineStyle()
	Else 			//Sintético
		oSectFunc:Cell("RA_FILIAL"  ):Disable()
		oSectFunc:Cell("RA_CC" 		):Disable()
		oSectFunc:Cell("RA_MAT"     ):Disable()
		oSectFunc:Cell("RA_NOME"    ):Disable()
		oSectFunc:Cell("RA_KEYLOC"  ):Disable()
		oSectFunc:Cell("RA_CIC"     ):Disable()

		if cPaisLoc == "CHI"
			oSectFunc:Cell("RA_AFP"     ):Disable()
			oSectFunc:Cell("DESCAFP"    ):Disable()
			oSectFunc:Cell("RA_OBRASOC" ):Disable()
			oSectFunc:Cell("DESCOBR"    ):Disable()
			oSectFunc:Cell("RA_HRSEMAN"  ):Disable()
		else
			oSectFunc:Cell("RA_CODRPAT" ):Disable()
			oSectFunc:Cell("RCO_NREPAT" ):Disable()
			oSectFunc:Cell("RCO_NOME"   ):Disable()
			oSectFunc:Cell("RA_HRSMES"  ):Disable()
		endif

		oSectFunc:Cell("RA_SALARIO" ):Disable()
		oSectDept:Cell("QB_DEPTO"   ):Disable()
		oSectFunc:Cell("QB_DESCRIC" ):Disable()
		oSectDept:Cell("QB_CC"      ):Enable()
	EndIf

ElseIf nOrdem == 8	//C.Custo + Depto + Nome
	oSectCcus:= oReport:Section(5)
	oSectCcus:SetLineStyle()
	oSectCcus:SetCharSeparator(": ")
	oSectDept	:= oReport:Section(6)
	oSectLanc	:= oReport:Section(2)
	oSectDept:SetLineStyle()
	oSectFunc	:= oReport:Section(4)
	If nSinAna == 1	//Analítico
		oSectFunc:Cell("RA_FILIAL" ):Disable()
		oSectFunc:Cell("RA_CC"     ):Disable()
		oSectFunc:Cell("RA_DEPTO"  ):Disable()
		oSectFunc:Cell("QB_DESCRIC"):Disable()
		oSectCcus:Cell("CTT_FILIAL"):Disable()
		oSectDept:Cell("QB_FILIAL" ):Disable()
		oSectDept:Cell("RA_FILIAL" ):Disable()
		oSectFunc:SetLineStyle()
	Else
		oSectFunc:Cell("RA_FILIAL"  ):Disable()
		oSectFunc:Cell("RA_CC" 		):Disable()
		oSectFunc:Cell("RA_DEPTO"   ):Disable()
		oSectFunc:Cell("QB_DESCRIC" ):Disable()
		oSectFunc:Cell("RA_MAT"     ):Disable()
		oSectFunc:Cell("RA_NOME"    ):Disable()
		oSectFunc:Cell("RA_KEYLOC"  ):Disable()
		oSectFunc:Cell("RA_CIC"     ):Disable()

		if cPaisLoc == "CHI"
			oSectFunc:Cell("RA_AFP"     ):Disable()
			oSectFunc:Cell("DESCAFP"    ):Disable()
			oSectFunc:Cell("RA_OBRASOC" ):Disable()
			oSectFunc:Cell("DESCOBR"    ):Disable()
			oSectFunc:Cell("RA_HRSEMAN"  ):Disable()
		else
			oSectFunc:Cell("RA_CODRPAT" ):Disable()
			oSectFunc:Cell("RCO_NREPAT" ):Disable()
			oSectFunc:Cell("RCO_NOME"   ):Disable()
			oSectFunc:Cell("RA_HRSMES"  ):Disable()
		endif

		oSectFunc:Cell("RA_SALARIO" ):Disable()
		oSectFunc:Disable()
	EndIf

ElseIf nOrdem == 9		//Loc.Pago + Matrícula
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(1)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_KEYLOC"  ):Disable()

ElseIf nOrdem == 10		//Loc.Pago + Nome
	oSectLocp	:= oReport:Section(8)
	oSectFunc 	:= oReport:Section(4)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_KEYLOC"  ):Disable()

ElseIf nOrdem == 11	//Reg.Patronal + Matrícula
	oSectRPat	:= oReport:Section(9)
	oSectFunc	:= oReport:Section(1)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL" ):Enable()
	oSectFunc:Cell("RA_CODRPAT"):Disable()
	oSectFunc:Cell("RCO_NREPAT"):Disable()
	oSectFunc:Cell("RCO_NOME"  ):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectRPat:SetLineStyle()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 12	//Reg.Patronal + Nome
	oSectRPat	:= oReport:Section(9)
	oSectFunc	:= oReport:Section(4)
	oSectLanc	:= oReport:Section(2)
	oSectFunc:Cell("RA_FILIAL" ):Enable()
	oSectFunc:Cell("RA_CODRPAT"):Disable()
	oSectFunc:Cell("RCO_NREPAT"):Disable()
	oSectFunc:Cell("RCO_NOME"  ):Disable()
	oSectFunc:Cell("RA_CC"     ):Disable()
	oSectRPat:SetLineStyle()
	oSectFunc:SetLineStyle()

ElseIf nOrdem == 13	//Verba + Nome
	oSectVerb:= oReport:Section(7)
	oSectVerb:SetLineStyle()
	oSectLanc:= oReport:Section(2)
	oSectLanc:AutoSize()
	oSectLanc:Cell("LIQUI"     ):Disable()
EndIf

If !(AllTrim(oReport:Title()) == cTitulo)
	cTitulo	:= oReport:Title()
Endif

If nSinAna == 2	//Sintetico
	cTitulo	+= " - " + OemToAnsi(STR0037)	//Sintético
	If nOrdem <> 13
		oSectFunc:Cell("RA_DEPTO"   ):Disable()
		oSectFunc:Cell("QB_DESCRIC" ):Disable()
		oSectFunc:Cell("RA_MAT"     ):Disable()
		oSectFunc:Cell("RA_NOME"    ):Disable()
		oSectFunc:Cell("RA_KEYLOC"  ):Disable()
		oSectFunc:Cell("RGC_DESLOC" ):Disable()
		oSectFunc:Cell("RA_CIC"     ):Disable()

		if cPaisLoc == "CHI"
			oSectFunc:Cell("RA_AFP" ):Disable()
			oSectFunc:Cell("DESCAFP" ):Disable()
			oSectFunc:Cell("RA_OBRASOC" ):Disable()
			oSectFunc:Cell("DESCOBR" ):Disable()
			oSectFunc:Cell("RA_HRSEMAN"):Disable()
		else
			oSectFunc:Cell("RA_CODRPAT" ):Disable()
			oSectFunc:Cell("RCO_NREPAT" ):Disable()
			oSectFunc:Cell("RCO_NOME"   ):Disable()
			oSectFunc:Cell("RA_HRSMES"  ):Disable()
		endif

		oSectFunc:Cell("RA_SALARIO" ):Disable()
		oSectFunc:Disable()


		If nOrdem == 7 .Or. nOrdem == 8
			oSectFunc:Cell("RA_DEPTO"  ):Enable()
			oSectFunc:Cell("QB_DESCRIC"):Enable()
		Else
			oSectFunc:Cell("RA_CC"     ):Disable()
		EndIf

		oSectFunc:Cell("RA_MAT"    ):Disable()
		oSectFunc:Cell("RA_NOME"   ):Disable()

		if cPaisLoc <> "CHI"
			oSectFunc:Cell("RA_HRSMES" ):Disable()
		endif

		oSectFunc:Cell("RA_SALARIO"):Disable()
		oSectFunc:SetCharSeparator("")

	EndIf

	If nOrdem == 3 .Or. nOrdem == 4		//C.Custo
		oSectFunc:Cell("RA_FILIAL"):Enable()
		oSectFunc:Cell("RA_CC"    ):Enable()

	ElseIf nOrdem == 5 .Or. nOrdem == 6		//Depto
		oSectFunc:Cell("RA_FILIAL" ):Enable()
		oSectFunc:Cell("RA_DEPTO"  ):Enable()
		oSectFunc:Cell("QB_DESCRIC"):Enable()
		TRPosition():New(oSectFunc,"SQB",1,{||RhFilial("SQB",(cAliasQry)->FILIAL)+(cAliasQry)->RA_DEPTO})

	ElseIf nOrdem == 9 .Or. nOrdem == 10		//Loc.Pago
		oSectFunc:Cell("RA_FILIAL" ):Enable()
		oSectFunc:Cell("RA_KEYLOC" ):Enable()
		oSectFunc:Cell("RGC_DESLOC"):Enable()
		TRPosition():New(oSectFunc,"RGC",1,{||RhFilial("RGC",(cAliasQry)->FILIAL)+(cAliasQry)->RA_KEYLOC})

	ElseIf nOrdem == 11 .Or. nOrdem == 12		//Reg.Patronal
		oSectFunc:Cell("RA_FILIAL" ):Enable()
		oSectFunc:Cell("RA_CODRPAT"):Enable()
		oSectFunc:Cell("RCO_NREPAT"):Enable()
		oSectFunc:Cell("RCO_NOME"  ):Enable()
		TRPosition():New(oSectFunc,"RCO",1,{||RhFilial("RCO",(cAliasQry)->FILIAL)+(cAliasQry)->RA_CODRPAT})

	EndIf
Else		//Analitico
	cTitulo += " - " + OemToAnsi(STR0036)
	If nOrdem == 1
		cTitulo += " - " + OemToAnsi(STR0004)	//Matrícula
	ElseIf nOrdem == 2
		cTitulo += " - " + OemToAnsi(STR0006)	//Nome
	EndIf

	If nOrdem ==1 .Or. nOrdem ==2
		oSectFunc:Cell("RA_FILIAL" ):Enable()
		oSectFunc:Cell("RA_CC"     ):Enable()
		oSectFunc:Cell("RA_DEPTO"  ):Enable()
		oSectFunc:Cell("QB_DESCRIC"):Enable()
		oSectFunc:SetCharSeparator(": ")
	EndIf

	If nOrdem <> 13
		oSectFunc:Cell("RA_MAT"    ):Enable()
		oSectFunc:Cell("RA_NOME"   ):Enable()
		If lSalario
			//Se cambia RA_HRSMES por RA_HRSEMAN para chile
			if cPaisLoc == "CHI
				oSectFunc:Cell("RA_HRSEMAN" ):Enable()
			else
				oSectFunc:Cell("RA_HRSMES" ):Enable()
			endif

			oSectFunc:Cell("RA_SALARIO"):Enable()

		Else
			//Se cambia RA_HRSMES por RA_HRSEMAN para chile
			if cPaisLoc == "CHI
				oSectFunc:Cell("RA_HRSEMAN" ):Disable()
			else
				oSectFunc:Cell("RA_HRSMES" ):Disable()
			endif

			oSectFunc:Cell("RA_SALARIO"):Disable()
		EndIf

		DEFINE BREAK oBreakFun OF oSectFunc WHEN  oSectFunc:Cell("RA_MAT") TITLE STR0034 //"Total do Funcionário "
			DEFINE FUNCTION NAME "UTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
			DEFINE FUNCTION NAME "UTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
			DEFINE FUNCTION NAME "UPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
			DEFINE FUNCTION NAME "UDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
			DEFINE FUNCTION NAME "ULIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakFun NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("UPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("UDESCVALOR"):GetLastValue()) } 	//"Liquido:"
			oBreakFun:OnBreak({|x,y|cTitFun:=OemToAnsi(STR0034)+" "+x})	//"Total do Funcionário"
	    	oBreakFun:SetTotalText({||cTitFun})
	    	oBreakFun:SetTotalInLine(.F.)
	Endif
EndIf


If nOrdem == 5 .Or. nOrdem == 6 .Or. nOrdem == 7 .Or. nOrdem == 8		//Departamento
	If nOrdem == 5 .Or. nOrdem == 6
		cTitulo += " - " + OemToAnsi(STR0039)	//"Por Departamento"
	EndIf
	cCpoQuebra	:= "RA_DEPTO"
	oSectDept:SetCharSeparator(": ")
	If nSinAna == 1	//Analitico
		DEFINE BREAK oBreakDp  OF oSectDept WHEN  oSectDept:Cell("QB_DEPTO" ) TITLE OemToAnsi(STR0010) //"Total do Departamento"
		DEFINE BREAK oBreakFil OF oReport   WHEN  {||(cAliasQry)->RA_FILIAL}  TITLE OemToAnsi(STR0030) //"Total da Filial "
	Else			//Sintetico
		If nOrdem == 7 .Or. nOrdem == 8
			cCpoQuebr2	:= "RA_DEPTO"
			DEFINE BREAK oBreakDp  OF oSectFunc WHEN  oSectFunc:Cell("RA_DEPTO") TITLE OemToAnsi(STR0010) //"Total do Departamento"
		Else
			DEFINE BREAK oBreakDp  OF oReport WHEN  oSectFunc:Cell("RA_DEPTO") TITLE OemToAnsi(STR0010) //"Total do Departamento"
			DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
		EndIf
	EndIf
	DEFINE FUNCTION NAME "DTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "DTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "DPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "DDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
	DEFINE FUNCTION NAME "DLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakDp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("DPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("DDESCVALOR"):GetLastValue()) } 	//"Liquido:"

		oBreakDp:OnBreak({|x,y|cTitDp:=OemToAnsi(STR0010)+" "+x})
    	oBreakDp:SetTotalText({||cTitDp})	//"Total do Departamento "
    	oBreakDp:SetTotalInLine(.F.)

	If nSinAna == 1	//Analitico
		DEFINE COLLECTION OF oSectLanc FUNCTION COUNT FORMULA {|| oSectLanc:Cell("PXD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PXD"):GetText()} BREAK oBreakDp TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakDp TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"
	EndIf

EndIf

If nOrdem == 3 .Or. nOrdem == 4 .Or. nOrdem == 7 .Or. nOrdem == 8		//Centro de Custo
	cTitulo 	+= " - " + OemToAnsi(STR0038)
	If nOrdem == 7 .Or. nOrdem == 8
		cTitulo	+= " + " + OemToAnsi(STR0007)	//"Depto."
	EndIf
	cCpoQuebra	:= "RC_CC"
	If nSinAna == 1		//Analitico
		DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectCcus:Cell("CTT_CUSTO" ) TITLE OemToAnsi(STR0029) //"Total do Centro de Custo "
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectCcus:Cell("RA_FILIAL" ) TITLE OemToAnsi(STR0030) //"Total da Filial "
	Else			//Sintetico
		If nOrdem == 7 .Or. nOrdem == 8
			DEFINE BREAK oBreakCc  OF oReport   WHEN  oSectDept:Cell("QB_CC"    ) TITLE OemToAnsi(STR0029) //"Total do Centro de Custo "
			DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
		Else
			DEFINE BREAK oBreakCc  OF oSectFunc WHEN  oSectFunc:Cell("RA_CC"    ) TITLE OemToAnsi(STR0029) //"Total do Centro de Custo "
			DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
		EndIf
	EndIf
	DEFINE FUNCTION NAME "CTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "CTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "CPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "CDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
	DEFINE FUNCTION NAME "CLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakCc NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("CPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("CDESCVALOR"):GetLastValue()) } 	//"Liquido:"

		oBreakCc:OnBreak({|x,y|cTitCC:=OemToAnsi(STR0029)+" "+x})	//"Total Centro de Custo"
    	oBreakCc:SetTotalText({||cTitCC})
    	oBreakCc:SetTotalInLine(.F.)

	If nSinAna == 1	.Or. nOrdem == 7 .Or. nOrdem == 8	//Analitico ou Sintético com Ordem C.Custo + Depto
		DEFINE COLLECTION OF oSectLanc FUNCTION COUNT FORMULA {|| oSectLanc:Cell("PXD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PXD"):GetText()} BREAK oBreakCc TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakCc TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"
	EndIf

EndIf

If nOrdem == 9 .Or. nOrdem == 10
	cTitulo += " - " + OemToAnsi(STR0042)	//"Localidade Pagamento"
	cCpoQuebra	:= "RA_KEYLOC"
	oSectLocp:SetCharSeparator(": ")
	If nSinAna == 1	//Analitico
		DEFINE BREAK oBreakLp  OF oSectLocp WHEN  oSectLocp:Cell("RGC_KEYLOC") TITLE OemToAnsi(STR0043) //"Total Local. Pagamento"
		DEFINE BREAK oBreakFil OF oReport   WHEN  {||(cAliasQry)->RA_FILIAL}  TITLE OemToAnsi(STR0030) //"Total da Filial "
	Else			//Sintetico
		DEFINE BREAK oBreakLp  OF oSectLanc WHEN  oSectFunc:Cell("RA_KEYLOC") TITLE OemToAnsi(STR0043) //"Total Local. Pagamento"
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	EndIf
	DEFINE FUNCTION NAME "LTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "LTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "LPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "LDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
	DEFINE FUNCTION NAME "LLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakLp NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("LPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("LDESCVALOR"):GetLastValue()) } 	//"Liquido:"

		oBreakLp:OnBreak({|x,y|cTitLp:=OemToAnsi(STR0043)+" "+x})
    	oBreakLp:SetTotalText({||cTitLp})	//"Total Local. Pagamento"
    	oBreakLp:SetTotalInLine(.F.)

	If nSinAna == 1	//Analitico
		DEFINE COLLECTION OF oSectLanc FUNCTION COUNT FORMULA {|| oSectLanc:Cell("PXD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PXD"):GetText()} BREAK oBreakLp TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakLp TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"
	EndIf

EndIf

If nOrdem == 11 .Or. nOrdem == 12
	cTitulo += " - " + OemToAnsi(STR0045)	//"Registro Patronal"
	cCpoQuebra	:= "RA_CODRPAT"
	oSectRPat:SetCharSeparator(": ")
	If nSinAna == 1	//Analitico
		DEFINE BREAK oBreakRpt OF oSectRPat WHEN  oSectRPat:Cell("RCO_CODIGO") TITLE OemToAnsi(STR0046) //"Total Registro Patronal"
		DEFINE BREAK oBreakFil OF oReport   WHEN  {||(cAliasQry)->RA_FILIAL}  TITLE OemToAnsi(STR0030) //"Total da Filial "
	Else			//Sintetico
		DEFINE BREAK oBreakRpt OF oSectLanc WHEN  oSectFunc:Cell("RA_KEYLOC") TITLE OemToAnsi(STR0046) //"Total Registro Patronal"
		DEFINE BREAK oBreakFil OF oReport   WHEN  oSectFunc:Cell("RA_FILIAL") TITLE OemToAnsi(STR0030) //"Total da Filial "
	EndIf
	DEFINE FUNCTION NAME "RTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakRpt NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
	DEFINE FUNCTION NAME "RTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakRpt NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
	DEFINE FUNCTION NAME "RPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakRpt NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "RDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakRpt NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
	DEFINE FUNCTION NAME "RLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakRpt NO END SECTION NO END REPORT TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("RPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("RDESCVALOR"):GetLastValue()) } 	//"Liquido:"

		oBreakRpt:OnBreak({|x,y|cTitRpt:=OemToAnsi(STR0046)+" "+x})
    	oBreakRpt:SetTotalText({||cTitRpt})	//"Total Registro Patronal"
    	oBreakRpt:SetTotalInLine(.F.)

	If nSinAna == 1	//Analitico
		DEFINE COLLECTION OF oSectLanc FUNCTION COUNT FORMULA {|| oSectLanc:Cell("PXD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PXD"):GetText()} BREAK oBreakRpt TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END REPORT	NO END SECTION	//"Verba"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakRpt TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Horas"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakRpt TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END REPORT	NO END SECTION	//"Dias"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakRpt TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//Provento"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakRpt TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END REPORT	NO END SECTION	//"Desconto"
	EndIf

EndIf

If nOrdem == 13	//Verba
	cTitulo 	+= " - " + OemToAnsi(STR0008)	//Por Verba
	If nSinAna == 1	//Analitico
		oSectLanc:Cell("PXD"       ):Disable()
		oSectLanc:Cell("DESC"      ):Disable()
		oSectLanc:Cell("RA_FILIAL" ):Enable()
		oSectLanc:Cell("RA_MAT"    ):Enable()
		oSectLanc:Cell("RA_NOME"   ):Enable()
		oSectVerb:SetCharSeparator(": ")
		DEFINE BREAK oBreakPd OF oSectVerb WHEN  oSectVerb:Cell("RV_COD") TITLE OemToAnsi(STR0009) //"Total da Verba"
			DEFINE FUNCTION NAME "VTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
			DEFINE FUNCTION NAME "VTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
			DEFINE FUNCTION NAME "VPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" 	//"Provento:"
			DEFINE FUNCTION NAME "VDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakPd NO END SECTION NO END REPORT TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" 	//"Desconto:
			oBreakPd:OnBreak({|x,y|cTitPd:=OemToAnsi(STR0009)+" "+x})	//"Total da Verba"
	    	oBreakPd:SetTotalText({||cTitPd})
	    	oBreakPd:SetTotalInLine(.F.)
	EndIf

	DEFINE BREAK oBreakFil OF oReport WHEN  oSectLanc:Cell("RA_FILIAL") TITLE STR0030 //"Total da Filial "

EndIf

If nOrdem == 1 .Or. nOrdem == 2
	DEFINE BREAK oBreakFil OF oReport WHEN  oSectFunc:Cell("RA_FILIAL") TITLE STR0030 //"Total da Filial "

	if cPaisLoc <> "CHI"
		cCpoQuebra	:= "RA_CC"
	endif

EndIf

//Define
DEFINE FUNCTION NAME "FTOTHORAS"  FROM oSectLanc:Cell("HORAS" ) FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0022) PICTURE "@E 999,999.99"         	//"Horas:"
DEFINE FUNCTION NAME "FTOTDIAS"   FROM oSectLanc:Cell("DIAS"  ) FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0023) PICTURE "@E 999,999.99"         	//"Dias:"
If nOrdem == 13
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" 	//"Provento:"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" 	//"Desconto:
Else
	DEFINE FUNCTION NAME "FPROVVALOR" FROM oSectLanc:Cell("PROVEN") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0024) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "1" } 	//"Provento:"
	DEFINE FUNCTION NAME "FDESCVALOR" FROM oSectLanc:Cell("DESCON") FUNCTION SUM     BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0025) PICTURE "@E 99,999,999,999.99" WHEN {|| oSectLanc:Cell("SINAL" ):GetText() == "2" } 	//"Desconto:
	DEFINE FUNCTION NAME "FLIQVALOR"  FROM oSectLanc:Cell("LIQUI" ) FUNCTION ONPRINT BREAK oBreakFil NO END SECTION TITLE OemToAnsi(STR0026) PICTURE "@E 99,999,999,999.99" FORMULA {|| (oSectLanc:GetFunction("FPROVVALOR"):GetLastValue() - oSectLanc:GetFunction("FDESCVALOR"):GetLastValue()) } 	//"Liquido:"
EndIf

	oBreakFil:OnBreak({|x,y|cTitFil:=OemToAnsi(STR0030)+" "+x})	//"Total Filial"
	oBreakFil:SetTotalText({||cTitFil})
	oBreakFil:SetTotalInLine(.F.)

//Imprime a Collection apenas se solicitado Total por Filial
If lImpEmpr
//Totaliza conceptos por Empresa / chile
	If nSinAna == 1 //Analitico
		DEFINE COLLECTION OF oSectLanc FUNCTION COUNT FORMULA {|| oSectLanc:Cell("PXD"):GetText() + " - " + oSectLanc:Cell("DESC"):GetText()} CONTENT {|| oSectLanc:Cell("PXD"):GetText()} BREAK oBreakFil TITLE OemToAnsi(STR0013) PICTURE "9999"	NO END SECTION	//"Verba"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("HORAS" ):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0022) PICTURE "@E 9,999,999.99"		NO END SECTION	//"Horas"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DIAS"  ):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0023) PICTURE "@E 9,999,999.99"		NO END SECTION	//"Dias"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("PROVEN"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0024) PICTURE "@E 9,999,999,999,999.99"	NO END SECTION	//Provento"
		DEFINE COLLECTION OF oSectLanc FUNCTION SUM   FORMULA {|| oSectLanc:Cell("PXD"):GetText()} CONTENT {|| oSectLanc:Cell("DESCON"):GetValue(.T.)}	BREAK oBreakFil TITLE OemToAnsi(STR0025) PICTURE "@E 9,999,999,999,999.99"	NO END SECTION	//"Desconto"
	EndIf
EndIf


cSitQuery	:= ""
For nReg:=1 to Len(cSituacao)
	cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cSituacao)
		cSitQuery += ","
	Endif
Next nReg

cCatQuery	:= ""
For nReg:=1 to Len(cCategoria)
	cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
	If ( nReg+1 ) <= Len(cCategoria)
		cCatQuery += ","
	Endif
Next nReg

MakeSqlExpr(cPerg)

If nOrdem == 1
	cOrdem := "%RA_FILIAL,RA_MAT,PXD%"
ElseIf nOrdem == 2
	cOrdem := "%RA_FILIAL,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 3
	cOrdem := "%RA_FILIAL,CCUSTO,RA_MAT,PXD%"
ElseIf nOrdem == 4
	cOrdem := "%RA_FILIAL,CCUSTO,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 5
	cOrdem := "%RA_FILIAL,RA_DEPTO,RA_MAT,PXD%"
ElseIf nOrdem == 6
	cOrdem := "%RA_FILIAL,RA_DEPTO,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 7
	cOrdem := "%RA_FILIAL,RC_CC,RA_DEPTO,RA_MAT,PXD%"
ElseIf nOrdem == 8
	cOrdem := "%RA_FILIAL,RC_CC,RA_DEPTO,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 9
	cOrdem := "%RA_FILIAL,RA_KEYLOC,RA_MAT,PXD%"
ElseIf nOrdem == 10
	cOrdem := "%RA_FILIAL,RA_KEYLOC,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 11
	cOrdem := "%RA_FILIAL,RA_CODRPAT,RA_MAT,PXD%"
ElseIf nOrdem == 12
	cOrdem := "%RA_FILIAL,RA_CODRPAT,RA_NOME,RA_MAT,PXD%"
ElseIf nOrdem == 13
	cOrdem := "%FILIAL,PXD,MAT%"
Endif

If !lAllVerbas
	For nReg:=1 to Len(cCodigos) step 3
		cVerQuery += "'"+Subs(cCodigos,nReg,3)+"'"
		If ( nReg+1 ) <= Len(cCodigos)
			cVerQuery += ","
		Endif
	Next nReg
	cVerQuery	:= Subs(cVerQuery,1,Len(cVerQuery)-1)
EndIf

cSitQuery	:= "%" + cSitQuery + "%"
cCatQuery	:= "%" + cCatQuery + "%"
cAliasQry	:= GetNextAlias()

//-- Filial
If !Empty(mv_par01)
	cFiltro += mv_par01
EndIf

//-- Centro de Custo
If !Empty(mv_par02)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par02
EndIf

//-- Departamento
If !Empty(mv_par03)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par03
EndIf

//=== Matricula
If !Empty(mv_par04)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro	+= mv_par04
EndIf

//=== Nome
If !Empty(mv_par05)
	cFiltro += Iif(!Empty(cFiltro)," AND ","")
	cFiltro += mv_par05
EndIf

//== Verbas
If !lAllVerbas
	cFiltroC += cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," SRC.RC_PD IN ("+cVerQuery+")","")
	cFiltroD += cFiltro + ;
				Iif(!Empty(cVerQuery) .And. !Empty(cFiltro)," AND ","") + ;
				Iif(!Empty(cVerQuery)," SRD.RD_PD IN ("+cVerQuery+")","")
	cFiltroC	:= Iif(!Empty(cFiltroC)," AND "+cFiltroC+"","")
	cFiltroD	:= Iif(!Empty(cFiltroD)," AND "+cFiltroD+"","")
	cFiltro		:= Iif(!Empty(cFiltro )," AND "+cFiltro +"","")
Else
	If !Empty(cFiltro)
		cFiltroC	:= " AND "+cFiltro
		cFiltroD	:= " AND "+cFiltro
		cFiltro		:= Iif(!Empty(cFiltro )," AND"+cFiltro,"")
	EndIf
EndIf

If cPaisLoc <> "ARG"
	cTbNotDel := "% AND RGC.D_E_L_E_T_ = ' ' %"
EndIf

cCpoDelim	:= "%RA_FILIAL "
cCpoDelim	+= Iif(!Empty(cCpoQuebra),","+AllTrim(cCpoQuebra),"")
cCpoDelim	+= Iif(!Empty(cCpoQuebr2),","+AllTrim(cCpoQuebr2),"")
cCpoDelim	+= "%"

cCpoDelD	:= StrTran(cCpoDelim, "RC_", "RD_")

cFilPd	:=  xFilial("SRV",SRA->RA_FILIAL)
SRA->( dbCloseArea() ) //Fecha o SRA para uso da Query

If nOrdem == 1 .Or. nOrdem == 2
	cCpoAdic	:= "%%"
	cJoin		:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectFunc

ElseIf nOrdem == 3 .Or. nOrdem == 4
	cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO %"
	cJoin		:= "% INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_FILIAL = CTT.CTT_FILIAL	AND SRC.RC_CC = CTT.CTT_CUSTO %"
	cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectCcus

ElseIf nOrdem == 5 .Or. nOrdem == 6
	cCpoAdic	:= "% , SQB.QB_FILIAL, SQB.QB_DEPTO, SQB.QB_DESCRIC %"
	cJoin   	:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectDept

ElseIf nOrdem == 7 .Or. nOrdem == 8
	cCpoAdic	:= "% , CTT.CTT_FILIAL, CTT.CTT_CUSTO, SQB.QB_FILIAL, SQB.QB_CC, SQB.QB_DEPTO, SQB.QB_DESCRIC %"

	if nSinAna == 2
		cJoin		:= "% INNER JOIN " + RetSqlName("SQB") + " SQB ON SRA.RA_DEPTO = SQB.QB_DEPTO  "
		cJoin		+= " INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO %"
	else
		cJoin		:= "%  INNER JOIN " + RetSqlName("CTT") + " CTT ON SRC.RC_CC = CTT.CTT_CUSTO %"
	endif

	cNotDel		:= "% AND CTT.D_E_L_E_T_= ' ' AND SQB.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectCcus

ElseIf nOrdem == 9 .Or. nOrdem == 10
	cCpoAdic	:= "% , RGC.RGC_FILIAL, RGC.RGC_KEYLOC, RGC.RGC_DESLOC %"
	cJoin		:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectLocp

ElseIf nOrdem == 11 .Or. nOrdem == 12
	cCpoAdic	:= "% , RCO.RCO_FILIAL, RCO.RCO_CODIGO, RCO.RCO_NREPAT, RCO.RCO_NOME %"
	cJoin		:= "% INNER JOIN " + RetSqlName("RCO") + " RCO ON SRA.RA_CODRPAT = RCO.RCO_CODIGO %"
	cNotDel		:= "% AND RCO.D_E_L_E_T_= ' ' %"
	BEGIN REPORT QUERY oSectRPat

ElseIf nOrdem == 13
	cCpoAdic	:= "%%"
	cJoin		:= "%%"
	cNotDel		:= "%%"
	BEGIN REPORT QUERY oSectVerb

EndIf


//Asegran los campos adicionales par Chile
IF cPaisLoc == "CHI"
	cCpoAdicCHI := "% SRA.RA_CIC, SRA.RA_AFP, SRA.RA_OBRASOC, SRA.RA_HRSEMAN, %"
else
	cCpoAdicCHI := "%%"
endif

cJoinC		:= Iif(Empty(cJoinC),cJoin,"%"+cJoinC+"%")
cJoinD		:= Iif(Empty(cJoinD),cJoin,"%"+cJoinD+"%")
cJoinC		:= Iif(Empty(cOrgJoin),cJoinC,Left(AllTrim(cJoinC),Len(AllTrim(cJoinC))-1)+cOrgJoin+"%")
cJoinD		:= Iif(Empty(cOrgJoin),cJoinD,Left(AllTrim(cJoinD),Len(AllTrim(cJoinD))-1)+cOrgJoin+"%")
cJoinD		:= StrTran(cJoinD, "SRC", "SRD")
cJoinD		:= StrTran(cJoinD, "RC_", "RD_")

Sx2ChkModo( "SQB", NIL, .F., @cModAcesso, NIL )
cJoinSQB	:= If ( cModAcesso == "E", "% AND SQB.QB_FILIAL = SRA.RA_FILIAL %" , "%%" )

Sx2ChkModo( "RCG", NIL, .F., @cModAcesso, NIL )
cJoinRGC	:= If ( cModAcesso == "E", "% AND RGC._FILIAL = SRA.RA_FILIAL %" , "%%" )

If nSinAna == 1 	//Analitico

	cFiltroC	:= Iif(Empty(cFiltroC),"%%","%"+cFiltroC+"%")
	cFiltroD	:= Iif(Empty(cFiltroD),"%%","%"+cFiltroD+"%")
	cFiltro		:= Iif(Empty(cFiltro ),"%%","%"+cFiltro +"%")
	If nOrdem == 3 .Or. nOrdem == 5 .Or. nOrdem == 7
		cTitulo += " + " + OemToAnsi(STR0004)	//Matrícula
	ElseIf nOrdem == 4 .Or. nOrdem == 6 .Or. nOrdem == 8
		cTitulo += " + " + OemToAnsi(STR0006)	//Nome
	EndIf

	BeginSql alias cAliasQry

		SELECT	SRA.RA_FILIAL,          SRA.RA_MAT,         SRA.RA_CC,              SRA.RA_NOME,
				SRA.RA_DEPTO,           SRA.RA_HRSMES,      SRA.RA_SALARIO,         SRA.RA_SITFOLH,
				SRA.RA_KEYLOC,          SRA.RA_CODRPAT,     SRC.RC_FILIAL FILIAL,   SRC.RC_MAT MAT, %exp:cCpoAdicCHI% SRC.RC_FILIAL,
				SRC.RC_CC CCUSTO,       SRC.RC_PD PXD,      SRC.RC_TIPO1 TIPO1,     SRC.RC_QTDSEM QTDSEM,
				SRC.RC_HORINFO HORINFO, SRC.RC_HORAS HORAS, SRC.RC_VALINFO VALINFO, SRC.RC_VALOR VALOR,
				SRC.RC_VNAOAPL VNAOAPL, SRC.RC_DATA DATPGT, SRC.RC_DTREF DTREF,     SRC.RC_SEMANA SEMANA,
				SRC.RC_PARCELA PARCELA, SRC.RC_TIPO2 TIPO2, SRC.RC_SEQ SEQ,         SRC.RC_PROCES PROCES,
				SRC.RC_PERIODO PERIODO, SRC.RC_POSTO POSTO, SRC.RC_NUMID NUMID,     SRC.RC_ROTEIR ROTEIR,
				SRV.RV_COD CODPD,       SRV.RV_DESC DESCPD, SRV.RV_TIPOCOD TIPOCOD, SRV.RV_TIPO TIPOPD, SQB.QB_DESCRIC, RGC.RGC_DESLOC
				%exp:cCpoAdic%
		FROM %table:SRA% SRA
		INNER JOIN %table:SRC% SRC
		ON 	    SRA.RA_FILIAL = SRC.RC_FILIAL	AND
				SRA.RA_MAT    = SRC.RC_MAT
		INNER JOIN %table:SRV% SRV
		ON		SRV.RV_FILIAL = %exp:cFilPd%	AND
				SRV.RV_COD    = SRC.RC_PD		%exp:cJoinC%
		INNER JOIN %table:SQB% SQB
		ON		SQB.QB_DEPTO  = SRA.RA_DEPTO	%exp:cJoinSQB%
		LEFT JOIN %table:RGC% RGC
		ON		RGC.RGC_KEYLOC = SRA.RA_KEYLOC	%exp:cJoinRGC%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND
		   		SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRC.RC_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% %exp:cNotDel% AND SRV.%notDel% AND SQB.%notDel% %exp:cTbNotDel%
		UNION

		(SELECT SRA.RA_FILIAL,          SRA.RA_MAT,           SRA.RA_CC,              SRA.RA_NOME,
				SRA.RA_DEPTO,           SRA.RA_HRSMES,        SRA.RA_SALARIO,         SRA.RA_SITFOLH,
				SRA.RA_KEYLOC,          SRA.RA_CODRPAT,       SRD.RD_FILIAL FILIAL,   SRD.RD_MAT MAT, %exp:cCpoAdicCHI% SRD.RD_FILIAL,
				SRD.RD_CC CCUSTO,       SRD.RD_PD PXD,         SRD.RD_TIPO1 TIPO1,     SRD.RD_QTDSEM QTDSEM,
				SRD.RD_HORINFO HORINFO, SRD.RD_HORAS HORAS,   SRD.RD_VALINFO VALINFO, SRD.RD_VALOR VALOR,
				SRD.RD_VNAOAPL VNAOAPL, SRD.RD_DATPGT DATPGT, SRD.RD_DTREF DTREF,     SRD.RD_SEMANA SEMANA,
				0 PARCELA,              SRD.RD_TIPO2 TIPO2,   SRD.RD_SEQ SEQ,         SRD.RD_PROCES PROCES,
				SRD.RD_PERIODO PERIODO, SRD.RD_POSTO POSTO,   SRD.RD_NUMID NUMID,     SRD.RD_ROTEIR ROTEIR,
				SRV.RV_COD CODPD,       SRV.RV_DESC DESCPD,   SRV.RV_TIPOCOD TIPOCOD, SRV.RV_TIPO TIPOPD, SQB.QB_DESCRIC, RGC.RGC_DESLOC
			    %exp:cCpoAdic%
		FROM %table:SRA% SRA    INNER JOIN      %table:SRD% SRD
		ON 	    SRA.RA_FILIAL = SRD.RD_FILIAL	AND
				SRA.RA_MAT    = SRD.RD_MAT
		INNER JOIN %table:SRV% SRV
		ON		SRV.RV_FILIAL = %exp:cFilPd%	AND
				SRV.RV_COD    = SRD.RD_PD		%exp:cJoinD%
		INNER JOIN %table:SQB% SQB
		ON		SQB.QB_DEPTO  = SRA.RA_DEPTO	%exp:cJoinSQB%
		LEFT JOIN %table:RGC% RGC
		ON		RGC.RGC_KEYLOC = SRA.RA_KEYLOC	%exp:cJoinRGC%
		WHERE	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
		   		SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
		   		SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
		   		SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND
		   		SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
		   		SRD.RD_SEMANA  =   %exp:Upper(cPagamento)% AND
				SRA.%notDel% %exp:cFiltroD% AND SRD.%notDel% %exp:cNotDel% AND SRV.%notDel% AND SQB.%notDel% %exp:cTbNotDel% )
		ORDER BY %exp:cOrdem%

	EndSql

	If nOrdem == 1 .Or. nOrdem == 2
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 3 .Or. nOrdem == 4

		END REPORT QUERY oSectCcus
		//-- C.Custo x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|RC_FILIAL+CCUSTO==cParam},{||(cAliasQry)->CTT_FILIAL+(cAliasQry)->CTT_CUSTO})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 5 .Or. nOrdem == 6

		END REPORT QUERY oSectDept
		//-- Depto x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|RA_DEPTO==cParam},{||(cAliasQry)->QB_DEPTO})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 7 .Or. nOrdem == 8

		END REPORT QUERY oSectCcus
		//-- C.Custo x Depto
		oSectDept:SetParentQuery()
		oSectDept:SetParentFilter({|cParam|(cAliasQry)->CCUSTO==cParam},{||(cAliasQry)->CTT_CUSTO})
		//-- Depto x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|RA_DEPTO==cParam},{||(cAliasQry)->QB_DEPTO})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 9 .Or. nOrdem == 10

		END REPORT QUERY oSectLocp
		//-- Loc.Pago x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_KEYLOC==cParam},{||(cAliasQry)->RGC_KEYLOC})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 11 .Or. nOrdem == 12

		END REPORT QUERY oSectRPat
		//-- Reg.Patronal x Matrícula
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_CODRPAT==cParam},{||(cAliasQry)->RCO_CODIGO})
		//-- Matrícula x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL+(cAliasQry)->MAT==cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RA_MAT})

	ElseIf nOrdem == 13

		END REPORT QUERY oSectVerb
		//-- Verba x Lançamentos
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|FILIAL+PXD==cParam},{||(cAliasQry)->FILIAL+(cAliasQry)->CODPD})

	EndIf

Else	//Sintetico

	cFiltroC	:= Iif(Empty(cFiltroC),"%%","%"+cFiltroC+"%")
	cFiltroD	:= Iif(Empty(cFiltroD),"%%","%"+cFiltroD+"%")
	If !Empty(mv_par01) .And. (nOrdem == 7 .Or. nOrdem == 8)
		cFiltroC := StrTran(UPPER(mv_par01), "RA_FILIAL", "CTT_FILIAL")
		cFiltro  += " AND " + cFiltroC
	EndIf

	cFiltro	:= Iif(Empty(cFiltro ),"%AND 1=1%","%"+ cFiltro +"%")

	If nOrdem == 1 .Or. nOrdem == 2
		BEGIN REPORT QUERY oSectFunc
	ElseIf nOrdem == 3 .Or. nOrdem == 4
		BEGIN REPORT QUERY oSectCcus
	ElseIf nOrdem == 5 .Or. nOrdem == 6
		BEGIN REPORT QUERY oSectDept
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		BEGIN REPORT QUERY oSectLocp
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		BEGIN REPORT QUERY oSectRPat
	ElseIf nOrdem == 13
		BEGIN REPORT QUERY oSectVerb
	EndIf

	If nOrdem == 7 .Or. nOrdem == 8

		BEGIN REPORT QUERY oSectCcus
		BeginSql alias cAliasQry

			SELECT 	SRA.RA_FILIAL,        SRA.RA_CC, SRA.RA_DEPTO, SUM(SRA.RA_SALARIO) SALARIO,
					SRC.RC_PD PXD,        SUM(SRC.RC_HORAS) HORAS, SUM(SRC.RC_VALOR) VALOR,
					SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO,  SRC.RC_ROTEIR ROTEIR,
					SRC.RC_FILIAL FILIAL, SRC.RC_CC             , CTT.CTT_FILIAL, CTT.CTT_CUSTO,
					SQB.QB_FILIAL,        SQB.QB_CC,               SQB.QB_DEPTO,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_TIPO TIPOPD,   SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA
					INNER JOIN %table:SRC% SRC
			ON 		SRA.RA_FILIAL = SRC.RC_FILIAL AND SRA.RA_MAT = SRC.RC_MAT
					%exp:cJoinC%
					INNER JOIN %table:SRV% SRV
			ON		SRV.RV_FILIAL = %exp:cFilPd%  AND SRV.RV_COD = SRC.RC_PD
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
					SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND
					SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
					SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRC.%notDel% AND CTT.%notDel% AND SQB.%notDel%
			GROUP BY RC_PROCES, RC_PERIODO,     RC_ROTEIR,     SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_DEPTO, RC_PD,
					RC_FILIAL,  RC_CC, CTT.CTT_FILIAL, CTT.CTT_CUSTO, SQB.QB_FILIAL, SQB.QB_CC, SQB.QB_DEPTO,
					RV_TIPOCOD, RV_TIPO, RV_DESC

			UNION

			(SELECT SRA.RA_FILIAL,        SRA.RA_CC, SRA.RA_DEPTO, SUM(SRA.RA_SALARIO) SALARIO,
					SRD.RD_PD PXD,         SUM(SRD.RD_HORAS) HORAS, SUM(SRD.RD_VALOR) VALOR,
					SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO,  SRD.RD_ROTEIR ROTEIR,
					SRD.RD_FILIAL FILIAL, SRD.RD_CC, CTT.CTT_FILIAL,          CTT.CTT_CUSTO,
					SQB.QB_FILIAL,        SQB.QB_CC, SQB.QB_DEPTO,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_TIPO TIPOPD,   SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA
					INNER JOIN %table:SRD% SRD
			ON 		SRA.RA_FILIAL = SRD.RD_FILIAL AND SRA.RA_MAT = SRD.RD_MAT
					%exp:cJoinD%
			INNER JOIN %table:SRV% SRV
			ON		SRV.RV_FILIAL = %exp:cFilPd%  AND SRV.RV_COD = SRD.RD_PD
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
					SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND
					SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
					SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND
					SRA.%notDel% %exp:Upper(cFiltro)% AND SRD.%notDel% AND CTT.%notDel% AND SQB.%notDel%
			GROUP BY RD_PROCES, RD_PERIODO,     RD_ROTEIR,     SRA.RA_FILIAL, SRA.RA_CC, SRA.RA_DEPTO, RD_PD,
					RD_FILIAL,  RD_CC, CTT.CTT_FILIAL, CTT.CTT_CUSTO, SQB.QB_FILIAL, SQB.QB_CC, SQB.QB_DEPTO,
					RV_TIPOCOD, RV_TIPO, RV_DESC)
			ORDER BY %exp:cCpoDelim%, PXD

		EndSql

	Else

		BeginSql alias cAliasQry

			SELECT 	SUM(SRA.RA_SALARIO) SALARIO, SRC.RC_PD PXD,        SUM(SRC.RC_HORAS) HORAS,
					SUM(SRC.RC_VALOR) VALOR,     SRC.RC_PROCES PROCES, SRC.RC_PERIODO PERIODO,
					SRC.RC_ROTEIR ROTEIR,        SRC.RC_FILIAL FILIAL, SRA.%exp:cCpoDelim%,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_TIPO TIPOPD,   SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA
					INNER JOIN %table:SRC% SRC
			ON 		SRA.RA_FILIAL = SRC.RC_FILIAL AND SRA.RA_MAT = SRC.RC_MAT 		%exp:cJoinC%
			INNER JOIN %table:SRV% SRV
			ON		SRV.RV_FILIAL = %exp:cFilPd%  AND SRV.RV_COD = SRC.RC_PD
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRC.RC_PROCES  =   %exp:Upper(cProcesso)%  AND
					SRC.RC_PERIODO =   %exp:Upper(cPeriodo)%   AND
					SRC.RC_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
					SRC.RC_SEMANA =    %exp:Upper(cPagamento)% AND
					SRA.%notDel% %exp:cFiltroC% AND SRC.%notDel% %exp:Upper(cFiltro)%
			GROUP BY RC_PROCES, RC_PERIODO, RC_ROTEIR, %exp:cCpoDelim%, RC_PD, RC_FILIAL,
					RV_TIPOCOD, RV_TIPO, RV_DESC

			UNION
			(SELECT SUM(SRA.RA_SALARIO) SALARIO, SRD.RD_PD PXD,        SUM(SRD.RD_HORAS) HORAS,
					SUM(SRD.RD_VALOR) VALOR,     SRD.RD_PROCES PROCES, SRD.RD_PERIODO PERIODO,
					SRD.RD_ROTEIR ROTEIR,        SRD.RD_FILIAL FILIAL, SRA.%exp:cCpoDelD%,
					SRV.RV_TIPOCOD TIPOCOD,      SRV.RV_TIPO TIPOPD,   SRV.RV_DESC DESCPD
			FROM  %table:SRA% SRA
					INNER JOIN %table:SRD% SRD
			ON 		SRA.RA_FILIAL = SRD.RD_FILIAL AND SRA.RA_MAT = SRD.RD_MAT 		%exp:cJoinD%
			INNER JOIN %table:SRV% SRV
			ON		SRV.RV_FILIAL = %exp:cFilPd%  AND SRV.RV_COD = SRD.RD_PD
			WHERE 	SRA.RA_SITFOLH IN (%exp:Upper(cSitQuery)%) AND
					SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) AND
					SRD.RD_PROCES  =   %exp:Upper(cProcesso)%  AND
					SRD.RD_PERIODO =   %exp:Upper(cPeriodo)%   AND
					SRD.RD_ROTEIR  =   %exp:Upper(cRoteiro)%   AND
					SRD.RD_SEMANA =    %exp:Upper(cPagamento)% AND
					SRA.%notDel% %exp:cFiltroD% AND SRD.%notDel% %exp:Upper(cFiltro)%
			GROUP BY RD_PROCES, RD_PERIODO, RD_ROTEIR, %exp:cCpoDelD%, RD_PD, RD_FILIAL,
					RV_TIPOCOD, RV_TIPO, RV_DESC)

			ORDER BY %exp:cCpoDelim%, PXD

		EndSql

	EndIf

	If nOrdem == 1 .Or. nOrdem == 2			//Mat. / Nome
		END REPORT QUERY oSectFunc
		oSectLanc:SetParentQuery()
		If nSinAna == 2 .and. cPaisLoc == "CHI" 	//Analitico
			oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
		else
			oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL + &(cAliasQry+"->"+cCpoQuebra) == cParam},{||(cAliasQry)->RA_FILIAL+&(cAliasQry+"->"+cCpoQuebra)})
		endif
	ElseIf nOrdem == 3 .Or. nOrdem == 4		//C.Custo
		END REPORT QUERY oSectCcus
	ElseIf nOrdem == 5 .Or. nOrdem == 6    //Depto
		END REPORT QUERY oSectDept
	ElseIf nOrdem == 7 .Or. nOrdem == 8		//C.Custo + Depto
		END REPORT QUERY oSectCcus
		//Depto x C.Custo
		oSectDept:SetParentQuery()
		oSectDept:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
		//Func.
		oSectFunc:SetParentQuery()
		oSectFunc:SetParentFilter({|cParam|(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC == cParam},{||(cAliasQry)->RA_FILIAL+(cAliasQry)->RC_CC})
		//Lanc. x Depto
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->RC_CC+(cAliasQry)->RA_DEPTO == cParam},{||(cAliasQry)->RC_CC+(cAliasQry)->RA_DEPTO})
	ElseIf nOrdem == 9 .Or. nOrdem == 10
		END REPORT QUERY oSectLocp
	ElseIf nOrdem == 11 .Or. nOrdem == 12
		END REPORT QUERY oSectRPat
	ElseIf nOrdem == 13
		END REPORT QUERY oSectVerb
		oSectLanc:SetParentQuery()
		oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
	EndIf

	If nOrdem <> 7 .And. nOrdem <> 8 .And. nOrdem <> 13
		oSectLanc:SetParentQuery()

		If (nOrdem == 1 .Or. nOrdem == 2 ) .and. cPaisLoc == "CHI" .and. nSinAna == 2
			oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL == cParam},{||(cAliasQry)->RA_FILIAL})
		else
			oSectLanc:SetParentFilter({|cParam|(cAliasQry)->FILIAL + &(cAliasQry+"->"+cCpoQuebra) == cParam},{||(cAliasQry)->RA_FILIAL+&(cAliasQry+"->"+cCpoQuebra)})
		endif
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta função busca todos os periodos em aberto e fechado dos funcionarios.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetPerAbertFech(cProcesso,cRoteiro,cPeriodo,cPagamento,,,@aPerAberto,@aPerFechado)

If Empty(aPerAberto) .And. Empty(aPerFechado)
   MsgAlert(STR0032,STR0033)	//"Nao foi encontrado nenhum periodo" ### "Falta parametro"
   Return
Endif

//-- Define o total da regua da tela de processamento do relatorio
//cCountQ := " SELECT COUNT(*) NRECS FROM ( "+ SUBSTR(GetLastQuery()[2],1,At("ORDER BY",GetLastQuery()[2])-1) + ") X"
//dbUseArea(.T., 'TOPCONN', TcGenQry(,,cCountQ), 'QTREGIS', .F., .F. )
//oReport:SetMeter(QTREGIS->NRECS)
//QTREGIS->( dbCloseArea() )
oReport:SetMeter(LastRec())

oReport:OnPageBreak({|| oSectionh:Init(), oSectionh:PrintLine(), oSectionh:Finish(), oReport:ThinLine() })

//-- Altera o titulo do relatorio
oReport:SetTitle(cTitulo)

If nOrdem == 1 .Or. nOrdem == 2
	oSectFunc:Print()
ElseIf nOrdem == 3 .Or. nOrdem == 4
	If nSinAna	== 1	//Analítico
		oSectCcus:OnPrintLine({||oReport:SkipLine()})
		oSectCcus:Print()
	Else				//Sintético
		oSectFunc:OnPrintLine({||oReport:SkipLine()})
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 5 .Or. nOrdem == 6
	If nSinAna	== 1	//Analítico
		oSectDept:OnPrintLine({||oReport:SkipLine()})
		oSectDept:Print()
	Else				//Sintético
		oSectFunc:OnPrintLine({||oReport:SkipLine()})
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 7 .Or. nOrdem == 8
	If nSinAna	== 1	//Analítico
		oSectCcus:OnPrintLine({||oReport:SkipLine()})
		oSectCcus:Print()
	Else				//Sintético
		oSectDept:OnPrintLine({||oReport:SkipLine()})
		oSectDept:Print()
	EndIf
ElseIf nOrdem == 9 .Or. nOrdem == 10
	If nSinAna	== 1	//Analítico
		oSectLocp:OnPrintLine({||oReport:SkipLine()})
		oSectLocp:Print()
	Else				//Sintético
		oSectFunc:OnPrintLine({||oReport:SkipLine()})
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 11 .Or. nOrdem == 12
	If nSinAna	== 1	//Analítico
		oSectRPat:OnPrintLine({||oReport:SkipLine()})
		oSectRPat:Print()
	Else				//Sintético
		oSectFunc:OnPrintLine({||oReport:SkipLine()})
		oSectFunc:Print()
	EndIf
ElseIf nOrdem == 13
	If nSinAna == 1
		oSectVerb:Print()
	Else
		oSectLanc:Print()
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp102RAjustaSx1³ Autor ³ Tania Bronzeri   ³ Data ³08/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SX1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Folha Mexico                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp102RAjustaSx1()

Local aRegs		:= {}
Local aHelp		:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}
Local cHelp		:= ""

aHelp := {	"Informe intervalo de filiais que ",;
			"deseja considerar para impressao ",;
			"do relatorio." }
aHelpE:= {	"Informe intervalo de sucursales ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter branch range to be considered ",;
			"to print report." }
cHelp := ".RHFILIAL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid  Var01      Def01 DefSPA1 DefEng1 Cnt01       Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"01" ,"Filial ?"         ,"¿Sucursal ?"    ,"Branch?"      ,"MV_CH1","C" ,99     ,0     ,0     ,"R"  ,""    ,"MV_PAR01",""   ,""     ,""     ,"RA_FILIAL",""  ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"XM0",""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe intervalo de Centros de Custo ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe el intervalo de centros de ",;
			"costo que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter Cost Center range considered ",;
			"for printing report." }
cHelp := ".RHCCUSTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol   Pergunta Ingles  Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01   Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"02" ,"Centro de Custo ?","¿Centro de Costo ?","Cost Center ?","MV_CH2","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR02",""    ,""      ,""     ,"RA_CC",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"CTT","004"  ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de Departamentos ",;
			"que deseja considerar para impressão ",;
			"do relatório." }
aHelpE:= {	"Informe intervalo de Sector que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Department range to be ",;
			"considered for printing the report." }
cHelp := ".RHDEPTO."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid   Var01      Def01 DefSPA1  DefEng1  Cnt01      Var02  Def02  DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3  GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"03" ,"Departamento ?"  ,"¿Departamento ?"      ,"Department?"  ,"MV_CH3","C" ,99      ,0      ,0     ,"R"  ,""     ,"MV_PAR03",""    ,""      ,""     ,"RA_DEPTO",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SQB","022" ,"S"  ,""      ,""      ,""     ,cHelp})


aHelp := {	"Informe intervalo de matrículas que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el intervalo de matriculas ",;
			"que desea considerar para imprimir ",;
			"el informe." }
aHelpI:= {	"Enter the registration interval to be ",;
			"considered to print the report." }
cHelp := ".RHMATRIC."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles   Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1  Cnt01   Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3     GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"04" ,"Matrícula ?"     ,"¿Matricula ?"   ,"Registration ?" ,"MV_CH4" ,"C"  ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR04",""    ,""      ,""     ,"RA_MAT",""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,"SRA05",""    ,"S" ,""      ,""      ,""       ,cHelp})


aHelp := {	"Informe intervalo de nomes de funcio-",;
			"nários que deseja considerar para im-",;
			"pressão do relatório." }
aHelpE:= {	"Informe el intervalo de nombres de ",;
			"empleados que desea considerar para ",;
			"imprimir el informe." }
aHelpI:= {	"Enter the employee names interval ",;
			"to be considered to print the report." }
cHelp := ".RHNOME."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01     Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05  Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"05" ,"Nome ?"           ,"¿Nombre ?"       ,"Name?"         ,"MV_CH5" ,"C" ,99     ,0     ,0     ,"R"  ,""     ,"MV_PAR05",""    ,""      ,""     ,"RA_NOME",""    ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""    ,""    ,""     ,""   ,"" ,""    ,"S"   ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Situações ",;
			"dos Funcionários para Filtro dos ",;
			"dados." }
aHelpE:= {	"Informe o seleccione las situaciones ",;
			"de los empleados para filtrar los datos." }
aHelpI:= {	"Enter or select the employees´ status ",;
			"to filter the data." }
cHelp := ".RHSITUA."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol  Pergunta Ingles  Variavel  Tipo  Tamanho Decimal Presel  GSC  Valid         Var01      Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"06" ,"Situações ?"      ,"¿Situaciones ?"  ,"Status ?"      ,"MV_CH6" ,"C"  ,6      ,0     ,0      ,"G" ,"fSituacao()","MV_PAR06",""    ,""      ,""     ,""    ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe ou Selecione as Categorias ",;
			"dos Funcionários para Filtro dos dados." }
aHelpE:= {	"Informe o seleccione las categorias ",;
			"de los empleados en el filtro de los ",;
			"datos." }
aHelpI:= {	"Indicate or select the employees ",;
			"categories to filter the data." }
cHelp := ".RHCATEG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel Tipo Tamanho  Decimal Presel  GSC   Valid          Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"07" ,"Categorias ?"    ,"¿Categorias ?"  ,"Classes ?"    ,"MV_CH7","C" ,18      ,0      ,0     ,"G"  ,"fCategoria()","MV_PAR07",""    ,""      ,""     ,""   ,""    ,""   ,""     ,""     ,""  ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""     ,""      ,""      ,cHelp})


aHelp := {	"Informe se deseja que o Relatório",;
			"seja impresso de Forma Analítica,",;
			"onde será descriminado com detalhes,",;
			"ou Sintética, onde será descriminado",;
			"Resumidamente." }
aHelpE:= {	"Informe si desea que el informe se",;
		    "imprima de forma analitica, con ",;
		    "detalles o sintetico, resumido." }
aHelpI:= {	"Indicate if you want the report to",;
			"be printed in Detailed or ",;
			"Summarized way." }
cHelp := ".RHTPREL."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol    Pergunta Ingles       Variavel Tipo Tamanho Decimal Presel GSC Valid        Var01      Def01       DefSPA1     DefEng1    Cnt01 Var02 Def02       DefSpa2      DefEng2      Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"08" ,"Tipo de Relação ?","¿Tipo de Detalle ?","Relationship Type ?","MV_CH8","C" ,1      ,0      ,1    ,"C","NaoVazio()","MV_PAR08","Analítico","Analitico","Detailed",""   ,""   ,"Sintético","Sintetico","Summarized",""   ,""   ,""   ,""     ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,"" ,""    ,"S"  ,""      ,""      ,""      ,cHelp})


aHelp := {	"Informe o Processo que deseja ",;
			"considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Proceso que desea considerar ",;
			"para impresion del informe." }
aHelpI:= {	"Enter the Process to be considered for ",;
			"printing the report." }
cHelp := ".RHPROCES."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid   Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"09" ,"Processo ?"      ,"¿Proceso ?"     ,"Process?"     ,"MV_CH9" ,"C"  ,5      ,0     ,0     ,"G"  ,"NaoVazio() .and. Gpm020SetVar()"     ,"MV_PAR09",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCJ",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Roteiro de Cálculo que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Procedimiento que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Roteiro to be considered ",;
			"for printing the report." }
cHelp := ".RHROTEIR."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues     Pergunta Espanhol  Pergunta Ingles Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"10" ,"Roteiro de Cálculo ?","¿Procedimiento de Calculo ?","Roteiro ?"    ,"MV_CHA","C" ,3      ,0     ,0     ,"G"  ,"NaoVazio() .and. Gp102SetVar()"   ,"MV_PAR10",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"SRY",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Período que deseja ",;
			"considerar para impressão do ",;
			"relatório, no formato AAAAMM." }
aHelpE:= {	"Informe periodo, en formato AAAAMM, ",;
			"que desea considerar para impresion ",;
			"del informe." }
aHelpI:= {	"Enter the Period to be considered for ",;
			"printing the report, in the format ",;
			"AAAAMM." }
cHelp := ".RHPERPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues Pergunta Espanhol Pergunta Ingles Variavel  Tipo  Tamanho Decimal Presel GSC   Valid               Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3   GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"11" ,"Período ?"       ,"¿Periodo ?"     ,"Period?"      ,"MV_CHB" ,"C"  ,6      ,0     ,0     ,"G"  ,"PagRot('20','21')","MV_PAR11",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"RCH",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe o Número do Pagamento que ",;
			"deseja considerar para impressão do ",;
			"relatório." }
aHelpE:= {	"Informe el Numero Pago que desea ",;
			"considerar para impresion del informe." }
aHelpI:= {	"Enter the Payment Number to be considered ",;
			"for printing the report." }
cHelp := ".RHNUMPAG."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues   Pergunta Espanhol Pergunta Ingles      Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01  DefSPA1  DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05  DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"12" ,"Número Pagamento ?","¿Numero Pago ?" ,"Numero Pagamento?" ,"MV_CHC","C" ,2      ,0     ,0     ,"G"  ,"Gpem020Per(2, MV_PAR11, MV_PAR12, 'MV_PAR10')" ,"MV_PAR12",""    ,""      ,""     ,""   ,""  ,""   ,""     ,""     ,""   ,""   ,""    ,""      ,""      ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,"",""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Selecione os Códigos das Verbas que ",;
			"serão utilizadas para Filtro dos dados." }
aHelpE:= {	"Seleccione los codigos de los ",;
			"recursos que se utilizaran para ",;
			"filtrar los datos."}
aHelpI:= {	"Select the codes of the allocated ",;
			"amounts that will be used to filter ",;
			"the data." }
cHelp := ".RHVERBA."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo Ordem Pergunta Portugues  Pergunta Espanhol       Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC Valid                   Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"13","Verbas a Listar ?","¿Conceptos a Listar ?","Lista de Verbas?" ,"MV_CHD","C" ,30     ,0     ,0     ,"G","fVerbas(NIL,MV_PAR14)","MV_PAR13",""   ,""     ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo Ordem Pergunta Portugues       Pergunta Espanhol            Pergunta Ingles          Variavel Tipo Tamanho Decimal Presel GSC Valid                   Var01      Def01 DefSPA1 DefEng1 Cnt01 Var02 Def02 DefSpa2 DefEng2 Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3 GrgSxg cPyme aHelpPor aHelpEng aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"14","Cont.Verbas a Listar ?","¿Cont.Conceptos a Listar ?","Cont.Lista de Verbas ?","MV_CHE","C" ,30     ,0     ,0     ,"G","fVerbas(NIL,MV_PAR13)","MV_PAR14",""   ,""     ,""     ,""   ,""   ,""  ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""  ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""    ,""     ,""   ,"" ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


aHelp := {	"Informe se deseja considerar todas ",;
			"as verbas para impressão do Relatório. ",;
			"Caso esta opção seja informada com Sim, ",;
			"serão automaticamente desconsideradas ",;
			"as verbas selecionadas na pergunta ",;
			"anterior." }
aHelpE:= {	"Informe si desea considerar todos ",;
			"los conceptos para impresion del ",;
			"informe. Si se informa Si en esta ",;
			"opcion, se ignoraran automaticamente ",;
			"los conceptos seleccionados en la ",;
			"pregunta anterior." }
aHelpI:= {	"Informe se deseja considerar todas ",;
			"as verbas para impressão do Relatorio. ",;
			"Caso esta opção seja informada com Sim, ",;
			"serão automaticamente desconsideradas ",;
			"as verbas selecionadas na pergunta ",;
			"anterior. " }
cHelp := ".GPE102R15."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol        Pergunta Ingles     Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01     Def01  DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"15" ,"Todas as Verbas ?","¿Todos los Conceptos ?","Todas as Verbas ?","MV_CHF" ,"C" ,1      ,0      ,2     ,"C"  ,"NaoVazio()","MV_PAR15","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja imprimir o salário ",;
			"do cadastro." }
aHelpE:= {	"Informe si desea imprimir el sueldo ",;
			"del archivo." }
aHelpI:= {	"Informe se deseja imprimir o salário ",;
			"do cadastro." }
cHelp := ".GPE102R16."
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues      Pergunta Espanhol      Pergunta Ingles       Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"16" ,"Salário do Cadastro ?","¿Sueldo de Archivo ?","Salary Registered?" ,"MV_CHG" ,"C" ,1      ,0     ,2      ,"C"  ,"NaoVazio()","MV_PAR16","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,aHelp   ,aHelpI   ,aHelpE  ,cHelp})


aHelp := {	"Informe se deseja imprimir o total ",;
			"da Empresa." }
aHelpE:= {	"Informe si desea imprimir el total ",;
			"de la empresa." }
aHelpI:= {	"Informe se deseja imprimir o total da ",;
			"Empresa." }
cHelp := ".RHTOTEMP."
PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³           Grupo  Ordem Pergunta Portugues      Pergunta Espanhol        Pergunta Ingles        Variavel  Tipo Tamanho Decimal Presel  GSC   Valid        Var01      Def01 DefSPA1  DefEng1  Cnt01  Var02  Def02  DefSpa2  DefEng2  Cnt02 Var03 Def03  DefSpa3  DefEng3  Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3 GrgSxg  cPyme aHelpPor aHelpEng  aHelpSpa cHelp   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Aadd(aRegs,{cPerg,"17" ,"Lista Total Empresa ?","¿Lista Total Empresa ?","Company Total List ?","MV_CHH" ,"C" ,1      ,0     ,1      ,"C"  ,"NaoVazio()","MV_PAR17","Sim","Si"    ,"Yes"   ,""    ,""    ,"Não","No"    ,"No"    ,""   ,""   ,""    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""      ,""       ,""      ,cHelp})


If lUsaArqui
	aHelp := {	"Informe o código da Visão que deseja ",;
				"considerar para habilitar a impressão ",;
				"pela Arquitetura Organizacional." }
	aHelpE:= {	"Informe o código da Visão que deseja ",;
				"considerar para habilitar a impressão ",;
				"pela Arquitetura Organizacional." }
	aHelpI:= {	"Informe o código da Visão que deseja ",;
				"considerar para habilitar a impressão ",;
				"pela Arquitetura Organizacional." }
	cHelp := ".RHVISAO."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues  Pergunta Espanhol    Pergunta Ingles     Variavel Tipo Tamanho Decimal Presel GSC   Valid                          Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3     GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"18" ,"Código da Visão ?","¿Código da Visão ?","Código da Visão ?","MV_CHI","C" ,6      ,0      ,0    ,"G"  ,"Vazio() .Or. ExistCpo('RDK')","MV_PAR18",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RDKFOL",""   ,"S"  ,""      ,""       ,""      ,cHelp})

EndIf

	aHelp := {	"Informe o código do Departamento inicial ",;
				"para ponto de partida da impressão pela ",;
				"Arquitetura Organizacional." }
	aHelpE:= {	"Informe o código do Departamento inicial ",;
				"para ponto de partida da impressão pela ",;
				"Arquitetura Organizacional." }
	aHelpI:= {	"Informe o código do Departamento inicial ",;
				"para ponto de partida da impressão pela ",;
				"Arquitetura Organizacional." }
	cHelp := ".RHDEPORG."
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem Pergunta Portugues         Pergunta Espanhol           Pergunta Ingles            Variavel Tipo Tamanho Decimal Presel GSC   Valid Var01      Def01 DefSPA1 DefEng1 Cnt01  Var02  Def02 DefSpa2 DefEng2  Cnt02 Var03 Def03 DefSpa3 DefEng3 Cnt03 Var04 Def04 DefSpa4 DefEng4 Cnt04 Var05 Def05 DefSpa5 DefEng5 Cnt05 XF3      GrgSxg cPyme aHelpPor aHelpEng  aHelpSpa cHelp      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{cPerg,"19" ,"Código do Departamento ?","¿Código do Departamento ?","Código do Departamento ?","MV_CHJ","C" ,9      ,0      ,0    ,"G"  ,""   ,"MV_PAR19",""   ,""     ,""     ,""    ,""    ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""     ,""   ,""   ,""   ,""     ,""    ,""   ,""   ,""   ,""     ,""     ,""  ,"RD4FOL",""   ,"S"  ,""       ,""       ,""     ,cHelp})


ValidPerg(aRegs,"GPE102R",.F.)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ fQueryVisao   ³ Autor ³ Tania Bronzeri        ³ Data ³17/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pesquisa Visao / Departamento para a Arquitetura Organizacional.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPER102                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fQueryVisao()

Local aArea		:= GetArea()
Local aChave	:= array(2)
Local cQuery 	:= ""
Local cQryAlias	:= GetNextAlias()

dbSelectArea("RD4")
dbCloseArea()
cQuery := "SELECT RD4.RD4_CHAVE, RD4.RD4_FILIDE FROM " + RetSqlName("RD4") + " RD4 "
cQuery += "INNER JOIN " + RetSqlName("RDK") + " RDK "
cQuery += "ON RD4_CODIGO = RDK_CODIGO AND RD4_FILIAL = RDK_FILIAL "
cQuery += "WHERE RD4_CODIDE = '" + cCodDepto + "' AND RDK_HIERAR = '1' AND RDK_CODIGO = '" + cCodVisao + "' "
cQuery += "AND RD4.D_E_L_E_T_ <> '*' AND RDK.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryAlias,.T.,.T.)

aChave[1]	:= (cQryAlias)->RD4_FILIDE
aChave[2]	:= (cQryAlias)->RD4_CHAVE

(cQryAlias)->(DbCloseArea())

RestArea( aArea )

Return aChave

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Gp102SetVar   ³ Autor ³ Raquel Hager		     ³ Data ³29/05/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Seta variavel cRot a ser utilizada em gpRCHFiltro pelo F3 RCH.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ F3 Roteiro                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp102SetVar()

cRot := &(	ReadVar()	)

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ObtCaMut		³ Autor ³  Alfredo Medrano	       ³ Data ³ 05/05/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Obtiene Mutual,Caja,AFP o Inst. Sal. según el parametro especificado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ExpC1: 1 = AFP, 2 = Inst. Salud, 5 = Caja; 6 = Mutual                ³±±
±±³          ³ExpC2: 1 = Cod AFP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³R106Imp                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ObtCaMut(cVal,cAFP)

	Local		aArea 		:= getArea()
	Local		cAliasBus	:= criatrab( nil, .f. )
	Local 		cCOD		:= space(TAMSX3("RCJ_CCAF")[1])
	Local 		cDesc		:= space(TAMSX3("RCO_NOME")[1])
	Local 		cQuery		:= ""
	Default cVal:= ""
	Default cAFP:= ""

		DBSELECTAREA('RCJ')
		RCJ ->(DBSETORDER(1)) // RCJ_FILIAL+RCJ_CODIGO
		If !Empty(cAFP)
			cCOD:= cAFP
		Else
			If RCJ ->(dbSeek(xFilial('RCJ')+cProcesso))
				If cVal = '5'
					cCOD := RCJ->RCJ_CCAF

				ElseIf cVal = '6'
					cCOD := RCJ->RCJ_MUTUAL
				EndIf
			EndIf
		EndIf
		cQuery := " SELECT RCO_NOME FROM " + RetSqlName("RCO") + " RCO"
		cQuery += " WHERE RCO_ATIVID = '" + cVal + "' AND RCO_CODIGO = '" + cCOD + "'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasBus,.T.,.T.)
		(cAliasBus)->(dbgotop())//primer registro de tabla
		If !Empty((cAliasBus)->RCO_NOME)
			If cVal $ '5|6'
				cDesc := cCOD  + space(3) + (cAliasBus)->RCO_NOME
			Else
				cDesc := (cAliasBus)->RCO_NOME
			EndIf
		EndIf
		(cAliasBus)->( dbCloseArea())
		RCJ->(dbCloseArea())

	RestArea( aArea )
Return cDesc