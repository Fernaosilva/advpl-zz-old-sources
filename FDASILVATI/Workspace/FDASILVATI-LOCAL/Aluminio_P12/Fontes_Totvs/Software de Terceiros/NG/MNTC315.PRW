#INCLUDE "MNTC315.ch"
#include "Protheus.ch"   
#INCLUDE "COLORS.CH"

#DEFINE		_nVersao		03 // Versão do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTC315  ³ Autor ³ Rafael Diogo Richter  ³ Data ³15/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta de Multas de Transito                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TRX - Infracoes de Transito                                 ³±±
±±³          ³ST9 - Bens                                                  ³±±
±±³          ³DAK - Cargas TMS                                            ³±±
±±³          ³DA3 - Veiculos TMS                                          ³±±
±±³          ³DA4 - Motoristas                                            ³±±
±±³          ³TRV - Complementos do Sinistro                              ³±±
±±³          ³TSH - Infracoes de Transito                                 ³±±
±±³          ³TSD - Motivos de Recurso contra cobranca de Multa           ³±±
±±³          ³TRZ - Orgao autuador da multa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVersao)

Private nSizeFil	:= If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(TRX->TRX_FILIAL))

Private aRotina	:= MenuDef()

Private cCadastro := OemtoAnsi(STR0006) //"Consulta/Relatório de Multas de Trânsito"
Private cPerg     := "MNC315"+Space(Len(SX1->X1_GRUPO)-6)
Private aPerg     := {}  
Private aDbf		:= {}
Private cSim := "1", cNao := "2", cPen := "1", cDef := "2"
Private nOpcaTRX, nOldPAR05, nOldPAR06

Private lIntFin := ( SuperGetMV("MV_NGMNTFI", .F., "N") == "S" )

MNTA765VAR() // Declara variáveis de Multas

dbSelectarea("SX1")
dbSetorder(01)
If !dbseek(cPerg+"09")
	dbseek(cPerg+"01")
	While !Eof() .And. SX1->X1_GRUPO == cPerg
		RecLock("SX1",.f.)
		dbdelete()
		SX1->(MsUnlock())
		dbskip()
	End
	AAdd(aPerg, {STR0007,"D",08,0,"NaoVazio()","","G"}) //"De Data            ?"
	AAdd(aPerg, {STR0008,"D",08,0,"(mv_par02 >= mv_par01) .And. NaoVazio()","","G"}) //"Ate Data           ?"
	aAdd(aPerg, {STR0073,"N",01,0,"","","C",STR0074,STR0075,STR0071,STR0072,"","","",""}) //"Considerar Data  ?"###"Emissão"###"Vencimento"###"Infração"###"Todos"
	AAdd(aPerg, {STR0009,"N",01,0,"NaoVazio()","","C",STR0010,STR0011,STR0012}) //"Tipo de Infração   ?"###"Ambas"###"Trânsito"###"Prod.Perigoso"
	AAdd(aPerg, {STR0013,"N",01,0,"NaoVazio()","","C",STR0014,STR0015,STR0016,STR0017}) //"Status             ?"###"Todas"###"Registrado"###"Em andamento"###"Concluído"
	AAdd(aPerg, {STR0069,"C",nSizeFil,0,"MNC315FIL(1)","DLB","G","","","","","","","¿De Sucursal       ?","From Branch        ?"}) //"De Filial           ?"
	AAdd(aPerg, {STR0070,"C",nSizeFil,0,"MNC315FIL(2)","DLB","G","","","","","","","¿A Sucursal        ?","To Branch          ?"})    //"Ate Filial          ?"
	AAdd(aPerg, {STR0018,"C",09,0,"MNC315MU(1)","NGFTRX","G",,,,,,'@R! 999/99/99'}) //"De Multa           ?"
	AAdd(aPerg, {STR0019,"C",09,0,"MNC315MU(2)","NGFTRX","G",,,,,,'@R! 999/99/99'}) //"Até Multa          ?"
	
	NGchksx1(cperg,aperg)
Endif

If	dbSeek(cPerg+"01") .And. SX1->X1_HELP <> ".MNC31501."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31501."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"02") .And. SX1->X1_HELP <> ".MNC31502."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31502."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"03") .And. SX1->X1_HELP <> ".MNC31503."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31503."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"04") .And. SX1->X1_HELP <> ".MNC31504."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31504."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"05") .And. SX1->X1_HELP <> ".MNC31505."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31505."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"06") .And. SX1->X1_HELP <> ".MNC31506."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31506."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"07") .And. SX1->X1_HELP <> ".MNC31507."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31507."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"08") .And. SX1->X1_HELP <> ".MNC31508."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31508."
	SX1->(MsUnLock())
EndIf
If	dbSeek(cPerg+"09") .And. SX1->X1_HELP <> ".MNC31509."
	RecLock("SX1",.f.)
	SX1->X1_HELP := ".MNC31509."
	SX1->(MsUnLock())
EndIf
	  
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01"+'.',STR0083,.T.)//"Informe a partir de qual Data deseja visualizar as Multas."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02"+'.',STR0084,.T.)//"Informe até qual Data deseja visualizar as Multas."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03"+'.',STR0076,.T.)//"Escolha por qual data deseja visualizar: Emissão, Vencimento, Infração ou Todos."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"04"+'.',STR0077,.T.)//"Selecione o Tipo de Infração desejado para gerar o relatório, ou a opção Ambas para visualizar todas as Multas."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"05"+'.',STR0078,.T.)//"Selecione o Status da Multa desejado para gerar o relatório, ou a opção 'Todas' para visualizar todas as Multas.."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"06"+'.',STR0079,.T.)//"Informe a partir de qual filial deseja visualizar as multas. Pressione a tecla [F3] para selecionar uma Filial."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"07"+'.',STR0080,.T.)//"Informe até qual filial deseja visualizar as multas. Pressione a tecla [F3] para selecionar uma filial, ou digite ZZ neste campo e deixe o campo acima em branco para considerar todas as filiais."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"08"+'.',STR0081,.T.)//"Informe a partir de qual Multa deseja visualizar. Pressione a tecla [F3] para selecionar uma Multa."
NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"09"+'.',STR0082,.T.)//"Informe até qual Multa deseja visualizar. Pressione a tecla [F3] para selecionar uma Multa, ou digite ZZZZZZZZZ neste campo e o campo acima em branco para considerar todas as Multas."

nOldPAR06 := MV_PAR06
nOldPAR07 := MV_PAR07

NGFTRXSXB() //Cria consulta especifica de Multas

aDBF :=	{{"FILIAL"	, "C", nSizeFil,0,"@!"},;
			 {"MULTA"	, "C", 09,0,"@!"},;
			 {"CODINF"	, "C", 06,0,"@!"},;
			 {"CODMO"	, "C", 06,0,"@!"},;
			 {"DTREC"	, "D", 08,0,"99/99/9999"},;
        	 {"DTINFR"	, "D", 08,0,"99/99/9999"},;
        	 {"RHINFR"	, "C", 05,0,"99:99"},;
        	 {"NUMAIT"	, "C", 14,0,"@!"},;
        	 {"ARTIGO"	, "C", 15,0,"@!"},;
        	 {"CODOR"	, "C", 25,0,"@!"},;
        	 {"PLACA"	, "C", 08,0,"@!"},;
        	 {"NOME"		, "C", 25,0,"@!"},;
        	 {"DTVENCI"	, "D", 08,0,"99/99/9999"},;
        	 {"VALOR"	, "N", 12,0,"@E 999,999,999.99"},;
        	 {"DTPGTO"	, "D", 08,0,"99/99/9999"},;
        	 {"VALPAG"	, "N", 12,0,"@E 999,999,999.99"},;
        	 {"DTEMIS"	, "D", 08,0,"99/99/9999"},;
        	 {"STATU"	, "C", 15,0,"@!"},;
        	 {"TARA"		, "N", 09,0,"@R 999,999.99"},;
        	 {"COD"		, "C", 06,0,"@!"},;
        	 {"PESO"		, "N", 12,0,"@E 9999,999.999"},;
 			 {"PAGTO"	, "C", 01,0,"@!"},;
			 {"RECUR"	, "C", 01,0,"@!"},;
			 {"SITREC"	, "C", 01,0,"@!"}}
If lIntFin
	aAdd(aDBF, {"NUMTIT", "C", TAMSX3("TRX_NUMSE2")[1], 0})
EndIf

cARQ1 := CriaTrab(aDBF)
cIndR3151 := Left(cArq1,7)+"A"
cIndR3152 := Left(cArq1,7)+"B"
cIndR3153 := Left(cArq1,7)+"C"
cIndR3154 := Left(cArq1,7)+"D"
cIndR3155 := Left(cArq1,7)+"E"
cIndR3156 := Left(cArq1,7)+"F"
cIndR3157 := Left(cArq1,7)+"G"
dbUseArea(.T.,,cARQ1,"TRB",.f.)  
            
IndRegua("TRB",cIndR3151,"FILIAL+MULTA",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3152,"DTOS(DTREC)",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3153,"DTOS(DTINFR)",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3154,"NUMAIT",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3155,"DTOS(DTVENCI)",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3156,"CODINF",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR3157,"CODMO",,,STR0020) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndR3151 + OrdBagExt())
dbSetIndex(cIndR3152 + OrdBagExt())
dbSetIndex(cIndR3153 + OrdBagExt())
dbSetIndex(cIndR3154 + OrdBagExt())
dbSetIndex(cIndR3155 + OrdBagExt())
dbSetIndex(cIndR3156 + OrdBagExt())
dbSetIndex(cIndR3157 + OrdBagExt())

aTRB :=	{{STR0021		,"FILIAL"	, "C", nSizeFil,0,"@!"},; //"Filial"
			 {STR0022		,"MULTA"		, "C", 10,0,"@!"},; //"Multa"
			 {STR0023		,"DTREC"		, "D", 08,0,"99/99/9999"},; //"Dt.Rec."
        	 {STR0024		,"DTINFR"	, "D", 08,0,"99/99/9999"},; //"Dt.Infr."
        	 {STR0025		,"RHINFR"	, "C", 05,0,"99:99"},; //"Hr.Infr."
        	 {STR0026		,"NUMAIT"	, "C", 14,0,"@!"},; //"AIT."
        	 {STR0027		,"ARTIGO"	, "C", 15,0,"@!"},; //"Artigo"
        	 {STR0028		,"CODOR"		, "C", 25,0,"@!"},; //"Org.Aut."
        	 {STR0029		,"PLACA"		, "C", 08,0,"@!"},; //"Placa"
        	 {STR0030		,"NOME"		, "C", 25,0,"@!"},; //"Motorista"
        	 {STR0031		,"DTVENCI"	, "D", 08,0,"99/99/9999"},; //"Dt.Venc."
        	 {STR0032		,"VALOR"		, "N", 12,2,"@E 999,999,999.99"},; //"Valor"
        	 {STR0033		,"DTPGTO"	, "D", 08,0,"99/99/9999"},; //"Dt.Pag."
        	 {STR0034		,"VALPAG"	, "N", 12,2,"@E 999,999,999.99"},; //"Val.Pgto."
        	 {STR0035		,"DTEMIS"	, "D", 08,0,"99/99/9999"},; //"Dt.Emissão"
        	 {STR0036		,"STATU"		, "C", 15,0,"@!"},; //"Status"
        	 {STR0037		,"TARA"		, "N", 09,2,"@R 999,999.99"},; //"Tara"
        	 {STR0038		,"COD"		, "C", 06,0,"@!"},; //"Carga"
        	 {STR0039		,"PESO"		, "N", 12,3,"@E 9999,999.999"}} //"Peso"

If pergunte("MNC315",.T.)
	MsgRun(OemToAnsi(STR0040),OemToAnsi(STR0041),{|| MNTC315TMP()}) //"Processando Arquivo..."###"Aguarde"
   DbSelectarea("TRB")
   DbGotop()     
   mBrowse(6,1,22,75,"TRB",aTRB,,,,,MNC315COR())
Endif

DbSelectArea("TRB")
Use
FErase(cARQ1 + GetDbExtension())
FErase(cIndR3151 + OrdBagExt())
FErase(cIndR3152 + OrdBagExt())

DbSelectArea("TRX")
DbSetOrder(1)
Dbseek(xFilial("TRX"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNTR315TMP| Autor ³ Rafael Diogo Richter  ³ Data ³15/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Geracao do arquivo temporario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315TMP()
Local cAliasQry := ""

cAliasQry := "TETRX"

cQuery := " SELECT TRX.TRX_FILIAL, TRX.TRX_MULTA, TRX.TRX_DTREC, TRX.TRX_DTINFR, TRX.TRX_RHINFR, TRX.TRX_NUMAIT, "
cQuery += " TRX.TRX_CODOR, TRX.TRX_PLACA, TRX.TRX_DTVECI, TRX.TRX_VALOR, "
cQuery += " TRX.TRX_DTPGTO, TRX.TRX_VALPAG, TRX.TRX_DTEMIS, TRX.TRX_STATUS, "
cQuery += "	TRX.TRX_CODINF, TRX.TRX_CODMO, TRX.TRX_PAGTO, TRX.TRX_RECURS, TRX.TRX_SITREC"
If lIntFin
	cQuery += " , TRX.TRX_NUMSE2 "
EndIf
cQuery += "	FROM " + RetSQLName("TRX") + " TRX "

If mv_par03 == 1
	cQuery += "	WHERE TRX.TRX_DTREC BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
ElseIf mv_par03 == 2
	cQuery += " WHERE   TRX.TRX_DTVECI BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
ElseIf mv_par03 == 3
	cQuery += " WHERE   TRX.TRX_DTINFR BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"	
Else
	cQuery += " WHERE   (TRX.TRX_DTINFR BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
	cQuery += " OR   TRX.TRX_DTREC BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
	cQuery += " OR   TRX.TRX_DTVECI BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "')"
EndIf 
If NGSX2MODO("TRX") == "E"       
	cQuery += "	AND TRX.TRX_FILIAL BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"'"
Endif
cQuery += "	AND TRX.TRX_MULTA  BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"'"

cQuery += "	AND TRX.D_E_L_E_T_ <> '*' "
cQuery += "	ORDER BY TRX.TRX_FILIAL, TRX.TRX_MULTA "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea(cAliasQry)
dbGoTop()

If Eof()
	MsgInfo(STR0042,STR0043) //"Não existem dados para montar o relatório!"###"ATENÇÃO"
   (cAliasQry)->(dbCloseArea())
   Return
Endif

While (cAliasQry)->( !Eof() )
	dbSelectArea("TSH")
	dbSetOrder(01)
	dbSeek(xFilial("TSH")+(cAliasQry)->TRX_CODINF)
	If Mv_par04 == 2
		If TSH->TSH_FLGTPM <> "1"
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	ElseIf Mv_par04 == 3
		If TSH->TSH_FLGTPM <> "2"
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	EndIf

	If Mv_par05 == 2
		If (cAliasQry)->TRX_STATUS <> "1"
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	ElseIf Mv_par05 == 3
		If (cAliasQry)->TRX_STATUS <> "2"
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	ElseIf Mv_par05 == 4
		If (cAliasQry)->TRX_STATUS <> "3"
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	EndIf

	dbSelectArea("TRB")
	dbSetOrder(1)
	If !dbSeek((cAliasQry)->TRX_FILIAL+(cAliasQry)->TRX_MULTA)
		RecLock("TRB", .T.)
	Else
		RecLock("TRB", .F.)
	EndIf
	
	TRB->FILIAL 	:= (cAliasQry)->TRX_FILIAL
	TRB->CODINF		:= (cAliasQry)->TRX_CODINF
	TRB->CODMO		:= (cAliasQry)->TRX_CODMO
	TRB->MULTA		:= (cAliasQry)->TRX_MULTA
	TRB->DTREC		:= STOD((cAliasQry)->TRX_DTREC)
	TRB->DTINFR		:= STOD((cAliasQry)->TRX_DTINFR)
	TRB->RHINFR		:= (cAliasQry)->TRX_RHINFR
	TRB->NUMAIT		:= (cAliasQry)->TRX_NUMAIT
	TRB->ARTIGO		:= TSH->TSH_ARTIGO
	If lIntFin
		TRB->NUMTIT    := (cAliasQry)->TRX_NUMSE2
	EndIf
	
	dbSelectArea("TRZ")
	dbSetOrder(1)
	If dbSeek(xFilial("TRZ")+(cAliasQry)->TRX_CODOR)
		TRB->CODOR		:= SubStr(TRZ->TRZ_NOMOR,1,25)
	Endif
	
	TRB->PLACA		:= (cAliasQry)->TRX_PLACA
	TRB->NOME		:= NGSEEK("DA4",(cAliasQry)->TRX_CODMO,1,"SUBSTR(DA4_NOME,1,25)")
	TRB->DTVENCI	:= STOD((cAliasQry)->TRX_DTVECI)
	TRB->VALOR		:= (cAliasQry)->TRX_VALOR
	TRB->DTPGTO		:= STOD((cAliasQry)->TRX_DTPGTO)
	TRB->VALPAG		:= (cAliasQry)->TRX_VALPAG
	TRB->DTEMIS		:= STOD((cAliasQry)->TRX_DTEMIS)
	
	If (cAliasQry)->TRX_STATUS == "1"
		TRB->STATU := STR0015 //"Registrado"
	ElseIf (cAliasQry)->TRX_STATUS == "2"
		TRB->STATU := STR0016 //"Em andamento"
	ElseIf (cAliasQry)->TRX_STATUS == "3"
		TRB->STATU := STR0017 //"Concluído"
	EndIf

	cAliasQry2 :=	GetNextAlias()
	cQuery2 := " 	SELECT DA3.DA3_TARA, DAK.DAK_COD "
	cQuery2 += "	FROM " + RetSQLName("DA3") + " DA3 "
	cQuery2 += "	LEFT JOIN " + RetSQLName("DAK") + " DAK ON DAK.DAK_CAMINH = DA3.DA3_COD "
	cQuery2 += "	AND '"+(cAliasQry)->TRX_DTINFR+"' BETWEEN DAK.DAK_DATA AND DAK.DAK_DTACCA "
	cQuery2 += "	AND DAK.D_E_L_E_T_ <> '*' "
	cQuery2 += "	WHERE DA3.DA3_PLACA = '"+(cAliasQry)->TRX_PLACA+"'"
	cQuery2 += "	AND DA3.D_E_L_E_T_ <> '*' "
	cQuery2 := ChangeQuery(cQuery2)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),cAliasQry2, .F., .T.)
	dbGoTop()
   If !Eof()
		TRB->TARA	:= (cAliasQry2)->DA3_TARA
		TRB->COD		:= (cAliasQry2)->DAK_COD
   Endif
	
	dbSelectArea("DAK")
	dbSetOrder(1)
	dbSeek(xFilial("DAK")+(cAliasQry2)->DAK_COD)
	While !Eof() .And. DAK->DAK_FILIAL == xFilial("DAK") .And. DAK->DAK_COD == (cAliasQry2)->DAK_COD
		If (cAliasQry)->TRX_DTINFR >= DAK->DAK_DATA .And. (cAliasQry)->TRX_DTINFR <= DAK->DAK_DTACCA
			TRB->PESO += DAK->DAK_PESO
		EndIf
		DAK->(DbSkip())
	End
	(cAliasQry2)->(dbCloseArea())
	TRB->PAGTO := (cAliasQry)->TRX_PAGTO
	TRB->RECUR := (cAliasQry)->TRX_RECURS
	TRB->SITREC := (cAliasQry)->TRX_SITREC

	MsUnLock("TRB")
	(cAliasQry)->(dbSkip())
End

(cAliasQry)->(dbCloseArea())

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNC315Vi  | Autor ³ Rafael Diogo Richter  ³ Data ³16/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualizacao a consulta                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTC315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315VI()

DbSelectArea("TRX")
DbSetOrder(01)
DbSeek(TRB->FILIAL+TRB->MULTA)
NGCAD01("TRX",Recno(),2)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNC315Pa  | Autor ³ Rafael Diogo Richter  ³ Data ³16/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Reprocessa o browse de acordo com os parametros             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315PA()

If !Pergunte("MNC315",.T.)
   Return .T.
Else
	DbSelectArea("TRB")
	Zap
	
	MsgRun(OemToAnsi(STR0040),OemToAnsi(STR0041),{|| MNTC315TMP()}) //"Processando Arquivo..."###"Aguarde"
   DbSelectarea("TRB")
   DbGotop()     
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNC315Pe  | Autor ³ Rafael Diogo Richter  ³ Data ³16/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Pesquisa especifica por Multa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315PE()
Local cMulta := Space(Len(TRX->TRX_MULTA))
Local nInd := 0
local oDlgPesq, oOrdem, oChave, oBtOk, oBtCan, oBtPar
Local cOrdem
Local cChave	:= Space(255)
Local aOrdens	:= {}
Local nOrdem := 1
Local nOpcA := 0

aAdd( aOrdens, STR0068 ) //"Filial + Multa"
aAdd( aOrdens, STR0044 ) //"Data Recebimento"
aAdd( aOrdens, STR0045 ) //"Data Infracao"
aAdd( aOrdens, STR0046 ) //"Numero da Infracao"
aAdd( aOrdens, STR0047 ) //"Data Vencimento"
aAdd( aOrdens, STR0048 ) //"Infracao"
aAdd( aOrdens, STR0030 ) //"Motorista"

Define msDialog oDlgPesq Title STR0049 From 00,00 To 100,500 pixel //"Pesquisa"

@ 005, 005 combobox oOrdem var cOrdem items aOrdens size 210,08 PIXEL OF oDlgPesq ON CHANGE nOrdem := oOrdem:nAt
@ 020, 005 msget oChave var cChave size 210,08 of oDlgPesq pixel

define sButton oBtOk  from 05,218 type 1 action (nOpcA := 1, oDlgPesq:End()) enable of oDlgPesq pixel
define sButton oBtCan from 20,218 type 2 action (nOpcA := 0, oDlgPesq:End()) enable of oDlgPesq pixel
define sButton oBtPar from 35,218 type 5 when .F. of oDlgPesq pixel

Activate MsDialog oDlgPesq Center

If nOpca == 1
	cChave := AllTrim(cChave)
	If nOrdem == 1
		DbSelectArea("TRB")
		dbSetOrder(1)
		DbSeek(cChave)
	ElseIf nOrdem == 2
		DbSelectArea("TRB")
		dbSetOrder(2)
		DbSeek(cChave)
	ElseIf nOrdem == 3
		DbSelectArea("TRB")
		dbSetOrder(3)
		DbSeek(cChave)	
	ElseIf nOrdem == 4
		DbSelectArea("TRB")
		dbSetOrder(4)
		DbSeek(cChave)	
	ElseIf nOrdem == 5
		DbSelectArea("TRB")
		dbSetOrder(5)
		DbSeek(cChave)	
	ElseIf nOrdem == 6
		DbSelectArea("TRB")
		dbSetOrder(6)
		DbSeek(cChave)	
	ElseIf nOrdem == 7
		DbSelectArea("TRB")
		dbSetOrder(7)
		DbSeek(cChave)	
	EndIf
EndIf

DbSelectArea("TRB")
DbSetOrder(01)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNC315Pos | Autor ³ Rafael Diogo Richter  ³ Data ³16/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do relatorio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315IM()
Local WNREL      := "MNTR315"
Local LIMITE     := 232
Local cDESC1     := STR0050 //"O relatório apresentará as multas de Trânsito com base nos parâmetros escolhidos"
Local cDESC2     := ""
Local cDESC3     := ""
Local cSTRING    := "TRX"
Local nRecTRB	  := TRB->(Recno())
Private NOMEPROG := "MNTR315"
Private TAMANHO  := "G"
Private aRETURN  := {STR0051,1,STR0052,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0006 //"Consulta/Relatório de Multas de Trânsito"
Private nTIPO    := 0
Private nLASTKEY := 0
Private Cabec1, Cabec2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
WNREL:=SetPrint(cSTRING,WNREL,,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
If nLASTKEY = 27
   Set Filter To
   Return
EndIf

SetDefault(aReturn,cSTRING)

Processa({|lEND| C315IMP(@lEND,WNREL,TITULO,TAMANHO)},STR0053) //"Processando Registros..."

Dbselectarea("TRB")
dbGoto(nRecTRB)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | C315Imp  | Autor ³ Rafael Diogo Richter  ³ Data ³16/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Impressao do relatorio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function C315Imp(lEND,WNREL,TITULO,TAMANHO)

Private li := 80 ,m_pag := 1
Private cRODATXT := ""
Private nCNTIMPR := 0

/* 
0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
********************************************************************************************************************************************************************************************************************************************************************************
Filial        Multa       Dt.Rec.     Dt.Infr.    Hr.Inf.  AIT.            Artigo           Org.Aut.                   Placa     Motorista                  Dt.Venc.             Valor     Nr. Título (somente se integrado com Financeiro)
********************************************************************************************************************************************************************************************************************************************************************************
     Dt.Pag.          Val.Pgto.  Dt.Emissao  Status                 Tara  Carga           Peso
********************************************************************************************************************************************************************************************************************************************************************************
999999999999  xxxxxxxxxx  99/99/9999  99/99/9999  99:99    xxxxxxxxxxxxxx  xxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  xxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  99/99/9999  999,999,999.99     XXXXXXXXX
     99/99/9999  999,999,999.99  99/99/9999  xxxxxxxxxxxxxxx  999,999.99  xxxxxx  9999,999.999

99      xxxxxxxxxx  99/99/9999  99/99/9999  99:99    xxxxxxxxxxxxxx  xxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  xxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  99/99/9999  999,999,999.99
     99/99/9999  999,999,999.99  99/99/9999  xxxxxxxxxxxxxxx  999,999.99  xxxxxx  9999,999.999

99      xxxxxxxxxx  99/99/9999  99/99/9999  99:99    xxxxxxxxxxxxxx  xxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  xxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  99/99/9999  999,999,999.99
     99/99/9999  999,999,999.99  99/99/9999  xxxxxxxxxxxxxxx  999,999.99  xxxxxx  9999,999.999

99      xxxxxxxxxx  99/99/9999  99/99/9999  99:99    xxxxxxxxxxxxxx  xxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  xxxxxxxx  xxxxxxxxxxxxxxxxxxxxxxxxx  99/99/9999  999,999,999.99
     99/99/9999  999,999,999.99  99/99/9999  xxxxxxxxxxxxxxx  999,999.99  xxxxxx  9999,999.999
/*/

Cabec1 := STR0054 //"Filial        Multa       Dt.Rec.     Dt.Infr.    Hr.Inf.  AIT.            Artigo           Org.Aut.                   Placa     Motorista                  Dt.Venc.             Valor"
Cabec2 := STR0055 //"     Dt.Pag.          Val.Pgto.  Dt.Emissao  Status                 Tara  Carga           Peso"

// Se estiver integrado com o Financeiro, adiciona seus campos ao cabeçalho
If lIntFin
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("TRX_NUMSE2") // Número do Título
		Cabec1 += Space(5) + AllTrim( X3Titulo() )
	EndIf
EndIf

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()
ProcRegua(Reccount())
While !Eof()
	IncProc()

	NgSomaLi(58)
	@ Li,000		Psay TRB->FILIAL
	@ Li,014		Psay TRB->MULTA
	@ Li,026		Psay TRB->DTREC
	@ Li,038		Psay TRB->DTINFR
	@ Li,050		Psay TRB->RHINFR
	@ Li,059		Psay TRB->NUMAIT
	@ Li,075		Psay TRB->ARTIGO
	@ Li,092		Psay TRB->CODOR
	@ Li,119		Psay TRB->PLACA
	@ Li,129		Psay TRB->NOME
	@ Li,156		Psay TRB->DTVENCI
	@ Li,168		Psay TRB->VALOR Picture "@E 999,999,999.99"
	If lIntFin
		@ Li,187		Psay TRB->NUMTIT
	EndIf
	NgSomaLi(58)
	@ Li,005		Psay TRB->DTPGTO
	@ Li,017		Psay TRB->VALPAG Picture "@E 999,999,999.99"
	@ Li,033		Psay TRB->DTEMIS
	@ Li,045		Psay TRB->STATU
	@ Li,062		Psay TRB->TARA Picture "@R 999,999.99"
	@ Li,074		Psay TRB->COD
	@ Li,082		Psay TRB->PESO Picture "@E 9999,999.999"
	
	NgSomaLi(58)

	TRB->(DbSkip())
End

RODA(nCNTIMPR,cRODATXT,TAMANHO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TRX")
Set Filter To
Set Device To Screen
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(WNREL)
EndIf
MS_FLUSH()

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNC315COR ³ Autor ³ Marcos Wagner Junior  ³ Data ³15.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao p/ definir cores das Multas					           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aCores                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315COR()                                                                      
Local aCores := {}

aCores := {{"NGSEMAFARO('TRB->PAGTO == cSim .And. TRB->RECUR != cSim')" , 'BR_VERMELHO'},;
           {"NGSEMAFARO('TRB->PAGTO == cSim .And. TRB->RECUR == cSim .And. TRB->SITREC == cPen')" , 'BR_LARANJA'},;
           {"NGSEMAFARO('TRB->PAGTO == cSim .And. TRB->RECUR == cSim .And. TRB->SITREC == cDef')" , 'BR_BRANCO'},;
           {"NGSEMAFARO('TRB->PAGTO == cNao .And. TRB->RECUR != cSim')" , 'BR_VERDE'},;
           {"NGSEMAFARO('TRB->PAGTO == cNao .And. TRB->RECUR == cSim .And. TRB->SITREC == cPen')" , 'BR_CINZA'},;
           {"NGSEMAFARO('TRB->PAGTO == cNao .And. TRB->RECUR == cSim .And. TRB->SITREC == cDef')" , 'BR_AZUL'}}

Return(aCores) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNC315LEG ³ Autor ³ Marcos Wagner Junior  ³ Data ³15.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda do Semaforo											        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aCores                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315LEG()

BrwLegenda(cCadastro,STR0005,{{"BR_VERMELHO"	,STR0056},; //"Legenda"###"Multa paga sem recurso"
										  {"BR_LARANJA"	,STR0057},; //"Multa paga com recurso Pendente"
										  {"BR_BRANCO"	,STR0058},; //"Multa paga com recurso Deferido"
										  {"BR_VERDE"		,STR0059},; //"Multa não paga sem recurso"
										  {"BR_CINZA"		,STR0060},; //"Multa não paga com recurso Pendente"
										  {"BR_AZUL"		,STR0061}}) //"Multa não paga com recurso Deferido"

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³02/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina :=	{{STR0001	,"MNC315PE" ,0,1},; //"Pesquisar"
						{STR0002 ,"MNC315VI" ,0,2},; //"Visualizar"
                  {STR0003 ,"MNC315PA" ,0,3,0},; //"Parametros"
                  {STR0004	,"MNC315IM" ,0,3,0},; //"Imprimir"
        				{STR0005    ,"MNC315LEG",0,6,,.F.}} //"Legenda"

Return aRotina
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNC315FIL ³ Autor ³ Marcos Wagner Junior  ³ Data ³02.04.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencias dos parametros De/Ate Filial   		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³MNTC315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315FIL(nPar)

If nPar == 1
	If !NGFILIAL(1,mv_Par06)
		Return .f.
	Endif
Else
	If !NGFILIAL(2,mv_Par06,mv_Par07)
		Return .f.	
	Endif
Endif

If nOldPAR06 != MV_PAR06 .OR. nOldPAR07 != MV_PAR07
	MV_PAR08  := '       '
	MV_PAR09  := "9999999"
	nOldPAR06 := MV_PAR06
	nOldPAR07 := MV_PAR07
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MNC315MU ³ Autor ³ Marcos Wagner Junior  ³ Data ³02.04.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencias do parametro Ate Multa		   		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³MNTC315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNC315MU(nPar)

If nPar == 1
	If Empty(Mv_Par08)
		Return .t.
	Endif
	Return MNTC315EXI(1)
Else
	If MV_PAR09 = '9999999'
		Return .t.
	Else
		If MNTC315EXI(2)
			If Mv_Par08 > Mv_Par09
				MsgStop(STR0067,STR0043) //"'Até Multa' deverá ser maior/igual a 'De Multa'!"###"ATENÇÃO"
				Return .f.
			Endif
		Else
			Return .f.
		Endif
	Endif
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ NGFTRXSXB ³ Autor ³Marcos Wagner Junior  ³ Data ³ 02/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta array para pesquisa na TRX e cria no SXB              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC315                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NGFTRXSXB()

aSXB := {{'1','01','RE',"Multas",,,'TRX',},;
         {'2','01','01',"Multa" ,,,'MNTC315CON()'},;
         {'5','01',    ,        ,,,'MNTC315RET()',}}

NGCRIASXB('NGFTRX',aSXB)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTC315CON³ Autor ³Marcos Wagner Junior   ³ Data ³ 02/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consulta especifica na TRX, trazendo Multas de todas filiais³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC315                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315CON()
Local i,j            
Local nInd := 0
local oOrdem, oChave
Local cChave	:= Space(255)
Private oLbx,oDlg2
Private cOrdIx
Private nOrdem := 1
Private aIndices := {}
nOpcaTRX := 0

aDbf := {{"FILIAL","C",nSizeFil,0},;
			{"MULTA" ,"C",09,0},;
			{"NUMAIT","C",14,0}}

cArq1 := CriaTrab(aDbf)
cIdx1190 := Left(cArq1,7)+"A"
cIdx2190 := Left(cArq1,7)+"B"
DbUseArea(.T.,,cArq1,"TRBX",.f.)

IndRegua("TRBX",cIdx1190,"FILIAL+MULTA",,,STR0020) //"Selecionando Registros..."
IndRegua("TRBX",cIdx2190,"FILIAL+NUMAIT",,,STR0020) //"Selecionando Registros..."
//IndRegua("TRBX",cIdx3190,"NOME",,,"Selecionando Registros...")

dbClearIndex()
dbSetIndex(cIdx1190 + OrdBagExt())
dbSetIndex(cIdx2190 + OrdBagExt())
//DbSetIndex(cIdx3190 + OrdBagExt())
	
cAliasQry := GetNextAlias()
cQuery := " SELECT TRX_FILIAL, TRX_MULTA, TRX_NUMAIT "
cQuery += " FROM " + RetSqlName("TRX")  
cQuery += " WHERE "
If NGSX2MODO("TRX") == "E"       
	cQuery += " TRX_FILIAL BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "'AND"
Endif
cQuery += " D_E_L_E_T_<> '*' "
cQuery += " ORDER BY TRX_FILIAL, TRX_MULTA "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea((cAliasQry))
dbGoTop()
If !Eof()
	While !Eof()
		DbSelectArea("TRBX")
		RecLock("TRBX",.t.)
		TRBX->FILIAL := (cAliasQry)->TRX_FILIAL
		TRBX->MULTA  := (cAliasQry)->TRX_MULTA
		TRBX->NUMAIT := (cAliasQry)->TRX_NUMAIT
		MsUnlock("TRBX")
		DbSelectArea((cAliasQry))
		DbSkip()
	EndDo
Else
	DbSelectArea("TRBX")
	RecLock("TRBX",.t.)
	TRBX->FILIAL := ''
	TRBX->MULTA  := ''
	TRBX->NUMAIT := ''
	MsUnlock("TRBX")
Endif
(cAliasQry)->(DbCloseArea())

cLine := "{ || { "
i     := 0
aAux  := {}
aLbx  := {}

// Monta os dados do listbox
dbSelectArea("TRBX")
aFields := DBSTRUCT()
aCabec  := {STR0021,STR0022,STR0062} //"Filial"###"Multa"###"Nro Infracao"

dbGotop()
While !Eof()
	aAux := Array(Len(aFields))
	For j := 1 to Len(aFields)
		aAux[j] := &(aFields[j][1])
	Next j
	Aadd(aLbx,aAux)
	dbSkip()
End
	
nTAMB := Len(aLbx)
	
// Define o numero de colunas do listbox
For i:=1 To Len(aDbf)
	If aDbf[i][2] == "D"
		cLine+= "DtoC(aLbx[oLbx:nAt,"+Alltrim(str(i,2))+"])"
	ElseIf aDbf[i][2] == "N"
		cLine+= "Str(aLbx[oLbx:nAt,"+Alltrim(str(i,2))+"])"
	Else
		cLine+= "aLbx[oLbx:nAt,"+Alltrim(str(i,2))+"]"
	EndIf
	If i#Len(aDbf)
		cLine+=","
	Else
		cLine+="}"
	EndIf
Next i

cLine+= "}"
nGuarda := 1
nOrdem  := 1

aAdd(aIndices,STR0063) //"Filial+Multa"
aAdd(aIndices,STR0064) //"Filial+Nro Infracao"

Define MsDialog oDlg2 Title STR0065 From 000,000 To 421,522 Pixel //"Cadastro de Multas"

@ 005, 005 combobox oOrdem var cOrdIx items aIndices size 210,08 PIXEL OF oDlg2 ON CHANGE nOrdem := oOrdem:nAt
@ 020, 005 msget oChave var cChave size 210,08 of oDlg2 pixel
@ 005, 220 Button STR0066 of oDlg2 Size 40,10 Pixel Action MNTC315PES(cChave) //"&Pesquisar"

oLbx:= TWBrowse():New(3,0,263,149,,aCabec,, oDlg2,,,,,,,,,,,, .F.,, .F.,, .F.,,, )

oLbx:SetArray(aLbx)
oLbx:bLine := &(cline)
oLbx:nAt   := nGuarda
oLbx:bLDblClick := {|| (nOpcaTRX := 1,nGuarda:=oLbx:nAt,oDlg2:End()) }

Define sButton oBtOk  from 195, 05 type 1 action (nOpcaTRX := 1,nGuarda := oLbx:nAt, oDlg2:End()) enable of oDlg2 pixel
Define sButton oBtCan from 195, 36 type 2 action (nOpcaTRX := 0, oDlg2:End()) enable of oDlg2 pixel
Define sButton oBtPar from 195, 67 type 15 action MNTC315VIS() enable of oDlg2 pixel

ACTIVATE MSDIALOG oDlg2 CENTERED 

If Empty(aLbx[nGuarda][1]) .AND. Empty(aLbx[nGuarda][2])
	nOpcaTRX := 0
Endif

If nOpcaTRX == 1
	dbSelectArea("TRX")
	dbSetOrder(01)
	dbSeek(aLbx[nGuarda][1]+aLbx[nGuarda][2])
EndIf	
	
dbSelectArea("TRBX")
Use        
FErase(cArq1 + GetDbExtension())
FErase(cIdx1190 + OrdBagExt())
FErase(cIdx2190 + OrdBagExt())
//FErase(cIdx3190 + OrdBagExt())

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTC315PES ³ Autor ³Marcos Wagner Junior  ³ Data ³ 02/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela de pesquisa especifica.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTC315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315PES(cCHPesq)     
Local cSeek

dbSelectArea("TRBX")
If cOrdIx == STR0063 //"Filial+Multa"
	dbSetOrder(01)
	cSeek := SubStr(cCHPesq,1,11)
ElseIf cOrdIx == STR0064 //"Filial+Nro Infracao"
	dbSetOrder(02)
	cSeek := SubStr(cCHPesq,1,16)
Endif
dbSeek(cSeek,.t.)
If !Eof()
	nOrdem := Recno()
ElseIf Eof()
	nOrdem := Len(aLbx)
Endif

oLbx:SetFocus(aLbx[nOrdem])

oLbx:nAt   := nOrdem
oLbx:bLine := &(cline)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTC315VIS³ Autor ³ Marcos Wagner Junior  ³ Data ³ 02/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Visualizacao da Multa                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTC315                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315VIS()
cCadastro := STR0065 //"Cadastro de Multas"

dbSelectArea("TRX")
dbSetOrder(01)
dbSeek(aLbx[oLbx:nAt][1]+aLbx[oLbx:nAt][2])
NgCad01("TRX",Recno(),2)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTC315RET³ Autor ³Marcos Wagner Junior   ³ Data ³ 02/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna codigo da Multa  	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC315                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315RET()

If nOpcaTRX == 1
	Return TRX->TRX_MULTA
Endif

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNTC315EXI³ Autor ³Marcos Wagner Junior   ³ Data ³ 03/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna se a Multa existe ou nao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC315                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC315EXI(nPar)
Local lRet := .t.
Local aOldArea := GetArea()

cAliasQry := GetNextAlias()
cQuery := " SELECT 1 "
cQuery += " FROM " + RetSqlName("TRX")
cQuery += " WHERE TRX_MULTA = '" + IIF(nPar==1,MV_PAR08,MV_PAR09) + "'"
If NGSX2MODO("TRX") == "E"
	cQuery += " AND   TRX_FILIAL BETWEEN '" + MV_PAR06 + "' AND '" + MV_PAR07 + "'"
EndIf
cQuery += " AND   D_E_L_E_T_<> '*' "
cQuery += " ORDER BY TRX_FILIAL, TRX_MULTA "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
dbGotop()

If Eof()
	HELP(" ",1,"REGNOIS")
	lRet := .f.
Endif

(cAliasQry)->(DbCloseArea())
RestArea(aOldArea)

Return lRet
