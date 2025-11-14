#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFIOR480 บ Autor ณ Rogerio Vaz Melonioบ Data ณ  18/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relacao analitica produtivos para comissao                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo de Oficina                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function OFIOR480()

Local cInd
Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relacao analitica produtivos para comissao"
Local cPict        := ""
Local titulo       := "Relacao Analitica de Produtivos para Comissao"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite           := 132
Private tamanho          := "M"
Private nomeprog         := "OFIOR480" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 15
Private aReturn          := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey        := 0
Private cPerg       := "OFR480"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIOR480" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VO2"

//ValidPerg(cPerg)
pergunte(cPerg,.T.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Parametros usados na rotina                   ณ
//ณ mv_par01         Da Data                      ณ
//ณ mv_par02         Ate a Data                   ณ
//ณ mv_par03         Do Produtivo                 ณ
//ณ mv_par04         Ate o Produtivo              ณ
//ณ mv_par05         Da Filial                    ณ
//ณ mv_par06         Ate a Filial                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

dbSelectArea("VOK")
dbSetOrder(1)      // ORDEM POR VOK_FILIAL+VOK_CODITE
dbSelectArea("SD2")
dbSetOrder(3)      // ORDEM POR D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM

cIndVO3 := CriaTrab(NIL,.F.)
cFilVO3 := "Dtos(VO3->VO3_DATFEC) >= Dtos(mv_par01) .And. Dtos(VO3->VO3_DATFEC) <= Dtos(mv_par02)"
cFilVO3 += ".And. VO3->VO3_FILIAL >= mv_par05 .And. VO3->VO3_FILIAL <= mv_par06"
cKeyVO3 := "VO3_FILIAL+VO3_NOSNUM"
dbSelectArea("VO3")
IndRegua("VO3",cIndVO3,cKeyVO3,,cFilVO3,"Selecionando Requisicoes de Pecas...")
nIndVO3 := RetIndex("VO3")
#IFNDEF TOP
   DbSetIndex(cIndVO3+OrdBagExt())
#ENDIF
DbSetOrder(nIndVO3+1)

cIndVO4 := CriaTrab(NIL,.F.)
cFilVO4 := "Dtos(VO4->VO4_DATFEC) >= Dtos(mv_par01) .And. Dtos(VO4->VO4_DATFEC) <= Dtos(mv_par02)"
cFilVO4 += ".And. VO4->VO4_FILIAL >= mv_par05 .And. VO4->VO4_FILIAL <= mv_par06"
cKeyVO4 := "VO4_FILIAL+VO4_NOSNUM"
dbSelectArea("VO4")
IndRegua("VO4",cIndVO4,cKeyVO4,,cFilVO4,"Selecionando Requisicoes de Servicos...")
nIndVO4 := RetIndex("VO4")
#IFNDEF TOP
   DbSetIndex(cIndVO4+OrdBagExt())
#ENDIF
DbSetOrder(nIndVO4+1)

cIndVO2 := CriaTrab(NIL,.F.)
cFilVO2 := "VO2->VO2_FUNREQ >= mv_par03 .And. VO2->VO2_FUNREQ <= mv_par04"
cFilVO2 += ".And. VO2->VO2_FILIAL >= mv_par05 .And. VO2->VO2_FILIAL <= mv_par06"
cFilVO2 += ".And. VO2->VO2_DEVOLU <> '0'"
cKeyVO2 := "VO2_FILIAL+VO2_NUMOSV"

dbSelectArea("VO2")
IndRegua("VO2",cIndVO2,cKeyVO2,,cFilVO2,"Selecionando Ordens de Servico...")
nIndVO2 := RetIndex("VO2")
#IFNDEF TOP
   DbSetIndex(cIndVO2+OrdBagExt())
#ENDIF
DbSetOrder(nIndVO2+1)

Processa( {|| OFIOR48001(Cabec1,Cabec2,Titulo,nLin) } )

DbSelectArea("VO2")
RetIndex("VO2")
FErase(cIndVO2+OrdBagExt())
DbSelectArea("VO3")
RetIndex("VO3")
FErase(cIndVO3+OrdBagExt())
DbSelectArea("VO4")
RetIndex("VO4")
FErase(cIndVO4+OrdBagExt())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณOFIOR48001บ Autor ณ AP6 IDE            บ Data ณ  18/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina de totalizacao das vendas, gerando registros com    บฑฑ
ฑฑบ          ณ os totais de cada O.S.                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIOR48001(Cabec1,Cabec2,Titulo,nLin)
dbSelectArea("VO2")
dbGoTop()
If Bof() .Or. Eof()
	Aviso('ARQUIVO VAZIO','Nao ha registros no Arquivo de Ordens de Servico a processar',{'Ok'})
  Return()
Endif

_aStruc1 := {}
Aadd(_aStruc1,{"FUNREQ"  ,"C",06,00})
Aadd(_aStruc1,{"NUMOSV"  ,"C",08,00})
Aadd(_aStruc1,{"TIPO"    ,"C",01,00})
Aadd(_aStruc1,{"DESCTIPO","C",20,00})
Aadd(_aStruc1,{"DATAABE" ,"D",08,00})
Aadd(_aStruc1,{"SERNFI"  ,"C",02,00})
Aadd(_aStruc1,{"NUMNFI"  ,"C",09,00})
Aadd(_aStruc1,{"TEMCOB"  ,"N",09,02})
Aadd(_aStruc1,{"TEMPAD"  ,"N",09,02})
Aadd(_aStruc1,{"TEMTRA"  ,"N",09,02})
Aadd(_aStruc1,{"TEMVEN"  ,"N",09,02})
Aadd(_aStruc1,{"TOTSERV" ,"N",12,02})
Aadd(_aStruc1,{"TOTPECA" ,"N",12,02})
_cArqTRB1 := CriaTrab(_aStruc1,.T.)
dbUseArea(.T.,,_cArqTRB1,"TRB1",.F.,.F.)
_cIndTRB1 := CriaTrab(NIL,.F.)
_cChave1  := "FUNREQ+NUMOSV+TIPO"
IndRegua("TRB1",_cIndTRB1,_cChave1,,,"Selecionando Registros...")
dbSetIndex(_cIndTRB1+OrdBagExt())

_aStruc2 := {}
Aadd(_aStruc2,{"FUNREQ"  ,"C",06,00})
Aadd(_aStruc2,{"TIPO"    ,"C",01,00})
Aadd(_aStruc2,{"DESCTIPO","C",20,00})
Aadd(_aStruc2,{"SERNFI"  ,"C",02,00})
Aadd(_aStruc2,{"NUMNFI"  ,"C",09,00})
Aadd(_aStruc2,{"TEMCOB"  ,"N",09,02})
Aadd(_aStruc2,{"TEMPAD"  ,"N",09,02})
Aadd(_aStruc2,{"TEMTRA"  ,"N",09,02})
Aadd(_aStruc2,{"TEMVEN"  ,"N",09,02})
Aadd(_aStruc2,{"TOTSERV" ,"N",12,02})
Aadd(_aStruc2,{"TOTPECA" ,"N",12,02})
_cArqTRB2 := CriaTrab(_aStruc2,.T.)
dbUseArea(.T.,,_cArqTRB2,"TRB2",.F.,.F.)
_cIndTRB2 := CriaTrab(NIL,.F.)
_cChave2  := "FUNREQ+TIPO+SERNFI+NUMNFI"
IndRegua("TRB2",_cIndTRB2,_cChave2,,,"Selecionando Registros...")
dbSetIndex(_cIndTRB2+OrdBagExt())

_aStruc3 := {}
Aadd(_aStruc3,{"TIPO"    ,"C",01,00})
Aadd(_aStruc3,{"DESCTIPO","C",20,00})
Aadd(_aStruc3,{"TOTSERV" ,"N",12,02})
Aadd(_aStruc3,{"TOTPECA" ,"N",12,02})
_cArqTRB3 := CriaTrab(_aStruc3,.T.)
dbUseArea(.T.,,_cArqTRB3,"TRB3",.F.,.F.)
_cIndTRB3 := CriaTrab(NIL,.F.)
_cChave3  := "TIPO"
IndRegua("TRB3",_cIndTRB3,_cChave3,,,"Selecionando Registros...")
dbSetIndex(_cIndTRB3+OrdBagExt())

dbSelectArea("VO2")
ProcRegua(RecCount())
While !Eof()
   _cNumOS     := VO2->VO2_FILIAL+VO2->VO2_NUMOSV
   IncProc("Processando O.S. "+VO2->VO2_NUMOSV)
   While !Eof() .And. VO2->VO2_FILIAL+VO2->VO2_NUMOSV == _cNumOS
      _cFUNREQ := VO2->VO2_FUNREQ
      _cNosNum := Trim(VO2->VO2_FILIAL+VO2->VO2_NOSNUM)
      If VO2->VO2_TIPREQ == "P"
         //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
         //ณ Totaliza valores de pecas utilizada na OS.  ณ
         //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
         dbSelectArea("VO3")
         dbSeek(_cNosNum)
         While !Eof() .And. VO3->VO3_FILIAL+VO3->VO3_NOSNUM == _cNosNum
            _cTipTem := VO3->VO3_TIPTEM
            _cSerNfi := VO3->VO3_SERNFI
            _cNumNfi := VO3->VO3_NUMNFI
            _cChaveSD2 := Trim(VO3->VO3_FILIAL+VO3->VO3_NUMNFI+VO3->VO3_SERNFI+VO3->VO3_FATPAR+VO3->VO3_LOJA+VO3->VO3_CODITE)
            dbSelectArea("SD2")
            If dbSeek(_cChaveSD2)
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores de pecas da OS para o Produtivo  ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               dbSelectArea("TRB1")
               If !dbSeek(_cFUNREQ+Substr(_cNumOS,3)+_cTipTem)
                  RecLock("TRB1",.T.)
                  TRB1->FUNREQ   := _cFUNREQ
                  TRB1->NUMOSV   :=Substr(_cNumOS,3)
                  TRB1->TIPO     := _cTipTem
                  TRB1->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
                  TRB1->DATAABE  := Posicione("VO1",1,xFilial("VO1")+Substr(_cNumOS,3),"VO1->VO1_DATABE")
                  TRB1->NUMNFI   := VO3->VO3_NUMNFI
                  TRB1->SERNFI   := VO3->VO3_SERNFI
                  TRB1->TOTPECA  := SD2->D2_TOTAL
                  MsUnlock()
               Endif   
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores de pecas por tipo de OS para o Produtivo  ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               dbSelectArea("TRB2")
               If !dbSeek(_cFUNREQ+_cTipTem+_cSerNfi+_cNumNfi)
                  RecLock("TRB2",.T.)
                  TRB2->FUNREQ   := _cFUNREQ
                  TRB2->TIPO     := _cTipTem
                  TRB2->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
                  TRB2->SERNFI   := _cSerNfi
                  TRB2->NUMNFI   := _cNumNfi
                  TRB2->TOTPECA  := SD2->D2_TOTAL
                  MsUnlock()
               Endif   
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores gerais por tipo de OS.   ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               dbSelectArea("TRB3")
               If !dbSeek(_cTipTem)
                  RecLock("TRB3",.T.)
                  TRB3->TIPO     := _cTipTem
                  TRB3->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
               Else
                  RecLock("TRB3",.F.)
               Endif   
               TRB3->TOTPECA  += SD2->D2_TOTAL
               MsUnlock()
            Endif
            dbSelectArea("VO3")
            dbSkip()
         Enddo
      ElseIf VO2->VO2_TIPREQ == "S"
         //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
         //ณ Totaliza valores de mao de obra utilizada na OS.  ณ
         //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
         dbSelectArea("VO4")      
         dbSeek(_cNosNum)
         While !Eof() .And. VO4->VO4_FILIAL+VO4->VO4_NOSNUM == _cNosNum
            _cTipTem := VO4->VO4_TIPTEM
            _cSerNfi := VO4->VO4_SERNFI
            _cNumNfi := VO4->VO4_NUMNFI
            _cCodIte := Posicione("VOK",1,xFilial("VOK")+VO4->VO4_CODSER,"VOK->VOK_CODITE")
            _cChaveSD2 := Trim(VO4->VO4_FILIAL+VO4->VO4_NUMNFI+VO4->VO4_SERNFI+VO4->VO4_FATPAR+VO4->VO4_LOJA+_cCodIte)
            dbSelectArea("SD2")
            If dbSeek(_cChaveSD2)
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores de mao de obra para o Produtivo  ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               _cTemCob := Str(VO4->VO4_TEMCOB,5,0)
               _cTemPad := Str(VO4->VO4_TEMPAD,5,0)
               _cTemTra := Str(VO4->VO4_TEMTRA,5,0)
               _cTemVen := Str(VO4->VO4_TEMVEN,5,0)
               _nHorCob := Val(Left(_cTemCob,3))
               _nMinCob := Round(Val(Right(_cTemCob,2))/60,2)
               _nHorPad := Val(Left(_cTemPad,3))
               _nMinPad := Round(Val(Right(_cTemPad,2))/60,2)
               _nHorTra := Val(Left(_cTemTra,3))
               _nMinTra := Round(Val(Right(_cTemTra,2))/60,2)
               _nHorVen := Val(Left(_cTemVen,3))
               _nMinVen := Round(Val(Right(_cTemVen,2))/60,2)
               dbSelectArea("TRB1")
               If !dbSeek(_cFUNREQ+Substr(_cNumOS,3)+_cTipTem)
                  RecLock("TRB1",.T.)
                  TRB1->FUNREQ   := _cFUNREQ
                  TRB1->NUMOSV   := Substr(_cNumOS,3)
                  TRB1->TIPO     := _cTipTem
                  TRB1->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
                  TRB1->DATAABE  := Posicione("VO1",1,xFilial("VO1")+Substr(_cNumOS,3),"VO1->VO1_DATABE")
                  TRB1->NUMNFI   := VO4->VO4_NUMNFI
                  TRB1->SERNFI   := VO4->VO4_SERNFI
                  TRB1->TOTSERV  := SD2->D2_TOTAL
               Else   
                  RecLock("TRB1",.F.)
               Endif
               TRB1->TEMCOB += _nHorCob + _nMinCob
               TRB1->TEMPAD += _nHorPad + _nMinPad
               TRB1->TEMTRA += _nHorTra + _nMinTra
               TRB1->TEMVEN += _nHorVen + _nMinVen
               MsUnlock()
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores de mao de obra por tipo de OS para o Produtivo  ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               dbSelectArea("TRB2")
               If !dbSeek(_cFUNREQ+_cTipTem+_cSerNfi+_cNumNfi)
                  RecLock("TRB2",.T.)
                  TRB2->FUNREQ   := _cFUNREQ
                  TRB2->TIPO     := _cTipTem
                  TRB2->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
                  TRB2->SERNFI   := _cSerNfi
                  TRB2->NUMNFI   := _cNumNfi
                  TRB2->TOTSERV  := SD2->D2_TOTAL
               Else   
                  RecLock("TRB2",.F.)
               Endif   
               TRB2->TEMCOB += _nHorCob + _nMinCob
               TRB2->TEMPAD += _nHorPad + _nMinPad
               TRB2->TEMTRA += _nHorTra + _nMinTra
               TRB2->TEMVEN += _nHorVen + _nMinVen
               MsUnlock()
               //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
               //ณ Totaliza valores gerais por tipo de OS.   ณ
               //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
               dbSelectArea("TRB3")
               If !dbSeek(_cTipTem)
                  RecLock("TRB3",.T.)
                  TRB3->TIPO     := _cTipTem
                  TRB3->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+_cTipTem,"VOI->VOI_DESTTE")
               Else
                  RecLock("TRB3",.F.)
               Endif   
               TRB3->TOTSERV  += SD2->D2_TOTAL
               MsUnlock()
            Endif
            dbSelectArea("VO4")
            dbSkip()
         Enddo
      Endif
      dbSelectArea("VO2")
      dbSkip()
   Enddo
Enddo

dbSelectArea("TRB1")
dbGoTop()
If Bof() .Or. Eof()
   Aviso('ARQUIVO VAZIO','Nao foram totalizados registros por Produtivos',{'Ok'})
   dbCloseArea()
   Ferase(_cArqTRB1+".DBF")
   Ferase(_cIndTRB1+OrdBagExt())
   dbSelectArea("TRB2")
   dbCloseArea()
   Ferase(_cArqTRB2+".DBF")
   Ferase(_cIndTRB2+OrdBagExt())
   dbSelectArea("TRB3")
   dbCloseArea()
   Ferase(_cArqTRB3+".DBF")
   Ferase(_cIndTRB3+OrdBagExt())
   Return
Endif
RptStatus({|| OFIOR48002(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณOFIOR48002บ Autor ณ AP6 IDE            บ Data ณ  18/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina de impressao do Relatorio de relacao analitica      บฑฑ
ฑฑบ          ณ de produtivos para comissao.                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIOR48002(Cabec1,Cabec2,Titulo,nLin)
Cabec2 := "Nr. O.S. Tipo de O.S.             Data    N. Fiscal     Padrao O.S.  Padrao TAB    Aplicado     Cobrado  Total Servicos     Total Pecas"
/*/
          1         2         3         4         5         6         7         8         9        10        11        12        13
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Nr. O.S. Tipo de O.S.             Data    N. Fiscal  Padrao O.S.  Padrao TAB    Aplicado     Cobrado  Total Servicos     Total Pecas
99999999 X-XXXXXXXXXXXXXXXXXXXX 99/99/99 999999-XXX   999,999.99  999,999.99  999,999.99  999,999.99  999,999,999.99  999,999,999.99
0        9 11                   32       41           54          66          78          90          102             118
/*/

dbSelectArea("TRB1")
SetRegua(RecCount())

While !Eof() 
   _cFUNREQ := TRB1->FUNREQ
   Cabec1   := "Produtivo - "+_cFUNREQ+" - "
   Cabec1   += Posicione("VAI",1,xFilial("VAI")+_cFUNREQ,"VAI->VAI_NOMTEC")
   Cabec1   := Padc(Cabec1,limite)
   While !Eof() .And. TRB1->FUNREQ == _cFUNREQ
      IncRegua()

      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif

      If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      // Imprime oS totais das O.S.'s do Propdutivo
      @ nLin,000 PSAY TRB1->NUMOSV
      @ nLin,009 PSAY TRB1->TIPO
      @ nLin,010 PSAY "-"
      @ nLin,011 PSAY TRB1->DESCTIPO
      @ nLin,032 PSAY TRB1->DATAABE
      @ nLin,041 PSAY TRB1->NUMNFI+"-"+TRB1->SERNFI
      @ nLin,057 PSAY TRB1->TEMCOB  Picture "@E 999,999.99"
      @ nLin,069 PSAY TRB1->TEMPAD  Picture "@E 999,999.99"
      @ nLin,081 PSAY TRB1->TEMTRA  Picture "@E 999,999.99"
      @ nLin,093 PSAY TRB1->TEMVEN  Picture "@E 999,999.99"
      @ nLin,105 PSAY TRB1->TOTSERV Picture "@E 999,999,999.99"
      @ nLin,121 PSAY TRB1->TOTPECA Picture "@E 999,999,999.99"
      nLin++
      dbSkip()
   Enddo   
   nLin++
   dbSelectArea("TRB2")
   dbSeek(_cFUNREQ)
   _nTotServ := 0.00
   _nTotPeca := 0.00
   _nTotTEMCOB := 0.00
   _nTotTEMPAD := 0.00
   _nTotTEMTRA := 0.00
   _nTotTEMVEN := 0.00
   While !Eof() .And. TRB2->FUNREQ == _cFUNREQ
      _cTipoTem   := TRB2->TIPO
      _cDescTipo  := Upper(TRB2->DESCTIPO)
      _nSubTEMCOB := 0.00
      _nSubTEMPAD := 0.00
      _nSubTEMTRA := 0.00
      _nSubTEMVEN := 0.00
      _nSubServ   := 0.00
      _nSubPeca   := 0.00
      While !Eof() .And. TRB2->FUNREQ == _cFUNREQ .And. TRB2->TIPO == _cTipoTem
   // Totaliza por tipo de tempo para o produtivo
         _nSubTEMCOB += TRB2->TEMCOB
         _nSubTEMPAD += TRB2->TEMPAD
         _nSubTEMTRA += TRB2->TEMTRA
         _nSubTEMVEN += TRB2->TEMVEN
         _nSubServ   += TRB2->TOTSERV
         _nSubPeca   += TRB2->TOTPECA
         _nTotServ   += TRB2->TOTSERV
         _nTotPeca   += TRB2->TOTPECA
         _nTotTEMCOB += _nSubTEMCOB
         _nTotTEMPAD += _nSubTEMPAD
         _nTotTEMTRA += _nSubTEMTRA
         _nTotTEMVEN += _nSubTEMVEN
         dbSkip()
      Enddo
      If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      @ nLin,005 PSAY "TOTAL MAO-DE-OBRA/PECAS "+_cDescTipo
      @ nLin,057 PSAY _nSubTEMCOB  Picture "@E 999,999.99"
      @ nLin,069 PSAY _nSubTEMPAD  Picture "@E 999,999.99"
      @ nLin,081 PSAY _nSubTEMTRA  Picture "@E 999,999.99"
      @ nLin,093 PSAY _nSubTEMVEN  Picture "@E 999,999.99"
      @ nLin,105 PSAY _nSubSERV    Picture "@E 999,999,999.99"                         
      @ nLin,121 PSAY _nSubPECA    Picture "@E 999,999,999.99"                         
      nLin++
   Enddo
   @ nLin,057 PSAY "----------"
   @ nLin,069 PSAY "----------"
   @ nLin,081 PSAY "----------"
   @ nLin,093 PSAY "----------"
   @ nLin,105 PSAY "--------------"                         
   @ nLin,121 PSAY "--------------"                         
   nLin++
   @ nLin,005 PSAY "TOTAL MAO-DE-OBRA/PECAS GERAL"
   @ nLin,057 PSAY _nTotTEMCOB  Picture "@E 999,999.99"
   @ nLin,069 PSAY _nTotTEMPAD  Picture "@E 999,999.99"
   @ nLin,081 PSAY _nTotTEMTRA  Picture "@E 999,999.99"
   @ nLin,093 PSAY _nTotTEMVEN  Picture "@E 999,999.99"
   @ nLin,105 PSAY _nTotSERV    Picture "@E 999,999,999.99"                         
   @ nLin,121 PSAY _nTotPECA    Picture "@E 999,999,999.99"                         
   nLin++;nLin++
   @ nLin,005 PSAY "TOTAL - MAO-DE-OBRA + PECAS"
   @ nLin,105 PSAY _nTotSERV + _nTotPECA Picture "@E 999,999,999.99"
   dbSelectArea("TRB1")
   nLin := 80
Enddo

// Imprime o total Geral
Cabec1   := Padc("RESUMO MAO-DE-OBRA E PECAS",Limite)
Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 9
dbSelectArea("TRB3")
dbGoTop()
_nTotServ := 0.00
_nTotPeca := 0.00
While !Eof()
   @ nLin,005 PSAY "TOTAL MAO-DE-OBRA/PECAS "+TRB3->DESCTIPO
   @ nLin,105 PSAY TRB3->TOTSERV    Picture "@E 999,999,999.99"                         
   @ nLin,121 PSAY TRB3->TOTPECA    Picture "@E 999,999,999.99"                         
   nLin++;nLin++
   _nTotServ += TRB3->TOTSERV
   _nTotPeca += TRB3->TOTPECA
   dbSkip()
Enddo
@ nLin,105 PSAY "--------------"                         
@ nLin,121 PSAY "--------------"                         
nLin++
@ nLin,005 PSAY "TOTAL GERAL"
@ nLin,105 PSAY _nTotServ    Picture "@E 999,999,999.99"                         
@ nLin,121 PSAY _nTotPeca    Picture "@E 999,999,999.99"                         

dbSelectArea("TRB1")
dbCloseArea()
Ferase(_cArqTRB1+".DBF")
Ferase(_cIndTRB1+OrdBagExt())
dbSelectArea("TRB2")
dbCloseArea()
Ferase(_cArqTRB2+".DBF")
Ferase(_cIndTRB2+OrdBagExt())
dbSelectArea("TRB3")
dbCloseArea()
Ferase(_cArqTRB3+".DBF")
Ferase(_cIndTRB3+OrdBagExt())

SET DEVICE TO SCREEN

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidPergบ Autor ณ Rogerio Vaz Melonioบ Data ณ  18/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescricao ณ Acompanhamento de Vendas por Recepcioniosta                ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function ValidPerg()

Local _sAlias := Alias()
Local aRegs := {}
Local i,j
cPerg := PADR(cPerg,10)

dbSelectArea("SX1")
dbSetOrder(1)
// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/GRPSX6
aAdd(aRegs,{cPerg,"01","Da Data            ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Ate a Data         ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""}) 
aAdd(aRegs,{cPerg,"03","Do Produtivo       ?","","","mv_ch3","C",06,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","VAI",""})
aAdd(aRegs,{cPerg,"04","Ate o Produtivo    ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","VAI",""})
aAdd(aRegs,{cPerg,"05","Da Filial          ?","","","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"06","Ate a Filial       ?","","","mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
       RecLock("SX1",.T.)
       For j:=1 to FCount()
           If j <= Len(aRegs[i])
              FieldPut(j,aRegs[i,j])
           Endif
           Next
       MsUnlock()
    Endif
Next

dbSelectArea(_sAlias)

Return
*/
