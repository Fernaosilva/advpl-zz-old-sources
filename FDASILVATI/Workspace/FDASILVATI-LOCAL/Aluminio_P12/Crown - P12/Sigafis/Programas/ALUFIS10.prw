#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIS10 ³ Autor ³ Alberto               ³ Data ³ 29/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ PROGRAMA elimina o caracter TAB na descrição do produto    ³±±
±±³          ³ pra ser utilizado o validador do SPED                      ³±±
±±³          ³ Chamado 206519 Projeto SPED FISCAL                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                             

User FUNCTION ALUFIS10() 

Local   _lRet
Local   _oDlg
Private _aSay      := {}
Private _aButton   := {}
Private _cCadastro := "Retira Caracter TAB"
Private _nOpc      := 0
Private _cDatBas   := dDatabase

aAdd( _aSay, "O objetivo desta rotina é efetuar Retira Caracter TAB das tabelas SB1,AIF,CT1,CTT E CT2 " )
aAdd( _aSay, "para Gerar as Alteracoes necessárias" )

aAdd( _aButton, { 1,.T.,{|| _nOpc := 1,FechaBatch()}})
aAdd( _aButton, { 2,.T.,{|| FechaBatch()}})

FormBatch( _cCadastro, _aSay, _aButton )
	
If _nOpc == 1
	
	Processa({|| _lRet := RewSB1Des()}, "Retira Caracter TAB da Descricao SB1", "Regravando os dados, aguarde...")
	
	Processa({|| _lRet := RewAIFDes()}, "Retira Caracter TAB da Descricao AIF", "Regravando os dados, aguarde...")
	
	Processa({|| _lRet := RewCT1Des()}, "Retira Caracter TAB da Descricao CT1", "Regravando os dados, aguarde...")
	
	Processa({|| _lRet := RewCTTDes()}, "Retira Caracter TAB da Descricao CTT", "Regravando os dados, aguarde...")
	
	Processa({|| _lRet := RewCT2Des()}, "Retira Caracter TAB da Descricao CT2", "Regravando os dados, aguarde...")
	
Endif
Return

Static FUNCTION RewSB1Des()
Local _nLid := 0
Local _cTab := "	"
Local _cQuery := ""
Private _cEol := CHR(13)+CHR(10)

_cQuery := " SELECT * FROM " +RetSqlName("SB1") + " SB1 " + _cEol
_cQuery += "  WHERE B1_FILIAL = '"+XFILIAL("SB1")+"' AND (B1_DESC LIKE '%" + _cTab + "%'" + _cEol 
_cQuery += "  OR B1_DESCING LIKE '%" + _cTab + "%') AND SB1.D_E_L_E_T_ = ' ' " + _cEol
_cQuery += "  ORDER BY B1_FILIAL,B1_COD " + _cEol

memowrit(CurDir()+"\ALUFIS10"+cEmpant+".sql",_cquery)//monta query de sql

DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSB1", .F., .F. ) 


dbSelectArea("TRBSB1")
dbgotop()
Do While !TRBSB1->(eof()) 
         IncProc()
         DbSelectArea("SB1")
		 Dbsetorder(1)
		 IF dbseek(TRBSB1->B1_FILIAL+TRBSB1->B1_COD)
			if Reclock("SB1",.F.)
			   _nLid++
		       _cDesc    := RetiraTab(SB1->B1_DESC)
		       _cDescing := RetiraTab(SB1->B1_DESCING)
			   SB1->B1_DESC    := _cDesc
			   SB1->B1_DESCING := _cDescing
			   MsUnlock()
			Endif
		 Endif 
		 DbSelectArea("TRBSB1")
		 DbSkip()
Enddo
if _nLid <> 0
   Alert("Nr.De Registros Alterados "+Transform(_nLid,"@E 99999"))
Endif   
DbCloseArea("TRBSB1")

Return
   
Static FUNCTION RewAIFDes()
Local _nLid := 0
Local _cTab := "	"
Local _cQuery := ""
Private _cEol := CHR(13)+CHR(10)

_cQuery := " SELECT * FROM " +RetSqlName("AIF") + " AIF " + _cEol
_cQuery += "  WHERE AIF_FILIAL = '"+XFILIAL("AIF")+"' AND  AIF_CONTEU LIKE '%" + _cTab + "%' AND AIF.D_E_L_E_T_ = ' '" + _cEol 
_cQuery += "  ORDER BY AIF_FILIAL,AIF_CODPRO " + _cEol

memowrit(CurDir()+"\ALUFIS1A"+cEmpant+".sql",_cquery)//monta query de sql

//_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBAIF", .F., .F. ) 


dbSelectArea("TRBAIF")
Dbgotop()
Do While !TRBAIF->(eof()) 
         IncProc()
         DbSelectArea("AIF")
		 Dbsetorder(2)
		 IF dbseek(TRBAIF->AIF_FILIAL + TRBAIF->AIF_FILTAB + TRBAIF->AIF_TABELA + TRBAIF->AIF_CODPRO + TRBAIF->AIF_DATA)
			if Reclock("AIF",.F.)
			   _nLid++
		       _cDesc    := RetiraTab(AIF->AIF_CONTEU)
			   AIF->AIF_CONTEU := _cDesc
			   MsUnlock()
			Endif
		 Endif 
		 DbSelectArea("TRBAIF")
		 DbSkip()
Enddo

if _nLid <> 0
   Alert("Nr.De Registros Alterados "+Transform(_nLid,"@E 99999"))
Endif   

DbCloseArea("TRBAIF")

Return
 
Static FUNCTION RewCT1Des()
Local _nLid := 0
Local _cTab := "	"
Local _cQuery := ""
Private _cEol := CHR(13)+CHR(10)

_cQuery := " SELECT * FROM " +RetSqlName("CT1") + " CT1 " + _cEol
_cQuery += "  WHERE CT1_FILIAL = '"+XFILIAL("CT1")+"' AND  CT1_DESC01 LIKE '%" + _cTab + "%' AND CT1.D_E_L_E_T_ = ' '" + _cEol 
_cQuery += "  ORDER BY CT1_FILIAL,CT1_CONTA " + _cEol

memowrit(CurDir()+"\ALUFIS1B"+cEmpant+".sql",_cquery)//monta query de sql

//_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBCT1", .F., .F. ) 


dbSelectArea("TRBCT1")
Dbgotop()
Do While !TRBCT1->(eof()) 
         IncProc()
         DbSelectArea("CT1")
		 Dbsetorder(1)
		 IF dbseek(TRBCT1->CT1_FILIAL + TRBCT1->CT1_CONTA )
			if Reclock("CT1",.F.)
			   _nLid++
		       _cDesc    := RetiraTab(CT1->CT1_DESC01)
			   CT1->CT1_DESC01 := _cDesc
			   MsUnlock()
			Endif
		 Endif 
		 DbSelectArea("TRBCT1")
		 DbSkip()
Enddo

if _nLid <> 0
   Alert("Nr.De Registros Alterados "+Transform(_nLid,"@E 99999"))
Endif   

DbCloseArea("TRBCT1")

Return
 
Static FUNCTION RewCTTDes()
Local _nLid := 0
Local _cTab := "	"
Local _cQuery := ""
Private _cEol := CHR(13)+CHR(10)

_cQuery := " SELECT * FROM " +RetSqlName("CTT") + " CTT " + _cEol
_cQuery += "  WHERE CTT_FILIAL = '"+XFILIAL("CTT")+"' AND  CTT_DESC01 LIKE '%" + _cTab + "%' AND CTT.D_E_L_E_T_ = ' '" + _cEol 
_cQuery += "  ORDER BY CTT_FILIAL,CTT_CUSTO " + _cEol

memowrit(CurDir()+"\ALUFIS1C"+cEmpant+".sql",_cquery)//monta query de sql

//_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBCTT", .F., .F. ) 


dbSelectArea("TRBCTT")
Dbgotop()
Do While !TRBCTT->(eof()) 
         IncProc()
         DbSelectArea("CTT")
		 Dbsetorder(1)
		 IF dbseek(TRBCTT->CTT_FILIAL + TRBCTT->CTT_CUSTO )
			if Reclock("CTT",.F.)
			   _nLid++
		       _cDesc    := RetiraTab(CTT->CTT_DESC01)
			   CTT->CTT_DESC01 := _cDesc
			   MsUnlock()
			Endif
		 Endif 
		 DbSelectArea("TRBCTT")
		 DbSkip()
Enddo

if _nLid <> 0
   Alert("Nr.De Registros Alterados "+Transform(_nLid,"@E 99999"))
Endif   

DbCloseArea("TRBCTT")

Return

Static FUNCTION RewCT2Des()
Local _nLid := 0
Local _cTab := "	"
Local _cQuery := ""
Private _cEol := CHR(13)+CHR(10)

_cQuery := " SELECT * FROM " +RetSqlName("CT2") + " CT2 " + _cEol
_cQuery += "  WHERE CT2_FILIAL = '"+XFILIAL("CT2")+"' AND  CT2_HIST LIKE '%" + _cTab + "%' AND CT2.D_E_L_E_T_ = ' '" + _cEol 
_cQuery += "  ORDER BY CT2_FILIAL,CT2_DATA,CT2_LOTE,CT2_SBLOTE,CT2_DOC,CT2_LINHA,CT2_TPSALD,CT2_EMPORI,CT2_FILORI,CT2_MOEDLC " + _cEol

memowrit(CurDir()+"\ALUFIS1D"+cEmpant+".sql",_cquery)//monta query de sql

//_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBCT2", .F., .F. ) 


dbSelectArea("TRBCT2")
Dbgotop()
Do While !TRBCT2->(eof()) 
         IncProc()
         DbSelectArea("CT2")
		 Dbsetorder(1)
		 IF dbseek(TRBCT2->CT2_FILIAL + TRBCT2->CT2_DATA + TRBCT2->CT2_LOTE + TRBCT2->CT2_SBLOTE + TRBCT2->CT2_DOC + TRBCT2->CT2_LINHA + TRBCT2->CT2_TPSALD + TRBCT2->CT2_EMPORI + TRBCT2->CT2_FILORI + TRBCT2->CT2_MOEDLC)
			if Reclock("CT2",.F.)
			   _nLid++
		       _cDesc    := RetiraTab(CT2->CT2_HIST)
			   CT2->CT2_HIST := _cDesc
			   MsUnlock()
			Endif
		 Endif 
		 DbSelectArea("TRBCT2")
		 DbSkip()
Enddo

if _nLid <> 0
   Alert("Nr.De Registros Alterados "+Transform(_nLid,"@E 99999"))
Endif   

DbCloseArea("TRBCT2")

Return

Static Function RetiraTab(_cString)
Local _nX   := 0
Local _cTab := "	"
Local _cRetString := ""
For _nX    := 1 To Len(_cString)
	_cChar := SubStr(_cString, _nX, 1)
	IF _cChar $ _cTab
       _cRetString += " "
    Else   
	   _cRetString += SubStr(_cString, _nX, 1)
	Endif
Next _nX	   
Return _cRetString
 