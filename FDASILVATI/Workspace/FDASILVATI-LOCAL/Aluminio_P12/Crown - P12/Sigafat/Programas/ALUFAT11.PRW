#Include "RwMake.ch"
User Function ALUFAT11(lmostra)
lmostra:=if(lmostra=nil,.T.,.F.)
_cPerg:="DFPARA"
ValidPerg(_cPerg)
Pergunte(_cPerg,lmostra)
Return

********************************************************
Static Function ValidPerg(xcPerg)
********************************************************
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
xcPerg := PADR(xcPerg,10)
aRegs:={}
//           Grupo/Ordem/Pergunta           /Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05

aAdd(aRegs,{xcPerg,"01","TES VENDA     ?",'','',"mv_ch1","C",03,0,0,"G","","mv_par01",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SF4"})
aAdd(aRegs,{xcPerg,"02","TES RETORNO ?",'','',"mv_ch2","C",03,0,0,"G","","mv_par02",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SF4"})
aAdd(aRegs,{xcPerg,"03","TES SUCATA    ?",'','',"mv_ch3","C",03,0,0,"G","","mv_par03",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SF4"})
aAdd(aRegs,{xcPerg,"04","MENS VENDA    ?",'','',"mv_ch4","C",03,0,0,"G","","mv_par04",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SM4"})
aAdd(aRegs,{xcPerg,"05","MENS RETORNO?",'','',"mv_ch5","C",03,0,0,"G","","mv_par05",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SM4"})
aAdd(aRegs,{xcPerg,"06","MENS SUCATA  ?",'','',"mv_ch6","C",03,0,0,"G","","mv_par06",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SM4"})
aAdd(aRegs,{xcPerg,"07","Tabela de Preco?              ",'','',"mv_ch7","C",03,0,0,"G","","mv_par07",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","DA0"})
aAdd(aRegs,{xcPerg,"08","Localização?              ",'','',"mv_ch8","C",15,0,0,"G","","mv_par08",'','',"",""   ,"",'','',"",""   ,"",'','',"",""    ,"",'','',"",""   ,"",'','',"","","SBE"})
//                                1      2                          34    5          6   7   89  10 11 12
//"AC0001","01","Mensagem ?","¿Mensaje ?","Message ?","MV_CH1","C",15,0,0,"G","EXISTCPO("EE7")","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","EE7","N","","","",""
//  1            2         3                      4                    5                6           7    8 9 10 11   12

For i:=1 to Len(aRegs)
    If !dbSeek(xcPerg+aRegs[i,2])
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
