Function PlsChkPrj()
Local cPath := "m:\ver811"
Local aArq := {}
Local cLinha
Local cArq
Local nPos
Local aArqDir
Local nI
Local nH
Local aAlias := {}
Local cFilter
Local nJ
Local nDel
Local aFontesPro
Local cParte1
Local cParte2
Local cParte3

If !File("SIGWPLS.PRJ")
   MsgStop("Arquivo de Pojeto (SIGWPLS.PRJ) deve estar na pasta SIGAADV.")
   Return
EndIf

AjustaSx1()
If !Pergunte("PLSCHK")
   Return
EndIf
cParte1 := If(MV_PAR01==1,"S","N")
cParte2 := If(MV_PAR02==1,"S","N")
cParte3 := If(MV_PAR03==1,"S","N")
cPath   := AllTrim(MV_PAR04)

aArqDir := Directory(cPath+"\pls*.prw")
aSort(aArqDir,,,{|x,y|x[1] < y[1] })

aArq := {}
FT_FUSE("SIGWPLS.PRJ")
While !FT_FEOF()
   cLinha := Upper(AllTrim(FT_FREADLN()))
   If SubStr(cLinha,1,5)=="FILE "
      cArq := AllTrim(SubStr(cLinha,6))
      nPos := Rat("\",cArq)
      If nPos > 0
         cArq := SubStr(cArq,nPos+1)
      EndIf
      nPos := aScan(aArq,cArq)
      If nPos == 0
         conout("adicionando "+cArq)
         aadd(aArq,cArq)
      EndIf
   EndIf   
   FT_FSKIP()
EndDo
FT_FUSE()
aFontesPro := aClone(aArq)

nH := FCreate("plsarqprj.txt")

If cParte1 == "S"
   FWrite(nH,"PROGRAMAS QUE ESTAO NA PASTA DE FONTES E NAO ESTAO NO PROJETO"+Chr(13)+Chr(10))
   FWrite(nH,"============================================================="+Chr(13)+Chr(10))
   For nI := 1 to Len(aArqDir)
      conout("Checando "+AllTrim(Upper(aArqDir[nI,1])))
      nPos := aScan(aArq,AllTrim(Upper(aArqDir[nI,1])))
      If nPos == 0
         fWrite(nH,AllTrim(Upper(aArqDir[nI,1]))+Chr(13)+Chr(10))
      EndIf
   Next
   FWrite(nH,"============================================================="+Chr(13)+Chr(10))
   FWrite(nH,Chr(13)+Chr(10))
EndIf   


If cParte2 == "S"
   aArq := {}
   FT_FUSE("SIGAPLS.XNU")
   While !FT_FEOF()
      cLinha := StrTran(Upper(AllTrim(FT_FREADLN())),Chr(9),"")  // retira dos TABs
      If "PLSA380" $ cLinha
         x:=1
      EndIf
      If "<FUNCTION>" $ cLinha
         cArq := AllTrim(cLinha)
         cArq := StrTran(cArq,"<FUNCTION>","")
         cArq := StrTran(cArq,"</FUNCTION>","")
         cArq := cArq + ".PRW"
         nPos := Rat("\",cArq)
         If nPos > 0
            cArq := SubStr(cArq,nPos+1)
         EndIf
         nPos := aScan(aArq,cArq)
         If nPos == 0
            conout("adicionando "+cArq)
            aadd(aArq,cArq)
         EndIf
      EndIf   
      FT_FSKIP()
   EndDo
   FT_FUSE()
   FWrite(nH,"PROGRAMAS QUE ESTAO NO PROJETO E NAO ESTAO NO MENU"+Chr(13)+Chr(10))
   FWrite(nH,"=================================================="+Chr(13)+Chr(10))
   For nI := 1 to Len(aFontesPro)
      conout("Checando "+AllTrim(Upper(aFontesPro[nI])))
      nPos := aScan(aArq,AllTrim(Upper(aFontesPro[nI])))
      If nPos == 0
         fWrite(nH,AllTrim(Upper(aFontesPro[nI]))+Chr(13)+Chr(10))
      EndIf
   Next
   FWrite(nH,"============================================================="+Chr(13)+Chr(10))
   FWrite(nH,Chr(13)+Chr(10))
EndIf

If cParte3 == "S"
   DbSelectArea("SX2")
   cFilter := DbFilter()
   Set Filter To
   DbSetOrder(1)
   DbSeek("B")
   While !Eof() .AND. SubStr(SX2->X2_CHAVE,1,1)="B"
      aadd(aAlias,{SX2->X2_CHAVE,0})
      DbSkip()
   EndDo
   Set Filter to &cFilter
   
   For nI := 1 to Len(aFontesPro)
      FT_FUSE(cPath+"\"+aFontesPro[nI])
      ConOut("Verificando alias no fonte "+Str(nI,4)+"/"+Str(Len(aFontesPro),4)+" => "+aFontesPro[nI])
      While !FT_FEOF()
         cLinha := FT_FREADLN()
         For nJ := 1 to Len(aAlias)
            If aAlias[nJ,1] $ cLinha
               aAlias[nJ,2]++
            EndIf   
         Next
         FT_FSKIP()
      EndDo
      FT_FUSE()
      nDel := 0
      For nJ := Len(aAlias) To 1 STEP -1
         If aAlias[nJ,2] > 0
            aDel(aAlias,nJ)
            nDel++
         EndIf
      Next
      aSize(aAlias,Len(aAlias)-nDel)
   Next

   FWrite(nH,"ALIAS QUE NAO FORAM ENCONTRADOS EM NENHUM FONTE DO PROJETO"+Chr(13)+Chr(10))
   FWrite(nH,"=========================================================="+Chr(13)+Chr(10))
   For nJ := Len(aAlias) To 1 STEP -1
      fWrite(nH,aAlias[nJ,1]+Chr(13)+Chr(10))
   Next

   FWrite(nH,"============================================================="+Chr(13)+Chr(10))
   FWrite(nH,Chr(13)+Chr(10))
EndIf

FClose(nH)
MsgStop("Arquivo de projeto verificado. Resultado gerado no arquivo "+"plsarqprj.txt")
Return



Static Function AJUSTASX1()

Local aRegs	:=	{}

aadd(aRegs,{"PLSCHK","01","Parte 1 ?        ","","","mv_ch1","N", 1,0,0,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLSCHK","02","Parte 2 ?        ","","","mv_ch2","N", 1,0,0,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLSCHK","03","Parte 3 ?        ","","","mv_ch3","N", 1,0,0,"C","","mv_par03","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLSCHK","04","Path    ?        ","","","mv_ch4","C", 40,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
  
PlsVldPerg( aRegs )


Return
