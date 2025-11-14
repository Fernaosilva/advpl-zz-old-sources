#INCLUDE "ImprGan.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprRetGan³ Autor ³ Fernando Machima      ³ Data ³ 17-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de impressao das retencoes de Ganancias             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP(Loc. Argentina)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ImprRetGan()

Local cTitulo  := STR0001 //"Impressao de Retencao de Ganancias"
Local cNomeProg:= "IMPRGN"
Local cPerg    := "IMPRGN"
Local cIndTmp
Local cFiltro  := ""
Local Tamanho  := "G"
Local aPerg    := {}

Private nIndex

Aadd(aPerg,{cPerg,"01","De Ordem de Pago   ?","De Orden de Pago   ?","From Payment Order ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Ate Ordem de Pago  ?","Hasta Orden de Pago?","To Payment Order   ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01			//"De Ordem de Pago   ?"                ³
//³ mv_par02			//"Ate Ordem de Pago  ?"                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas Selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel:= SetPrint("IMPRGN",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

cFiltro := 'FE_TIPO == "1" .And. FE_ORDPAGO >= "'+mv_par01+'" .And. FE_ORDPAGO <= "'+mv_par02+'"'
cIndTmp	:=	CriaTrab(Nil,.F.)
IndRegua("SFE",cIndTmp,"FE_ORDPAGO",,cFiltro,OemToAnsi(STR0031))  //"Selecionando registros..."   
nIndex	:=	Retindex("SFE")	
#IFNDEF TOP
	DBSetIndex(cIndTmp+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
dbGoTop()	

RptStatus({|lEnd| ImprGanImp(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg)},cTitulo)

EndPrint()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("SFE")
Set Filter To
SFE->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cIndTmp + OrdBagExt())
	Ferase(cIndTmp + OrdBagExt())
EndIf

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImprGanImp³ Autor ³ Fernando Machima      ³ Data ³ 17-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao de retencao de Ganancias                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprGanImp(lEnd,cTitulo,wnRel,Tamanho,cNomeProg)

Local cNomeCNPJ := FieldDic("A1_CGC",SD_FTITLE,"SA1")
Local cCompany  := CompanyInfo("Company")
Local cCNPJComp := CompanyInfo("M0_CNPJ")
Local cEndCob   := CompanyInfo("M0_LC_END")
Local cCEPCob   := CompanyInfo("M0_LC_CEP")
Local cEstCob   := CompanyInfo("M0_LC_EST")                                           
Local cOrdenPg  := ""
Local cFornece  := ""
Local cDtEmis   := ""
Local cPessoa   := ""
Local cNomePessoa 
Local cEnd        
Local cCEP        
Local cCNPJ       
Local cNroCert   
Local cMes       := ""
Local cPictCNPJ  := FieldDic("A1_CGC",SD_FPICTURE,"SA1")
Local cPictVlBase:= FieldDic("FE_VALBASE",SD_FPICTURE,"SFE")
Local nMesOrd
Local nNumReg
Local nIndexAnt
Local nPosConceito
Local nPosBl
Local nPosInfo
Local nSaldo     
Local nRetAnt    
Local nRetAtual 
Local nAcum      
Local nAliq      
Local nMontoGrav 
Local nMinimo    
Local nI
Local nVlrLiq    
Local lCondic   := .F.
Local aInfoRet  := {}	
Local aConceito := {}	

SetRegua(Val(mv_par02)-Val(mv_par01))

While !EOF()
	nMesOrd  := Month(SFE->FE_EMISSAO) 
	cOrdenPg :=	SFE->FE_ORDPAGO
	cFornece :=	SFE->FE_PESSOA
	
    IncRegua()

	dbSelectArea("SFE")
    dbSetOrder(3)    
    nNumReg	 :=	Recno()
	nIndexAnt:=	IndexOrd()
    aInfoRet := {}	
    dbSeek(cFornece)
    If Found()
       While !Eof() .And. FE_PESSOA == cFornece
	      IncRegua()
          If Month(FE_EMISSAO)== nMesOrd .And. FE_ORDPAGO <= cOrdenPg .And. FE_TIPO == "1"
             nPosConceito := Ascan(aInfoRet,{|X| x[1]==FE_CONCEPT})
			 If nPosConceito > 0
                aInfoRet[nPosConceito][2] := FE_NROCERT
			    aInfoRet[nPosConceito][3] := aInfoRet[nPosConceito][3] + FE_VALBASE
				aInfoRet[nPosConceito][4] := aInfoRet[nPosConceito][4] + FE_RETENC
	         Else
			    Aadd( aInfoRet,{FE_CONCEPT,FE_NROCERT,FE_VALBASE,FE_RETENC})
	         Endif
		  EndIf
		  dbSkip()
	   EndDo
	Else
	   dbSetOrder(nIndexAnt)
	   dbGoTo(nNumReg)
	   dbSkip()
	   Loop
	EndIf
	
	If Len(aInfoRet)==0
		dbSetOrder(nIndexAnt)
		dbGoTo(nNumReg)
        Loop
    Endif
   
	dBSelectArea("SFE")
	DbSetOrder(nIndex+1)
	DbSeek(cOrdenPg)
	
	While FE_ORDPAGO == cOrdenPg .And. !EOF()
      
		If FE_RETENC <= 0
			DbSkip()
			Loop
		Endif
		
		DbSelectArea("SFG")
		DbSetOrder(7)
		Dbseek(SFE->FE_CONCEPT)
        lCondic   := .F.
		aConceito := {}
		cConcepto := Trim(FG_CONCEPT)
		While !lCondic
			nPosBl    :=  Iif(Rat(" ",SubStr(cConcepto,1,64))==0,64,Rat(" ",SubStr(cConcepto,1,64)))
			Aadd(aConceito,SubStr(cConcepto,1,nPosBl))
			cConcepto :=  Stuff(cConcepto,1,nPosBl,"")
			If Len(cConcepto) <= 64
				Aadd(aConceito,SubStr(cConcepto,1,Len(cConcepto)))
				lCondic := .T.
			Endif
		Enddo
		nPosInfo   := Ascan(aInfoRet,{|X| X[1]==SFE->FE_CONCEPT})
		If lEnd
		   @ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		   Exit
		Endif
		DbselectArea("SFE")
        nSaldo     := FE_RETENC              //lo que retengo realmente en esta Orden de pago
		nRetAnt    := aInfoRet[nPosInfo][4] - FE_RETENC //Las retencines anteriores
		nRetAtual  := aInfoRet[nPosInfo][4]             //Lo que retengo Mensualmente
		nAcum      := aInfoRet[nPosInfo][3] - FE_VALBASE 
		cPessoa    := FE_PESSOA
		nAliq      := FE_ALIQ
		nMontoGrav := FE_VALBASE
		nMinimo    := FE_DEDUC
		cNroCert   := FE_NROCERT
		cDtEmis    := Dtoc(FE_EMISSAO,'ddmmyy')
		nVlrLiq    := aInfoRet[nPosInfo][3]-nMinimo
		
		cMes := SeekMonth(Substr(cDtEmis,4,2))
		dbselectarea("SA1")
		dbsetOrder(1)
		DbSeek(cPessoa)
		cNomePessoa := Substr(A1_NOME,1,30)
		cEnd        := A1_END
		cCEP        := A1_CEP
		cCNPJ       := A1_CGC
		
		@ 02,000 PSAY Replicate("*",78)
		@ 04,003 PSAY cCompany
		@ 04,045 PSAY cNomeCNPJ+STR0003+ Transform(cCNPJComp,cPictCNPJ) //" Nro : "
		@ 05,003 PSAY cEndCob
		@ 05,045 PSAY cCEPCob+"  -  "+cEstCob
		@ 06,000 PSAY Replicate("-",78)
		@ 07,003 PSAY STR0004 +aInfoRet[nPosInfo][2] //"Certificado Nro : "
		@ 07,040 PSAY STR0005+ cOrdenPg //"Ordem de Pago : "
		@ 07,065 PSAY cDtEmis
		@ 08,000 PSAY Replicate("-",78)
		@ 09,017 PSAY STR0006 //"CERTIFICADO DE RETENCAO DE IMPOSTO DE GANANCIAS"
		@ 10,000 PSAY Replicate("-",78)
		@ 11,003 PSAY STR0007+ cNomePessoa //"Beneficiario : "
		@ 11,050 PSAY cNomeCNPJ
		@ 11,060 PSAY cCNPJ PICTURE cPictCNPJ
		@ 12,003 PSAY STR0008+cEnd+"  "+"("+Trim(cCEP)+")" //"Domicilio : "
		@ 14,003 PSAY STR0009+aConceito[1] //"Conceito : "
		For nI := 2  to Len(aConceito)
			@ 13+nI, 014 PSAY + aConceito[nI]
		Next
		@ 17,003 PSAY STR0010+ cMes //"Periodo : "
		@ 20,003 PSAY STR0011 //"Total Acumulado de pagamentos anteriores (+)---------------> "
		@ 20,061 PSAY nAcum PICTURE cPictVlBase
		@ 21,003 PSAY STR0012 //"Total Gravado nesta operacao (+)-------------------> "
		@ 21,061 PSAY nMontoGrav PICTURE cPictVlBase
		@ 22,003 PSAY STR0013 //"Valor Minimo nao tributavel Mensal (-)-----------------------> "
		@ 22,061 PSAY nMinimo PICTURE cPictVlBase
		@ 24,003 PSAY STR0014 //"Valor liquido sujeito a retencao-----------------------> "
		@ 24,061 PSAY nVlrLiq PICTURE cPictVlBase
		@ 26,003 PSAY STR0015 //"Retencao Atual "
		@ 26,018 PSAY nAliq PICTURE "999.99"
		@ 26,024 PSAY "% (+)-------------------------> "
		@ 26,061 PSAY nRetAtual PICTURE cPictVlBase
		@ 27,003 PSAY STR0016 //"Retencoes Anteriores (-)----------------------------> "
		@ 27,061 PSAY nRetAnt PICTURE cPictVlBase
		@ 29,003 PSAY STR0017 //"Saldo Retencao---------------------------------------> "
		@ 29,061 PSAY nSaldo PICTURE cPictVlBase
		@ 36,003 PSAY STR0018 //"                                   Apoderado/Gerente a cargo "
		@ 38,000 PSAY Replicate("*",78)
		DbselectArea("SFE")
		DbSkip()
	EndDo
	DbselectArea("SFE")
	DbSetOrder(nIndex+1)
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SeekMonth ³ Autor ³ Fernando Machima      ³ Data ³ 17-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca a descricao do mes                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SeekMonth(cMes)

Local cDescMes  := ""

Do Case 
   Case cMes == "01"
      cDescMes  := OemToAnsi(STR0019)  //"Janeiro"
   Case cMes == "02"
      cDescMes  := OemToAnsi(STR0020)  //"Fevereiro"      
   Case cMes == "03"
      cDescMes  := OemToAnsi(STR0021)  //"Marco"      
   Case cMes == "04"
      cDescMes  := OemToAnsi(STR0022)  //"Abril"
   Case cMes == "05"
      cDescMes  := OemToAnsi(STR0023)  //"Maio"      
   Case cMes == "06"
      cDescMes  := OemToAnsi(STR0024)  //"Junho"      
   Case cMes == "07"
      cDescMes  := OemToAnsi(STR0025)  //"Julho"
   Case cMes == "08"
      cDescMes  := OemToAnsi(STR0026)  //"Agosto"      
   Case cMes == "09"
      cDescMes  := OemToAnsi(STR0027)  //"Setembro"      
   Case cMes == "10"
      cDescMes  := OemToAnsi(STR0028)  //"Outubro"
   Case cMes == "11"
      cDescMes  := OemToAnsi(STR0029)  //"Novembro"      
   Case cMes == "12"
      cDescMes  := OemToAnsi(STR0030)  //"Dezembro"            
End Case
   
Return cDescMes