#include "rwmake.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CEAEST09   ³ Autor ³ Marion              ³ Data ³ 10/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao das etiquetas da CEA                             ³±±
±±³          ³ Baseado no Etiqprdc.prw                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SigaEst - CEA       	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Marion       ³09/08/06³ Qtd de etiquetas -> 2 T.acabada e 1 T.basica ³±±
±±³  Marion       ³23/08/06³ Impressao do PPIM                            ³±±
±±³  Marion       ³29/08/06³ Ajuste layout para aumentar Codigo de Barras ³±±
±±³  Alberto      ³09/08/07³ Tratamento da linha 3 producao Manaus        ³±±
±±³  Marion       ³26/09/07³ Qtd.etiq -> 3 T.acabada  2 Sucata/Tpbasica   ³±±
±±³  Luiz Cesar   ³11/03/10³ Configuracao cadastro de linhas              ³±±
±±³  Fernando     ³20/09/10³ Alt. texto cabec. e  incl. de logo SUFRAMA   ³±±
±±³  Cristiane    ³16/08/12³ Aumentei o campo descricao. Chamado 250110   ³±±
±±³  Fernando     ³07/11/12³ Alteracao da localizacao do logo. Ch 256325  ³±±
±±³  Alex Borges  ³18/01/17³ Chamado 359547. Projeto A005/17. Ajuste de   ³±±
±±³  Alex Borges  ³18/01/17³ Chamado 359547. Projeto A005/17. Ajuste de   ³±±
±±³               ³        ³ qtd tampa por BAG.                           ³±±
±±³Luiz Cesar     ³20/12/17³CHAMADO: 371895 - Projeto Producao Data       ³±±
±±³               ³		   ³Informada.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function CEAEST09(nQtde)
Local cData
Local cTime      := U_RETTIME()     //left(time(),5
Local cTurno     := mv_par02
Local cOP        := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
Local cLinha     := AllTrim(SC2->C2_CLINHA)
Local cTamanho   := SB1->B1_TAMANHO
Local cProduto   := SC2->C2_PRODUTO
Local cNumDes    := SB1->B1_CVINR
Local nTotLatas  := nQtde
Local aDadosEti  := {cProduto,nTotLatas,__cUserId,NIL,NIL,NIL,NIL,NIL,NIL,SC2->C2_LOCAL,cOP,nil}
Local cNumEti    := CBGrvEti("01",aDadosEti)
Local cCodBar    := cNumEti
Local cSequencial:= ""
Local lRetrabalho := .F.
Local cCRWLin := ""
Local cCRW_SN := ""
Local cCRWSeqA := ""
Local cCRWSeqB := ""
*--------------------------------------------*
* Alterado por Alberto em 09/08/07                *
*--------------------------------------------*
Local cCRWSeqC := ""
*--------------------------------------------*
Local cCRWSeq := ""
Local cCRWDesc := ""
Local cCRWStr := ""
Local ni := 0
Local ni2 := 0
Local nCRWi := 0
Local nCRWi2 := 0
Local _dDtIni := ctod("00/00/00")
Local _nHoraIni := Transform(U_RETTIME(),"99:99")
Private lLogo := .F.
//Alex Borges - 18/01/17 - Chamado 359547
//Private nQTDEPAL := GETMV("MV_CCQTPAL")
//Private nQTDECAM := nTotLatas*1000/nQTDEPAL
Private nQTDEPAL := 0
Private nQTDECAM := 0

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1") + SC2->C2_PRODUTO)

//Alex Borges - 18/01/17 - Chamado 359547
If SB1->B1_A_TPBAG > 0
	nQTDEPAL := SB1->B1_A_TPBAG
Else
	nQTDEPAL := GETMV("MV_CCQTPAL")
EndIf
nQTDECAM := nTotLatas*1000/nQTDEPAL

If Substr(SB1->B1_GRUPO,1,2) == "TB" //Tramento de Tampa Basica
	@ 150,10 to 250,280 DIALOG JanelaTB TITLE "Informacoes Tampa Basica"
	@ 012,010 SAY "Data Inicial     "
	@ 022,010 SAY "Hora Inicial     "
	@ 012,070 GET _dDtIni Picture "!@" Valid !Empty(_dDtIni)
	@ 022,070 GET _nHoraIni Picture "99:99" Valid ValidHora(_nHoraIni)
	@ 32,100 BMPBUTTON TYPE 1 ACTION Close(JanelaTB)
	ACTIVATE DIALOG JanelaTB CENTERED
Endif                                        

If OPRet(cOP)
	U_CRCGrPA1(cOP,{cNumEti})
	lRetrabalho := .T.
EndIf

// Luiz Cesar - 11/03/2010 - busca cadastro de linha
PBH->(dbsetorder(1))
PBH->(dbseek( xFilial("PBH")+cLinha ))
cCrwLin := PBH->PBH_A_TLIN

cCRW_SN  := GetMV("MV_CRWSEQ")

If cTime > "06:00"	
	If cCRW_SN == "N"
		// Luiz Cesar - 11/03/2010 - Substituida gravacao de sequencia
		_cxFilial := xfilial("PBH")
		PBH->(dbsetorder(1))
		PBH->(dbseek(_cxFilial))
		While !PBH->(eof()) .and. _cxFilial=PBH->PBH_FILIAL
			if PBH->(Reclock("PBH",.F.))
				if PBH->PBH_A_COD="1"
					PBH->PBH_A_SEQ := "000"
				else
					PBH->PBH_A_SEQ := "500"
				endif
				MsUnlock()
			endif
			PBH->(dbskip())
		End
		
		cCRW_SN := GetMV("MV_CRWSEQ")
		If RecLock("SX6",.f.)
			SX6->X6_CONTEUDO := "S"
			MsUnLock()
		EndIf		
	EndIf	
EndIf

If cTime > "00:00" .and. cTime < "06:00" .and. cCRW_SN == "S"
	
	cCRWSeq := GetMV("MV_CRWSEQ")
	If RecLock("SX6",.f.)
		SX6->X6_CONTEUDO := "N"
		MsUnLock()
	EndIf	
EndIf

PBH->(dbsetorder(1))
IF PBH->(dbseek( xFilial("PBH")+cLinha ))	
	cCRWSeqA := PBH->PBH_A_SEQ
	cCRWSeqA := StrZero(Int(Val(cCRWSeqA)+1),3)
	If RecLock("PBH",.f.)
		PBH->PBH_A_SEQ := cCRWSeqA
		MsUnLock()
	EndIf	
EndIf

RecLock("CB0",.f.)            

// Luiz Cesar - 20/12/17 - CHAMADO: 371895 - Projeto Producao Data 
_cDtOri := U_RetData()
CB0->CB0_DTNASC := _cDtOri   
// Luiz Cesar - 20/12/17 - CHAMADO: 371895 - Projeto Producao Data 
CB0->CB0_A_ORIG := _cDtOri
// Luiz Cesar - 11/03/2010 - Configuracao cadastro de linhas
CB0->CB0_CRWSEQ := cCRWLin+cCRWSeqA
CB0->CB0_CLINHA := cLinha
CB0->CB0_CTURNO := cTurno
CB0->CB0_TM     := cTM
CB0->CB0_CRWHOR := cTime
// Luiz Cesar - 20/12/17 - CHAMADO: 371895 - Projeto Producao Data 
CB0->CB0_A_HRO  := cTime
MsUnlock()
//cData := Dtoc(CB0->CB0_DTNASC)
cData := Dtoc(CB0->CB0_A_ORIG)


For ni := 1 to 30
	ni2 := 30 - ni
	If !Empty(SubStr(SB1->B1_DESC,ni2,1))
		nCRWi := ni
		Exit
	Endif
Next
For ni := 1 to nCRWi
	cCRWStr := cCRWStr + "."
Next

nHdll := fOpenPort("COM1", "9600,E,8,2", 2)

If !lLogo
	cLogo  := MemoRead("LOGOCBV.DGI")
	fwrite(nHdll, "^FO010,0980^FD" + cLogo + "^FS")	
	Inkey(.10)
	lLogo := .t.
Endif

*----------------------------------*
* Alterado por Marion em 09/08/06 *
*----------------------------------*
If Substr(SB1->B1_GRUPO,1,2) $ "TB/SC"
	*------------------------------*
	* Alterado por Marion em 26/09/07 *
	*------------------------------*
	//fwrite(nHdll,"^XA^PQ1^LH0,0^FS")
	fwrite(nHdll,"^XA^PQ2^LH0,0^FS")
Else
	//fwrite(nHdll,"^XA^PQ2^LH0,0^FS")
	fwrite(nHdll,"^XA^PQ3^LH0,0^FS")  //PQ1 = 1 etiqueta PQ2 = 2 etiquetas PQ3 = 3 etiquetas
	*------------------------------*
Endif
*----------------------------------*
 
*--------------------------------------*
* Alterado por Fernando Avelar em 20/09/10 *
*--------------------------------------*
fwrite(nHdll,"^FO37,500^ADB,35,14^FDCROWN EMBALAGENS METALICAS DA AMAZONIA S/A^FS")
//fwrite(nHdll,"^FO37,420^ADB,36,20^FDCROWN EMBALAGENS DA AMAZONIA LTDA^FS")
*--------------------------------------*

fwrite(nHdll,"^FO97,450^ADB,18,10^FDRUA JUTAI, 405-DI MARECHAL HUMBERTO CASTELO BRANCO^FS")
fwrite(nHdll,"^FO133,500^ADB,18,10^FDCEP: 69075-130 - MANAUS - AM - BRASIL^FS")

*----------------------------------*
* Alterado por Marion em 29/08/06 *
*----------------------------------*
fwrite(nHdll,"^FO37,65^AGB,300,120^FD"+StrZero(Month(CB0->CB0_DTNASC),2)+"^FS")
*----------------------------------*

fwrite(nHdll,"^FO169,450^ADB,18,10^FDFONE: (92) 2126-4950 - FAX: (92) 2126-4957  ^FS")
fwrite(nHdll,"^FO209,741^ADB,36,20^FD"+CTURNO+"^FS")
fwrite(nHdll,"^FO80,1075^XGlogocbv,1,1^FS")

*-------------------------------------*
* Alterado por Fernando Avelar em 20/09/10 * 
* Alterado por Fernando Avelar em 07/11/12 *
*-------------------------------------*
//fwrite(nHdll,"^FO520,437^XGsuframa,1,1^FS")
fwrite(nHdll,"^FO425,437^XGsuframa,1,1^FS")
*-------------------------------------*

fwrite(nHdll,"^FO219,1170^ADB,18,10^FDDATA:^FS")
fwrite(nHdll,"^FO213,935^ADB,36,22^FD"+STRZERO(DAY(CB0->CB0_DTNASC),2)+"/"+STRZERO(MONTH(CB0->CB0_DTNASC),2)+"/"+STRZERO(YEAR(CB0->CB0_DTNASC),4)+"^FS")
fwrite(nHdll,"^FO266,1170^ADB,18,10^FDHORA:^FS")
fwrite(nHdll,"^FO260,980^ADB,36,22^FD"+cTime+"^FS")
fwrite(nHdll,"^FO201,893^GB109,1,3^FS")
fwrite(nHdll,"^FO201,633^GB109,1,3^FS")
fwrite(nHdll,"^FO265,565^ADB,36,20^FD"+CLINHA+"^FS")
fwrite(nHdll,"^FO213,565^ADB,18,10^FDLINHA^FS")
fwrite(nHdll,"^FO201,529^GB109,1,3^FS")
fwrite(nHdll,"^FO309,401^GB1,829,3^FS")
fwrite(nHdll,"^FO213,437^ADB,18,10^FDTAMANHO^FS")
fwrite(nHdll,"^FO265,441^ADB,36,20^FD202^FS")
fwrite(nHdll,"^FO261,666^ADB,54,20^FDOP "+SUBSTR(cOP,1,6)+"^FS")

*----------------------------------*
* Alterado por Marion em 29/08/06 *
*----------------------------------*
fwrite(nHdll,"^FO321,270^ADB,18,10^FDSEQUENCIAL^FS")
*----------------------------------*

fwrite(nHdll,"^FO309,893^GB109,1,3^FS")
fwrite(nHdll,"^FO321,740^ADB,18,10^FDCOD. PRODUTO^FS")
fwrite(nHdll,"^FO1,1^GB799,1237,7^FS") //Linha Vertical
fwrite(nHdll,"^FO1,401^GB619,1,3^FS")  //Linha Vertical
fwrite(nHdll,"^FO213,833^ADB,18,10^FDTURNO^FS")
fwrite(nHdll,"^FO349,343^ADB,72,30^FD"+cProduto+"^FS")
fwrite(nHdll,"^FO513,405^GB1,825,3^FS")

*----------------------------------*
* Alterado por Marion em 29/08/06 *
*----------------------------------*
fwrite(nHdll,"^FO349,50^ADB,72,30^FD"+CB0->CB0_CRWSEQ+"^FS")
*----------------------------------*

fwrite(nHdll,"^FO417,405^GB1,825,3^FS")
fwrite(nHdll,"^FO525,1105^ADB,18,10^FH^FDDESCRI_80AO^FS")
fwrite(nHdll,"^FO617,405^GB1,825,3^FS")
*------------------------------------*
* Alterado por Cristiane em 16/08/12 *
*------------------------------------* 
//fwrite(nHdll,"^FO546,600^ADB,35,14^FD"+Subs(SB1->B1_DESC,1,50)+"^FS")
fwrite(nHdll,"^FO546,395^ADB,35,14^FD"+Subs(SB1->B1_DESC,1,67)+"^FS")
*------------------------------------*

*-----------------------------------------------------*
* Alterado por Marion em 23/08/06 - Impressao do PPIM *
*-----------------------------------------------------*
fwrite(nHdll,"^FO583,745^ADB,35,14^FDPRODUZIDO NO POLO INDUSTRIAL DE MANAUS^FS")
*----------------------------------------------------*

fwrite(nHdll,"^FO320,1080^ADB,18,10^FDNR. ETIQUETA^FS")
fwrite(nHdll,"^FO349,800^ADB,72,30^FD"+cNumEti+"^FS")

If Substr(SB1->B1_GRUPO,1,2) == "TB"
	fwrite(nHdll,"^FO405,892^GB109,1,3^FS")
	fwrite(nHdll,"^FO429,1070^ADB,18,10^FDDATA INICIAL^FS")
	fwrite(nHdll,"^FO429,730^ADB,18,10^FDHORA INICIAL^FS")
	fwrite(nHdll,"^FO458,935^ADB,36,22^FD"+STRZERO(DAY(_dDtIni),2)+"/"+STRZERO(MONTH(_dDtIni),2)+"/"+STRZERO(YEAR(_dDtIni),4)+"^FS")
	fwrite(nHdll,"^FO458,696^ADB,36,22^FD"+_nHoraIni+"^FS")
Else
	fwrite(nHdll,"^FO429,1180^ADB,18,10^FDOBS^FS")
Endif

If cTM == "004"
	fwrite(nHdll,"^FO490,1180^ADB,18,10^FD---^FS")
Endif

fwrite(nHdll,"^FO309,9^GB1,393,3^FS") //Linha Horizontal
fwrite(nHdll,"^FO417,9^GB1,393,3^FS") //Linha Horizontal
fwrite(nHdll,"^FO617,9^GB1,393,3^FS")
fwrite(nHdll,"^FO201,402^GB1,829,3^FS")

*----------------------------------*
* Alterado por Marion em 29/08/06 *
*----------------------------------*
fwrite(nHdll,"^FO620,200^BY9,2.0,90^BCB,180,N,N^FD"+ALLTRIM(cNumEti)+"^FS")  //Codigo de Barras
*----------------------------------*

fwrite(nHdll,"^FO436,45^ADB,54,20^FD"+Trans(nTotLatas,"@Ke 9999.999")+"^FS")

If Substr(SB1->B1_GRUPO,1,2) == "SC" //Tramento de Sucata
	
	*----------------------------------*
	* Alterado por Marion em 29/08/06 *
	*----------------------------------*
	fwrite(nHdll,"^FO429,280^ADB,18,10^FDPESO KG^FS")
	*----------------------------------*
	
ElseIf Substr(SB1->B1_GRUPO,1,2) == "TB" //Tramento de Tamapa Basica
	
	*----------------------------------*
	* Alterado por Marion em 29/08/06 *
	*----------------------------------*
	fwrite(nHdll,"^FO429,280^ADB,18,10^FDQTD SHELLS^FS")
	fwrite(nHdll,"^FO525,280^ADB,18,10^FDPESO LIQ.^FS")
	fwrite(nHdll,"^FO546,49^ADB,54,20^FD"+Trans(((nTotLatas*1000)*(SB1->B1_PESO/1000)),"@Ke 9999")+"^FS")
	*----------------------------------*
	
Else
	
	*----------------------------------*
	* Alterado por Marion em 29/08/06 *
	*----------------------------------*
	fwrite(nHdll,"^FO490,280^ADB,18,10^FDENDS/SACO^FS")
	fwrite(nHdll,"^FO545,280^ADB,18,10^FD QTD. SACOS^FS")
	fwrite(nHdll,"^FO429,280^ADB,18,10^FDQTD. ENDS^FS")
	fwrite(nHdll,"^FO490,49^ADB,54,20^FD"+Trans(nQTDEPAL,"@Ke 999")+"^FS")
	fwrite(nHdll,"^FO545,49^ADB,54,20^FD"+Trans(nQTDECAM,"@Ke 999")+"^FS")
	*----------------------------------*
	
Endif

fwrite(nHdll,"^MCY^FS")
fwrite(nHdll,"^XZ")

ms_Flush()
FClose(nHdll)

Return

Static Function OPRet(cOP)
PA1->(dbSetOrder(1))
Return PA1->(dbSeek(xFilial()+cOP))

Static Function VALIDHORA(_hora)
If SUBSTR(_hora,1,2) > "23" .OR. SUBSTR(_hora,1,2) < "00"
	Alert ("Hora Invalida!!")
	Return .F.
ElseIf SUBSTR(_hora,4,2) > "59" .OR. SUBSTR(_hora,4,2) < "00"
	Alert ("Hora Invalida!!")
	Return .F.
Else
	Return(.t.)
EndIf
Return