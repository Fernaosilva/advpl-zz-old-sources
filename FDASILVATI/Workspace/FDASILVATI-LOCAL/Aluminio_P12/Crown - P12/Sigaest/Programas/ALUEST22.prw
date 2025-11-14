#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ALUEST22  ³ Autor ³ Alberto               ³ Data ³ 08/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa utilizado para alterar  o kit de embalagem        ³±±
±±³          ³ da etiqueta.Projeto controle material de embalagem         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                      	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUEST22()

Private _cEtiqueta := SPACE(10)


@ 150,10 to 280,280 DIALOG _oDlg TITLE "ALTERAÇÃO KIT EMBALAGEM DA ETIQUETA"
@ 012,010 SAY "Numero etiqueta : "
@ 012,070 GET _cEtiqueta SIZE 36,9 //Valid  ExistCpo("CB0",_cEtiqueta) F3 "CB0"
@ 036,060 BUTTON "&Confirmar" SIZE 36,16 ACTION ALT_MODDIST()
@ 036,100 BUTTON "&Cancelar" SIZE 36,16 ACTION  (_oDlg:End())  
ACTIVATE DIALOG _oDlg CENTERED


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ALT_MODDIST³ Autor ³ Alberto               ³ Data ³ 08/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava a alteracao no CB0                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada pela funcao                     	                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ALT_MODDIST()

Public _cPalAnt:=" "
Public _cFolAnt:=" "
Public _cQuaAnt:=" "
Public _cPalAtu:=" "
Public _cFolAtu:=" "
Public _cQuaAtu:=" "

_lOk := .f.
DbSelectArea("CB0")
DbSetOrder(1)
If DbSeek(xFilial("CB0")+_cEtiqueta)    

    If Empty(CB0_LOCALI) .or. ALLTRIM(CB0_LOCALI) $ 'RETRABALHO,RETR,HFI'
	    ALERT("Etiqueta invalida.")
    Elseif !empty(CB0_NFSAI)
	    ALERT("Etiqueta já embarca na nota: "+CB0_NFSAI +" Serie: "+CB0_SERIES)
    Else
	    _cModDistA := CB0->CB0_A_TPEM
    	_cPalAnt   := GetAdvFVal("PBZ","PBZ_A_PAL",XFILIAL("PBZ")+CB0->CB0_A_TPEM,1," ")
	    _cDescPalA := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cPalAnt,1," "),1,38)
    	_cFolAnt   := GetAdvFVal("PBZ","PBZ_A_FOL",XFILIAL("PBZ")+CB0->CB0_A_TPEM,1," ")
	    _cDescFolA := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cFolAnt,1," "),1,38)
    	_cQuaAnt   := GetAdvFVal("PBZ","PBZ_A_QUA",XFILIAL("PBZ")+CB0->CB0_A_TPEM,1," ")
	    _cDescQuaA := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cQuaAnt,1," "),1,38)

		@ 150,10 to 450,680 DIALOG _oDlg1 TITLE "ALTERAÇÃO MODELO DISTRIBUICAO ETIQUETA"
		@ 010,010 SAY "Etiqueta: "+ _cEtiqueta
	    _cDescPro := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+CB0->CB0_CODPRO,1," "),1,50)
		@ 025,010 SAY "Produto : "+ CB0->CB0_CODPRO+ "-" + _cDescPro

		@ 040,010 SAY "Modelo Distribuição atual: "+ _cModDistA 
		@ 055,010 SAY "Pallet:" + _cPalAnt+"-"+_cDescPalA
		@ 070,010 SAY "Folha :" + _cFolAnt+"-"+_cDescFolA
		@ 085,010 SAY "Quadro:" + _cQuaAnt+"-"+_cDescQuaA

	    _cModDist:= CB0->CB0_A_TPEM
		@ 040,170 SAY "Modelo Distribuição: "
		@ 040,230 GET _cModDist  Valid !Empty(_cModDist) .and. ExistCpo("PBZ",_cModDist) .and. u_AtuDesc(_cModDist) F3 "PBZ"


		@ 110,060 BUTTON "&Confirmar" SIZE 36,16 ACTION  (_lOk:=.T.,_oDlg1:End())  
		@ 110,100 BUTTON "&Cancelar" SIZE 36,16 ACTION Close(_oDlg1)
		ACTIVATE DIALOG _oDlg1 CENTERED
    Endif
Else
    ALERT("Etiqueta invalida.")

Endif


If _lOk 
    If _cModDistA <> _cModDist
        _cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
   	    _cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
       //Efetua movimentacao do material de embalagem 
       _cDoc :=GETSX8NUM("PBW","PBW_A_DOC")                                                                                                    
       If _cPalAnt <> _cPalAtu
	   	   U_EST18I("PBW",0,3,"CB0","E",_cPalAtu,"",_cDoc,_cCodCli,_cLojCli,1,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
	       U_EST18I("PBW",0,3,"CB0","S",_cPalAnt,"",_cDoc,_cCodCli,_cLojCli,1,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
       Endif
       If _cFolAnt <> _cFolAtu                                             
           _nQtdPapel:=Int(1/0.389)+1
	   	   U_EST18I("PBW",0,3,"CB0","E",_cFolAtu,"",_cDoc,_cCodCli,_cLojCli,_nQtdPapel,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
	       U_EST18I("PBW",0,3,"CB0","S",_cFolAnt,"",_cDoc,_cCodCli,_cLojCli,_nQtdPapel,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
       Endif
       If _cQuaAnt <> _cQuaAtu
	   	   U_EST18I("PBW",0,3,"CB0","E",_cQuaAtu,"",_cDoc,_cCodCli,_cLojCli,1,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
	       U_EST18I("PBW",0,3,"CB0","S",_cQuaAnt,"",_cDoc,_cCodCli,_cLojCli,1,"2","ALTERACAO ETIQUETA "+CB0->CB0_CODETI)
       Endif
       
    Endif
    Dbselectarea("CB0")
	If RecLock("CB0",.f.)
		CB0->CB0_A_TPEM := _cModDist
		MsUnlock()
	    ALERT("Alteracao efetuada com sucesso.")
	Endif
Endif

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATUDESC   ºAutor  ³Microsiga           º Data ³  06/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function AtuDesc(_cModDist)
Local _cModDist

    _cPalAtu   := GetAdvFVal("PBZ","PBZ_A_PAL",XFILIAL("PBZ")+_cModDist,1," ")
    _cDescPal := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cPalAnt,1," "),1,38)
    _cFolAtu   := GetAdvFVal("PBZ","PBZ_A_FOL",XFILIAL("PBZ")+_cModDist,1," ")
    _cDescFol := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cFolAtu,1," "),1,38)
    _cQuaAtu   := GetAdvFVal("PBZ","PBZ_A_QUA",XFILIAL("PBZ")+_cModDist,1," ")
    _cDescQua := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+_cQuaAtu,1," "),1,38)

	@ 055,170 SAY SPACE(300)
	@ 070,170 SAY SPACE(300)
	@ 085,170 SAY SPACE(300)
     
	@ 055,170 SAY "Pallet:" + _cPalAtu+"-"+_cDescPal
	@ 070,170 SAY "Folha :" + _cFolAtu+"-"+_cDescFol
	@ 085,170 SAY "Quadro:" + _cQuaAtu+"-"+_cDescQua
//	oMark1:_oDlg1:Refresh()

Return