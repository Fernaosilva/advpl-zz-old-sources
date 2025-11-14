
#Include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUA350  ºAutor  ³Andre Schwartz      º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PTU - A100 - Movimentacao Cadastral de Beneficiario        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 - Pls                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUA350()
Local   cPerg   := "PLSU35"
Local   cNomArq
Private cUniOri
Private cUniDes
Private dDatGer
Private dDatIni
Private dDatFin
Private cEmpIni
Private cEmpFin
Private cEmpAtu
Private cTipEnv
Private nTipEnv
Private aTipEnv := {"A","M","P"}
Private n_TOT_R202     :=0
Private n_TOT_R204     :=0
Private n_TOT_INCL     :=0
Private n_TOT_EXC      :=0
Private n_TOT_ALT      :=0
Private n_TOT_TPPLANO  :=0
Private n_TOT_R205     :=0
Private n_TOT_R206     :=0
Private n_TOT_R207     :=0
Private n_TOT_ERRO     :=0

If Pergunte(cPerg,.T.)
//   cUniOri := mv_par01
//   cUniDes := mv_par02
   dDatGer := dDataBase 
   dDatIni := mv_par01
   dDatFin := mv_par02
   cEmpIni := mv_par03
   cEmpFin := mv_par04
   cTipEnv := aTipEnv[mv_par05]
   nTipEnv := mv_par05
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o Pergunte³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !UA350Perg()
     Return Nil
   End If  
   //define o nome do arquivo conforme layout
   //sera necessario criar um campo no DE9 para gravar a ultima 
   //sequencia gerada...
   //Seleciona quais as operadoras que devem ser enviadas
   UA351Qry()
   If EOF()
   	  MsgStop("Nenhum registro encontrado para os parametros informados.")   
   Else	 
      While !EOF()
		   cUniOri := Plsintpad() // retorna a operadora padrao
	   		   cUniDes := OPE->OPE_CODOPE
		   cNomArq := UA350TMov()+Substr(cUniOri,2,3)+"0001."+Substr(cUniDes,2,3)
		   //monta o o tmp da query
		   UA350Qry()
		   If EOF()
		   	  MsgStop("Nenhum registro encontrado para os parametros informados.")   
		   Else	 
		   	  PlsPTU("A200  ",cNomArq)
		   EndIf                       
		   
		   //Marca registros como enviados
		   DBSelectArea("TMP")
		   DbGoTop()
		   While !EOF()
			  DbSelectArea("BA1")
			  DbSetOrder(2)
			  DbGoTop()
			  If DBSeek(xFilial("BA1") + TMP->(BA1_CODINT+R202_ID_BENE))
			     RecLock("BA1",.F.)
			     BA1_STAEDI := "3"
			     MsUnlock()
			  End If 
	      	      DBSelectArea("TMP")
			  DbSkip()
		   End
		   //fecha o tmp da query
		   DBCloseArea()
	
		   DBSelectArea("OPE")
	       DbSkip()
	  End	
   End If
   //fecha o tmp da query
   DBSelectArea("OPE")
   DBCloseArea()
End If
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UA350Perg ºAutor  ³Andre Schwartz      º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida os parametros informados no  pergunte                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 -  SIGAPLS                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UA350Perg()
Local lRet := .T.
If dDatFin > dDataBase
  lRet := .F.
  MsgStop("A data de envio deve ser inferior ou igual a data base do sistema.")
EndIf
/*
If cUniOri == cUniDes
  lRet := .F.
  MsgStop("Unimed Destino deve ser dirente da Unimed Origem.")
EndIf
*/
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UA350Qry  ºAutor  ³Andre Schwartz      º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Selecao dos registros							              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 -  SIGAPLS                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UA350Qry()
Local cQuery := ""
Local cEnter := Chr(13)
cQuery := "SELECT  * FROM V_PTU_A200 "+cEnter
cQuery += "WHERE R201_CD_UNI_ORI = '"+cUniOri+"' AND R201_CD_UNI_DES = '"+cUniDes+"' "+cEnter
cQuery += "AND R202_CODEMP >= '"+cEmpIni+"' AND R202_CODEMP <= '"+cEmpFin+"' "+cEnter
Do Case
	Case nTipEnv == 1 //massa total somente com ativos
		cQuery += "AND R202_DT_EXCL_UN = '' "+cEnter		
	Case nTipEnv == 3 //periodico
		cQuery += "AND  "+cEnter
		cQuery += "(  "+cEnter
		cQuery += "(R202_DT_INCL_UN >= '"+DToS(dDatIni)+"' AND R202_DT_INCL_UN <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += "OR  "+cEnter
		cQuery += "(R202_DT_EXCL_UN >= '"+DToS(dDatIni)+"' AND R202_DT_EXCL_UN <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += "OR  "+cEnter
		cQuery += "(BA3_DATPLA      >= '"+DToS(dDatIni)+"' AND BA3_DATPLA      <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += ") "
EndCase
IncProc( "Selecionando registros." )
CursorWait() 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),"TMP", .F., .T. )
CursorArrow() 
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UA351Qry  ºAutor  ³Andre Schwartz      º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Identificação das operadoras a serem enviados os arquivos   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 -  SIGAPLS                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UA351Qry()
Local cQuery := ""
Local cEnter := Chr(13)
cQuery := "SELECT  DISTINCT(R201_CD_UNI_DES) OPE_CODOPE FROM V_PTU_A200 "+cEnter
cQuery += "WHERE "+cEnter
cQuery += "R202_CODEMP >= '"+cEmpIni+"' AND R202_CODEMP <= '"+cEmpFin+"' "+cEnter
Do Case
	Case nTipEnv == 1 //massa total somente com ativos
		cQuery += "AND R202_DT_EXCL_UN = '' "+cEnter		
	Case nTipEnv == 3 //periodico
		cQuery += "AND  "+cEnter
		cQuery += "(  "+cEnter
		cQuery += "(R202_DT_INCL_UN >= '"+DToS(dDatIni)+"' AND R202_DT_INCL_UN <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += "OR  "+cEnter
		cQuery += "(R202_DT_EXCL_UN >= '"+DToS(dDatIni)+"' AND R202_DT_EXCL_UN <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += "OR  "+cEnter
		cQuery += "(BA3_DATPLA      >= '"+DToS(dDatIni)+"' AND BA3_DATPLA      <= '"+DToS(dDatFin)+"') "+cEnter
		cQuery += ") "
EndCase
IncProc( "Selecionando registros." )
CursorWait() 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),"OPE", .F., .T. )
CursorArrow() 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UA350Cont ºAutor  ³Andre Schwartz      º Data ³  26/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Contador do tipo de operacao (beneficiarios incl/exc/alt/pl)º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 -  SIGAPLS                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UA350Cont()

If (TMP->R202_DT_INCL_UN >= DToS(dDatIni)) .AND.  (TMP->R202_DT_INCL_UN <= DToS(dDatFin))
  n_TOT_INCL++
EndIf

If (TMP->R202_DT_EXCL_UN >= DToS(dDatIni)) .AND.  (TMP->R202_DT_EXCL_UN <= DToS(dDatFin))
  n_TOT_EXC++
EndIf  

If (TMP->BA1_ULTENV < TMP->BA3_DATALT)
  n_TOT_ALT++
EndIf

If (TMP->R202_DT_INCL_UN < TMP->BA3_DATPLA) .AND. (TMP->BA3_DATPLA >= DToS(dDatIni)) .AND.  (TMP->BA3_DATPLA <= DToS(dDatFin))
  n_TOT_TPPLANO++
EndIf

If !Empty(TMP->BA1_CODERR)
  n_TOT_ERRO++
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UA350TMov ºAutor  ³Andre Schwartz      º Data ³  01/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Identifica o tipo da movimentacao retornando                º±±
±±º          ³V-Usuario intercambio                                       º±±
±±º          ³T-Seguro de vida                                            º±±
±±º          ³R-Beneficio familia                                         º±±
±±º          ³G-Franquia                                                  º±±
±±º          ³H-Aero Medico                                               º±±
±±º          ³X-Remissao                                                  º±±
±±º          ³Z-Garantia Funeral                                          º±±
±±º          ³N-Farmacia                                                  º±±
±±º          ³E-Plano Pago                                                º±±
±±º          ³C-Ambulancia                                                º±±
±±º          ³I-Coracao/p1                                                º±±
±±º          ³Q-PRotecao familiar                                         º±±
±±º          ³J-Reservado para acordos regionais                          º±±
±±º          ³0(zero)-Reservado para acordos regionais                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 -  SIGAPLS                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UA350TMov()
Local cRet := ""

If BBT->BBT_CODOPE <> BBT->BBT_OPEDES
	cRet := "V"
Else
	cRet := Posicione("BF4",1,xFilial("BF4")+TMP->BA1_CODINT+TMP->BA1_CODEMP+TMP->BA1_MATRIC+TMP->BA1_TIPREG,"BF4_CLAOPC")
End If

Return(cRet)


/*
Function PlsA200Dbg()
Static nCont := 0
nCont++
conout("registro "+Str(nCont,10))
Return

*/
