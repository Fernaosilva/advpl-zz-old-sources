#Include "OFIPR090.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OFIPR090 º Autor ³ Andre Luis Almeida º Data ³  27/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do Valor/Qtde   ABC CUSTO ESTOQUE                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MIL                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIPR090

//Local oReport
Private cPerg        := "OFP090"
                    
//If FindFunction("TRepInUse") .And. TRepInUse()
//	pergunte(cPerg,.F.)
//   oReport := ReportDef()
//   oReport:PrintDialog()
//Else
//   Return OFR090R3() // Executa versão anterior do fonte
OFR090R3() // Executa versão anterior do fonte
//EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef³ Autor ³ ANDRE                 ³ Data ³ 23/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio usando o TReport                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Oficina                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*Static Function ReportDef()

Local oReport 
Local oSection1 
Local oSection2 
Local oCell

oReport := TReport():New("OFIOR090",OemToAnsi(STR0010),"OFP090",{|oReport| OFIR090IMP(,,,oReport,oSection1,oSection2,.T.)}) //Controle de Vendas Perdidas

oSection1 := TRSection():New(oReport,OemToAnsi(STR0011),{})//Secao 1
oSection1:lReadOnly := .T.

TRCell():New(oSection1,STR0012,,STR0013,"@!",65,,{|| STR0009 })//TITULO #  T  O  T  A  L     G  E  R  A  L 

TRCell():New(oSection1,STR0014,,".  "+STR0017,"@E 999,999,999.99",14,,{|| nVT })			//TOTAL1 # VALOR TOTAL
TRCell():New(oSection1,STR0015,,".             "+STR0018,"@E 999,999,999.99",24,,{|| nV1 })	//TOTAL2 # DISPONIVEL
TRCell():New(oSection1,STR0016,,".           "+STR0019,"@E 999,999,999.99",22,,{|| nV2 })	//TOTAL3 # NAO-DISPON

oSection2 := TRSection():New(oReport,OemToAnsi(STR0020),{"TMP"})//"Secao 2"
oSection2:lReadOnly := .T.

TRCell():New(oSection2,"TRB_GRUPO" ,"TRB",STR0021,"@!",TamSx3("B1_GRUPO")[1])	//Grupo
TRCell():New(oSection2,"TRB_CODITE","TRB",STR0022,"@!",TamSx3("B1_CODITE")[1])	//Cod Item
TRCell():New(oSection2,"TRB_DESC"  ,"TRB",STR0023,"@!",TamSx3("B1_DESC")[1])	//Descricao
TRCell():New(oSection2,"TRB_VALORT","TRB",STR0024,"@E 999999,999.99",13)		//Valor Total
TRCell():New(oSection2,"TRB_QTDET" ,"TRB",STR0025,"@E 999,999",7)				//Qtde
TRCell():New(oSection2,"TRB_VALOR1","TRB",STR0026,"@E 999999,999.99",13)		//Disponivel
TRCell():New(oSection2,"TRB_QTDE1" ,"TRB",STR0025,"@E 999,999",7)				//Qtde
TRCell():New(oSection2,"TRB_VALOR2","TRB",STR0027,"@E 999999,999.99",13)		//Nao-Disponivel
TRCell():New(oSection2,"TRB_QTDE2" ,"TRB",STR0025,"@E 999,999",7)				//Qtde
TRCell():New(oSection2,"ACUMULADO" ,     ,STR0028,"@!",6,,{|| Transform(If(((nAcumulado/nVT)*100)>100,100,((nAcumulado/nVT)*100)),"@E 999.99") + "%" })//ACUMUL

//TRPosition():New(oSection1,"VO7",1,{|| xFilial("VO7")+VO6->VO6_CODMAR+VO6->VO6_CODSER+VO6->VO6_MODVEI+VO6->VO6_SEGMOD })
//TRPosition():New(oSection1,"VVX",1,{|| xFilial("VVX")+VO7->VO7_CODMAR+VO7->VO7_SEGMOD })
//TRPosition():New(oSection1,"VOS",1,{|| xFilial("VOS")+VO6->VO6_CODMAR+VO6->VO6_GRUSER })

Return oReport
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFR090R3  ºAutor  ³Fabio               º Data ³  06/20/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFR090R3()

cDesc1    := STR0001
cDesc2    := ""
cDesc3    := ""
cAlias    := "SB2"
aRegistros:= {}
nLin      := 0
aPag      := 1
nIte      := 1
aReturn   := { OemToAnsi(STR0002), 1,OemToAnsi(STR0003), 2, 2, 1, "",1 }
cTamanho  := "M"           	// P/M/G
Limite    := 132           	// 80/132/220
aOrdem    := {}           	// Ordem do Relatorio
cTitulo   := STR0004
cNomeProg := "OFIPR090"
cNomeRel  := "OFIPR090"
nLastKey  := 0
nCaracter := 15
cabec1    := ""
cabec2    := ""
cPerg     := "OFP090"   

ValidPerg()

cNomeRel:=SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,cTamanho)
If nLastKey == 27
   Return
EndIf     
PERGUNTE("OFP090",.f.)
                        
SetDefault(aReturn,cAlias)
RptStatus( { |lEnd| OFIR090IMP(@lEnd,cNomeRel,cAlias) } , cTitulo )

If aReturn[5] == 1
   OurSpool( cNomeRel )
EndIf

MS_Flush()
Return
           
Static Function OFIR090IMP(lEnd,wNRel,cAlias,oReport,oSection1,oSection2,lReport)
                  
Private cbTxt    := Space(10)
Private cbCont   := 0
Private cString  := "SB2"
Private Li       := 132
Private m_Pag    := 1
Private aAlmox   := {}
Private aTotal   := {}
Private aVetCampos:={}

lReport := If(ValType(lReport)=="U",.f.,.t.)

If !lReport

	Set Printer to &cNomeRel
	Set Printer On
	Set Device  to Printer

	If !Empty(MV_PAR01)
		cTitulo += STR0005 + Alltrim(MV_PAR01)
	Else
		cTitulo += STR0005 + "00 a 99"
	EndIf 

EndIf 
nTamVal := 14
nTamQTD := 14
cabecT := STR0006
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("B2_VATU1")
   nTamVal := SX3->X3_TAMANHO
EndIf	
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("B2_QATU")
   nTamQTD := SX3->X3_TAMANHO
EndIf	

///////////////////////////////////////////////////////////////////////////
//         C r i a     A r q u i v o    d e    T r a b a l h o           //
///////////////////////////////////////////////////////////////////////////
 aadd(aVetCampos,{ "TRB_GRUPO"  , "C" , 4 , 0 })  //  Grupo da Peca      //
 aadd(aVetCampos,{ "TRB_CODITE" , "C" ,27 , 0 })  //  Codigo da Peca     //
 aadd(aVetCampos,{ "TRB_DESC"   , "C" ,30 , 0 })  //  Descricao Peca     //
 aadd(aVetCampos,{ "TRB_VALORT" , "N" ,nTamVal , 2 })  //  Valor SB2 TOTAL    //
 aadd(aVetCampos,{ "TRB_QTDET"  , "N" ,nTamQTD , 0 })  //  Qtde SB2 TOTAL     //
 aadd(aVetCampos,{ "TRB_VALOR1" , "N" ,nTamVal , 2 })  //  Valor SB2 LOC<=50  //
 aadd(aVetCampos,{ "TRB_QTDE1"  , "N" ,nTamQTD , 0 })  //  Qtde SB2 LOC<=50   //
 aadd(aVetCampos,{ "TRB_VALOR2" , "N" ,nTamVal , 2 })  //  Valor SB2 LOC>50   //
 aadd(aVetCampos,{ "TRB_QTDE2"  , "N" ,nTamQTD , 0 })  //  Qtde SB2 LOC>50    //
///////////////////////////////////////////////////////////////////////////
      
cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", Nil, .F. )
DbSelectArea("TRB")                

cArqInd1 := CriaTrab(NIL, .F.)
cChave := "10000000-TRB->TRB_VALORT"

IndRegua("TRB",cArqInd1,cChave,,,OemToAnsi(STR0007))

DbSelectArea("SB2")
DbSetOrder(1)
DbSeek( xFilial("SB2") )    

If !lReport
	SetRegua(RecCount())
Else
	oReport:SetMeter(SB2->(LastRec()))
EndIf	

cCod  := SB2->B2_COD

nVT:= 0
nV1:= 0
nV2:= 0

nValorT:= 0
nQtdeT := 0

nValor1:= 0
nQtde1 := 0

nValor2:= 0
nQtde2 := 0

Do While !Eof() .And. SB2->B2_FILIAL == xFilial("SB2")

	If !lReport
		IncRegua()   
	EndIf
	
	If SB2->B2_LOCAL > "99" .or.  SB2->B2_LOCAL < "00"
		DbSelectArea("SB2")
		DbSkip()
		Loop
	EndIf
	If !Empty(MV_PAR01)
		If !(SB2->B2_LOCAL $ MV_PAR01 )
			DbSelectArea("SB2")
			DbSkip()
			Loop
		EndIf
	EndIf
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek( xFilial("SB1") + SB2->B2_COD )
    if !Empty(MV_PAR02+MV_PAR03)
       if SB1->B1_TIPO < MV_PAR02 .or. SB1->B1_TIPO > MV_PAR03
		  DbSelectArea("SB2")
		  DbSkip()
		  Loop
       Endif
    Endif
    if !Empty(MV_PAR04+MV_PAR05)
       if SB1->B1_GRUPO < MV_PAR04 .or. SB1->B1_GRUPO > MV_PAR05
		  DbSelectArea("SB2")
		  DbSkip()
		  Loop
       Endif
    Endif
    if !Empty(MV_PAR06+MV_PAR07)
       if SB1->B1_CODITE < MV_PAR06 .or. SB1->B1_CODITE > MV_PAR07
		  DbSelectArea("SB2")
		  DbSkip()
		  Loop
       Endif
    Endif
    
	If cCod # SB2->B2_COD
		If nValorT > 0
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek( xFilial("SB1") + cCod )
			DbSelectArea("TRB")
			RecLock("TRB",.t.)
			   TRB->TRB_GRUPO  := SB1->B1_GRUPO 
			  	TRB->TRB_CODITE := SB1->B1_CODITE 
			   TRB->TRB_DESC   := SB1->B1_DESC
			   TRB->TRB_VALORT := nValorT
			   TRB->TRB_QTDET  := nQtdeT
			   TRB->TRB_VALOR1 := nValor1
			   TRB->TRB_QTDE1  := nQtde1
			   TRB->TRB_VALOR2 := nValor2
			   TRB->TRB_QTDE2  := nQtde2
			MsUnlock()
      EndIf
		nValorT:= 0
		nQtdeT := 0
		nValor1:= 0
		nQtde1 := 0
		nValor2:= 0
		nQtde2 := 0
		cCod := SB2->B2_COD
	EndIf

	nVT += SB2->B2_VATU1
	nValorT+= SB2->B2_VATU1
	nQtdeT += SB2->B2_QATU
   If SB2->B2_LOCAL <= "50"
		nV1 += SB2->B2_VATU1
		nValor1+= SB2->B2_VATU1
		nQtde1 += SB2->B2_QATU
	Else
		nV2 += SB2->B2_VATU1
		nValor2+= SB2->B2_VATU1
		nQtde2 += SB2->B2_QATU   
  	EndIf
   
   DbSelectArea("SB2")  
   DbSkip()
Enddo

/////////////////////////////////////
//  U L T I M A   P E C A   S B 2  //
/////////////////////////////////////
DbSelectArea("SB1")
DbSetOrder(1)
DbSeek( xFilial("SB1") + cCod )

DbSelectArea("TRB")
RecLock("TRB",.t.)
   TRB->TRB_GRUPO  := SB1->B1_GRUPO 
   TRB->TRB_CODITE := SB1->B1_CODITE
   TRB->TRB_DESC   := SB1->B1_DESC
   TRB->TRB_VALORT := nValorT
   TRB->TRB_QTDET  := nQtdeT
   TRB->TRB_VALOR1 := nValor1
   TRB->TRB_QTDE1  := nQtde1
   TRB->TRB_VALOR2 := nValor2
   TRB->TRB_QTDE2  := nQtde2
MsUnlock()
/////////////////////////////////////

nAcumulado := 0

If !lReport

	nLin := cabec(ctitulo,cabec1,cabec2,cNomeProg,cTamanho,nCaracter) + 1      
	
	@ nLin++ , 13 psay STR0008
	@ nLin++ , 13 psay STR0009 + Transform(nVT,"@E 999,999,999.99") + space(6) ;
								+ Transform(nV1,"@E 999,999,999.99") + space(6) ;
								+ Transform(nV2,"@E 999,999,999.99") 

Else

   oReport:IncMeter()
	
	If oReport:Cancel()
		Return
	EndIf
		    
// If oReport:PageBreak()
//		oSection1:PrintHeader()
		oReport:Section(1):Init()
		oReport:Section(1):PrintLine()
//	EndIf

EndIf

If ( ( nVT + nV1 + nV2 ) > 0 )

	If !lReport
		nLin++
		nLin++
		@ nLin++ , 00 psay cabecT
		nLin++
	EndIf
	
	DbSelectArea("TRB")
	DbGoTop()
	Do While !Eof()

		If !lReport
		
			   If nLin >= 60
					nLin := cabec(ctitulo,cabec1,cabec2,cNomeProg,cTamanho,nCaracter) + 1      
					@ nLin++ , 00 psay cabecT
					nLin++
			   EndIf
			   nAcumulado += TRB->TRB_VALORT
			  	@ nLin++ , 00 psay TRB->TRB_GRUPO + " " + TRB->TRB_CODITE + " " + left(TRB->TRB_DESC,30) ;
		 					+ Transform(TRB->TRB_VALORT,"@E 999999,999.99") + Transform(TRB->TRB_QTDET,"@E 999,999") ;
							+ Transform(TRB->TRB_VALOR1,"@E 999999,999.99") + Transform(TRB->TRB_QTDE1,"@E 999,999") ;
		   				+ Transform(TRB->TRB_VALOR2,"@E 999999,999.99") + Transform(TRB->TRB_QTDE2,"@E 999,999") ;
		   				+ "  " + Transform(If(((nAcumulado/nVT)*100)>100,100,((nAcumulado/nVT)*100)),"@E 999.99") + "%"

		Else	
	       
		   oReport:IncMeter()
		
			If oReport:Cancel()
				Exit
			EndIf
			    
	//		If oReport:PageBreak()
	//			oSection2:PrintHeader()
				oReport:Section(2):Init()
				oReport:Section(2):PrintLine()
	//		EndIf
	
		EndIf
		
      DbSelectArea("TRB")
      DbSkip()
      
   EndDo
EndIf

DbSelectArea("TRB")
TRB->(DbCloseArea())
&& Apaga Arquivo de Trabalho
#IFNDEF TOP
   If File(cArqTra+".dbf")
      fErase(cArqTra+".dbf")
   Endif
#ENDIF

If !lReport
	Set Printer to
	Set Device  to Screen
Else

	oSection1:Finish()
	oSection2:Finish()
	
EndIf

Return

Static Function ValidPerg     

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
if dbSeek("OFP090    01")
   if !Empty(SX1->X1_VALID)
      RecLock("SX1",.f.)
      SX1->X1_VALID := ""
      MsUnlock()         
   Endif
Endif            

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg, Len(SX1->X1_GRUPO) )

aAdd(aRegs,{cPerg,"02","Tipo De      ","","","mv_ch2","C", 02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","02",""})
aAdd(aRegs,{cPerg,"03","Tipo Ate     ","","","mv_ch3","C", 02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","02",""})
Aadd(aRegs,{cPerg,"04","Grupo De     ","","","mv_ch4","C", 04,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
Aadd(aRegs,{cPerg,"05","Grupo Ate    ","","","mv_ch5","C", 04,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
Aadd(aRegs,{cPerg,"06","Cod Item De  ","","","mv_ch4","C", 27,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
Aadd(aRegs,{cPerg,"07","Cod Item Ate ","","","mv_ch5","C", 27,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})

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


