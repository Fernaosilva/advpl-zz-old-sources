#include "rwmake.ch"     
#INCLUDE "TOPCONN.CH"
#include "TOTVS.CH"
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFAT78 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de Rebate e Acerto Cambial                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³J.Francisco ³        ³Chamado : 215802 Correcao da Query               ³±±
±±³Cristiane   ³03/07/12³Chamado : 247255 Tratar rebate que gere titulo   ³±±
±±³Cristiane   ³03/01/14³Chamado : 287387 Tratar Cliente na Query         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFAT78(_cProcesso,_nMesAno)

Local   _cQueryw := '' 
Local   _cQuery  := '' 

Private _aTitulo   := {}
Public  _cProcesso
Public  _nMesAno
Default _cProcesso := Space(06)
Default _nMesAno := 200001

Private lMsErroAuto := .F.

Private _cEol := CHR(13)+CHR(10)


_cQuery := "SELECT PBR_FILIAL,PBR_A_NUM,PBR_A_AAMM,count(PBR_A_NUM) AS NUM," + _cEol
// Cristiane 03/01/13
_cQuery += " COUNT(( SELECT E1_BAIXA  FROM " +RetSqlName("SE1") + " SE1 WHERE E1_FILIAL = PBR_FILIAL AND (E1_PREFIXO||E1_NUM) = PBR_A_NCC AND E1_BAIXA = '' AND PBR_A_CDCL=E1_CLIENTE AND SE1.D_E_L_E_T_ = ' ') ) AS BAIXA " + _cEol
_cQuery += " FROM " +RetSqlName("PBR") + " PBR " + _cEol
_cQuery += "  WHERE PBR_FILIAL = '" + xFilial("PBR") +  "' " + _cEol 
_cQuery += "  AND PBR_A_NUM = '" +_cProcesso+ "' " + _cEol
_cQuery += "  AND PBR_A_AAMM = '" +STR(_nMesAno,6,0)+ "' " + _cEol
//Cristiane tratar rebate que gere titulo
_cQuery += "  AND PBR_A_NCC<>' ' AND PBR.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "  GROUP BY PBR_FILIAL,PBR_A_NUM,PBR_A_AAMM " + _cEol
_cQuery += "  ORDER BY PBR_FILIAL,PBR_A_NUM,PBR_A_AAMM " + _cEol

//memowrit(CurDir()+"Query\alufat78"+cEmpant+".sql",_cquery)//monta query de sql

_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBREB", .F., .F. ) 



dbSelectArea("TRBREB")
dbgotop()
If !TRBREB->(eof())
	If TRBREB->NUM==BAIXA .And. TRBREB->BAIXA<>0 .And.  MsgYesNo("Deseja Excluir todos os Titulos Gerados pelo Processo ?" + TRBREB->PBR_A_NUM+" "+ STR(TRBREB->PBR_A_AAMM)  ,"AVISO")
		Begin Transaction
		dbSelectArea("PBR")
		DbSeek(xFilial("PBR")+TRBREB->PBR_A_NUM+STR(TRBREB->PBR_A_AAMM,6,0))
		Do While !PBR->(eof()) .And. PBR_A_NUM==TRBREB->PBR_A_NUM .And. PBR_A_AAMM==TRBREB->PBR_A_AAMM
			IF PBR_A_STAT <> 'F'
				Dbskip()
				Loop
			Endif
			DbSelectArea("SE1")
			Dbsetorder(2)
			IF dbseek(xFilial("SE1")+PBR->PBR_A_CDCL+PBR->PBR_A_LJCL+PBR->PBR_A_NCC+'1'+IIF(PBR->PBR_A_TOTR<0,'PR','NCC')) .And. EMPTY(SE1->E1_BAIXA)
				_aTitulo := 	{{"E1_PREFIXO"	,SUBSTR(PBR->PBR_A_NCC,1,3)     ,Nil},;
				{"E1_FILIAL"	,xFilial("SE1")      ,Nil},;
				{"E1_NUM"		,SUBSTR(PBR->PBR_A_NCC,4,9)	 ,Nil},;
				{"E1_PARCELA"	,'1'                 ,Nil},;
				{"E1_TIPO"		,IIF(PBR->PBR_A_TOTR<0,'PR','NCC')			 ,Nil},;
				{"E1_CLIENTE"	,PBR->PBR_A_CDCL			 ,Nil},;
				{"E1_LOJA"   	,PBR->PBR_A_LJCL			 ,Nil}}
				MSExecAuto({|x,y| FINA040(x,y)},_aTitulo,5)
				If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Break
				Else
					dbSelectArea("PBR")
					if Reclock("PBR",.F.)
						PBR->PBR_A_NCC   := ''
						PBR->PBR_A_STAT  := 'C'
						MsUnlock()
					Endif
				Endif
			Endif
			dbSelectArea("PBR")
			DbSkip()
		Enddo
		End Transaction
	Endif
Endif


dbSelectArea("TRBREB")
dbclosearea()

Return     

