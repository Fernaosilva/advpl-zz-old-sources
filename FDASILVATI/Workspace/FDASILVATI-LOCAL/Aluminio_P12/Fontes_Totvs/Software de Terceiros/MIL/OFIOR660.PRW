#Include "PROTHEUS.CH"       
#Include "OFIOR660.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOR660 ³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Frequencias dos Itens (Demandas)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OFIOR660()

Private cDesc1 := STR0001 //Frequencias dos Itens
Private cDesc2 := ""
Private cDesc3 := ""
Private tamanho:= "M"
Private limite := 132 
Private ncaracter := 15
Private cString:= "SBL"
Private ctitulo:= STR0001 //Frequencias dos Itens
Private cabec1 := ""
Private cabec2 := ""
Private aReturn:= {"",1,"",1,2,1,"",1}  
Private nomeprog:= "OFIOR660"
Private nLastKey:= 0
Private cPerg  := "OFR660"
    
nomeprog := SetPrint(cString,nomeprog,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,,,tamanho)
If nLastKey == 27
	Return
EndIf
PERGUNTE(cPerg,.f.)
SetDefault(aReturn,cString)
RptStatus( { |lEnd| FS_RFREQU(@lEnd,nomeprog,cString) } , cTitulo )
If aReturn[5] == 1
   OurSpool( nomeprog )
EndIf
MS_Flush()
Return

Static Function FS_RFREQU()
Local ni     := 0 
Local nx     := 0
Local aItem  := {}
Local aItens := {}
Local aVetImp := {}
Local aFreq  := {}
Local cAux   := ""
Local cMes   := strzero(month(dDataBase)-1,2)
Local cAno   := strzero(Year(dDataBase),4)
Local aPosMes := {}

aVetCampos := {}

///////////////////////////////////////////////////////////////////////////
//          C r i a     A r q u i v o    d e    T r a b a l h o          //
///////////////////////////////////////////////////////////////////////////
aadd(aVetCampos,{ "CODIGO" , "C" , 21 , 0 })
aadd(aVetCampos,{ "MES1" , "N" , 8 , 0 })  
aadd(aVetCampos,{ "MES2" , "N" , 8 , 0 })  
aadd(aVetCampos,{ "MES3" , "N" , 8 , 0 })   
aadd(aVetCampos,{ "MES4" , "N" , 8 , 0 })   
aadd(aVetCampos,{ "MES5" , "N" , 8 , 0 })   
aadd(aVetCampos,{ "MES6" , "N" , 8 , 0 })   
aadd(aVetCampos,{ "MESMED" , "N" , 8 , 0 })   
///////////////////////////////////////////////////////////////////////////

cArqTra := CriaTrab(aVetCampos, .T.)
DbUseArea( .T.,, cArqTra, "TRB", .F. , .F. )    // 5o.PARAM .F. -> exclusivo

cChave  := "CODIGO"
cDocInd := CriaTrab(NIL, .F.)
DbCreateInd(cDocInd+".IDX",cchave,{ || CODIGO })


cChave2  := "strzero(MESMED,8)+CODIGO"
cDocInd2 := CriaTrab(NIL, .F.)
DbCreateInd(cDocInd2+".IDX",cchave2,{ || strzero(MESMED,8)+CODIGO })

dbsetindex(cDocInd)
dbsetindex(cDocInd2)
dbsetorder(2)

If cMes == "00"
	cMes := "12"
	cAno := strzero(Val(cAno)-1,4)
EndIf                                      
cTitulo := str(MV_PAR01,5)+" "+ STR0002 +" "+cAux+ STR0003 +Transform(dDataBase,"@D")+ STR0004 +left(time(),5)+ STR0005   //maiores #  em # as # hs
aadd(aPosMes,{ cAno+cMes })  
cAux := cMes+cAno
cabec1  := STR0006+" "+cMes+"/"+Right(cAno,2)  //Sequ. Grup Item              Descricao       Locacao Atual Locacao Nova UM  EstAtual 
For nx := 1 to 5
	cMes := strzero(val(cMes)-1,2)
	If cMes == "00"
		cMes := "12"
		cAno := strzero(Val(cAno)-1,4)
	EndIf
	cabec1 += " "+cMes+"/"+Right(cAno,2)
	aadd(aPosMes,{ cAno+cMes })  
Next
cabec1 += STR0007 //Media Freq
//cMes  := left(cAux,2)
//cAno  := right(cAux,4)
dData := Ctod("01/"+cMes+"/"+cAno)
dDatF := Ctod("01/"+strzero(month(dDataBase),2)+"/"+strzero(year(dDataBase),4))-1
cDataFin := Subs(dtos(dDatabase),1,6)
nLin  := 0
m_pag := 1       

nPosMes := 1
cMesAtu := ""
Set Printer to &nomeprog
Set Printer On
Set Device  to Printer
DbSelectArea("SBL")
SetRegua( RecCount() )
DbSetOrder(2)
DbSeek( xFilial("SBL") + cAno + cMes ,.t. )
While !Eof() .and. SBL->BL_FILIAL == xFilial("SBL") .and. SBL->BL_ANO+SBL->BL_MES < cDataFin
	IncRegua()
	If cMesAtu != SBL->BL_ANO+SBL->BL_MES
	   cMesAtu := SBL->BL_ANO+SBL->BL_MES
	   nPosMes := Ascan(aPosMes,{ |x| x[1] == cMesAtu })
	Endif
	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(xFilial("SB1")+SBL->BL_PRODUTO)
	DBSelectArea("TRB")
	if DBSeek(SB1->B1_GRUPO+Left(SB1->B1_CODITE,17))
	   reclock("TRB",.f.)
   	if nPosMes == 1
   		MES1 +=SBL->BL_FREQUEN
	   elseif nPosMes == 2
   		MES2 +=SBL->BL_FREQUEN
   	elseif nPosMes == 3
   		MES3 +=SBL->BL_FREQUEN
	   elseif nPosMes == 4
   		MES4 +=SBL->BL_FREQUEN
   	elseif nPosMes == 5
   		MES5 +=SBL->BL_FREQUEN
	   elseif nPosMes == 6
   		MES6 +=SBL->BL_FREQUEN
   	endif
   	MESMED += SBL->BL_FREQUEN
   	msunlock()
	else
	   reclock("TRB",.t.)
   	if nPosMes == 1
   		MES1 :=SBL->BL_FREQUEN
	   elseif nPosMes == 2
   		MES2 :=SBL->BL_FREQUEN
   	elseif nPosMes == 3
   		MES3 :=SBL->BL_FREQUEN
	   elseif nPosMes == 4
   		MES4 :=SBL->BL_FREQUEN
   	elseif nPosMes == 5
   		MES5 :=SBL->BL_FREQUEN
	   elseif nPosMes == 6
   		MES6 :=SBL->BL_FREQUEN
   	endif
   	MESMED := SBL->BL_FREQUEN
   	CODIGO := SB1->B1_GRUPO+Left(SB1->B1_CODITE,17)
   	msunlock()
	Endif   
   DbSelectArea("SBL")
	DbSkip()        
	
EndDo
DBSelectArea("TRB")
If Mv_Par02 == 1
	DBSetOrder(1)
Endif	

DbSelectArea("SB1")
DbSetOrder(7)

DbSelectArea("SB2")
DbSetOrder(1)

DbSelectArea("SB5")
DbSetOrder(1)

DBSelectArea("TRB")
DBGoBottom()

nLin := 80
ni := 0
while !bof()
	ni++
	If ni > Mv_Par01
		Exit
	Endif
	If nLin >= 58
		nLin := 1
		nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,ncaracter)+1
	EndIf
   DbSelectArea("SB1")
  	DbSeek( xFilial("SB1") + TRB->CODIGO )
	DbSelectArea("SB2")
	DbSeek( xFilial("SB2") + SB1->B1_COD + SB1->B1_LOCPAD )
	DbSelectArea("SB5")
	DbSeek( xFilial("SB5") + SB1->B1_COD )

	@ nLin++,00 psay strzero(ni,5)+" "+TRB->CODIGO+" "+Left(SB1->B1_DESC,15)+" "+FM_PRODSBZ(SB1->B1_COD,"SB5->B5_LOCALIZ")+"___________ "+SB1->B1_UM+" "+Transform(SB2->B2_QATU,"@E 999999.99")+Transform(TRB->MES1,"@E 999999")+Transform(TRB->MES2,"@E 999999")+Transform(TRB->MES3,"@E 999999")+Transform(TRB->MES4,"@E 999999")+Transform(TRB->MES5,"@E 999999")+Transform(TRB->MES6,"@E 999999") + Transform(INT(TRB->MESMED/6),"@E 999999")
	DBSelectArea("TRB")
	DBSkip(-1)
enddo

Eject

Set Printer to
Set Device  to Screen

If File(cArqTra+".DBF") 
   DbSelectArea("TRB")
   DbCloseArea()
   Delete File(cArqTra+".DBF")
	Delete File(cDocInd+".IDX")
	Delete File(cDocInd2+".IDX")
ElseIf File(cArqTra+".DTC")
   	DbSelectArea("TRB")
   	DbCloseArea()
   	Delete File(cArqTra+".DTC")
	Delete File(cDocInd+".IDX")
	Delete File(cDocInd2+".IDX") 
EndIf

Return